"""Apply merge decisions and build merged benchmark binaries."""

from __future__ import annotations

import json
from pathlib import Path

from .benchmarks import BenchmarkManifest
from .commands import run_command
from .errors import PipelineError
from .paths import BenchmarkArtifacts
from .static_stage import (CFMSE_OPT_PIPELINE, LLC_O0_FLAGS, _emit_text_ir,
                           _strip_optimization_flags)
from .toolchain import Toolchain


def ensure_apply_directories(artifacts: BenchmarkArtifacts) -> None:
  artifacts.llm_dir.mkdir(parents=True, exist_ok=True)
  artifacts.merged_dir.mkdir(parents=True, exist_ok=True)
  artifacts.naive_dir.mkdir(parents=True, exist_ok=True)


def load_json_report(path: Path, missing_message: str) -> dict:
  if not path.is_file():
    raise PipelineError(missing_message)
  return json.loads(path.read_text(encoding="utf-8"))


def load_llm_report(path: Path) -> dict:
  return load_json_report(
      path,
      f"LLM report not found: {path}\nRun the 'llm-decide' stage first.")


def load_static_report(path: Path) -> dict:
  return load_json_report(
      path,
      f"static branch manifest not found: {path}\n"
      "Run the 'static' or 'collect' stage first.")


def _decision_entry(site_id: str, branch: dict, merge_value: str) -> dict:
  entry = {
      "branch_id": branch.get("branch_id"),
      "merge": merge_value,
  }
  if merge_value == "merge":
    entry["original_site_id"] = site_id
  else:
    entry["site_id"] = site_id
  return entry


def build_cfmse_decision_report(llm_report: dict) -> dict:
  functions = []
  branch_count = 0
  merge_count = 0
  unmerge_count = 0
  indifferent_count = 0

  for function_entry in llm_report.get("functions", []):
    function_name = function_entry.get("name")
    branches = []
    for branch in function_entry.get("branches", []):
      site_id = branch.get("site_id")
      if not isinstance(site_id, str) or not site_id:
        continue

      llm_decision = branch.get("llm_decision")
      if llm_decision == "MERGE":
        merge_value = "merge"
        merge_count += 1
      elif llm_decision == "UNMERGE":
        merge_value = "unmerge"
        unmerge_count += 1
      else:
        merge_value = "indifferent"
        indifferent_count += 1

      branches.append({
          **_decision_entry(site_id, branch, merge_value),
          "llm_decision": llm_decision,
          "llm_reasoning": branch.get("llm_reasoning"),
          "llm_confidence": branch.get("llm_confidence"),
      })
      branch_count += 1

    if branches:
      functions.append({
          "name": function_name,
          "branch_count": len(branches),
          "branches": branches,
      })

  return {
      "branch_count": branch_count,
      "decision_summary": {
          "merge": merge_count,
          "unmerge": unmerge_count,
          "indifferent": indifferent_count,
      },
      "functions": functions,
  }


def build_naive_cfmse_decision_report(static_report: dict) -> dict:
  functions = []
  branch_count = 0
  merge_count = 0

  for function_entry in static_report.get("functions", []):
    function_name = function_entry.get("name")
    branches = []
    for branch in function_entry.get("branches", []):
      site_id = branch.get("site_id")
      if not isinstance(site_id, str) or not site_id:
        continue
      branches.append({
          **_decision_entry(site_id, branch, "merge"),
          "decision_source": "naive_all_merge",
      })
      branch_count += 1
      merge_count += 1

    if branches:
      functions.append({
          "name": function_name,
          "branch_count": len(branches),
          "branches": branches,
      })

  return {
      "branch_count": branch_count,
      "decision_summary": {
          "merge": merge_count,
          "unmerge": branch_count - merge_count,
          "indifferent": 0,
      },
      "functions": functions,
  }


def _write_decision_report(report: dict, output_path: Path) -> dict:
  output_path.parent.mkdir(parents=True, exist_ok=True)
  output_path.write_text(
      json.dumps(report, indent=2) + "\n",
      encoding="utf-8",
  )
  return report


def write_cfmse_decision_report(llm_report_path: Path,
                                output_path: Path) -> dict:
  return _write_decision_report(
      build_cfmse_decision_report(load_llm_report(llm_report_path)),
      output_path,
  )


