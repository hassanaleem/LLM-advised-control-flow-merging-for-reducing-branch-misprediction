"""Benchmark baseline versus merged binaries."""

from __future__ import annotations

import json
import statistics
import subprocess
import time
from pathlib import Path

from .benchmarks import BenchmarkManifest
from .commands import merged_environment, run_command
from .dynamic_stage import PERF_STAT_EVENTS, parse_perf_stat_csv
from .errors import CommandError, PipelineError, PrerequisiteError
from .paths import BenchmarkArtifacts
from .toolchain import Toolchain


DEFAULT_RUNTIME_REPETITIONS = 5
DEFAULT_WARMUP_RUNS = 1


def ensure_evaluation_directories(artifacts: BenchmarkArtifacts) -> None:
  artifacts.eval_dir.mkdir(parents=True, exist_ok=True)


def _run_program(binary: Path, manifest: BenchmarkManifest) -> None:
  result = subprocess.run(
      [str(binary), *manifest.run_args],
      cwd=str(manifest.directory),
      env=merged_environment(manifest.env),
      stdout=subprocess.PIPE,
      stderr=subprocess.PIPE,
      text=True,
      check=False,
  )
  if result.returncode != 0:
    raise CommandError(
        command=str(binary),
        returncode=result.returncode,
        stderr=result.stderr,
        stdout=result.stdout,
    )


def _measure_runtime(binary: Path, manifest: BenchmarkManifest, *,
                     repetitions: int,
                     warmup_runs: int) -> dict[str, object]:
  if repetitions <= 0:
    raise PipelineError("runtime repetitions must be positive")
  if warmup_runs < 0:
    raise PipelineError("warmup runs must be non-negative")

  for _ in range(warmup_runs):
    _run_program(binary, manifest)

  durations = []
  for _ in range(repetitions):
    start = time.perf_counter()
    _run_program(binary, manifest)
    end = time.perf_counter()
    durations.append(end - start)

  return {
      "repetitions": repetitions,
      "warmup_runs": warmup_runs,
      "durations_sec": durations,
      "min_sec": min(durations),
      "max_sec": max(durations),
      "mean_sec": statistics.fmean(durations),
      "median_sec": statistics.median(durations),
  }


def _measure_perf_stat(binary: Path, output_path: Path, manifest: BenchmarkManifest,
                       toolchain: Toolchain) -> dict[str, int | None]:
  if toolchain.perf is None:
    raise PrerequisiteError("perf is required for the evaluation stage")
  run_command(
      [
          toolchain.perf,
          "stat",
          "-x,",
          "-o",
          output_path,
          "-e",
          ",".join(PERF_STAT_EVENTS),
          "--",
          binary,
          *manifest.run_args,
      ],
      cwd=manifest.directory,
      env=manifest.env,
  )
  return parse_perf_stat_csv(output_path)


def _ratio(numerator: int | None, denominator: int | None) -> float | None:
  if numerator is None or denominator in (None, 0):
    return None
  return numerator / denominator


def _relative_change(before: float | None, after: float | None) -> float | None:
  if before in (None, 0) or after is None:
    return None
  return (after - before) / before


def _improvement(before: float | None, after: float | None) -> float | None:
  if before in (None, 0) or after is None:
    return None
  return (before - after) / before


def _build_comparison(runtime_before: dict[str, object],
                      runtime_after: dict[str, object],
                      perf_before: dict[str, int | None],
                      perf_after: dict[str, int | None]) -> dict[str, object]:
  baseline_runtime = float(runtime_before["median_sec"])
  merged_runtime = float(runtime_after["median_sec"])
  baseline_miss_rate = _ratio(perf_before.get("branch-misses"),
                              perf_before.get("branches"))
  merged_miss_rate = _ratio(perf_after.get("branch-misses"),
                            perf_after.get("branches"))

  return {
      "runtime": {
          "baseline": runtime_before,
          "merged": runtime_after,
          "median_speedup": (
              baseline_runtime / merged_runtime if merged_runtime > 0 else None),
          "median_runtime_delta_sec": merged_runtime - baseline_runtime,
          "median_runtime_delta_pct": _relative_change(
              baseline_runtime, merged_runtime),
          "median_runtime_improvement_pct": _improvement(
              baseline_runtime, merged_runtime),
      },
      "perf_stat": {
          "baseline": perf_before,
          "merged": perf_after,
      },
      "branch_prediction": {
          "baseline_miss_rate": baseline_miss_rate,
          "merged_miss_rate": merged_miss_rate,
          "branch_misses_delta": (
              None
              if perf_before.get("branch-misses") is None or
              perf_after.get("branch-misses") is None
              else perf_after["branch-misses"] - perf_before["branch-misses"]),
          "branch_misses_delta_pct": _relative_change(
              perf_before.get("branch-misses"),
              perf_after.get("branch-misses")),
          "branch_misses_reduction_pct": _improvement(
              perf_before.get("branch-misses"),
              perf_after.get("branch-misses")),
          "miss_rate_delta": (
              None
              if baseline_miss_rate is None or merged_miss_rate is None
              else merged_miss_rate - baseline_miss_rate),
          "miss_rate_delta_pct": _relative_change(
              baseline_miss_rate, merged_miss_rate),
          "miss_rate_reduction_pct": _improvement(
              baseline_miss_rate, merged_miss_rate),
      },
  }


