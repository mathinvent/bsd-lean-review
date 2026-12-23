# F32 · Review and corrections

These are six internal reviews of successive drafts, informed by specialist challenges. They do not constitute external peer review. The [released paper](BSD-F32-Validation.pdf) includes subsequent corrections. The SHA-256 values below identify draft stages in the checkpoint.

## Corrections and limits

The released main.tex controls over all working notes. records/release.diff records changes since the 30th cumulative draft.

1. In the early descent argument, finiteness of mod-p Selmer alone could not justify complex nonvanishing. The proof now establishes vanishing of rational Selmer via the auxiliary T-Selmer calculation before invoking the CM newform theorem. It does not run the CM value theorem backwards.
2. A moment of zero implies an obstruction only with the selected localization hypotheses. No such conclusion is claimed for an unscreened single prime. The term with exponent zero is zero in the centered X-polynomial, before changing variables to X−1.
3. Trace zero on the second layer loses an orientation. The signed first moment separates it. Projecting onto the conjugate average without a common scalar loses information as shown in Step 18. This does not overturn the F31 first-digit results.
4. At layer three discarding all multiples of p² would lose a repeated first-level contribution. Restoration occurs before rounding. The comparison using t is checked separately from the version using the signed adjugate contraction.
5. The period enclosure width and error in the stored period are different quantities. The release uses the larger allowance 10^−53 and a cutoff of 0.00018 in recover.py. Regeneration reproduced all coefficients. The strong jump estimate is invoked only after excluding a regular window from an infinite primary component.
6. Initial Lean work had an invalid subtraction lemma, parsing and coercion errors, and a real absolute-value simplification problem. These were corrected before acceptance. Auxiliary lists needed public exposure. A pre-existing declaration called towerNorm was preserved and the new statement named adjacentNorm. Competing build attempts were superseded by the successful serialized build. An early separate invocation passed a literal working-directory variable. The working invocation supplies the actual project. Only the successful runs are counted.
7. Expected types give an interface consistency check. A declaration can be true while omitting an essential mathematical hypothesis of its intended application. No count of declarations is evidence of a percentage of BSD proved. Claim coverage, missing implications and signed controls are recorded separately.


## Review after 5

Draft SHA-256 `97568f85aca7e7c09b99b8c8bee7de6b8667f3d47c114e850d38d99cc10f555f`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** F31 Step 15 to F32 Steps 1–5. Marked curve only.
2. **Logic** Quantify a before choosing primes. Every selected prime must ramify, even if the local subgroup has dimension zero.
3. **Conventions** Lie determinant p and kernel order p² serve different purposes. Component indices are unaffected away from m.
4. **Dependencies** DD gives parity of corank, not finiteness. The alternating finite quotient supplies the other even dimension.
5. **Derivation** Discriminant 64−68=−4 rules out a scalar Frobenius. Schur over Fp is justified by absolute irreducibility.
6. **Boundary** A repeated prime cannot realize two independent Frobenius prescriptions. Chebotarev allows avoidance.
7. **Limits** All choices have finite depth. No limiting extension follows.
8. **Reconstruction** A proper image would give a linear relation after restriction. Inflation–restriction injectivity rules it out.
9. **Consequences** The local intersection is zero, pending a global argument. No claim of global vanishing yet.
10. **Challenge** Review-descent checked equality of local sizes via the shared diagonal kernel.
11. **Computation** Direct reduction at 17 and the rank-four input agree with F27. F18 generation remains inherited.
12. **Formal scope** normIntersection checks the subtraction argument. Geometric realization remains on paper.
13. **Repair** Restricted the index p² to split primes. Use the dimension r_q elsewhere.
14. **Release** Two-page working prefix compiles. Clarify torsion and nonvanishing next.

Compiled snapshot text has 863 words by whitespace. Final visual review controls the rendered release.

## Review after 10

