from __future__ import annotations

import json
import stat
import sys
import tempfile
import unittest
from pathlib import Path


PROJECT_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT_ROOT / "src"))

from llm.pipeline import _annotate_report, _parse_decisions
from systems_proj.benchmarks import BenchmarkManifest, load_manifest_file
from systems_proj.apply_stage import (build_cfmse_decision_report,
                                      build_naive_cfmse_decision_report)
from systems_proj.dynamic_stage import parse_perf_stat_csv
from systems_proj.errors import ManifestError, PrerequisiteError
from systems_proj.evaluation_stage import _build_comparison
from systems_proj.join_stage import enrich_report
from systems_proj.lbr import (
    BranchAddressInfo,
    build_branch_address_map,
    parse_disassembled_conditional_branches,
    parse_lbr_edge_counts,
)
from systems_proj.paths import BenchmarkArtifacts, get_benchmark_artifacts
from systems_proj.results_stage import create_results_snapshot
from systems_proj.static_stage import CFMSE_OPT_PIPELINE, LLC_O0_FLAGS, _compile_flags_at_o0
from systems_proj.toolchain import Toolchain, resolve_toolchain


def make_executable(path: Path, contents: str = "#!/bin/sh\nexit 0\n") -> None:
  path.write_text(contents, encoding="utf-8")
  path.chmod(path.stat().st_mode | stat.S_IXUSR)


class ManifestTests(unittest.TestCase):

  def test_load_manifest_resolves_relative_sources(self) -> None:
    with tempfile.TemporaryDirectory() as tmp_dir:
      benchmark_dir = Path(tmp_dir) / "demo"
      benchmark_dir.mkdir()
      source = benchmark_dir / "demo.c"
      source.write_text("int main(void) { return 0; }\n", encoding="utf-8")
      manifest_path = benchmark_dir / "benchmark.json"
      manifest_path.write_text(
          json.dumps({
              "name": "demo",
              "sources": ["demo.c"],
              "compile_flags": ["-std=c11"],
              "run_args": ["--flag"],
              "env": {"DEMO": "1"},
          }),
          encoding="utf-8",
      )

      manifest = load_manifest_file(manifest_path)

      self.assertEqual(manifest.name, "demo")
      self.assertEqual(manifest.directory, benchmark_dir)
      self.assertEqual(manifest.sources, (source.resolve(),))
      self.assertEqual(manifest.compile_flags, ("-std=c11",))
      self.assertEqual(manifest.run_args, ("--flag",))
      self.assertEqual(manifest.env, {"DEMO": "1"})

  def test_load_manifest_reports_missing_fields(self) -> None:
    with tempfile.TemporaryDirectory() as tmp_dir:
      benchmark_dir = Path(tmp_dir) / "broken"
      benchmark_dir.mkdir()
      manifest_path = benchmark_dir / "benchmark.json"
      manifest_path.write_text(
          json.dumps({
              "name": "broken",
              "sources": [],
          }),
          encoding="utf-8",
      )

      with self.assertRaisesRegex(ManifestError, "missing required fields"):
        load_manifest_file(manifest_path)


