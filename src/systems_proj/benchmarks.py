"""Benchmark manifest loading and discovery."""

from __future__ import annotations

import json
from dataclasses import dataclass
from pathlib import Path
from typing import Iterable

from .errors import ManifestError
from .paths import BENCHMARKS_DIR


REQUIRED_MANIFEST_FIELDS = ("name", "sources", "compile_flags", "run_args",
                            "env")


@dataclass(frozen=True)
class BenchmarkManifest:
  """Parsed benchmark manifest."""

  name: str
  directory: Path
  sources: tuple[Path, ...]
  compile_flags: tuple[str, ...]
  run_args: tuple[str, ...]
  env: dict[str, str]


def _require_string_list(data: object, field_name: str) -> list[str]:
  if not isinstance(data, list) or not all(isinstance(item, str) for item in data):
    raise ManifestError(f"manifest field '{field_name}' must be a list of strings")
  return list(data)


def _require_string_dict(data: object, field_name: str) -> dict[str, str]:
  if not isinstance(data, dict):
    raise ManifestError(f"manifest field '{field_name}' must be an object")
  result: dict[str, str] = {}
  for key, value in data.items():
    if not isinstance(key, str) or not isinstance(value, str):
      raise ManifestError(
          f"manifest field '{field_name}' must map strings to strings")
    result[key] = value
  return result


def load_manifest_file(manifest_path: Path) -> BenchmarkManifest:
  if not manifest_path.is_file():
    raise ManifestError(f"benchmark manifest not found: {manifest_path}")

  try:
    data = json.loads(manifest_path.read_text(encoding="utf-8"))
  except json.JSONDecodeError as exc:
    raise ManifestError(f"invalid JSON in manifest {manifest_path}: {exc}") from exc

  if not isinstance(data, dict):
    raise ManifestError(f"manifest root must be an object: {manifest_path}")

  missing = [field for field in REQUIRED_MANIFEST_FIELDS if field not in data]
  if missing:
    raise ManifestError(
        f"manifest {manifest_path} is missing required fields: {', '.join(missing)}")

  benchmark_dir = manifest_path.parent
  name = data["name"]
  if not isinstance(name, str) or not name:
    raise ManifestError(f"manifest field 'name' must be a non-empty string")
  if benchmark_dir.name != name:
    raise ManifestError(
        f"manifest name '{name}' must match directory name '{benchmark_dir.name}'")

  sources = _require_string_list(data["sources"], "sources")
  if not sources:
    raise ManifestError("manifest field 'sources' must not be empty")

  resolved_sources = []
  for source in sources:
    path = (benchmark_dir / source).resolve()
    if not path.is_file():
      raise ManifestError(f"source file does not exist: {path}")
    resolved_sources.append(path)

  compile_flags = tuple(_require_string_list(data["compile_flags"],
                                             "compile_flags"))
  run_args = tuple(_require_string_list(data["run_args"], "run_args"))
  env = _require_string_dict(data["env"], "env")

  return BenchmarkManifest(
      name=name,
      directory=benchmark_dir,
      sources=tuple(resolved_sources),
      compile_flags=compile_flags,
      run_args=run_args,
      env=env,
  )


def load_benchmark(name: str) -> BenchmarkManifest:
  return load_manifest_file(BENCHMARKS_DIR / name / "benchmark.json")


def discover_benchmarks() -> list[BenchmarkManifest]:
  manifests: list[BenchmarkManifest] = []
  if not BENCHMARKS_DIR.exists():
    return manifests
  for benchmark_dir in sorted(path for path in BENCHMARKS_DIR.iterdir()
                              if path.is_dir()):
    manifest_path = benchmark_dir / "benchmark.json"
    if manifest_path.is_file():
      manifests.append(load_manifest_file(manifest_path))
  return manifests


def benchmark_names(manifests: Iterable[BenchmarkManifest]) -> list[str]:
  return [manifest.name for manifest in manifests]

