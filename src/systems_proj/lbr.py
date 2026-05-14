"""Helpers for joining perf LBR branch edges back to static branch sites."""

from __future__ import annotations

import json
import re
from collections import defaultdict
from dataclasses import dataclass
from pathlib import Path

from .commands import run_command
from .errors import PipelineError


_FUNCTION_HEADER_RE = re.compile(r"^\s*([0-9a-fA-F]+)\s+<([^>]+)>:$")
_SOURCE_LINE_RE = re.compile(r"^;\s+(.+?):(\d+)(?::\d+)?\s*$")
_INSTRUCTION_RE = re.compile(r"^\s*([0-9a-fA-F]+):\s+(.*)$")
_TARGET_ADDRESS_RE = re.compile(r"0x([0-9a-fA-F]+)")
_MMAP_RE = re.compile(
    r"^PERF_RECORD_MMAP2 .* \[(0x[0-9a-fA-F]+)\((0x[0-9a-fA-F]+)\).*]: "
    r"([rwxps-]+) (.+)$")


@dataclass(frozen=True)
class StaticBranchSite:
  site_id: str
  function: str
  file: str | None
  line: int | None
  column: int | None


@dataclass(frozen=True)
class DisassembledBranch:
  function: str
  file: str | None
  line: int | None
  address: int
  mnemonic: str
  branch_target_address: int | None
  fallthrough_address: int | None


@dataclass(frozen=True)
class BranchAddressInfo:
  site_id: str
  function: str
  file: str | None
  line: int | None
  column: int | None
  source_address: int
  branch_target_address: int | None
  fallthrough_address: int | None


def _hex(value: int | None) -> str | None:
  if value is None:
    return None
  return hex(value)


def _normalize_path(path: str | None) -> tuple[str | None, str | None]:
  if not path:
    return None, None
  normalized = path.replace("\\", "/")
  return normalized, normalized.rsplit("/", 1)[-1]


def _paths_match(static_path: str | None, disassembly_path: str | None) -> bool:
  if not static_path or not disassembly_path:
    return False
  static_full, static_base = _normalize_path(static_path)
  disassembly_full, disassembly_base = _normalize_path(disassembly_path)
  return (static_full == disassembly_full or
          (static_base is not None and static_base == disassembly_base))


def _site_sort_key(site: StaticBranchSite) -> tuple[int, int, str]:
  return (
      site.line if site.line is not None else 1 << 30,
      site.column if site.column is not None else 1 << 30,
      site.site_id,
  )


def _is_conditional_branch_mnemonic(mnemonic: str) -> bool:
  lower = mnemonic.lower()
  return lower.startswith("j") and lower not in {"jmp", "jmpq"}


def collect_static_branch_sites(static_report: dict) -> list[StaticBranchSite]:
  sites: list[StaticBranchSite] = []
  for function_entry in static_report.get("functions", []):
    for branch in function_entry.get("branches", []):
      site_id = branch.get("site_id")
      function = branch.get("function")
      if not isinstance(site_id, str) or not isinstance(function, str):
        continue
      line = branch.get("line")
      column = branch.get("column")
      sites.append(
          StaticBranchSite(
              site_id=site_id,
              function=function,
              file=branch.get("file") if isinstance(branch.get("file"), str) else None,
              line=int(line) if isinstance(line, int) else None,
              column=int(column) if isinstance(column, int) else None,
          ))
  return sites


