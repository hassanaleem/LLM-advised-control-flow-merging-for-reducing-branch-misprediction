"""CLI for the systems-proj dynamic profiling pipeline."""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from llm import run_llm_stage

from .apply_stage import run_apply_stage, run_naive_apply_stage
from .benchmarks import BenchmarkManifest, discover_benchmarks, load_benchmark
from .dynamic_stage import parse_perf_stat_csv, run_dynamic_collection
from .errors import PipelineError
from .evaluation_stage import run_evaluation_stage
from .join_stage import run_join_stage
from .paths import get_benchmark_artifacts
from .results_stage import create_results_snapshot
from .static_stage import run_static_collection
from .toolchain import resolve_toolchain


def _add_benchmark_selector(parser: argparse.ArgumentParser) -> None:
  selector = parser.add_mutually_exclusive_group(required=True)
  selector.add_argument("--benchmark", help="Run the pipeline for one benchmark")
  selector.add_argument("--all", action="store_true",
                        help="Run the pipeline for all discovered benchmarks")


def build_parser() -> argparse.ArgumentParser:
  parser = argparse.ArgumentParser(
      description="Collect static and dynamic branch metadata for local benchmarks.")
  parser.add_argument(
      "--toolchain-bin",
      type=Path,
      default=None,
      help=("Path to the LLVM toolchain bin directory "
            "(default: SYSTEMS_PROJ_TOOLCHAIN_BIN or the safe-cfmse build)."),
  )
  parser.add_argument(
      "--perf-binary",
      type=Path,
      default=None,
      help="Explicit path to the perf executable",
  )

  subparsers = parser.add_subparsers(dest="command", required=True)

  for command_name in ("collect", "static", "dynamic", "join", "apply-llm",
                       "apply-naive", "compare", "automerge"):
    command_parser = subparsers.add_parser(command_name)
    _add_benchmark_selector(command_parser)
    if command_name in {"compare", "automerge"}:
      command_parser.add_argument(
          "--runtime-repetitions",
          type=int,
          default=5,
          help="Number of timing runs per binary during evaluation",
      )
      command_parser.add_argument(
          "--warmup-runs",
          type=int,
          default=1,
          help="Number of warmup runs per binary before timing",
      )

  llm_parser = subparsers.add_parser(
      "llm-decide",
      help="Run the LLM branch-merge decision stage on an enriched report.",
  )
  _add_benchmark_selector(llm_parser)

  return parser


def _select_benchmarks(args: argparse.Namespace) -> list[BenchmarkManifest]:
  if args.all:
    manifests = discover_benchmarks()
    if not manifests:
      raise PipelineError("no benchmarks were found under ./benchmarks")
    return manifests
  assert args.benchmark
  return [load_benchmark(args.benchmark)]


