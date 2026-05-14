"""Runtime profiling with perf LBR sampling."""

from __future__ import annotations

from dataclasses import dataclass
from pathlib import Path

from .benchmarks import BenchmarkManifest
from .commands import run_command
from .errors import PipelineError, PrerequisiteError
from .paths import BenchmarkArtifacts
from .toolchain import Toolchain


PERF_STAT_EVENTS = ("cycles", "instructions", "branches", "branch-misses")


@dataclass(frozen=True)
class ProfileRunSpec:
  name: str
  event: str
  frequency: int
  perf_data_path: Path
  perf_script_path: Path


def _sample_run_specs(artifacts: BenchmarkArtifacts) -> tuple[ProfileRunSpec, ...]:
  return (
      ProfileRunSpec(
          name="execution",
          event="cycles:u",
          frequency=999,
          perf_data_path=artifacts.execution_perf_data,
          perf_script_path=artifacts.execution_perf_script,
      ),
      ProfileRunSpec(
          name="branch-miss",
          event="branch-misses:u",
          frequency=199,
          perf_data_path=artifacts.branch_miss_perf_data,
          perf_script_path=artifacts.branch_miss_perf_script,
      ),
  )


def _parse_perf_value(raw_value: str) -> int | None:
  stripped = raw_value.strip()
  if not stripped or "<not" in stripped:
    return None
  return int(stripped.replace(",", ""))


def _normalize_perf_event_name(event_name: str) -> str:
  normalized = event_name.strip()
  if ":" in normalized:
    normalized = normalized.split(":", 1)[0]
  if "/" in normalized:
    parts = [part for part in normalized.split("/") if part]
    if parts:
      normalized = parts[-1]
  return normalized


def parse_perf_stat_csv(path: Path) -> dict[str, int | None]:
  counters = {event: None for event in PERF_STAT_EVENTS}
  if not path.is_file():
    raise PipelineError(f"perf stat output not found: {path}")

  for raw_line in path.read_text(encoding="utf-8").splitlines():
    line = raw_line.strip()
    if not line or line.startswith("#"):
      continue
    parts = [part.strip() for part in raw_line.split(",")]
    if len(parts) < 3:
      continue
    event_name = _normalize_perf_event_name(parts[2])
    if event_name not in counters:
      continue
    value = _parse_perf_value(parts[0])
    if value is None:
      continue
    if counters[event_name] is None:
      counters[event_name] = value
    else:
      counters[event_name] += value
  return counters


def _ensure_dynamic_prerequisites(toolchain: Toolchain,
                                  artifacts: BenchmarkArtifacts) -> None:
  if toolchain.perf is None:
    raise PrerequisiteError("perf is required for dynamic collection")
  if not artifacts.binary.is_file():
    raise PipelineError(
        f"static binary missing for benchmark '{artifacts.benchmark_name}': "
        f"{artifacts.binary}\nRun the static stage first.")


def ensure_dynamic_directories(artifacts: BenchmarkArtifacts) -> None:
  artifacts.perf_dir.mkdir(parents=True, exist_ok=True)
  artifacts.profiles_dir.mkdir(parents=True, exist_ok=True)


def run_dynamic_collection(manifest: BenchmarkManifest, toolchain: Toolchain,
                           artifacts: BenchmarkArtifacts) -> dict[str, int | None]:
  _ensure_dynamic_prerequisites(toolchain, artifacts)
  ensure_dynamic_directories(artifacts)

  run_command(
      [
          toolchain.perf,
          "stat",
          "-x,",
          "-o",
          artifacts.perf_stat,
          "-e",
          ",".join(PERF_STAT_EVENTS),
          "--",
          artifacts.binary,
          *manifest.run_args,
      ],
      cwd=manifest.directory,
      env=manifest.env,
  )

  for spec in _sample_run_specs(artifacts):
    run_command(
        [
            toolchain.perf,
            "record",
            "-q",
            "-o",
            spec.perf_data_path,
            "-e",
            spec.event,
            "-F",
            str(spec.frequency),
            "-b",
            "--",
            artifacts.binary,
            *manifest.run_args,
        ],
        cwd=manifest.directory,
        env=manifest.env,
    )

    run_command(
        [
            toolchain.perf,
            "script",
            "--show-mmap-events",
            "-F",
            "ip,brstack",
            "-i",
            spec.perf_data_path,
        ],
        cwd=manifest.directory,
        env=manifest.env,
        stdout_path=spec.perf_script_path,
    )

  return parse_perf_stat_csv(artifacts.perf_stat)