def parse_disassembled_conditional_branches(
    disassembly_text: str) -> list[DisassembledBranch]:
  current_function: str | None = None
  current_file: str | None = None
  current_line: int | None = None
  instructions: list[dict[str, object]] = []

  for raw_line in disassembly_text.splitlines():
    function_match = _FUNCTION_HEADER_RE.match(raw_line)
    if function_match:
      current_function = function_match.group(2)
      current_file = None
      current_line = None
      continue

    source_match = _SOURCE_LINE_RE.match(raw_line)
    if source_match:
      current_file = source_match.group(1)
      current_line = int(source_match.group(2))
      continue

    if current_function is None:
      continue

    instruction_match = _INSTRUCTION_RE.match(raw_line)
    if not instruction_match:
      continue

    tail = instruction_match.group(2).strip()
    if not tail:
      continue
    parts = tail.split(None, 1)
    mnemonic = parts[0]
    operands = parts[1] if len(parts) == 2 else ""
    instructions.append({
        "function": current_function,
        "file": current_file,
        "line": current_line,
        "address": int(instruction_match.group(1), 16),
        "mnemonic": mnemonic,
        "operands": operands,
    })

  branches: list[DisassembledBranch] = []
  for index, instruction in enumerate(instructions):
    mnemonic = str(instruction["mnemonic"])
    if not _is_conditional_branch_mnemonic(mnemonic):
      continue

    operands = str(instruction["operands"])
    target_match = _TARGET_ADDRESS_RE.search(operands)
    target_address = int(target_match.group(1), 16) if target_match else None
    next_address = None
    if index + 1 < len(instructions):
      next_instruction = instructions[index + 1]
      if next_instruction["function"] == instruction["function"]:
        next_address = int(next_instruction["address"])

    branches.append(
        DisassembledBranch(
            function=str(instruction["function"]),
            file=instruction["file"] if isinstance(instruction["file"], str) else None,
            line=int(instruction["line"])
            if isinstance(instruction["line"], int) else None,
            address=int(instruction["address"]),
            mnemonic=mnemonic,
            branch_target_address=target_address,
            fallthrough_address=next_address,
        ))

  return branches


def disassemble_conditional_branches(binary_path: Path,
                                     llvm_objdump: Path) -> list[DisassembledBranch]:
  result = run_command(
      [
          llvm_objdump,
          "--disassemble",
          "--line-numbers",
          "--source",
          "--no-show-raw-insn",
          binary_path,
      ])
  return parse_disassembled_conditional_branches(result.stdout or "")


def build_branch_address_map(static_report: dict,
                             disassembled_branches: list[DisassembledBranch]
                             ) -> dict[str, BranchAddressInfo]:
  static_sites = collect_static_branch_sites(static_report)
  branches_by_function: dict[str, list[DisassembledBranch]] = defaultdict(list)
  for branch in disassembled_branches:
    branches_by_function[branch.function].append(branch)

  address_map: dict[str, BranchAddressInfo] = {}

  for function_name, function_branches in branches_by_function.items():
    function_branches.sort(key=lambda branch: branch.address)

  for function_name in sorted({site.function for site in static_sites}):
    sites = sorted(
        [site for site in static_sites if site.function == function_name],
        key=_site_sort_key,
    )
    function_branches = branches_by_function.get(function_name, [])
    assigned_indices: set[int] = set()
    unresolved_sites: list[StaticBranchSite] = []

    for site in sites:
      matches = [
          index for index, branch in enumerate(function_branches)
          if index not in assigned_indices and branch.line == site.line and
          _paths_match(site.file, branch.file)
      ]
      if len(matches) == 1:
        branch = function_branches[matches[0]]
        assigned_indices.add(matches[0])
        address_map[site.site_id] = BranchAddressInfo(
            site_id=site.site_id,
            function=site.function,
            file=site.file,
            line=site.line,
            column=site.column,
            source_address=branch.address,
            branch_target_address=branch.branch_target_address,
            fallthrough_address=branch.fallthrough_address,
        )
      else:
        unresolved_sites.append(site)

    grouped_sites: dict[tuple[str | None, int | None], list[StaticBranchSite]] = defaultdict(list)
    for site in unresolved_sites:
      _, file_base = _normalize_path(site.file)
      grouped_sites[(file_base, site.line)].append(site)

    for (file_base, line), group_sites in grouped_sites.items():
      matches = [
          (index, branch) for index, branch in enumerate(function_branches)
          if index not in assigned_indices and branch.line == line and
          _normalize_path(branch.file)[1] == file_base
      ]
      if len(matches) != len(group_sites):
        continue
      sorted_sites = sorted(group_sites, key=_site_sort_key)
      sorted_matches = sorted(matches, key=lambda item: item[1].address)
      for site, (index, branch) in zip(sorted_sites, sorted_matches):
        assigned_indices.add(index)
        address_map[site.site_id] = BranchAddressInfo(
            site_id=site.site_id,
            function=site.function,
            file=site.file,
            line=site.line,
            column=site.column,
            source_address=branch.address,
            branch_target_address=branch.branch_target_address,
            fallthrough_address=branch.fallthrough_address,
        )

  return address_map


