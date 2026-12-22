# Referee disposition

Research supplement for review, with partial formalization. The conjecture remains unsettled by this work. Six separate internal reviews inspected cumulative revisions 05, 10, 15, 20, 25 and 30. The reports identify the frozen hashes, checks performed, repairs, omitted work and disposition. The gate files give the resulting revision hashes. These reviews are independent passes within this project. There has been no external mathematical peer review.

## Findings by consequence

1. The estimates in (9), (19) and (26) do not force the desired branches. No independent lower bound in (27) or smallness estimate for the actual signed rank comparison is available. This prevents a solution claim. The new reduction also needs formal analytic and arithmetic inputs.
2. The marked prime inventory relies on the inherited rank and 2-primary computation, class field and Kummer identifications, CM reciprocity and the nonexceptional elliptic-unit Gras theorem on F/K. The argument at 5 changes the representation model but retains the original local Kummer problem. A reviewer should verify the orientation in (2) and the unit-group inclusion in (4) before accepting the computer-assisted implication. No theorem excluding p ≥ 101 has been obtained in this round.
3. The equality case in the determinant test needs denominator control. Rounding to a dyadic number and using odd primes rules out the spurious perpendicular equality. The inherited analytic enclosures are separately required. The power-saving trace argument uses t > 1/4, while the counting criterion can use every positive t up to 1/2.
4. The higher-precision claim for all machine intermediates was narrowed. The split branch uses intermediate values below 2^100, while the direct branch uses unsigned 128-bit multiplication for inputs below 2^64. This is an exposition correction. Arithmetic code was replayed. The independent orbit spot test initially used the same sign twice, then used the required negative sign.
5. The compiler initially rejected a multiline application in the standalone bad-prime checker and a simplification in the matrix proof. Corrected the application layout and made conjugation of the sum explicit. Removed unused tactics. These issues were proof engineering failures. The final aggregate and the standalone programs are separately recorded. A premature journal-success print in the preparation script was also moved inside its actual verification branch. The final replay checks all files.

## Review map

| Frozen revision | Main stress test | Result |
|---|---|---|
| 05 | Local index, character, unit norm and bad primes | Qualified acceptance of the paper implication |
| 10 | Even powers, sector bound, reciprocal sign | Analytic comparison conditional on imported theorem, no smallness |
| 15 | Lattice bound, endpoint and joint tests | Valid within the specified hypotheses |
| 20 | Uniform cancellation and neighboring successes | Reduction only |
| 25 | Prime coverage, width and missing normalization | Presentation corrected, no uniform prime result |
| 30 | Saturation, separation, average and quantifiers | Reduction only |

The coordinator reran products through independent implementations, checked the external statements referenced in records/sources.md, and built the Lean aggregate on Sprites. The separate reviewers report their own limited checks. Their conclusions do not extend to the full historical manuscript. Exploratory files under research are excluded from the release claims. Each final section is accounted for in records/claims.md.