def _run_one_benchmark(command: str, manifest: BenchmarkManifest,
                       args: argparse.Namespace) -> None:
  require_perf = command in {"collect", "dynamic", "compare", "automerge"}
  toolchain = resolve_toolchain(
      args.toolchain_bin,
      require_perf=require_perf,
      perf_binary=args.perf_binary,
  )
  artifacts = get_benchmark_artifacts(manifest.name)

  if command == "static":
    run_static_collection(manifest, toolchain, artifacts)
    print(artifacts.static_manifest)
    return

  if command == "dynamic":
    counters = run_dynamic_collection(manifest, toolchain, artifacts)
    print(json.dumps(counters, indent=2))
    return

  if command == "join":
    counters = parse_perf_stat_csv(artifacts.perf_stat)
    report = run_join_stage(manifest, toolchain, artifacts, counters)
    print(json.dumps({"joined_report": str(artifacts.joined_report),
                      "branch_count": report.get("branch_count", 0)},
                     indent=2))
    return

  if command == "collect":
    run_static_collection(manifest, toolchain, artifacts)
    counters = run_dynamic_collection(manifest, toolchain, artifacts)
    report = run_join_stage(manifest, toolchain, artifacts, counters)
    print(json.dumps({"joined_report": str(artifacts.joined_report),
                      "branch_count": report.get("branch_count", 0)},
                     indent=2))
    return

  if command == "llm-decide":
    if not artifacts.joined_report.is_file():
      raise PipelineError(
          f"enriched report not found: {artifacts.joined_report}\n"
          "Run the 'join' or 'collect' command first."
      )
    report = run_llm_stage(
        c_sources=list(manifest.sources),
        ll_path=artifacts.linked_ll,
        bc_path=artifacts.linked_bc,
        enriched_report_path=artifacts.joined_report,
        output_path=artifacts.llm_report,
        llvm_dis=toolchain.llvm_dis,
    )
    llm_info = report.get("llm_stage", {})
    print(json.dumps({
        "llm_report": str(artifacts.llm_report),
        "status": llm_info.get("status"),
        "branch_count": llm_info.get("branch_count", 0),
        "merge_count": llm_info.get("merge_count", 0),
        "unmerge_count": llm_info.get("unmerge_count", 0),
        "mean_confidence": llm_info.get("mean_confidence"),
        "merge_mean_confidence": llm_info.get("merge_mean_confidence"),
        "unmerge_mean_confidence": llm_info.get("unmerge_mean_confidence"),
    }, indent=2))
    return

  if command == "apply-llm":
    result = run_apply_stage(manifest, toolchain, artifacts)
    print(json.dumps(result, indent=2))
    return

  if command == "apply-naive":
    result = run_naive_apply_stage(manifest, toolchain, artifacts)
    print(json.dumps(result, indent=2))
    return

  if command == "compare":
    result = run_evaluation_stage(
        manifest,
        toolchain,
        artifacts,
        runtime_repetitions=args.runtime_repetitions,
        warmup_runs=args.warmup_runs,
    )
    results_snapshot = create_results_snapshot(manifest, artifacts)
    comparison = result.get("comparison", {})
    llm_summary = comparison.get("llm_vs_baseline", {})
    naive_summary = comparison.get("naive_vs_baseline", {})
    print(json.dumps({
        "evaluation_report": str(artifacts.evaluation_report),
        "results_run_dir": results_snapshot.get("results_run_dir"),
        "llm_median_speedup": llm_summary.get("runtime", {}).get("median_speedup"),
        "llm_median_runtime_improvement_pct": llm_summary.get(
            "runtime", {}).get("median_runtime_improvement_pct"),
        "llm_branch_misses_reduction_pct": llm_summary.get(
            "branch_prediction", {}).get("branch_misses_reduction_pct"),
        "llm_miss_rate_reduction_pct": llm_summary.get(
            "branch_prediction", {}).get("miss_rate_reduction_pct"),
        "naive_median_speedup": naive_summary.get("runtime", {}).get("median_speedup"),
        "naive_median_runtime_improvement_pct": naive_summary.get(
            "runtime", {}).get("median_runtime_improvement_pct"),
        "naive_branch_misses_reduction_pct": naive_summary.get(
            "branch_prediction", {}).get("branch_misses_reduction_pct"),
        "naive_miss_rate_reduction_pct": naive_summary.get(
            "branch_prediction", {}).get("miss_rate_reduction_pct"),
    }, indent=2))
    return

  if command == "automerge":
    run_static_collection(manifest, toolchain, artifacts)
    counters = run_dynamic_collection(manifest, toolchain, artifacts)
    report = run_join_stage(manifest, toolchain, artifacts, counters)
    run_llm_stage(
        c_sources=list(manifest.sources),
        ll_path=artifacts.linked_ll,
        bc_path=artifacts.linked_bc,
        enriched_report_path=artifacts.joined_report,
        output_path=artifacts.llm_report,
        llvm_dis=toolchain.llvm_dis,
    )
    apply_result = run_apply_stage(manifest, toolchain, artifacts)
    naive_apply_result = run_naive_apply_stage(manifest, toolchain, artifacts)
    evaluation_result = run_evaluation_stage(
        manifest,
        toolchain,
        artifacts,
        runtime_repetitions=args.runtime_repetitions,
        warmup_runs=args.warmup_runs,
    )
    results_snapshot = create_results_snapshot(manifest, artifacts)
    comparison = evaluation_result.get("comparison", {})
    llm_summary = comparison.get("llm_vs_baseline", {})
    naive_summary = comparison.get("naive_vs_baseline", {})
    print(json.dumps({
        "joined_report": str(artifacts.joined_report),
        "llm_report": str(artifacts.llm_report),
        "cfmse_decisions": apply_result.get("cfmse_decisions"),
        "naive_cfmse_decisions": naive_apply_result.get("cfmse_decisions"),
        "merged_binary": apply_result.get("merged_binary"),
        "naive_merged_binary": naive_apply_result.get("merged_binary"),
        "evaluation_report": str(artifacts.evaluation_report),
        "results_run_dir": results_snapshot.get("results_run_dir"),
        "branch_count": report.get("branch_count", 0),
        "llm_merge_count": apply_result.get("merge_count", 0),
        "naive_merge_count": naive_apply_result.get("merge_count", 0),
        "llm_median_speedup": llm_summary.get("runtime", {}).get("median_speedup"),
        "llm_miss_rate_reduction_pct": llm_summary.get(
            "branch_prediction", {}).get("miss_rate_reduction_pct"),
        "naive_median_speedup": naive_summary.get("runtime", {}).get("median_speedup"),
        "naive_miss_rate_reduction_pct": naive_summary.get(
            "branch_prediction", {}).get("miss_rate_reduction_pct"),
    }, indent=2))
    return

  raise PipelineError(f"unsupported command: {command}")


def main(argv: list[str] | None = None) -> int:
  parser = build_parser()
  args = parser.parse_args(argv)

  try:
    manifests = _select_benchmarks(args)
    for manifest in manifests:
      _run_one_benchmark(args.command, manifest, args)
  except PipelineError as exc:
    print(f"error: {exc}", file=sys.stderr)
    return 1
  return 0
