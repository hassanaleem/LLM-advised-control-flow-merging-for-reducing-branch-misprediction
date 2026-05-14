"""LLVM and perf toolchain resolution."""

from __future__ import annotations

import os
import shutil
import subprocess
from dataclasses import dataclass
from pathlib import Path

from .errors import PrerequisiteError
from .paths import DEFAULT_TOOLCHAIN_BIN


TOOLCHAIN_ENV_VAR = "SYSTEMS_PROJ_TOOLCHAIN_BIN"


@dataclass(frozen=True)
class Toolchain:
  """Paths to required external tools."""

  bin_dir: Path
  clang: Path
  opt: Path
  llc: Path
  llvm_link: Path
  llvm_objdump: Path
  llvm_dis: Path | None = None
  perf: Path | None = None


def _require_executable(path: Path, label: str) -> Path:
  if not path.exists():
    raise PrerequisiteError(f"required tool '{label}' not found: {path}")
  if not os.access(path, os.X_OK):
    raise PrerequisiteError(f"required tool '{label}' is not executable: {path}")
  return path


def _check_command_usable(path: Path, args: list[str], label: str) -> None:
  result = subprocess.run(
      [str(path), *args],
      text=True,
      stdout=subprocess.PIPE,
      stderr=subprocess.PIPE,
      check=False,
  )
  if result.returncode != 0:
    details = (result.stderr or result.stdout or "").strip()
    raise PrerequisiteError(
        f"required tool '{label}' is not usable: {path}\n{details}")


def resolve_toolchain(toolchain_bin: Path | None = None,
                      *,
                      require_perf: bool = False,
                      perf_binary: Path | None = None) -> Toolchain:
  bin_dir = Path(
      toolchain_bin or os.environ.get(TOOLCHAIN_ENV_VAR, DEFAULT_TOOLCHAIN_BIN)
  ).resolve()

  clang = _require_executable(bin_dir / "clang", "clang")
  opt = _require_executable(bin_dir / "opt", "opt")
  llc = _require_executable(bin_dir / "llc", "llc")
  llvm_link = _require_executable(bin_dir / "llvm-link", "llvm-link")
  llvm_objdump = _require_executable(bin_dir / "llvm-objdump", "llvm-objdump")

  llvm_dis_path: Path | None = None
  _llvm_dis_candidate = bin_dir / "llvm-dis"
  if _llvm_dis_candidate.exists() and os.access(_llvm_dis_candidate, os.X_OK):
    llvm_dis_path = _llvm_dis_candidate

  perf_path: Path | None = None
  if require_perf:
    candidate = None
    if perf_binary is not None:
      candidate = Path(perf_binary).resolve()
    else:
      discovered = shutil.which("perf")
      if discovered:
        candidate = Path(discovered).resolve()
    if candidate is None:
      raise PrerequisiteError(
          "required tool 'perf' was not found in PATH; install perf or pass "
          "--perf-binary")
    perf_path = _require_executable(candidate, "perf")
    _check_command_usable(perf_path, ["--version"], "perf")

  return Toolchain(
      bin_dir=bin_dir,
      clang=clang,
      opt=opt,
      llc=llc,
      llvm_link=llvm_link,
      llvm_objdump=llvm_objdump,
      llvm_dis=llvm_dis_path,
      perf=perf_path,
  )
