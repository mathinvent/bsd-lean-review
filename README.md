# BSD research and Lean verification

Andrew S. Rice · Research record · F50

**Full BSD remains open in this work.** The current manuscript develops a sharp comparison between adjacent Selmer levels, a complex sample combining height and central order, and a local test for the marked CM curve. The finite extension through 4441 is conditional on the stated identifications and arithmetic transfer.

## F50

* [Release and complete checkpoint](https://github.com/mathinvent/bsd-lean-review/releases/tag/F50)
* [Manuscript with F49 and F48 appendices](BSD-F50-Validation.pdf)
* [Claim status](F50-claims.tsv) and [remaining mathematical targets](F50-progress.md)
* [Verification archive](BSD-F50-Review.zip) and [Overleaf source](BSD-F50-Overleaf.zip)
* [Lean scope and reproduction](F50-formal.md), [combined axioms](F50-Combined.log), [separate type checks](F50-separate.jsonl), [checksums](F50-SHA256SUMS.txt)

The existing Sprite ran Lean 4.37.1. All 92 selected statements passed. Eighty establish finite binomial-moment and determinant statements on supplied inputs. Twelve concern algebra and numerical comparisons. The arguments about local fields, Selmer groups, zeros and the full leading coefficient have no complete Lean proof here.

Use the extracted archive for the original directory structure, imports and includes. The F50-prefixed files here are review copies. The checkpoint incorporates the previous archive. Earlier rounds remain available in the [release history](https://github.com/mathinvent/bsd-lean-review/releases), including [F49](https://github.com/mathinvent/bsd-lean-review/releases/tag/F49).
