#!/usr/bin/env python3
"""Plot benchmark metrics from systems-proj evaluation reports."""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

import matplotlib.pyplot as plt

PROJECT_ROOT = Path(__file__).resolve().parents[1]
ARTIFACTS_DIR = PROJECT_ROOT / "artifacts"
DEFAULT_OUTPUT_DIR = PROJECT_ROOT / "artifacts" / "plots"
VARIANTS = {
    "baseline": "Original",
    "llm_merged": "LLM merged",
    "naive_merged": "Naive merged",
}
BENCHMARK_LABELS = {
    "branch": "Branch\nCascade",
    "iris_tree": "Iris\nTree",
    "lua": "Lua\nDispatch",
    "tiny_regex_c": "tiny-regex-c",
    "packet_classifier": "Packet\nClassifier",
}
MERGED_VARIANTS = {
    "llm_merged": "LLM merged",
    "naive_merged": "Naive merged",
}
VARIANT_COLORS = {
    "baseline": "#4c78a8",
    "llm_merged": "#59a14f",
    "naive_merged": "#f28e2b",
}


def load_comparison(benchmark: str) -> dict:
  path = ARTIFACTS_DIR / benchmark / "eval" / "comparison.json"
  if not path.is_file():
    raise FileNotFoundError(f"comparison report not found for benchmark '{benchmark}': {path}")
  return json.loads(path.read_text(encoding="utf-8"))


def comparison_path(benchmark: str) -> Path:
  return ARTIFACTS_DIR / benchmark / "eval" / "comparison.json"


def load_decisions(benchmark: str) -> dict | None:
  path = ARTIFACTS_DIR / benchmark / "llm" / "branches.decisions.json"
  if not path.is_file():
    return None
  return json.loads(path.read_text(encoding="utf-8"))


def load_static_report(benchmark: str) -> dict | None:
  path = ARTIFACTS_DIR / benchmark / "static" / "branches.json"
  if not path.is_file():
    return None
  return json.loads(path.read_text(encoding="utf-8"))


def value_or_zero(value: int | float | None) -> float:
  if value is None:
    return 0.0
  return float(value)


def miss_rate(perf_stat: dict) -> float:
  branches = perf_stat.get("branches")
  misses = perf_stat.get("branch-misses")
  if branches in (None, 0) or misses is None:
    return 0.0
  return float(misses) / float(branches)


def reduction_pct(before: float, after: float) -> float:
  if before == 0.0:
    return 0.0
  return ((before - after) / before) * 100.0


def delta_pct(before: float, after: float) -> float:
  if before == 0.0:
    return 0.0
  return ((after - before) / before) * 100.0


def count_llm_merge_decisions(benchmark: str) -> int:
  decisions = load_decisions(benchmark)
  if decisions is None:
    return 0
  summary = decisions.get("decision_summary", {})
  if isinstance(summary.get("merge"), int):
    return summary["merge"]
  return sum(
      1
      for function in decisions.get("functions", [])
      for branch in function.get("branches", [])
      if branch.get("merge") == "merge"
  )


def count_static_branch_sites(benchmark: str) -> int:
  static_report = load_static_report(benchmark)
  if static_report is None:
    return 0
  branch_count = static_report.get("branch_count")
  if isinstance(branch_count, int):
    return branch_count
  return sum(
      len(function.get("branches", []))
      for function in static_report.get("functions", [])
  )


def filter_benchmarks_with_reports(benchmarks: list[str]) -> list[str]:
  available = []
  missing = []
  for benchmark in benchmarks:
    if comparison_path(benchmark).is_file():
      available.append(benchmark)
    else:
      missing.append(benchmark)

  if missing:
    print(
        "warning: skipping benchmarks without comparison reports: " +
        ", ".join(missing),
        file=sys.stderr,
    )
  if not available:
    raise FileNotFoundError(
        "no comparison reports found; run compare/automerge before plotting")
  return available


