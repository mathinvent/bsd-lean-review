# Corrections and review scope

The initial Step 17 table split the order 20068 in the row for 1237, printing 200 and 68 in the last two columns. The correct values are 759 and 1159. The raw arrays, Lean declarations, Wolfram results and determinant inputs already agreed. The table was regenerated in the active draft and all 60 entries checked by the release audit. Superseded drafts in editions/errata are retained only as evidence.

Step 10 explicitly says S greater than one in the equality example. The original wording “any support” could have been read to include empty support, where Q equals one at x = 1. The Abel calculation in general.md refers to s times the Laplace transform as explained in check-general.md. The numerical generator's prime interval was advanced for this round. During development the audit's grid-error parser incorrectly read a row field. It now reads the summary line. The separate exact test in finite.py checks each error against 1083/10⁹.

## Internal assessment

| Check | Evidence and decision |
|---|---|
| Inventory | 30 steps, six draft reviews and three proof notes with cross-reviews. The F35 source revision and checkpoint have recorded hashes. |
| Logic | The negation of success infinitely often is failure at every sufficiently large stage. Either persistent support or W unequal to one admits exponential decay. A lower bound is still needed. |
| Dimensions | The four-point block can be smaller than the Selmer space. The exponent 18 increases to 33 at two extra dimensions. Normalizations are in notation.md. |
| Dependencies | The declared graph has 46 vertices and 70 edges, including imported assumptions. Adding each individual reverse edge creates a detected cycle. No cycle appears in the declared graph. Implicit premises in earlier work remain subject to review. |
| Derivations | R05–R30 examine lifts, harmonics, the inverse estimate, table, field test and normalization. The vector identity and counting implications have Lean proofs. |
| Boundaries | At x = 1 and S = 1201 the first strict threshold cannot be made inclusive. The updated boundary uses S = 1291. The mass at an arc endpoint is zero. |
| Limits | The rate for a fixed real discrepancy depends on that discrepancy. Step 20 assumes the faster observation rate. Steps 28–29 use normalized dyadic mean square. |
| Reconstruction | Dividing d and a by their shared factor leaves K unchanged. The Möbius sum cancels for S greater than one. Using r = 1 without proof would insert the desired support conclusion. |
| Transfer | Arithmetic uses F31 and the earlier exclusions. Projected tensors require a further comparison. The identification of the actual minimum and its value four are separate questions. |
| Counterarguments | The three exchanged reviews test the two-dimensional extra block, finite rounding and rank term. They share project history and are internal. |
| Computation | Twelve supplied rows, exact modular moments and expanded determinants, a separate Wolfram determinant calculation, interval checks and finite diagnostics. Floating checks never supply a limiting bound. |
| Formal scope | Lean 4.37.1 on Sprites. Of 617 printed dependency reports, 254 have no axioms. The others use subsets of propext, Classical.choice and Quot.sound. The 55 separately checked types originate in the source. |
| Repairs | Table, endpoint language, grid parser and final page width corrected. The replay checks the manuscript against the arrays. |
| Publication | Release as partial research with explicit open premises. The clean project build and PDF comparison are logged in the full checkpoint. |

No exhaustive certification of every imported theorem, old draft, upstream formalization or informal implication is claimed. In particular the manuscript has no checked declaration asserting the required arithmetic lower bound, the absolute asymptotic, the uniform support exclusion or full BSD.


# F36 review through Step 5

Revision `5465a8b0914f3e2afc081b17ec4035fe0bf707b0b0da391d567f5d1c10e2c062`. Internal cumulative review, with later corrections tracked separately.

- Step 1. The full period, full height and 4 times 4 factorial agree with F35. Rank, numerical window and smaller exclusions enter only the curve application.
- Step 2. If the range has length S+1 the endpoints can collide. Length S and open upper endpoint are necessary for this argument.
- Step 3. Subtracting two labels cancels c. Empty blocks use nonnegativity. The normalization is by G and each label occurs once per block.
- Step 4. Exact rational maximization over every permitted S below 10000 gives 401/1201, attained at 1201. Dropping the exclusion of 1195 invalidates the stated maximization.
- Step 5. The product bound passes exact comparison. The zero drift case satisfies the conclusion directly when support is empty. Strict success must hold along unbounded scales and is never inferred from the finite prefix.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

Proofreading check. Rechecked notation and scope in this revision. The previous digest is retained under editions/preproofread.

Proofreading check. Rechecked notation and scope in this revision. The previous digest is retained under editions/proofread2.


# F36 review through Step 10

Revision `2962a0de9f4e1ef998f35429091d2bfe72c59357d8cfe11b1868090f6886127c`. Internal cumulative review, with later corrections tracked separately.