class DynamicParsingTests(unittest.TestCase):

  def test_parse_perf_stat_csv_handles_supported_and_missing_values(self) -> None:
    with tempfile.TemporaryDirectory() as tmp_dir:
      csv_path = Path(tmp_dir) / "perf-stat.csv"
      csv_path.write_text(
          "\n".join([
              "1000,,cpu_atom/cycles/,1,100.00,",
              "2000,,cpu_core/cycles/,1,100.00,",
              "2000,,cpu_atom/instructions/,1,100.00,",
              "3000,,cpu_core/instructions/,1,100.00,",
              "3000,,cpu_atom/branches/,1,100.00,",
              "4000,,cpu_core/branches/,1,100.00,",
              "<not counted>,,branch-misses,1,100.00,",
          ]) + "\n",
          encoding="utf-8",
      )

      counters = parse_perf_stat_csv(csv_path)

      self.assertEqual(counters["cycles"], 3000)
      self.assertEqual(counters["instructions"], 5000)
      self.assertEqual(counters["branches"], 7000)
      self.assertIsNone(counters["branch-misses"])

  def test_parse_disassembled_conditional_branches_extracts_branch_addresses(self) -> None:
    disassembly = "\n".join([
        "0000000000401150 <classify>:",
        "; /tmp/branch.c:8",
        "  40115d:\tjge\t0x401169 <classify+0x19>",
        "; /tmp/branch.c:10",
        "  401171:\tjge\t0x40117d <classify+0x2d>",
        "  401173:\tmovl\t$2, %eax",
    ])

    branches = parse_disassembled_conditional_branches(disassembly)

    self.assertEqual(len(branches), 2)
    self.assertEqual(branches[0].function, "classify")
    self.assertEqual(branches[0].line, 8)
    self.assertEqual(branches[0].address, 0x40115D)
    self.assertEqual(branches[0].branch_target_address, 0x401169)
    self.assertEqual(branches[0].fallthrough_address, 0x401171)
    self.assertEqual(branches[1].line, 10)
    self.assertEqual(branches[1].address, 0x401171)

  def test_parse_lbr_edge_counts_filters_to_binary_and_mispredicts(self) -> None:
    with tempfile.TemporaryDirectory() as tmp_dir:
      perf_script_path = Path(tmp_dir) / "execution.perf.script"
      binary_path = Path(tmp_dir) / "branch"
      binary_path.write_text("", encoding="utf-8")
      perf_script_path.write_text(
          "\n".join([
              f"PERF_RECORD_MMAP2 1/1: [0x401000(0x1000) @ 0x1000]: r-xp {binary_path}",
              "PERF_RECORD_MMAP2 1/1: [0x700000(0x1000) @ 0x0]: r-xp /usr/lib/libc.so.6",
              " 0x40115d/0x401169/P/-/-/1/COND/-  0x401171/0x40117d/M/-/-/1/COND/-",
              " 0x700010/0x700020/M/-/-/1/COND/-  0x40115d/0x401169/P/-/-/1/UNCOND/-",
          ]) + "\n",
          encoding="utf-8",
      )

      execution_edges = parse_lbr_edge_counts(perf_script_path, binary_path=binary_path)
      mispredict_edges = parse_lbr_edge_counts(
          perf_script_path,
          binary_path=binary_path,
          require_mispredict=True,
      )

      self.assertEqual(
          execution_edges,
          {
              (0x40115D, 0x401169): 1,
              (0x401171, 0x40117D): 1,
          },
      )
      self.assertEqual(
          mispredict_edges,
          {
              (0x401171, 0x40117D): 1,
          },
      )

  def test_build_branch_address_map_matches_static_sites_by_function_and_line(self) -> None:
    static_report = {
        "functions": [
            {
                "name": "classify",
                "branches": [
                    {
                        "site_id": "101:1",
                        "function": "classify",
                        "file": "/tmp/branch.c",
                        "line": 8,
                        "column": 5,
                    },
                    {
                        "site_id": "101:2",
                        "function": "classify",
                        "file": "/tmp/branch.c",
                        "line": 10,
                        "column": 10,
                    },
                ],
            },
        ],
    }
    disassembly = "\n".join([
        "0000000000401150 <classify>:",
        "; /tmp/branch.c:8",
        "  40115d:\tjge\t0x401169 <classify+0x19>",
        "; /tmp/branch.c:10",
        "  401171:\tjge\t0x40117d <classify+0x2d>",
        "  401173:\tmovl\t$2, %eax",
    ])

    branch_address_map = build_branch_address_map(
        static_report,
        parse_disassembled_conditional_branches(disassembly),
    )

    self.assertEqual(branch_address_map["101:1"].source_address, 0x40115D)
    self.assertEqual(branch_address_map["101:2"].source_address, 0x401171)
    self.assertEqual(branch_address_map["101:1"].fallthrough_address, 0x401171)


