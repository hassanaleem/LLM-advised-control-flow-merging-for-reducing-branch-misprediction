"""Join static branch metadata with dynamic sample counts."""

from __future__ import annotations

import copy
import json
from collections import defaultdict
from pathlib import Path

from .benchmarks import BenchmarkManifest
from .errors import PipelineError
from .lbr import (
    BranchAddressInfo,
    build_branch_address_map,
    disassemble_conditional_branches,
    parse_lbr_edge_counts,
    write_branch_address_map,
    write_edge_count_summary,
)
from .paths import BenchmarkArtifacts
from .toolchain import Toolchain


def load_static_report(path: Path) -> dict:
  if not path.is_file():
    raise PipelineError(f"static branch manifest not found: {path}")
  return json.loads(path.read_text(encoding="utf-8"))


def count_branches(report: dict) -> int:
  return sum(len(function_entry.get("branches", []))
             for function_entry in report.get("functions", []))


def _hex(value: int | None) -> str | None:
  if value is None:
    return None
  return hex(value)


def _summarize_edge_counts(
    edge_counts: dict[tuple[int, int], int]) -> tuple[dict[int, int], dict[int, dict[int, int]]]:
  total_by_source: dict[int, int] = defaultdict(int)
  target_counts_by_source: dict[int, dict[int, int]] = defaultdict(
      lambda: defaultdict(int))

  for (source_address, target_address), samples in edge_counts.items():
    total_by_source[source_address] += samples
    target_counts_by_source[source_address][target_address] += samples

  return dict(total_by_source), {
      source_address: dict(target_counts)
      for source_address, target_counts in target_counts_by_source.items()
  }


def enrich_report(static_report: dict,
                  *,
                  benchmark: BenchmarkManifest,
                  artifacts: BenchmarkArtifacts,
                  toolchain: Toolchain,
                  perf_stat_counters: dict[str, int | None],
                  branch_address_map: dict[str, BranchAddressInfo],
                  execution_edge_counts: dict[tuple[int, int], int],
                  branch_miss_edge_counts: dict[tuple[int, int], int]) -> dict:
  report = copy.deepcopy(static_report)
  execution_by_source, execution_targets = _summarize_edge_counts(
      execution_edge_counts)
  branch_miss_by_source, branch_miss_targets = _summarize_edge_counts(
      branch_miss_edge_counts)
  total_execution_samples = sum(execution_by_source.values())

  report["benchmark"] = {
      "name": benchmark.name,
      "binary_path": str(artifacts.binary),
      "toolchain_bin": str(toolchain.bin_dir),
  }
  report["perf_artifacts"] = {
      "perf_stat": str(artifacts.perf_stat),
      "execution_perf_data": str(artifacts.execution_perf_data),
      "execution_perf_script": str(artifacts.execution_perf_script),
      "branch_miss_perf_data": str(artifacts.branch_miss_perf_data),
      "branch_miss_perf_script": str(artifacts.branch_miss_perf_script),
      "branch_address_map": str(artifacts.branch_address_map),
      "execution_edge_counts": str(artifacts.execution_edge_counts),
      "branch_miss_edge_counts": str(artifacts.branch_miss_edge_counts),
  }
  report["aggregate_perf_stat_counters"] = perf_stat_counters
  report["branch_count"] = count_branches(report)
  report["dynamic_summary"] = {
      "mapped_branch_count": len(branch_address_map),
      "execution_sample_total": total_execution_samples,
      "branch_miss_sample_total": sum(branch_miss_by_source.values()),
  }

  for function_entry in report.get("functions", []):
    for branch in function_entry.get("branches", []):
      site_id = branch.get("site_id")
      if not isinstance(site_id, str):
        continue
      branch_address = branch_address_map.get(site_id)
      if branch_address is None:
        branch["dynamic_mapping_status"] = "unmapped"
        branch["lbr_source_address"] = None
        branch["lbr_branch_target_address"] = None
        branch["lbr_fallthrough_address"] = None
        branch["execution_samples"] = 0
        branch["execution_sample_share"] = None
        branch["branch_miss_samples"] = 0
        branch["miss_rate_estimate"] = None
        branch["taken_samples"] = 0
        branch["fallthrough_samples"] = 0
        branch["taken_ratio_estimate"] = None
        branch["edge_samples"] = []
        continue

      source_address = branch_address.source_address
      execution_samples = int(execution_by_source.get(source_address, 0))
      branch_miss_samples = int(branch_miss_by_source.get(source_address, 0))
      target_address = branch_address.branch_target_address
      fallthrough_address = branch_address.fallthrough_address
      taken_samples = (
          int(execution_targets.get(source_address, {}).get(target_address, 0))
          if target_address is not None else 0)
      fallthrough_samples = (
          int(execution_targets.get(source_address, {}).get(fallthrough_address, 0))
          if fallthrough_address is not None else 0)

      branch["dynamic_mapping_status"] = "mapped"
      branch["lbr_source_address"] = _hex(source_address)
      branch["lbr_branch_target_address"] = _hex(target_address)
      branch["lbr_fallthrough_address"] = _hex(fallthrough_address)
      branch["execution_samples"] = execution_samples
      branch["execution_sample_share"] = (
          execution_samples / total_execution_samples
          if total_execution_samples > 0 else None)
      branch["branch_miss_samples"] = branch_miss_samples
      branch["miss_rate_estimate"] = (
          branch_miss_samples / execution_samples
          if execution_samples > 0 else None)
      branch["taken_samples"] = taken_samples
      branch["fallthrough_samples"] = fallthrough_samples
      branch["taken_ratio_estimate"] = (
          taken_samples / execution_samples if execution_samples > 0 else None)
      edge_samples = []
      target_execution_counts = execution_targets.get(source_address, {})
      target_branch_miss_counts = branch_miss_targets.get(source_address, {})
      all_targets = sorted(set(target_execution_counts) | set(target_branch_miss_counts))
      for target in all_targets:
        edge_samples.append({
            "target_address": _hex(target),
            "execution_samples": int(target_execution_counts.get(target, 0)),
            "branch_miss_samples": int(target_branch_miss_counts.get(target, 0)),
        })
      branch["edge_samples"] = edge_samples

  return report