def write_branch_address_map(path: Path,
                             branch_address_map: dict[str, BranchAddressInfo]) -> None:
  path.parent.mkdir(parents=True, exist_ok=True)
  serialized = {
      "mapped_branch_count": len(branch_address_map),
      "branches": [
          {
              "site_id": branch.site_id,
              "function": branch.function,
              "file": branch.file,
              "line": branch.line,
              "column": branch.column,
              "source_address": _hex(branch.source_address),
              "branch_target_address": _hex(branch.branch_target_address),
              "fallthrough_address": _hex(branch.fallthrough_address),
          }
          for branch in sorted(branch_address_map.values(),
                               key=lambda branch: branch.site_id)
      ],
  }
  path.write_text(json.dumps(serialized, indent=2) + "\n", encoding="utf-8")


def _resolve_perf_binary_path(raw_path: str) -> Path | None:
  try:
    return Path(raw_path).resolve()
  except (OSError, RuntimeError):
    return None


def _parse_executable_mappings(script_text: str,
                               binary_path: Path) -> list[tuple[int, int]]:
  resolved_binary = binary_path.resolve()
  mappings: list[tuple[int, int]] = []

  for raw_line in script_text.splitlines():
    match = _MMAP_RE.match(raw_line)
    if not match:
      continue
    permissions = match.group(3)
    if "x" not in permissions:
      continue
    mapped_path = _resolve_perf_binary_path(match.group(4).strip())
    if mapped_path != resolved_binary:
      continue
    start = int(match.group(1), 16)
    size = int(match.group(2), 16)
    mappings.append((start, start + size))

  if not mappings:
    raise PipelineError(
        f"no executable mmap records found for profiled binary '{binary_path}'")
  return mappings


def _address_in_mappings(address: int, mappings: list[tuple[int, int]]) -> bool:
  return any(start <= address < end for start, end in mappings)


def parse_lbr_edge_counts(perf_script_path: Path,
                          *,
                          binary_path: Path,
                          require_mispredict: bool = False
                          ) -> dict[tuple[int, int], int]:
  if not perf_script_path.is_file():
    raise PipelineError(f"perf script output not found: {perf_script_path}")

  script_text = perf_script_path.read_text(encoding="utf-8")
  mappings = _parse_executable_mappings(script_text, binary_path)
  edge_counts: dict[tuple[int, int], int] = defaultdict(int)

  for raw_line in script_text.splitlines():
    if "/" not in raw_line:
      continue
    for token in raw_line.split():
      if not token.startswith("0x") or token.count("/") < 6:
        continue
      fields = token.split("/")
      if len(fields) < 7:
        continue
      branch_type = fields[6]
      if branch_type != "COND":
        continue
      state = fields[2]
      if require_mispredict and state != "M":
        continue
      try:
        source_address = int(fields[0], 16)
        target_address = int(fields[1], 16)
      except ValueError as exc:
        raise PipelineError(
            f"malformed LBR edge token '{token}' in {perf_script_path}") from exc
      if not _address_in_mappings(source_address, mappings):
        continue
      edge_counts[(source_address, target_address)] += 1

  return dict(edge_counts)


def write_edge_count_summary(path: Path,
                             edge_counts: dict[tuple[int, int], int]) -> None:
  path.parent.mkdir(parents=True, exist_ok=True)
  serialized = {
      "edge_count": len(edge_counts),
      "edges": [
          {
              "source_address": _hex(source_address),
              "target_address": _hex(target_address),
              "samples": samples,
          }
          for (source_address, target_address), samples in sorted(edge_counts.items())
      ],
  }
  path.write_text(json.dumps(serialized, indent=2) + "\n", encoding="utf-8")
