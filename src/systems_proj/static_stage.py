"""Static artifact collection driven by the CFMSE LLVM pass."""

from __future__ import annotations

from pathlib import Path

from .benchmarks import BenchmarkManifest
from .commands import run_command
from .paths import BenchmarkArtifacts
from .toolchain import Toolchain


CFMSE_OPT_PIPELINE = "function(mem2reg),cfmse"
DEFAULT_COMPILE_FLAGS = ("-O0", "-g", "-Xclang", "-disable-O0-optnone")
LLC_O0_FLAGS = ("-O0", "-filetype=obj")


def _strip_optimization_flags(flags: tuple[str, ...]) -> tuple[str, ...]:
  return tuple(flag for flag in flags if not flag.startswith("-O"))


def _compile_flags_at_o0(flags: tuple[str, ...]) -> tuple[str, ...]:
  return (*_strip_optimization_flags(flags), *DEFAULT_COMPILE_FLAGS)


def _source_bitcode_path(artifacts: BenchmarkArtifacts, source: Path) -> Path:
  return artifacts.static_dir / f"{source.stem}.bc"


def ensure_static_directories(artifacts: BenchmarkArtifacts) -> None:
  artifacts.static_dir.mkdir(parents=True, exist_ok=True)


def _emit_text_ir(toolchain: Toolchain, input_bc: Path, output_ll: Path,
                  manifest: BenchmarkManifest) -> None:
  run_command(
      [
          toolchain.opt,
          "-S",
          input_bc,
          "-o",
          output_ll,
      ],
      cwd=manifest.directory,
      env=manifest.env,
  )


def run_static_collection(manifest: BenchmarkManifest, toolchain: Toolchain,
                          artifacts: BenchmarkArtifacts) -> None:
  ensure_static_directories(artifacts)
  compile_flags = _compile_flags_at_o0(manifest.compile_flags)
  link_flags = _strip_optimization_flags(manifest.compile_flags)

  bitcode_files = []
  for source in manifest.sources:
    source_bc = _source_bitcode_path(artifacts, source)
    run_command(
        [
            toolchain.clang,
            *compile_flags,
            "-emit-llvm",
            "-c",
            source,
            "-o",
            source_bc,
        ],
        cwd=manifest.directory,
        env=manifest.env,
    )
    bitcode_files.append(source_bc)

  run_command(
      [toolchain.llvm_link, *bitcode_files, "-o", artifacts.linked_bc],
      cwd=manifest.directory,
      env=manifest.env,
  )
  _emit_text_ir(toolchain, artifacts.linked_bc, artifacts.linked_ll, manifest)

  run_command(
      [
          toolchain.opt,
          f"-passes={CFMSE_OPT_PIPELINE}",
          "-cfmse-analysis-only",
          "-force-cfmse",
          f"-cfmse-valid-branches-json={artifacts.static_manifest}",
          artifacts.linked_bc,
          "-o",
          artifacts.analyzed_bc,
      ],
      cwd=manifest.directory,
      env=manifest.env,
  )
  _emit_text_ir(toolchain, artifacts.analyzed_bc, artifacts.analyzed_ll, manifest)

  run_command(
      [
          toolchain.llc,
          *LLC_O0_FLAGS,
          artifacts.analyzed_bc,
          "-o",
          artifacts.object_file,
      ],
      cwd=manifest.directory,
      env=manifest.env,
  )

  run_command(
      [
          toolchain.clang,
          artifacts.object_file,
          *link_flags,
          "-g",
          "-o",
          artifacts.binary,
      ],
      cwd=manifest.directory,
      env=manifest.env,
  )
