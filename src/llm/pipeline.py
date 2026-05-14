"""LLM-driven branch merge decision stage."""

from __future__ import annotations

import copy
import json
import re
import subprocess
from pathlib import Path

from .client import chat_completion, LLM_MODEL
from .prompt import build_messages


def _read_ir(ll_path: Path, bc_path: Path, llvm_dis: Path | None) -> str:
    """Return LLVM text IR, preferring a precomputed .ll file over disassembly."""
    if ll_path.is_file():
        return ll_path.read_text(encoding="utf-8")
    if llvm_dis is None:
        raise FileNotFoundError(
            f"text IR not found at {ll_path} and llvm_dis is not available "
            "to disassemble the bitcode; run the static stage first."
        )
    result = subprocess.run(
        [str(llvm_dis), str(bc_path), "-o", "-"],
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
        check=True,
    )
    return result.stdout


def _parse_decisions(raw: str) -> list[dict]:
    """Extract the decisions list from the LLM response.

    Tolerates markdown code fences the model may add around the JSON.
    """
    cleaned = re.sub(r"```[a-z]*\n?", "", raw).strip()
    data = json.loads(cleaned)
    decisions = data["decisions"]
    if not isinstance(decisions, list):
        raise ValueError("LLM response 'decisions' field is not a list")
    for entry in decisions:
        if entry.get("decision") not in ("MERGE", "UNMERGE"):
            raise ValueError(
                f"unexpected decision value for site_id={entry.get('site_id')!r}: "
                f"{entry.get('decision')!r}"
            )
        reasoning = entry.get("reasoning")
        if not isinstance(reasoning, str) or not reasoning.strip():
            raise ValueError(
                f"missing or empty reasoning for site_id={entry.get('site_id')!r}"
            )
        confidence = entry.get("confidence")
        if not isinstance(confidence, (int, float)):
            raise ValueError(
                f"missing numeric confidence for site_id={entry.get('site_id')!r}"
            )
        confidence = float(confidence)
        if confidence < 0.0 or confidence > 1.0:
            raise ValueError(
                f"confidence out of range for site_id={entry.get('site_id')!r}: "
                f"{confidence!r}"
            )
        entry["reasoning"] = reasoning.strip()
        entry["confidence"] = confidence
    return decisions


def _annotate_report(report: dict, decisions: list[dict]) -> dict:
    """Return a deep copy of *report* with llm decision metadata on each branch."""
    decision_map = {d["site_id"]: d for d in decisions}
    report = copy.deepcopy(report)
    for fn in report.get("functions", []):
        for branch in fn.get("branches", []):
            site_id = branch.get("site_id")
            entry = decision_map.get(site_id)
            if entry is not None:
                branch["llm_decision"] = entry["decision"]
                branch["llm_reasoning"] = entry.get("reasoning", "")
                branch["llm_confidence"] = entry.get("confidence")
            else:
                branch["llm_decision"] = None
                branch["llm_reasoning"] = None
                branch["llm_confidence"] = None
    return report


def run_llm_stage(
    *,
    c_sources: list[Path],
    ll_path: Path,
    bc_path: Path,
    enriched_report_path: Path,
    output_path: Path,
    llvm_dis: Path | None = None,
) -> dict:
    """Run the LLM branch-merge decision stage.

    Reads the enriched JSON, the C sources, and the LLVM IR (from *ll_path* if
    it exists, otherwise disassembles *bc_path* with *llvm_dis*); queries the
    LLM; writes *output_path* (branches.llm.json) with ``llm_decision``,
    ``llm_reasoning``, and ``llm_confidence`` appended to every branch entry.

    Returns the annotated report dict.
    """
    enriched_report = json.loads(enriched_report_path.read_text(encoding="utf-8"))

    all_branches = [
        branch
        for fn in enriched_report.get("functions", [])
        for branch in fn.get("branches", [])
    ]

    output_path.parent.mkdir(parents=True, exist_ok=True)

    if not all_branches:
        result = copy.deepcopy(enriched_report)
        result["llm_stage"] = {"status": "skipped", "reason": "no branches found"}
        output_path.write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
        return result

    c_source = "\n\n// ---\n\n".join(
        p.read_text(encoding="utf-8") for p in c_sources
    )
    ir_text = _read_ir(ll_path, bc_path, llvm_dis)

    messages = build_messages(
        c_source=c_source,
        ir_text=ir_text,
        enriched_report=enriched_report,
    )

    raw_response = chat_completion(messages)
    decisions = _parse_decisions(raw_response)
    confidences = [d["confidence"] for d in decisions]
    merge_confidences = [d["confidence"] for d in decisions if d["decision"] == "MERGE"]
    unmerge_confidences = [
        d["confidence"] for d in decisions if d["decision"] == "UNMERGE"
    ]

    annotated = _annotate_report(enriched_report, decisions)
    annotated["llm_stage"] = {
        "status": "completed",
        "model": LLM_MODEL,
        "branch_count": len(all_branches),
        "merge_count": sum(1 for d in decisions if d["decision"] == "MERGE"),
        "unmerge_count": sum(1 for d in decisions if d["decision"] == "UNMERGE"),
        "mean_confidence": (
            sum(confidences) / len(confidences) if confidences else None),
        "merge_mean_confidence": (
            sum(merge_confidences) / len(merge_confidences)
            if merge_confidences else None),
        "unmerge_mean_confidence": (
            sum(unmerge_confidences) / len(unmerge_confidences)
            if unmerge_confidences else None),
    }

    output_path.write_text(json.dumps(annotated, indent=2) + "\n", encoding="utf-8")
    return annotated