def collect_metrics(benchmarks: list[str]) -> dict[str, dict[str, list[float]]]:
  metrics = {
      "execution_time": {variant: [] for variant in VARIANTS},
      "executed_instructions": {variant: [] for variant in VARIANTS},
      "executed_branches": {variant: [] for variant in VARIANTS},
      "branch_misses": {variant: [] for variant in VARIANTS},
      "branch_miss_rate": {variant: [] for variant in VARIANTS},
      "execution_time_reduction": {variant: [] for variant in MERGED_VARIANTS},
      "instruction_overhead": {variant: [] for variant in MERGED_VARIANTS},
      "executed_branch_reduction": {variant: [] for variant in MERGED_VARIANTS},
      "branch_miss_reduction": {variant: [] for variant in MERGED_VARIANTS},
      "branch_miss_rate_reduction": {variant: [] for variant in MERGED_VARIANTS},
      "llm_merge_count": {"llm": []},
      "static_branch_sites": {"sites": []},
  }

  for benchmark in benchmarks:
    report = load_comparison(benchmark)
    variants = report.get("variants", {})
    for variant in VARIANTS:
      variant_report = variants.get(variant, {})
      runtime = variant_report.get("runtime", {})
      perf_stat = variant_report.get("perf_stat", {})
      metrics["execution_time"][variant].append(
          value_or_zero(runtime.get("median_sec")))
      metrics["executed_instructions"][variant].append(
          value_or_zero(perf_stat.get("instructions")))
      metrics["executed_branches"][variant].append(
          value_or_zero(perf_stat.get("branches")))
      metrics["branch_misses"][variant].append(
          value_or_zero(perf_stat.get("branch-misses")))
      metrics["branch_miss_rate"][variant].append(miss_rate(perf_stat) * 100.0)

    for variant in MERGED_VARIANTS:
      metrics["execution_time_reduction"][variant].append(
          reduction_pct(metrics["execution_time"]["baseline"][-1],
                        metrics["execution_time"][variant][-1]))
      metrics["instruction_overhead"][variant].append(
          delta_pct(metrics["executed_instructions"]["baseline"][-1],
                    metrics["executed_instructions"][variant][-1]))
      metrics["executed_branch_reduction"][variant].append(
          reduction_pct(metrics["executed_branches"]["baseline"][-1],
                        metrics["executed_branches"][variant][-1]))
      metrics["branch_miss_reduction"][variant].append(
          reduction_pct(metrics["branch_misses"]["baseline"][-1],
                        metrics["branch_misses"][variant][-1]))
      metrics["branch_miss_rate_reduction"][variant].append(
          reduction_pct(metrics["branch_miss_rate"]["baseline"][-1],
                        metrics["branch_miss_rate"][variant][-1]))

    metrics["llm_merge_count"]["llm"].append(float(count_llm_merge_decisions(benchmark)))
    metrics["static_branch_sites"]["sites"].append(float(count_static_branch_sites(benchmark)))

  return metrics


def _format_value(value: float, *, percent: bool = False) -> str:
  if percent:
    return f"{value:.3f}%"
  if abs(value) >= 1_000_000_000:
    return f"{value / 1_000_000_000:.2f}B"
  if abs(value) >= 1_000_000:
    return f"{value / 1_000_000:.2f}M"
  if abs(value) >= 1_000:
    return f"{value / 1_000:.1f}K"
  if value == int(value):
    return f"{int(value)}"
  return f"{value:.3f}"


def annotate_bars(ax, bars, *, percent: bool = False) -> None:
  for bar in bars:
    height = bar.get_height()
    va = "bottom" if height >= 0 else "top"
    offset = 3 if height >= 0 else -3
    ax.annotate(
        _format_value(height, percent=percent),
        xy=(bar.get_x() + bar.get_width() / 2, height),
        xytext=(0, offset),
        textcoords="offset points",
        ha="center",
        va=va,
        fontsize=8,
    )


