"""Legacy placeholder for the old sample-profile pipeline."""

from __future__ import annotations

from .errors import PipelineError


def parse_probe_profile_counts(*_args, **_kwargs) -> dict[str, int]:
  raise PipelineError(
      "the legacy sample-profile parser is no longer used; "
      "systems-proj now joins perf LBR edges directly")