class JoinTests(unittest.TestCase):

  def test_enrich_report_adds_dynamic_fields_and_branch_count(self) -> None:
    static_report = {
        "functions": [
            {
                "name": "main",
                "branches": [
                    {"site_id": "101:1", "function": "main"},
                    {"site_id": "101:2", "function": "main"},
                ],
            },
        ],
    }
    benchmark = BenchmarkManifest(
        name="branch",
        directory=PROJECT_ROOT / "benchmarks" / "branch",
        sources=(PROJECT_ROOT / "benchmarks" / "branch" / "branch.c",),
        compile_flags=(),
        run_args=(),
        env={},
    )
    artifacts = get_benchmark_artifacts("branch")
    toolchain = Toolchain(
        bin_dir=Path("/toolchain"),
        clang=Path("/toolchain/clang"),
        opt=Path("/toolchain/opt"),
        llc=Path("/toolchain/llc"),
        llvm_link=Path("/toolchain/llvm-link"),
        llvm_objdump=Path("/toolchain/llvm-objdump"),
        perf=Path("/usr/bin/perf"),
    )
    branch_address_map = {
        "101:1": BranchAddressInfo(
            site_id="101:1",
            function="main",
            file=None,
            line=1,
            column=1,
            source_address=0x40115D,
            branch_target_address=0x401169,
            fallthrough_address=0x401171,
        ),
        "101:2": BranchAddressInfo(
            site_id="101:2",
            function="main",
            file=None,
            line=2,
            column=1,
            source_address=0x401171,
            branch_target_address=0x40117D,
            fallthrough_address=0x401173,
        ),
    }

    enriched = enrich_report(
        static_report,
        benchmark=benchmark,
        artifacts=artifacts,
        toolchain=toolchain,
        perf_stat_counters={"cycles": 10, "instructions": 20},
        branch_address_map=branch_address_map,
        execution_edge_counts={
            (0x40115D, 0x401169): 5,
            (0x40115D, 0x401171): 3,
            (0x401171, 0x40117D): 2,
        },
        branch_miss_edge_counts={
            (0x40115D, 0x401169): 2,
            (0x401171, 0x40117D): 1,
        },
    )

    self.assertEqual(enriched["branch_count"], 2)
    branches = enriched["functions"][0]["branches"]
    self.assertEqual(branches[0]["execution_samples"], 8)
    self.assertEqual(branches[0]["execution_sample_share"], 0.8)
    self.assertEqual(branches[0]["branch_miss_samples"], 2)
    self.assertEqual(branches[0]["miss_rate_estimate"], 0.25)
    self.assertEqual(branches[0]["taken_samples"], 5)
    self.assertEqual(branches[0]["fallthrough_samples"], 3)
    self.assertEqual(branches[1]["execution_samples"], 2)
    self.assertEqual(branches[1]["branch_miss_samples"], 1)
    self.assertEqual(branches[1]["miss_rate_estimate"], 0.5)
    self.assertEqual(branches[1]["lbr_source_address"], "0x401171")
    self.assertEqual(enriched["dynamic_summary"]["mapped_branch_count"], 2)


