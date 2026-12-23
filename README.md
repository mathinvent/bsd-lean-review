# Birch and Swinnerton-Dyer research · F33

Andrew S. Rice · 23 December 2026

**Partial formalization. Full BSD remains unproved in this work.** The cumulative project checks 468 named statements, including 26 added in F33. The complete F33 paper is not a Lean theorem. The arithmetic interpretation of the data, the external theorems and the analytic estimates require independent review.

[Read the paper](BSD-F33-Validation.pdf) · [Inspect the 30 claims](F33-claims.md) · [Browse the Lean proofs](F33/PaperAudit) · [Download F33](https://github.com/mathinvent/bsd-lean-review/releases/tag/F33)

## Reproduce the Lean verification

Start from a clean checkout using Git, elan, Python 3.10 or later and a Linux or WSL shell. The first build downloads Lean and Mathlib. Repository access is required. No Sprites account is needed.

~~~sh
set -e
git clone --branch F33 --single-branch https://github.com/mathinvent/bsd-lean-review.git
cd bsd-lean-review/F33
lake exe cache get
lake build +PaperAudit
lake env lean -j2 -DwarningAsError=true Combined.lean > fresh.log 2>&1
python3 -B check-report.py fresh.log
~~~

A successful Lean run is essential. The comparison script checks source hashes, names and axiom sets. Comparing stored logs alone does not check proofs. Of the 468 reports, 181 use no axioms. The others report only standard Lean foundations. The expected types were extracted from the statements. Verify independently whether each type captures the mathematics claimed.

## Review the argument

| Topic | Derivation | Independent internal check |
| --- | --- | --- |
| Leading derivative from quadratic twists | [Twist calculation](F33-general.md) | [Normalization and asymptotics](F33-check-general.md) |
| Heights and the inert scalar | [Root comparison](F33-local.md) | [Height tensor and doubling correction](F33-check-local.md) |
| One auxiliary prime and the support question | [Obstruction matrix](F33-tame.md) | [Local and global arguments](F33-check-tame.md) |

Read the [correction record](F33-review.md), [formal scope](F33.md), [26 separate checks](F33/separate.jsonl) and [cumulative log](F33/total.log). The [Overleaf archive](BSD-F33-Overleaf.zip) includes scripts, raw numerical inputs, the expected Lean types and the proof notes. The release adds the checkpoint and [checksums](F33-SHA256SUMS.txt).

The unresolved comparison is the identity between the recovered real coefficient and the arithmetic invariants of the base curve. A proposed lower bound appears in Step 30. Neither reproducing a finite sample nor compiling the recorded Lean checks proves that bound.

## Earlier work

[F32](F32.md) · [F31](F31.md) · [F30](F30.md) · [F29](F29.md) · [F28](F28.md) · [F27](F27.md) · [F26](F26.md) · [F25](F25.md) · [F24](F24.md) · [Original F23 guide](https://github.com/mathinvent/bsd-lean-review/blob/F31/README.md) · [All releases](https://github.com/mathinvent/bsd-lean-review/releases)

The versioned F33 project contains the F23–F33 checks. The older unversioned root files are historical copies. Earlier research records are separate from the 468 declarations.
