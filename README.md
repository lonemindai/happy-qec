
---
# ARCHIVED — superseded by happy-qeclean

**This repository is archived and no longer maintained. The current, canonical release of this work is [lonemindai/happy-qeclean](https://github.com/lonemindai/happy-qeclean) — now at Version 1.2: exact Ryu–Takayanagi for HaPPY at every radius, machine-checked in Lean 4.**

What follows is the original README of this earlier publication (November 2026, "HaPPY on QECLean": the REPORT.md paper and its Lean sources), kept for provenance.

---

# happy-qec — HaPPY on QECLean

**HaPPY on QECLean: perfect tensor and exact RT, rebuilt on QECLean's definitions, gaps closed or ledgered.**

A Lean 4 formalization of the HaPPY holographic code (Pastawski, Yoshida, Harlow, Preskill, arXiv:1503.06237). It covers the [[5,1,3]] perfect tensor and the exact Ryu–Takayanagi formula on the 13-tile hexagon network. Every check is kernel-evaluated (`decide +kernel` / `decide`). The project builds on [QECLean](https://github.com/QECLean/QECLean) v0.2.0.

## What is here

| Path | What it is |
|---|---|
| [`REPORT.md`](REPORT.md) | **The paper**: results, the gap ledger, timings, and a plain-words statement beside each headline theorem |
| [`INDEX.md`](INDEX.md) | The paper's companion index: every other Lean declaration, in plain words |
| [`PRIOR-ART.md`](PRIOR-ART.md) | The paper's prior-art check |
| [`lean/`](lean/) | The Lean project `HappyQEC` (sources, lakefile, toolchain pin, timing files) |
| [`evidence/`](evidence/) | The build, axiom, timing and audit logs the paper cites |

## Build

```sh
cd lean
lake exe cache get   # mathlib cache, pinned through QECLean's manifest
lake build
lake env lean Axioms.lean   # prints the axioms of each headline theorem
```

Toolchain `leanprover/lean4:v4.36.0-rc2`. QECLean is pinned at commit `47876ae4e0e204e850ae30993d12a3c22c6e4511`.

The full build includes 42 RT row modules and is slow (on the order of an hour or more).

The helper `.sh` scripts in `lean/` are the ones used for the reported runs. They contain the original machine's absolute paths, so edit the `cd` line before using them.

## Notes

- `lean/HappyQEC/Data.lean` is the full generated data file (80 kB, sha256 `689f00d8…4dfd`). `Data.lean.extract.txt` is the size-capped extract that the paper's file list refers to. Every definition in it is verbatim, and the 42 certificate rows are replaced by stubs giving each row's length and sha256.
- The paper's `Source:` lines point into `lean/` and `evidence/`. A few of them point to working files that are not part of this repository: the uncompacted logs under `happy-qec/logs/`, the ticket text, and the pre-flight records.