class ApplyStageTests(unittest.TestCase):

  def test_build_cfmse_decision_report_converts_llm_decisions(self) -> None:
    llm_report = {
        "functions": [
            {
                "name": "classify",
                "branches": [
                    {
                        "site_id": "101:1",
                        "branch_id": "classify::entry",
                        "llm_decision": "MERGE",
                        "merge_block": "if.end",
                        "merge_block_info": {},
                    },
                    {
                        "site_id": "101:2",
                        "branch_id": "classify::other",
                        "llm_decision": "UNMERGE",
                    },
                    {
                        "site_id": "101:3",
                        "branch_id": "classify::fallback",
                        "llm_decision": None,
                    },
                ],
            },
        ],
    }

    decision_report = build_cfmse_decision_report(llm_report)

    self.assertEqual(decision_report["branch_count"], 3)
    self.assertEqual(
        decision_report["decision_summary"],
        {"merge": 1, "unmerge": 1, "indifferent": 1},
    )
    self.assertEqual(
        decision_report["functions"][0]["branches"][0]["merge"],
        "merge",
    )
    self.assertNotIn("site_id", decision_report["functions"][0]["branches"][0])
    self.assertEqual(
        decision_report["functions"][0]["branches"][0]["original_site_id"],
        "101:1",
    )
    self.assertEqual(
        decision_report["functions"][0]["branches"][1]["merge"],
        "unmerge",
    )
    self.assertEqual(
        decision_report["functions"][0]["branches"][2]["merge"],
        "indifferent",
    )
    self.assertEqual(
        decision_report["functions"][0]["branches"][0]["llm_confidence"],
        None,
    )

  def test_build_cfmse_decision_report_preserves_requested_merges(self) -> None:
    llm_report = {
        "functions": [
            {
                "name": "dispatch",
                "branches": [
                    {
                        "site_id": "101:1",
                        "branch_id": "dispatch::if.else57",
                        "llm_decision": "MERGE",
                        "merge_block": None,
                        "merge_block_info": None,
                    },
                ],
            },
        ],
    }

    decision_report = build_cfmse_decision_report(llm_report)
    branch = decision_report["functions"][0]["branches"][0]

    self.assertEqual(
        decision_report["decision_summary"],
        {"merge": 1, "unmerge": 0, "indifferent": 0},
    )
    self.assertEqual(branch["merge"], "merge")
    self.assertNotIn("site_id", branch)
    self.assertEqual(branch["original_site_id"], "101:1")

  def test_build_naive_cfmse_decision_report_marks_every_branch_merge(self) -> None:
    static_report = {
        "functions": [
            {
                "name": "predict_iris",
                "branches": [
                    {
                        "site_id": "101:1",
                        "branch_id": "predict_iris::entry",
                        "merge_block": "if.end",
                        "merge_block_info": {},
                    },
                    {"site_id": "101:2", "branch_id": "predict_iris::if.end"},
                ],
            },
        ],
    }

    decision_report = build_naive_cfmse_decision_report(static_report)

    self.assertEqual(decision_report["branch_count"], 2)
    self.assertEqual(
        decision_report["decision_summary"],
        {"merge": 2, "unmerge": 0, "indifferent": 0},
    )
    self.assertEqual(
        [branch["merge"] for branch in decision_report["functions"][0]["branches"]],
        ["merge", "merge"],
    )
    self.assertNotIn("site_id", decision_report["functions"][0]["branches"][0])
    self.assertEqual(
        decision_report["functions"][0]["branches"][0]["original_site_id"],
        "101:1",
    )


class LLMPipelineTests(unittest.TestCase):

  def test_parse_and_annotate_llm_decisions_preserves_reasoning_and_confidence(self) -> None:
    raw_response = """```json
{
  "decisions": [
    {
      "site_id": "101:1",
      "decision": "MERGE",
      "reasoning": "The branch is hot, has a meaningful miss rate, and the bodies are cheap.",
      "confidence": 0.82
    },
    {
      "site_id": "101:2",
      "decision": "UNMERGE",
      "reasoning": "The branch is biased and the miss rate is low, so keeping the branch is safer.",
      "confidence": 0.64
    }
  ]
}
```"""
    report = {
        "functions": [
            {
                "name": "main",
                "branches": [
                    {"site_id": "101:1"},
                    {"site_id": "101:2"},
                ],
            },
        ],
    }

    decisions = _parse_decisions(raw_response)
    annotated = _annotate_report(report, decisions)
    branches = annotated["functions"][0]["branches"]

    self.assertEqual(decisions[0]["confidence"], 0.82)
    self.assertEqual(branches[0]["llm_decision"], "MERGE")
    self.assertEqual(
        branches[0]["llm_reasoning"],
        "The branch is hot, has a meaningful miss rate, and the bodies are cheap.",
    )
    self.assertEqual(branches[0]["llm_confidence"], 0.82)
    self.assertEqual(branches[1]["llm_decision"], "UNMERGE")
    self.assertEqual(branches[1]["llm_confidence"], 0.64)


class EvaluationStageTests(unittest.TestCase):

  def test_build_comparison_reports_runtime_and_branch_miss_deltas(self) -> None:
    comparison = _build_comparison(
        runtime_before={
            "median_sec": 10.0,
            "mean_sec": 10.0,
            "min_sec": 9.5,
            "max_sec": 10.5,
            "durations_sec": [10.0],
            "repetitions": 1,
            "warmup_runs": 0,
        },
        runtime_after={
            "median_sec": 8.0,
            "mean_sec": 8.0,
            "min_sec": 7.8,
            "max_sec": 8.2,
            "durations_sec": [8.0],
            "repetitions": 1,
            "warmup_runs": 0,
        },
        perf_before={
            "cycles": 1000,
            "instructions": 500,
            "branches": 100,
            "branch-misses": 20,
        },
        perf_after={
            "cycles": 900,
            "instructions": 520,
            "branches": 95,
            "branch-misses": 10,
        },
    )

    runtime = comparison["runtime"]
    branch_prediction = comparison["branch_prediction"]

    self.assertEqual(runtime["median_speedup"], 1.25)
    self.assertEqual(runtime["median_runtime_delta_sec"], -2.0)
    self.assertEqual(runtime["median_runtime_delta_pct"], -0.2)
    self.assertEqual(runtime["median_runtime_improvement_pct"], 0.2)
    self.assertEqual(branch_prediction["baseline_miss_rate"], 0.2)
    self.assertAlmostEqual(branch_prediction["merged_miss_rate"], 10 / 95)
    self.assertEqual(branch_prediction["branch_misses_delta"], -10)
    self.assertEqual(branch_prediction["branch_misses_delta_pct"], -0.5)
    self.assertEqual(branch_prediction["branch_misses_reduction_pct"], 0.5)