def plot_variant_metric(benchmarks: list[str], values: dict[str, list[float]], *,
                        title: str, ylabel: str, output: Path,
                        percent: bool = False) -> Path:
  x = list(range(len(benchmarks)))
  benchmark_labels = [BENCHMARK_LABELS.get(benchmark, benchmark)
                      for benchmark in benchmarks]
  width = 0.24
  offsets = {
      "baseline": -width,
      "llm_merged": 0.0,
      "naive_merged": width,
  }
  fig, ax = plt.subplots(figsize=(9.5, 5.2), constrained_layout=True)
  for variant, label in VARIANTS.items():
    xs = [i + offsets[variant] for i in x]
    bars = ax.bar(
        xs,
        values[variant],
        width=width,
        label=label,
        color=VARIANT_COLORS[variant],
    )
    annotate_bars(ax, bars, percent=percent)

  ax.set_title(title)
  ax.set_ylabel(ylabel)
  ax.set_xticks(x)
  ax.set_xticklabels(benchmark_labels)
  ax.grid(axis="y", linestyle="--", alpha=0.35)
  ax.legend(loc="best")
  output.parent.mkdir(parents=True, exist_ok=True)
  fig.savefig(output, dpi=200)
  plt.close(fig)
  return output


def plot_merged_variant_metric(benchmarks: list[str], values: dict[str, list[float]], *,
                               title: str, ylabel: str, output: Path,
                               percent: bool = False) -> Path:
  x = list(range(len(benchmarks)))
  benchmark_labels = [BENCHMARK_LABELS.get(benchmark, benchmark)
                      for benchmark in benchmarks]
  width = 0.32
  offsets = {
      "llm_merged": -width / 2,
      "naive_merged": width / 2,
  }
  fig, ax = plt.subplots(figsize=(9.5, 5.2), constrained_layout=True)
  for variant, label in MERGED_VARIANTS.items():
    xs = [i + offsets[variant] for i in x]
    bars = ax.bar(
        xs,
        values[variant],
        width=width,
        label=label,
        color=VARIANT_COLORS[variant],
    )
    annotate_bars(ax, bars, percent=percent)

  ax.axhline(0.0, color="black", linewidth=0.8)
  ax.set_title(title)
  ax.set_ylabel(ylabel)
  ax.set_xticks(x)
  ax.set_xticklabels(benchmark_labels)
  ax.grid(axis="y", linestyle="--", alpha=0.35)
  ax.legend(loc="best")
  output.parent.mkdir(parents=True, exist_ok=True)
  fig.savefig(output, dpi=200)
  plt.close(fig)
  return output


def plot_single_metric(benchmarks: list[str], values: list[float], *,
                       title: str, ylabel: str, output: Path) -> Path:
  x = list(range(len(benchmarks)))
  benchmark_labels = [BENCHMARK_LABELS.get(benchmark, benchmark)
                      for benchmark in benchmarks]
  fig, ax = plt.subplots(figsize=(8, 5), constrained_layout=True)
  bars = ax.bar(x, values, width=0.55, color="#8e6c8a")
  annotate_bars(ax, bars)
  ax.set_title(title)
  ax.set_ylabel(ylabel)
  ax.set_xticks(x)
  ax.set_xticklabels(benchmark_labels)
  ax.grid(axis="y", linestyle="--", alpha=0.35)
  output.parent.mkdir(parents=True, exist_ok=True)
  fig.savefig(output, dpi=200)
  plt.close(fig)
  return output


def plot_branch_selection_counts(benchmarks: list[str], *,
                                 total_sites: list[float],
                                 llm_merges: list[float],
                                 output: Path) -> Path:
  x = list(range(len(benchmarks)))
  benchmark_labels = [BENCHMARK_LABELS.get(benchmark, benchmark)
                      for benchmark in benchmarks]
  width = 0.34
  fig, ax = plt.subplots(figsize=(8.8, 5), constrained_layout=True)
  total_bars = ax.bar(
      [i - width / 2 for i in x],
      total_sites,
      width=width,
      label="Total branch sites",
      color="#4c78a8",
  )
  llm_bars = ax.bar(
      [i + width / 2 for i in x],
      llm_merges,
      width=width,
      label="LLM selected merges",
      color="#59a14f",
  )
  annotate_bars(ax, total_bars)
  annotate_bars(ax, llm_bars)
  ax.set_title("LLM Merge Selection Within Total Branch Sites")
  ax.set_ylabel("Branch sites")
  ax.set_xticks(x)
  ax.set_xticklabels(benchmark_labels)
  ax.grid(axis="y", linestyle="--", alpha=0.35)
  ax.legend(loc="best")
  output.parent.mkdir(parents=True, exist_ok=True)
  fig.savefig(output, dpi=200)
  plt.close(fig)
  return output