def run_join_stage(manifest: BenchmarkManifest, toolchain: Toolchain,
                   artifacts: BenchmarkArtifacts,
                   perf_stat_counters: dict[str, int | None] | None = None) -> dict:
  static_report = load_static_report(artifacts.static_manifest)
  disassembled_branches = disassemble_conditional_branches(
      artifacts.binary, toolchain.llvm_objdump)
  branch_address_map = build_branch_address_map(static_report, disassembled_branches)
  execution_edge_counts = parse_lbr_edge_counts(
      artifacts.execution_perf_script, binary_path=artifacts.binary)
  branch_miss_edge_counts = parse_lbr_edge_counts(
      artifacts.branch_miss_perf_script,
      binary_path=artifacts.binary,
      require_mispredict=True)

  write_branch_address_map(artifacts.branch_address_map, branch_address_map)
  write_edge_count_summary(artifacts.execution_edge_counts, execution_edge_counts)
  write_edge_count_summary(artifacts.branch_miss_edge_counts, branch_miss_edge_counts)

  if perf_stat_counters is None:
    perf_stat_counters = {}

  report = enrich_report(
      static_report,
      benchmark=manifest,
      artifacts=artifacts,
      toolchain=toolchain,
      perf_stat_counters=perf_stat_counters,
      branch_address_map=branch_address_map,
      execution_edge_counts=execution_edge_counts,
      branch_miss_edge_counts=branch_miss_edge_counts,
  )

  artifacts.joined_dir.mkdir(parents=True, exist_ok=True)
  artifacts.joined_report.write_text(
      json.dumps(report, indent=2) + "\n",
      encoding="utf-8",
  )
  return report
