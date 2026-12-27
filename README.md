# Birch and Swinnerton-Dyer research record

Andrew S. Rice · F58 · 26 December 2026

**Full BSD remains open in this work.** The new argument reduces the uniform leading-term problem to a strict positive bias for a bounded sequence on each elliptic curve over Q. Equations (7) and (10) are equivalent tests. Neither required arithmetic assertion is established here.

Read the [paper](BSD-F58-Validation.pdf), [results and open obligations](F58-progress.md), [claim ledger](F58-claims.tsv) and [formalization limits](F58-formal.md). The cumulative manuscript includes the previous text. The 40 Lean declarations cover auxiliary implications, inequalities and finite identities. A computational local generation test and a conditional global transfer have separate scopes.

## Reproduction

* [F58 release](https://github.com/mathinvent/bsd-lean-review/releases/tag/F58) includes the checkpoint with prior provenance. Compare the four asset digests with [F58-SHA256SUMS.txt](F58-SHA256SUMS.txt).
* Extract [BSD-F58-Review.zip](BSD-F58-Review.zip) for the complete Lean project, logs, signed vectors, independent reports and replay scripts. [BSD-F58-Overleaf.zip](BSD-F58-Overleaf.zip) also contains the exploratory panels. See [F58.md](F58.md).
* Standalone files prefixed F58 are inspection copies. Build inside the extracted project so imports and relative paths are preserved. The raw traces, isolation results and expanded determinant checks are included.
* Previous release [F57](https://github.com/mathinvent/bsd-lean-review/releases/tag/F57). Earlier tagged work remains available with its original assumptions.