- Step 6. At t=1/2 the strict test excludes the point, which has zero weight. At t=-1 the other factor vanishes. Pointwise normalization checked.
- Step 7. With a single element the sum is two and the mass one. The lower bound on total mass uses harmonic three. An arbitrary distribution on differences would not give squares.
- Step 8. Support has maximum 10K(M-1). Independent copies are essential. The square has exponent 20K.
- Step 9. The sine lower bound uses distance to integers and odd M, including when r has a large representative. Two perturbations and the exact case were tested for six moduli.
- Step 10. At x=1 with obstruction the geometric sums vanish. Hence positivity alone cannot force the desired lower excess. The converse requires quantitative control of K times the error.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

Proofreading check. Rechecked notation and scope in this revision. The previous digest is retained under editions/preproofread.

Proofreading check. Rechecked notation and scope in this revision. The previous digest is retained under editions/proofread2.


# F36 review through Step 15

Revision `06f91f8ac86565d40a86e6f3589258b0a82202cc612707c9ca515c088bb39203`. Internal cumulative review, with later corrections tracked separately.

- Step 11. The bound 4(51/100)^20 is strictly below 0.334 minus one third. The scalar input is still not known for all primes.
- Step 12. The same K must be retained for every divisor. Counting d=0 with its full weight agrees with exact enumeration.
- Step 13. Forty binary assignments including singletons 1193 and 1201 verify that opposite biases disappear. A support prime of residue one modulo six makes the unweighted analogue false.
- Step 14. The reduced numerator is positive by the lower bound on x. The remainder term is q/N. The small-denominator contradiction needs the idempotent congruence.
- Step 15. The observation speed only enters when W is exactly one. A fixed numerical window is insufficient. No step consumes the desired positive excess.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

Proofreading check. Rechecked notation and scope in this revision. The previous digest is retained under editions/preproofread.

Proofreading check. Rechecked notation and scope in this revision. The previous digest is retained under editions/proofread2.


# F36 review through Step 20

Revision `6644528ebc8742482dfb4133ccc078374539e379337455fff7216348d00bf9fa`. Internal cumulative review, with later corrections tracked separately.

- Step 16. All twelve q are within the original size envelope of 40000. The old generator explicitly rejected the new p range, so the range guard was changed before computing. The analytic truncation and grid theorem remain inherited.
- Step 17. The table comparison caught 200 and 68 copied from the order column of the p=1237 draft. Replaced with 759 and 1159, checked all sixty entries. Lean sources, raw data and Wolfram were correct throughout. Superseded drafts are archived.
- Step 18. The perfect pairing is used only for the order bound. A finite number of tests cannot establish common scalar nonvanishing everywhere.
- Step 19. The first allowed residue-one value is 1291. The exact maximization and the strict drift inequality were rerun.
- Step 20. The worst residue-five case has 427 hits. A lower endpoint independent of the answer still leaves a genuine gap. No inference to a positive excess.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

Proofreading check. Rechecked notation and scope in this revision. The previous digest is retained under editions/preproofread.

Proofreading check. Rechecked notation and scope in this revision. The previous digest is retained under editions/proofread2.


# F36 review through Step 25

Revision `1c139d8aab1d4d1c086108f4c4b5d2e3933b7173189a5357ccd6228f72e0ff1c`. Internal cumulative review, with later corrections tracked separately.

- Step 21. The Kummer sequence uses zero rational p-torsion. The rank-four subspace never substitutes for the full Selmer space.
- Step 22. The relation involves a unit with constant term one after extracting the minus sign. Every retained monomial has positive total degree, excluding an unwarranted assertion about the filtration of a scalar.
- Step 23. The grid interpolation is of reduced functions. Omitting the spanning assumption invalidates the diagonal substitution. Repeated slots at p can vanish, which is why distinct slots matter.
- Step 24. Degree thresholds checked at dimensions 4, 5 and 6. The test of valuation four can be constantly false. The independent field review retains the F33 premises.
- Step 25. For d=2 the conditional singular proportion is 1/p. The maximum is eventually the minimum atom by the strict majority, without passing a limit through an infinite supremum. The uniform claim remains open.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

Proofreading check. Rechecked notation and scope in this revision. The previous digest is retained under editions/preproofread.

Proofreading check. Rechecked notation and scope in this revision. The previous digest is retained under editions/proofread2.


# F36 review through Step 30

Revision `bd3ce982ed5ccc9aff33e83c95c67e5003fe6dd18a7ba9a7b8dfa655b5311d4b`. Internal cumulative review, with later corrections tracked separately.

- Step 26. Odd primary splittings use invertibility of two. Keep the dyadic test separate and the cofinality hypotheses in the note. The twist inputs require independent arithmetic review.
- Step 27. The constant 2 times 144 squared is 41472, equal to 16 times 2592. The fourth power in the lattice ratio uses the two torsion translates.
- Step 28. The zero-line hypothesis enters the mean-square recovery. The Abel computation refers to s times the transform. The separate growth discussion in check-general is informal.
- Step 29. If the limiting constant is nonzero, choosing epsilon less than half its modulus bounds the proportion by four times the mean-square error divided by its square. A positive limiting proportion remains unproved.
- Step 30. Compared the headline and close with the six new Lean modules. Conditional comparisons and recovery arguments remain outside the Lean claim. Six pages, no overfull lines in the final compilation.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.
