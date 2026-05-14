# systems-proj

Local tooling for collecting static and dynamic branch metadata from CFMSE-aware
benchmarks.

The static pipeline keeps benchmarks at `-O0`, runs `mem2reg` before `cfmse`,
and then profiles the resulting binary with perf LBR sampling.

For each benchmark, the static stage now keeps both LLVM bitcode and textual IR
snapshots in `artifacts/<benchmark>/static/`, including the linked pre-CFMSE IR
and the analyzed post-CFMSE IR.

## Layout

- `src/` contains the Python orchestration pipeline.
- `src/llm/` is reserved for later LLM-driven decision logic.
- `benchmarks/` contains manifest-driven local benchmark inputs.
- `artifacts/` is where static, perf, parsed LBR, and joined outputs are written.

## Prerequisites

- Linux
- `perf`
- LLVM tools from the safe-cfmse build

The runner resolves LLVM tools from `--toolchain-bin` or the
`SYSTEMS_PROJ_TOOLCHAIN_BIN` environment variable. If neither is set, it
defaults to:

`/home/hassan/Desktop/LLVM/safe-cfmse/build_cfmse/bin`

## Commands

Run the full pipeline for one benchmark:

```bash
python3 src/main.py collect --benchmark branch
```

Run only the static collection stage:

```bash
python3 src/main.py static --benchmark branch
```

Run only the dynamic profiling stage after static artifacts exist:

```bash
python3 src/main.py dynamic --benchmark branch
```

The dynamic stage uses `perf record -b` so each sample carries a Last Branch
Record stack. The join stage then uses `llvm-objdump` plus debug line info to
map those source and target addresses back to CFMSE branch `site_id`s.

Join existing static and dynamic artifacts into an enriched branch report:

```bash
python3 src/main.py join --benchmark branch
```

Run the pipeline for every local benchmark:

```bash
python3 src/main.py collect --all
```

Run the LLM decision stage after collecting static and dynamic data:

```bash
python3 src/main.py llm-decide --benchmark branch
```

The LLM report stores, for each branch, the chosen decision plus
`llm_reasoning` and `llm_confidence`.

Apply the LLM decisions back into CFMSE and build a merged binary:

```bash
python3 src/main.py apply-llm --benchmark branch
```

Compare the baseline and merged binaries for runtime and branch-miss changes:

```bash
python3 src/main.py compare --benchmark branch
```

Or run the whole flow in one command:

```bash
python3 src/main.py automerge --benchmark branch
```

The working outputs still live under `artifacts/<benchmark>/`, and the final
`compare` and `automerge` commands now also archive a timestamped snapshot of
the full run under `results/<benchmark>/<timestamp>/`.