class ToolchainTests(unittest.TestCase):

  def test_resolve_toolchain_requires_perf_when_requested(self) -> None:
    with self.assertRaisesRegex(PrerequisiteError, "required tool 'perf'"):
      resolve_toolchain(require_perf=True,
                        perf_binary=Path("/definitely/missing/perf"))

  def test_resolve_toolchain_reports_missing_llvm_objdump(self) -> None:
    with tempfile.TemporaryDirectory() as tmp_dir:
      bin_dir = Path(tmp_dir)
      for tool_name in ("clang", "opt", "llc", "llvm-link"):
        make_executable(bin_dir / tool_name)

      with self.assertRaisesRegex(PrerequisiteError, "llvm-objdump"):
        resolve_toolchain(toolchain_bin=bin_dir)


class PathsTests(unittest.TestCase):

  def test_benchmark_artifact_layout_is_stable(self) -> None:
    artifacts = get_benchmark_artifacts("demo")

    self.assertEqual(artifacts.root, PROJECT_ROOT / "artifacts" / "demo")
    self.assertEqual(
        artifacts.linked_ll,
        PROJECT_ROOT / "artifacts" / "demo" / "static" / "demo.linked.ll",
    )
    self.assertEqual(
        artifacts.analyzed_ll,
        PROJECT_ROOT / "artifacts" / "demo" / "static" / "demo.cfmse.ll",
    )
    self.assertEqual(artifacts.static_manifest,
                     PROJECT_ROOT / "artifacts" / "demo" / "static" / "branches.json")
    self.assertEqual(
        artifacts.joined_report,
        PROJECT_ROOT / "artifacts" / "demo" / "joined" / "branches.enriched.json",
    )
    self.assertEqual(
        artifacts.cfmse_decisions,
        PROJECT_ROOT / "artifacts" / "demo" / "llm" / "branches.decisions.json",
    )
    self.assertEqual(
        artifacts.naive_cfmse_decisions,
        PROJECT_ROOT / "artifacts" / "demo" / "naive" / "branches.decisions.json",
    )
    self.assertEqual(
        artifacts.merged_binary,
        PROJECT_ROOT / "artifacts" / "demo" / "merged" / "demo.merged",
    )
    self.assertEqual(
        artifacts.naive_merged_binary,
        PROJECT_ROOT / "artifacts" / "demo" / "naive" / "demo.naive-merged",
    )
    self.assertEqual(
        artifacts.evaluation_report,
        PROJECT_ROOT / "artifacts" / "demo" / "eval" / "comparison.json",
    )
    self.assertEqual(
        artifacts.results_dir,
        PROJECT_ROOT / "results" / "demo",
    )