Draft SHA-256 `f66aa218c56e388f8f697f447fc8013b97aea6945e692da11a5dd65e75fd98e0`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** Steps 1–10 checked against F31 Steps 1–5 and 15 and the two descent reports.
2. **Logic** The full basis is used only for existence. Four known points alone give a kernel.
3. **Conventions** The primitive degree is phi(p^j). Trace determinant p is unrelated to this degree.
4. **Dependencies** BT 3.1 supplies nonvanishing before BF. BF Proposition 4.1 was not reversed.
5. **Derivation** Global reciprocity kills localization because one may prescribe a vector supported on any chosen coordinate.
6. **Boundary** If the norm vanishes the lower bound reads infinity. The valuation identity itself requires nonzero norm.
7. **Limits** Finite products and direct sums only. No limiting determinant invoked.
8. **Reconstruction** Selected r_m=s and rho=s force equality by the independent zero kernel.
9. **Consequences** No assertion that s=4. The equality includes the possibility s>4.
10. **Challenge** Second worker supplied BT for nebentypus twists. This removes the delicate determinant specialization.
11. **Computation** The discriminant ratio uses one m for each exact-order character. No extra factor of p^(j−1).
12. **Formal scope** transverse, strictQuotient and nilKernel verify abstract steps. The named CM results are outside Lean.
13. **Repair** The draft’s finite p-Selmer shorthand has been replaced by a statement on rational Bloch–Kato Selmer.
14. **Release** Three-page prefix compiles. Volume comparison remains dependent on F30.

Compiled snapshot text has 1611 words by whitespace. Final visual review controls the rendered release.

## Review after 15

Draft SHA-256 `70448dc25968bd2a34af650247669119afb9187c58a74885f37f87865fbf32b5`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** Read cumulative through Step 15. Trace kernels now have separate tame and cyclotomic notation.
2. **Logic** A zero fourth coefficient is decisive only on the specified pair. A success on any primitive tame conductor suffices.
3. **Conventions** The p in the adjacent norm is multiplication on the group. The different use in (5) is numerical.
4. **Dependencies** Milne and F30 for primary duality. The local recurrence uses Hecke alone, outside the two-prime argument.
5. **Derivation** The p-rank induction starts from d, fixes J by order and kills the binomial term by oddness.
6. **Boundary** At p=2 the binomial argument fails. At p≤5 the fourth power sum need not vanish. Neither range is included.
7. **Limits** Consecutive differences have orders k and k−1. The resulting tails have orders k+1 and k.
8. **Reconstruction** The cohomology calculation determines pX_j and the missing factors of length one by rank.
9. **Consequences** The new prime only improves a conditional lower bound.
10. **Challenge** Tower induction was independently checked using primary duality in review-descent.
11. **Computation** 1013 and 2027 are prime by trial division. Fourth residue 337, independently checked against the reduced list.
12. **Formal scope** at1013 and gap32 have explicit outputs. The analytic source of the coefficients remains outside Lean.
13. **Repair** The zero-norm branch is retained. The first skipped prime after 1013 is 1019.
14. **Release** Five-page working prefix compiled, with proof of coefficient recovery still required.

Compiled snapshot text has 2427 words by whitespace. Final visual review controls the rendered release.

## Review after 20

Draft SHA-256 `35708aee7d3b31cc3f5617ae2e53f4708a95c7dd272232317cb8a3204714c509`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** Steps 1–20. Comparison and review-third notes attached, including failures.
2. **Logic** Do not infer equality from the common order of vanishing. Require both root maps to match.
3. **Conventions** Half-polarization gives 16 in the denominator. Changing the generator to 1+p would change g.
4. **Dependencies** Verified BKS 2.2, 5.6 and 6.2(i). The comparison across height definitions is kept conditional.
5. **Derivation** Averaging the products after dividing by the Euler factors cancels the rank-one term. Taking a ratio of averages at the wrong stage would fail.
6. **Boundary** Test 1±p alpha. Agreement of weighted averages fails to imply agreement of individual quotients.
7. **Limits** The parity-tail valuations justify the projection before taking finite coefficient limits.
8. **Reconstruction** Taylor lifting and Lucas use three lower vanishings. Trace alone fails on an oriented two-cell vector.
9. **Consequences** Only a local comparison results. The conjugate is not an additional rational prime.
10. **Challenge** The third-layer reviewer removed an unnecessary first-digit hypothesis in (7).
11. **Computation** Replay the direct fourth moment versus compressed cubic weights and the opposite sign at every measured prime.
12. **Formal scope** traceElimination, rootRatio, signedDet and fiberQuartic check algebra. None asserts an elliptic height theorem.
13. **Repair** Use the measured t in the last test, separately checking the formula with beta B.
14. **Release** Seven-page prefix compiles. Keep the height identification explicit on release.