def write_naive_cfmse_decision_report(static_report_path: Path,
                                      output_path: Path) -> dict:
  return _write_decision_report(
      build_naive_cfmse_decision_report(load_static_report(static_report_path)),
      output_path,
  )


def _build_variant_from_linked_bc(manifest: BenchmarkManifest,
                                  toolchain: Toolchain,
                                  artifacts: BenchmarkArtifacts, *,
                                  decisions_path: Path, output_bc: Path,
                                  output_ll: Path, output_object: Path,
                                  output_binary: Path) -> None:
  if not artifacts.linked_bc.is_file():
    raise PipelineError(
        f"linked bitcode not found: {artifacts.linked_bc}\n"
        "Run the 'static' or 'collect' stage first.")

  link_flags = _strip_optimization_flags(manifest.compile_flags)

  run_command(
      [
          toolchain.opt,
          f"-passes={CFMSE_OPT_PIPELINE}",
          "-force-cfmse",
          f"-cfmse-branch-decisions-json={decisions_path}",
          artifacts.linked_bc,
          "-o",
          output_bc,
      ],
      cwd=manifest.directory,
      env=manifest.env,
  )
  _emit_text_ir(toolchain, output_bc, output_ll, manifest)

  run_command(
      [
          toolchain.llc,
          *LLC_O0_FLAGS,
          output_bc,
          "-o",
          output_object,
      ],
      cwd=manifest.directory,
      env=manifest.env,
  )

  run_command(
      [
          toolchain.clang,
          output_object,
          *link_flags,
          "-g",
          "-o",
          output_binary,
      ],
      cwd=manifest.directory,
      env=manifest.env,
  )


def run_apply_stage(manifest: BenchmarkManifest, toolchain: Toolchain,
                    artifacts: BenchmarkArtifacts) -> dict:
  ensure_apply_directories(artifacts)

  decision_report = write_cfmse_decision_report(
      artifacts.llm_report,
      artifacts.cfmse_decisions,
  )

  _build_variant_from_linked_bc(
      manifest,
      toolchain,
      artifacts,
      decisions_path=artifacts.cfmse_decisions,
      output_bc=artifacts.merged_bc,
      output_ll=artifacts.merged_ll,
      output_object=artifacts.merged_object_file,
      output_binary=artifacts.merged_binary,
  )

  summary = decision_report.get("decision_summary", {})
  return {
      "cfmse_decisions": str(artifacts.cfmse_decisions),
      "merged_bc": str(artifacts.merged_bc),
      "merged_ll": str(artifacts.merged_ll),
      "merged_binary": str(artifacts.merged_binary),
      "branch_count": decision_report.get("branch_count", 0),
      "merge_count": summary.get("merge", 0),
      "unmerge_count": summary.get("unmerge", 0),
      "indifferent_count": summary.get("indifferent", 0),
  }


def run_naive_apply_stage(manifest: BenchmarkManifest, toolchain: Toolchain,
                          artifacts: BenchmarkArtifacts) -> dict:
  ensure_apply_directories(artifacts)

  decision_report = write_naive_cfmse_decision_report(
      artifacts.static_manifest,
      artifacts.naive_cfmse_decisions,
  )

  _build_variant_from_linked_bc(
      manifest,
      toolchain,
      artifacts,
      decisions_path=artifacts.naive_cfmse_decisions,
      output_bc=artifacts.naive_merged_bc,
      output_ll=artifacts.naive_merged_ll,
      output_object=artifacts.naive_merged_object_file,
      output_binary=artifacts.naive_merged_binary,
  )

  summary = decision_report.get("decision_summary", {})
  return {
      "cfmse_decisions": str(artifacts.naive_cfmse_decisions),
      "merged_bc": str(artifacts.naive_merged_bc),
      "merged_ll": str(artifacts.naive_merged_ll),
      "merged_binary": str(artifacts.naive_merged_binary),
      "branch_count": decision_report.get("branch_count", 0),
      "merge_count": summary.get("merge", 0),
      "unmerge_count": summary.get("unmerge", 0),
      "indifferent_count": summary.get("indifferent", 0),
      "mode": "naive_all_merge",
  }
