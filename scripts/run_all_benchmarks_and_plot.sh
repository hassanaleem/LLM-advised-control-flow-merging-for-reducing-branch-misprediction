#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT_DIR}"

BENCHMARKS=(${BENCHMARKS:-branch iris_tree lua tiny_regex_c packet_classifier})
RUNTIME_REPETITIONS="${RUNTIME_REPETITIONS:-5}"
WARMUP_RUNS="${WARMUP_RUNS:-1}"
OUTPUT_DIR="${OUTPUT_DIR:-artifacts/plots}"

if [[ -z "${LLM_API_KEY:-}" ]]; then
  echo "error: LLM_API_KEY is not set; automerge needs the LLM decision stage." >&2
  echo "Set LLM_API_KEY, or run the individual non-LLM stages manually." >&2
  exit 1
fi

echo "Running benchmarks: ${BENCHMARKS[*]}"
echo "Runtime repetitions: ${RUNTIME_REPETITIONS}; warmup runs: ${WARMUP_RUNS}"
echo

for benchmark in "${BENCHMARKS[@]}"; do
  echo "== ${benchmark}: automerge =="
  python3 src/main.py automerge \
    --benchmark "${benchmark}" \
    --runtime-repetitions "${RUNTIME_REPETITIONS}" \
    --warmup-runs "${WARMUP_RUNS}"
  echo
done

echo "== plotting =="
python3 src/plot_results.py \
  --benchmarks "${BENCHMARKS[@]}" \
  --output-dir "${OUTPUT_DIR}"

echo
echo "Plots written to ${OUTPUT_DIR}"