class ResultsStageTests(unittest.TestCase):

  def test_create_results_snapshot_copies_artifacts_to_timestamped_directory(self) -> None:
    with tempfile.TemporaryDirectory() as tmp_dir:
      tmp_root = Path(tmp_dir)
      artifact_root = tmp_root / "artifacts" / "demo"
      static_dir = artifact_root / "static"
      eval_dir = artifact_root / "eval"
      results_dir = tmp_root / "results" / "demo"
      static_dir.mkdir(parents=True)
      eval_dir.mkdir(parents=True)

      linked_bc = static_dir / "demo.linked.bc"
      linked_bc.write_text("bitcode\n", encoding="utf-8")
      comparison = eval_dir / "comparison.json"
      comparison.write_text("{\"ok\": true}\n", encoding="utf-8")

      artifacts = BenchmarkArtifacts(
          benchmark_name="demo",
          root=artifact_root,
          static_dir=static_dir,
          perf_dir=artifact_root / "perf",
          profiles_dir=artifact_root / "profiles",
          joined_dir=artifact_root / "joined",
          llm_dir=artifact_root / "llm",
          merged_dir=artifact_root / "merged",
          naive_dir=artifact_root / "naive",
          eval_dir=eval_dir,
          results_dir=results_dir,
          linked_bc=linked_bc,
          linked_ll=static_dir / "demo.linked.ll",
          analyzed_bc=static_dir / "demo.cfmse.bc",
          analyzed_ll=static_dir / "demo.cfmse.ll",
          object_file=static_dir / "demo.o",
          binary=static_dir / "demo",
          static_manifest=static_dir / "branches.json",
          perf_stat=artifact_root / "perf" / "perf-stat.csv",
          execution_perf_data=artifact_root / "perf" / "execution.perf.data",
          execution_perf_script=artifact_root / "perf" / "execution.perf.script",
          branch_miss_perf_data=artifact_root / "perf" / "branch-miss.perf.data",
          branch_miss_perf_script=artifact_root / "perf" / "branch-miss.perf.script",
          branch_address_map=artifact_root / "profiles" / "branch-address-map.json",
          execution_edge_counts=artifact_root / "profiles" / "execution.lbr.json",
          branch_miss_edge_counts=artifact_root / "profiles" / "branch-miss.lbr.json",
          joined_report=artifact_root / "joined" / "branches.enriched.json",
          llm_report=artifact_root / "llm" / "branches.llm.json",
          cfmse_decisions=artifact_root / "llm" / "branches.decisions.json",
          naive_cfmse_decisions=artifact_root / "naive" / "branches.decisions.json",
          merged_bc=artifact_root / "merged" / "demo.merged.bc",
          merged_ll=artifact_root / "merged" / "demo.merged.ll",
          merged_object_file=artifact_root / "merged" / "demo.merged.o",
          merged_binary=artifact_root / "merged" / "demo.merged",
          naive_merged_bc=artifact_root / "naive" / "demo.naive-merged.bc",
          naive_merged_ll=artifact_root / "naive" / "demo.naive-merged.ll",
          naive_merged_object_file=artifact_root / "naive" / "demo.naive-merged.o",
          naive_merged_binary=artifact_root / "naive" / "demo.naive-merged",
          baseline_perf_stat=eval_dir / "baseline.perf-stat.csv",
          merged_perf_stat=eval_dir / "merged.perf-stat.csv",
          naive_merged_perf_stat=eval_dir / "naive-merged.perf-stat.csv",
          evaluation_report=comparison,
      )
      manifest = BenchmarkManifest(
          name="demo",
          directory=tmp_root / "benchmarks" / "demo",
          sources=(),
          compile_flags=(),
          run_args=(),
          env={},
      )

      summary = create_results_snapshot(manifest, artifacts)

      results_run_dir = Path(summary["results_run_dir"])
      self.assertTrue(results_run_dir.is_dir())
      self.assertEqual(
          (results_run_dir / "static" / "demo.linked.bc").read_text(
              encoding="utf-8"),
          "bitcode\n",
      )
      self.assertEqual(
          (results_run_dir / "eval" / "comparison.json").read_text(
              encoding="utf-8"),
          "{\"ok\": true}\n",
      )
      self.assertTrue((results_run_dir / "summary.json").is_file())
      self.assertIn("static/demo.linked.bc", summary["copied_files"])


class StaticStageTests(unittest.TestCase):

  def test_compile_flags_are_forced_to_o0(self) -> None:
    flags = _compile_flags_at_o0(("-O3", "-DNDEBUG", "-std=c11"))

    self.assertEqual(
        flags,
        ("-DNDEBUG", "-std=c11", "-O0", "-g", "-Xclang", "-disable-O0-optnone"),
    )

  def test_static_pipeline_runs_mem2reg_before_cfmse(self) -> None:
    self.assertEqual(CFMSE_OPT_PIPELINE, "function(mem2reg),cfmse")
    self.assertEqual(LLC_O0_FLAGS, ("-O0", "-filetype=obj"))


if __name__ == "__main__":
  unittest.main()
