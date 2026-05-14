"""Project-local paths and artifact layout."""

from dataclasses import dataclass
from pathlib import Path


PROJECT_ROOT = Path(__file__).resolve().parents[2]
BENCHMARKS_DIR = PROJECT_ROOT / "benchmarks"
ARTIFACTS_DIR = PROJECT_ROOT / "artifacts"
RESULTS_DIR = PROJECT_ROOT / "results"
DEFAULT_TOOLCHAIN_BIN = Path(
    "/home/hassan/Desktop/LLVM/safe-cfmse/build_cfmse/bin")


@dataclass(frozen=True)
class BenchmarkArtifacts:
  """All generated paths for a benchmark run."""

  benchmark_name: str
  root: Path
  static_dir: Path
  perf_dir: Path
  profiles_dir: Path
  joined_dir: Path
  llm_dir: Path
  merged_dir: Path
  naive_dir: Path
  eval_dir: Path
  results_dir: Path
  linked_bc: Path
  linked_ll: Path
  analyzed_bc: Path
  analyzed_ll: Path
  object_file: Path
  binary: Path
  static_manifest: Path
  perf_stat: Path
  execution_perf_data: Path
  execution_perf_script: Path
  branch_miss_perf_data: Path
  branch_miss_perf_script: Path
  branch_address_map: Path
  execution_edge_counts: Path
  branch_miss_edge_counts: Path
  joined_report: Path
  llm_report: Path
  cfmse_decisions: Path
  naive_cfmse_decisions: Path
  merged_bc: Path
  merged_ll: Path
  merged_object_file: Path
  merged_binary: Path
  naive_merged_bc: Path
  naive_merged_ll: Path
  naive_merged_object_file: Path
  naive_merged_binary: Path
  baseline_perf_stat: Path
  merged_perf_stat: Path
  naive_merged_perf_stat: Path
  evaluation_report: Path


def get_benchmark_artifacts(benchmark_name: str) -> BenchmarkArtifacts:
  root = ARTIFACTS_DIR / benchmark_name
  static_dir = root / "static"
  perf_dir = root / "perf"
  profiles_dir = root / "profiles"
  joined_dir = root / "joined"
  llm_dir = root / "llm"
  merged_dir = root / "merged"
  naive_dir = root / "naive"
  eval_dir = root / "eval"
  results_dir = RESULTS_DIR / benchmark_name
  return BenchmarkArtifacts(
      benchmark_name=benchmark_name,
      root=root,
      static_dir=static_dir,
      perf_dir=perf_dir,
      profiles_dir=profiles_dir,
      joined_dir=joined_dir,
      llm_dir=llm_dir,
      merged_dir=merged_dir,
      naive_dir=naive_dir,
      eval_dir=eval_dir,
      results_dir=results_dir,
      linked_bc=static_dir / f"{benchmark_name}.linked.bc",
      linked_ll=static_dir / f"{benchmark_name}.linked.ll",
      analyzed_bc=static_dir / f"{benchmark_name}.cfmse.bc",
      analyzed_ll=static_dir / f"{benchmark_name}.cfmse.ll",
      object_file=static_dir / f"{benchmark_name}.o",
      binary=static_dir / benchmark_name,
      static_manifest=static_dir / "branches.json",
      perf_stat=perf_dir / "perf-stat.csv",
      execution_perf_data=perf_dir / "execution.perf.data",
      execution_perf_script=perf_dir / "execution.perf.script",
      branch_miss_perf_data=perf_dir / "branch-miss.perf.data",
      branch_miss_perf_script=perf_dir / "branch-miss.perf.script",
      branch_address_map=profiles_dir / "branch-address-map.json",
      execution_edge_counts=profiles_dir / "execution.lbr.json",
      branch_miss_edge_counts=profiles_dir / "branch-miss.lbr.json",
      joined_report=joined_dir / "branches.enriched.json",
      llm_report=llm_dir / "branches.llm.json",
      cfmse_decisions=llm_dir / "branches.decisions.json",
      naive_cfmse_decisions=naive_dir / "branches.decisions.json",
      merged_bc=merged_dir / f"{benchmark_name}.merged.bc",
      merged_ll=merged_dir / f"{benchmark_name}.merged.ll",
      merged_object_file=merged_dir / f"{benchmark_name}.merged.o",
      merged_binary=merged_dir / f"{benchmark_name}.merged",
      naive_merged_bc=naive_dir / f"{benchmark_name}.naive-merged.bc",
      naive_merged_ll=naive_dir / f"{benchmark_name}.naive-merged.ll",
      naive_merged_object_file=naive_dir / f"{benchmark_name}.naive-merged.o",
      naive_merged_binary=naive_dir / f"{benchmark_name}.naive-merged",
      baseline_perf_stat=eval_dir / "baseline.perf-stat.csv",
      merged_perf_stat=eval_dir / "merged.perf-stat.csv",
      naive_merged_perf_stat=eval_dir / "naive-merged.perf-stat.csv",
      evaluation_report=eval_dir / "comparison.json",
  )