def plot_benchmarks(benchmarks: list[str], output_dir: Path) -> list[Path]:
  benchmarks = filter_benchmarks_with_reports(benchmarks)
  metrics = collect_metrics(benchmarks)
  outputs = [
      plot_merged_variant_metric(
          benchmarks,
          metrics["execution_time_reduction"],
          title="Execution Time Improvement vs Original",
          ylabel="Median time reduction (%)",
          output=output_dir / "execution-time-improvement.png",
          percent=True,
      ),
      plot_merged_variant_metric(
          benchmarks,
          metrics["executed_branch_reduction"],
          title="Executed Branch Reduction vs Original",
          ylabel="Executed branch reduction (%)",
          output=output_dir / "executed-branch-reduction.png",
          percent=True,
      ),
      plot_merged_variant_metric(
          benchmarks,
          metrics["instruction_overhead"],
          title="Instruction Overhead vs Original",
          ylabel="Instruction change (%)",
          output=output_dir / "instruction-overhead.png",
          percent=True,
      ),
      plot_merged_variant_metric(
          benchmarks,
          metrics["branch_miss_reduction"],
          title="Branch Misprediction Reduction vs Original",
          ylabel="Branch miss reduction (%)",
          output=output_dir / "branch-miss-reduction.png",
          percent=True,
      ),
      plot_merged_variant_metric(
          benchmarks,
          metrics["branch_miss_rate_reduction"],
          title="Branch Misprediction Rate Reduction vs Original",
          ylabel="Miss-rate reduction (%)",
          output=output_dir / "branch-miss-rate-reduction.png",
          percent=True,
      ),
      plot_variant_metric(
          benchmarks,
          metrics["execution_time"],
          title="Median Execution Time",
          ylabel="Seconds",
          output=output_dir / "execution-time.png",
      ),
      plot_variant_metric(
          benchmarks,
          metrics["executed_instructions"],
          title="Total Executed Instructions",
          ylabel="Instructions",
          output=output_dir / "executed-instructions.png",
      ),
      plot_variant_metric(
          benchmarks,
          metrics["executed_branches"],
          title="Total Executed Branch Instructions",
          ylabel="Branches",
          output=output_dir / "executed-branches.png",
      ),
      plot_variant_metric(
          benchmarks,
          metrics["branch_misses"],
          title="Branch Mispredictions",
          ylabel="Branch misses",
          output=output_dir / "branch-misses.png",
      ),
      plot_variant_metric(
          benchmarks,
          metrics["branch_miss_rate"],
          title="Branch Misprediction Rate",
          ylabel="Branch misses / branches (%)",
          output=output_dir / "branch-miss-rate.png",
          percent=True,
      ),
      plot_branch_selection_counts(
          benchmarks,
          total_sites=metrics["static_branch_sites"]["sites"],
          llm_merges=metrics["llm_merge_count"]["llm"],
          output=output_dir / "branch-selection-counts.png",
      ),
  ]
  return outputs


def parse_args() -> argparse.Namespace:
  parser = argparse.ArgumentParser(description="Plot systems-proj benchmark metrics")
  parser.add_argument(
      "--benchmarks",
      nargs="+",
      default=["branch", "iris_tree", "lua", "tiny_regex_c", "packet_classifier"],
      help="Benchmark names to include",
  )
  parser.add_argument(
      "--output-dir",
      type=Path,
      default=DEFAULT_OUTPUT_DIR,
      help="Directory for output images",
  )
  return parser.parse_args()


def main() -> int:
  args = parse_args()
  outputs = plot_benchmarks(args.benchmarks, args.output_dir)
  for output in outputs:
    print(output)
  return 0


if __name__ == "__main__":
  raise SystemExit(main())
