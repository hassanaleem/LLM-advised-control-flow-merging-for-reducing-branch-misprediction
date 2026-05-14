"""Archive benchmark outputs into a separate timestamped results directory."""

from __future__ import annotations

import json
import shutil
from datetime import datetime
from pathlib import Path

from .benchmarks import BenchmarkManifest
from .errors import PipelineError
from .paths import BenchmarkArtifacts


def _make_run_name() -> str:
  return datetime.now().strftime("%Y%m%d-%H%M%S")


def _unique_results_dir(results_root: Path) -> Path:
  base_name = _make_run_name()
  candidate = results_root / base_name
  counter = 1
  while candidate.exists():
    candidate = results_root / f"{base_name}-{counter}"
    counter += 1
  return candidate


def create_results_snapshot(manifest: BenchmarkManifest,
                            artifacts: BenchmarkArtifacts) -> dict[str, object]:
  if not artifacts.root.exists():
    raise PipelineError(
        f"artifact root does not exist: {artifacts.root}\n"
        "Run the pipeline stages first.")

  artifacts.results_dir.mkdir(parents=True, exist_ok=True)
  run_dir = _unique_results_dir(artifacts.results_dir)
  run_dir.mkdir(parents=True, exist_ok=False)

  copied_files = []
  for source_path in sorted(artifacts.root.rglob("*")):
    if not source_path.is_file():
      continue
    relative_path = source_path.relative_to(artifacts.root)
    destination_path = run_dir / relative_path
    destination_path.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(source_path, destination_path)
    copied_files.append(str(relative_path))

  summary = {
      "benchmark": manifest.name,
      "created_at": datetime.now().astimezone().isoformat(),
      "source_artifacts_root": str(artifacts.root),
      "results_run_dir": str(run_dir),
      "copied_file_count": len(copied_files),
      "copied_files": copied_files,
  }
  (run_dir / "summary.json").write_text(
      json.dumps(summary, indent=2) + "\n",
      encoding="utf-8",
  )
  summary["copied_file_count"] += 1
  summary["copied_files"].append("summary.json")
  return summary