def _measure_variant(binary: Path, perf_stat_path: Path,
                     manifest: BenchmarkManifest, toolchain: Toolchain, *,
                     runtime_repetitions: int,
                     warmup_runs: int) -> tuple[dict[str, object], dict[str, int | None]]:
  runtime = _measure_runtime(
      binary,
      manifest,
      repetitions=runtime_repetitions,
      warmup_runs=warmup_runs,
  )
  perf = _measure_perf_stat(binary, perf_stat_path, manifest, toolchain)
  return runtime, perf


def run_evaluation_stage(manifest: BenchmarkManifest, toolchain: Toolchain,
                         artifacts: BenchmarkArtifacts, *,
                         runtime_repetitions: int = DEFAULT_RUNTIME_REPETITIONS,
                         warmup_runs: int = DEFAULT_WARMUP_RUNS) -> dict:
  ensure_evaluation_directories(artifacts)

  if not artifacts.binary.is_file():
    raise PipelineError(
        f"baseline binary not found: {artifacts.binary}\n"
        "Run the 'static' or 'collect' stage first.")
  if not artifacts.merged_binary.is_file():
    raise PipelineError(
        f"LLM-merged binary not found: {artifacts.merged_binary}\n"
        "Run the 'apply-llm' stage first.")
  if not artifacts.naive_merged_binary.is_file():
    raise PipelineError(
        f"naive-merged binary not found: {artifacts.naive_merged_binary}\n"
        "Run the 'apply-naive' stage first.")

  baseline_runtime, baseline_perf = _measure_variant(
      artifacts.binary,
      artifacts.baseline_perf_stat,
      manifest,
      toolchain,
      runtime_repetitions=runtime_repetitions,
      warmup_runs=warmup_runs,
  )
  llm_runtime, llm_perf = _measure_variant(
      artifacts.merged_binary,
      artifacts.merged_perf_stat,
      manifest,
      toolchain,
      runtime_repetitions=runtime_repetitions,
      warmup_runs=warmup_runs,
  )
  naive_runtime, naive_perf = _measure_variant(
      artifacts.naive_merged_binary,
      artifacts.naive_merged_perf_stat,
      manifest,
      toolchain,
      runtime_repetitions=runtime_repetitions,
      warmup_runs=warmup_runs,
  )

  comparison = {
      "benchmark": manifest.name,
      "baseline_binary": str(artifacts.binary),
      "merged_binary": str(artifacts.merged_binary),
      "naive_merged_binary": str(artifacts.naive_merged_binary),
      "baseline_perf_stat_path": str(artifacts.baseline_perf_stat),
      "merged_perf_stat_path": str(artifacts.merged_perf_stat),
      "naive_merged_perf_stat_path": str(artifacts.naive_merged_perf_stat),
      "variants": {
          "baseline": {
              "binary": str(artifacts.binary),
              "perf_stat_path": str(artifacts.baseline_perf_stat),
              "runtime": baseline_runtime,
              "perf_stat": baseline_perf,
          },
          "llm_merged": {
              "binary": str(artifacts.merged_binary),
              "perf_stat_path": str(artifacts.merged_perf_stat),
              "runtime": llm_runtime,
              "perf_stat": llm_perf,
          },
          "naive_merged": {
              "binary": str(artifacts.naive_merged_binary),
              "perf_stat_path": str(artifacts.naive_merged_perf_stat),
              "runtime": naive_runtime,
              "perf_stat": naive_perf,
          },
      },
      "comparison": {
          "llm_vs_baseline": _build_comparison(
              baseline_runtime,
              llm_runtime,
              baseline_perf,
              llm_perf,
          ),
          "naive_vs_baseline": _build_comparison(
              baseline_runtime,
              naive_runtime,
              baseline_perf,
              naive_perf,
          ),
          "llm_vs_naive": _build_comparison(
              naive_runtime,
              llm_runtime,
              naive_perf,
              llm_perf,
          ),
      },
  }
  artifacts.evaluation_report.write_text(
      json.dumps(comparison, indent=2) + "\n",
      encoding="utf-8",
  )
  return comparison
