"""Subprocess helpers for the profiling pipeline."""

from __future__ import annotations

import os
import shlex
import subprocess
from pathlib import Path
from typing import Mapping, Sequence

from .errors import CommandError


def merged_environment(extra_env: Mapping[str, str] | None = None) -> dict[str, str]:
  env = os.environ.copy()
  if extra_env:
    env.update({key: str(value) for key, value in extra_env.items()})
  return env


def command_string(command: Sequence[str | Path]) -> str:
  return shlex.join(str(part) for part in command)


def run_command(command: Sequence[str | Path],
                *,
                cwd: Path | None = None,
                env: Mapping[str, str] | None = None,
                stdout_path: Path | None = None) -> subprocess.CompletedProcess[str]:
  normalized = [str(part) for part in command]
  print(f"$ {command_string(normalized)}")

  stdout_handle = None
  try:
    if stdout_path is not None:
      stdout_path.parent.mkdir(parents=True, exist_ok=True)
      stdout_handle = stdout_path.open("w", encoding="utf-8")

    result = subprocess.run(
        normalized,
        cwd=str(cwd) if cwd else None,
        env=merged_environment(env),
        text=True,
        stdout=stdout_handle if stdout_handle else subprocess.PIPE,
        stderr=subprocess.PIPE,
        check=False,
    )
  finally:
    if stdout_handle is not None:
      stdout_handle.close()

  if result.returncode != 0:
    raise CommandError(
        command=command_string(normalized),
        returncode=result.returncode,
        stderr=result.stderr,
        stdout="" if stdout_path is not None else (result.stdout or ""),
    )
  return result

