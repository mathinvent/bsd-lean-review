# BSD research and Lean verification

Andrew S. Rice · Research record · F52

**Full BSD over the rationals remains unresolved by this work.** F52 derives exponential decay in F51 Step 10(I) from external rank, finiteness and zero-free results. Given (I), the second estimate is equivalent to rank equality and the predicted leading value. The new bounds compare two height sums with a common arithmetic interval. Eight new finite comparisons through 4643 have conditional arithmetic consequences. See [external scope](https://github.com/openai/math/blob/main/lean/docs/386.md) and the [independent verification record](https://math.mit.edu/~drew/openai-bsd/index.html).

## F52

* [Release and complete checkpoint](https://github.com/mathinvent/bsd-lean-review/releases/tag/F52)
* [Manuscript with F51 through F48 appendices](BSD-F52-Validation.pdf)
* [Claim status](F52-claims.tsv) and [remaining mathematical targets](F52-progress.md)
* [Verification archive](BSD-F52-Review.zip) and [Overleaf source](BSD-F52-Overleaf.zip)
* [Lean scope and reproduction](F52-formal.md), [combined axioms](F52-Combined.log), [separate type checks](F52-separate.jsonl), [checksums](F52-SHA256SUMS.txt)

Lean 4.37.1 on Sprites checked 31 selected statements. Fifteen concern real limits, growth implications and supporting algebra. Sixteen check the supplied arrays and congruences. The external results were not rebuilt here. The formal scope excludes the underlying height expansion, general arithmetic estimates, analytic product and local transfer.

Use the extracted archive for the original directory structure, imports and includes. The F52-prefixed files here are review copies. The checkpoint incorporates the previous archive. Earlier rounds remain available in the [release history](https://github.com/mathinvent/bsd-lean-review/releases), including [F51](https://github.com/mathinvent/bsd-lean-review/releases/tag/F51).
