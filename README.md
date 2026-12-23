# Birch and Swinnerton-Dyer research · F32

Andrew S. Rice · 23 December 2026 · Independent review

**The Lean project checks 442 named statements. Full BSD remains open in this work.** The 14-page supplement contains mathematical arguments that go beyond these statements. In particular, the formalization does not establish the marked curve’s absolute leading coefficient or the general conjecture.

[Read the paper](BSD-F32-Validation.pdf) · [Review the 30 steps](F32-claims.md) · [Browse the proofs](F32/PaperAudit) · [Download F32](https://github.com/mathinvent/bsd-lean-review/releases/tag/F32)

## Run the Lean checks

Start from a clean checkout. Reviewers with repository access can use Git, [elan](https://github.com/leanprover/elan), Python 3.10 or later and a Linux or WSL shell. No Sprites account is required. The first build needs network access and disk space for Lean and Mathlib.

```sh
set -e
git clone --branch F32 --single-branch https://github.com/mathinvent/bsd-lean-review.git
cd bsd-lean-review/F32
lake exe cache get
lake build +PaperAudit
lake env lean -j2 -DwarningAsError=true Combined.lean > fresh.log 2>&1
python3 -B check-report.py fresh.log
```

If you already have the current main branch, start in its [F32 directory](F32) and run the last four commands with error checking enabled. Read `fresh.log` if Lean exits unsuccessfully. The comparison script checks that the local sources and the fresh report agree with the recorded names and axiom sets. A comparison of stored logs alone does not run Lean.

## What reviewers should check

| Question | Evidence |
| --- | --- |
| What was stated in Lean? | [442 type checks](F32/Combined.lean) and their [61 imported modules](F32/PaperAudit.lean) |
| Which foundations were used? | [Axiom report](F32/total.log). 174 statements report no axioms. The remaining 268 use only standard Lean foundations. |
| What changed since F31? | [42 separate checks](F32/separate.jsonl), [claim ledger](F32-claims.md) and [review findings](F32-review.md) |
| Which parts remain mathematical assumptions? | [F32 review guide](F32.md) and Section VI of the paper |
| How can the numbers be reproduced? | [Compact project with raw inputs](BSD-F32-Overleaf.zip) and [SHA-256 digests](F32-SHA256SUMS.txt) |

The source directory is the runnable project for the cumulative F23–F32 statements. The complete checkpoint contains the earlier research history. Historical records from before F23 are separate from the 442 declarations. The arithmetic meaning of the formal hypotheses requires independent mathematical review.

## Previous rounds

[F31](F31.md) · [F30](F30.md) · [F29](F29.md) · [F28](F28.md) · [F27](F27.md) · [F26](F26.md) · [F25](F25.md) · [F24](F24.md) · [Original F23 guide](https://github.com/mathinvent/bsd-lean-review/blob/F31/README.md) · [All releases](https://github.com/mathinvent/bsd-lean-review/releases)

The unversioned manuscript and individual Lean files at the repository root are historical F23 reading copies. The downloadable research archives preserve the original directory structures.