Compiled snapshot text has 3388 words by whitespace. Final visual review controls the rendered release.

## Review after 25

Draft SHA-256 `a2287fb36cbb2f6f7e5544bb245f2314bc50c3c4e46cd6d40fac136e39de118a`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** Steps 1–25, raw sums, integer recovery, determinant outputs, finite controls and conditional absolute argument.
2. **Logic** The polynomial condition is an additional input. The resulting implication is not a proof of integrality.
3. **Conventions** At level three -1/p multiplies the first-layer vector. Theta2 has zero projection and Theta3 has negative repeated projection.
4. **Dependencies** F31 Section VI supplies the Gaussian identity. F30 Step 29 supplies the window. No claimed proof of either by Lean.
5. **Derivation** For n=p²r the coefficient factor is −1/p. Pairing a and −a leaves p−1 members per cyclotomic class.
6. **Boundary** A nonzero mean at level three cannot be silently rounded away. The implementation restores before rounding. The first moments are exact multiples of the required powers.
7. **Limits** Interval recurrence verifies 2,312,416 weights. Keep margin 0.00018 including the larger period allowance.
8. **Reconstruction** The minimal polynomial argument uses v_p(p)=1, even at ramified places. Multiplicity is not doubled for a conjugate.
9. **Consequences** The 167-digit modulus applies only after comparing y. A rational window alone would not suffice.
10. **Challenge** The second review confirmed (7) and warned that collinearity is essential. Wolfram used shared inputs.
11. **Computation** All signs match the designated convention and fail its opposite. Third-layer row at 23 supplies both residues 35.
12. **Formal scope** Finite32 certifies supplied residues and compressed lists. The analytic tail and measurement remain outside the kernel.
13. **Repair** The M factor counts 103 once. Sizes of the possible nontrivial group are unbounded above by these inequalities.
14. **Release** Nine pages compile. The final review must distinguish local agreements from global conclusions.

Compiled snapshot text has 4287 words by whitespace. Final visual review controls the rendered release.

## Review after 30

Draft SHA-256 `bbf4adfa835ee0dc01e241eb88aaed0e574ff71eeb025beb1cb6daffa5fc254d`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** All 30 steps including the one-sequence statement. The auxiliary descent and scalar formulas carry over with the qualifications in R10 through R25.
2. **Logic** A characterization by nonnegative runs supplies no reason for those runs to occur. It is never used to prove its own arithmetic hypotheses.
3. **Conventions** Reset the phase at M each time, square the index before sampling, and take the forward difference after forming the sum.
4. **Dependencies** F28 (22) and the primary parity argument from F25 are needed. No external general rank or finiteness export enters the proof.
5. **Derivation** At an interior crossing the jump term is negative when J is even. After adding two adjacent sums the alternating O(1/J) correction cancels.
6. **Boundary** A rational limiting rotation of order two is excluded since the tangent is finite. At v=0 and x=1/2 the limiting zero is simple.
7. **Limits** The little-oh error after taking differences comes from the first jump and fixed exhausted primary factors, or the prior regular case. A uniform O error alone would not suffice.
8. **Reconstruction** The second review strengthened the earlier two-window version. Apply the alternating sign test to both adjacent second differences.
9. **Consequences** Any unbounded sequence of long runs implies the full statement, conditional on the sample estimate. Long runs may in principle be sparse.
10. **Challenge** An infinite primary part already forces a regular interval when d is positive and even. Separate that case before asserting the stronger jump estimate.
11. **Computation** Rechecked that the formula for Z has the stated sign and that the derivatives of the stationary ratio have opposite signs at a stationary point.
12. **Formal scope** The three Runs32 statements only cover the sign argument with supplied errors, one strict inequality, and a quantified logical implication.
13. **Repair** For the release clarify the large-primary exception, the orientation of the reverse implication in Step 11 and the conservative period allowance.
14. **Release** The 12-page mathematical draft compiles. The release needs explicit formal boundaries and source details. Full BSD stays open.

Compiled snapshot text has 5872 words by whitespace. Final visual review controls the rendered release.
