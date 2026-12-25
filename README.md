# BSD research and Lean verification

Andrew S. Rice · Research record · F51

**Full BSD remains open in this work.** F51 gives a growth criterion using rational height counts, a stronger local divisibility test and a reciprocal Euler expansion for the marked curve. A finite comparison through 4567 has conditional arithmetic consequences. The exact central order, the leading coefficient and the universal growth estimate remain unresolved.

## F51

* [Release and complete checkpoint](https://github.com/mathinvent/bsd-lean-review/releases/tag/F51)
* [Manuscript with F50, F49 and F48 appendices](BSD-F51-Validation.pdf)
* [Claim status](F51-claims.tsv) and [remaining mathematical targets](F51-progress.md)
* [Verification archive](BSD-F51-Review.zip) and [Overleaf source](BSD-F51-Overleaf.zip)
* [Lean scope and reproduction](F51-formal.md), [combined axioms](F51-Combined.log), [separate type checks](F51-separate.jsonl), [checksums](F51-SHA256SUMS.txt)

The existing Sprite ran Lean 4.37.1. All 45 selected statements passed. Thirty-two establish finite binomial-moment and determinant statements on supplied inputs. Thirteen concern finite sums, real limits, divisibility, algebra and numerical comparisons. The arguments about local fields, Selmer groups, zeros and the full leading coefficient have no complete Lean proof here.

Use the extracted archive for the original directory structure, imports and includes. The F51-prefixed files here are review copies. The checkpoint incorporates the previous archive. Earlier rounds remain available in the [release history](https://github.com/mathinvent/bsd-lean-review/releases), including [F50](https://github.com/mathinvent/bsd-lean-review/releases/tag/F50).
