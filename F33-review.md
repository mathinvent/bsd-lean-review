# F33 · Review and corrections

These are six internal reviews of successive drafts, informed by specialist challenges. They do not constitute external peer review. The [released paper](BSD-F33-Validation.pdf) includes subsequent corrections. The SHA-256 values below identify draft stages in the checkpoint.

## Corrections

1. The initial doubling calculation dropped the sign of the product of the denominators. Each factor 1 minus 4 to the j is negative. Step 19 and the underlying note now contain the sign to the Mth power. The integrality and valuation estimates are unchanged.
2. A first standalone check failed to resolve an unqualified filter namespace, despite passing when the namespace was opened globally. Fully qualified names now pass separately. During development a lift equivalence also needed parentheses. The published theorem types are the ones checked in the final run.
3. The inherited C++ input guard ended at 1013. It was raised to 1019 before recomputing. No failed run was counted.
4. The lower-order correction J cannot be discarded at fourth order without the lower vanishings. Steps 13–15 supply an independent route to every fixed derivative. The constant character h_1 is exempt from any sign-change assertion.
5. The height comparison is a proposed paper proof relative to the cited conventions. No measured congruence is used to infer equality of the local roots. A conjectural comparison with a real embedding is excluded.


## Review after 5

Draft SHA-256 `f11ac0d637b3a1031d22c3cb2286174bf092b0c8fe737814008e859cea270fe7`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** Separate the order, finiteness and leading term.
2. **Logic** Use Kummer and the 2-converse in the zero branch.
3. **Conventions** Full real cycles and full abscissa heights give 24 times 16 divided by 4.
4. **Dependencies** Rank zero is an external theorem for nonvanishing CM twists.
5. **Derivation** The finite truncation includes every primary exponent once the uniform bound holds.
6. **Boundary** The identity character at a ramified argument is not assigned split weight.
7. **Limits** The conductor estimate is uniform in the chosen class.
8. **Reconstruction** Support omits d equal to one.
9. **Consequences** General arithmetic substitution is conditional.
10. **Challenge** Positive divisible corank also trips the threshold.
11. **Computation** The twist products have not been enumerated.
12. **Formal scope** The threshold rule is formalized as a decision lemma.
13. **Repair** No approximation of an almost zero derivative enters.
14. **Release** All finite definitions are recorded before invoking the first moment.

Compiled snapshot text has 777 words by whitespace. Final visual review controls the rendered release.

## Review after 10

Draft SHA-256 `394f8bec648e74ded41cd503dcd1ddc3d21268481b8f7384c66312e6c91fad44`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** Use a signed first moment averaged over discriminants.
2. **Logic** The diagonal parity rule is derived before the new weights.
3. **Conventions** The normalized Hecke parameter is a_p divided by the square root of p.
4. **Dependencies** The source check in check-general.md covers the first moment and arithmetic inputs.
5. **Derivation** The x squared term cancels the symmetric-square contribution.
6. **Boundary** A ramified d contributes only through the constant term of h.
7. **Limits** Moving weights require a uniform estimate, supplied by uniform boundedness.
8. **Reconstruction** The bad factors include 2 even in the good case.
9. **Consequences** The residual product has value one after normalization.
10. **Challenge** A fixed shift to a full strip would require stronger zero information.
11. **Computation** The exponent 57 over 64 is the original exponent plus one over 64.
12. **Formal scope** Lean tests the local split and Euler identities.
13. **Repair** A shrinking contour replaces any assumed zero-free fixed strip.
14. **Release** No empirical series truncation is used.

Compiled snapshot text has 1666 words by whitespace. Final visual review controls the rendered release.

## Review after 15

Draft SHA-256 `f2812fac00fc2c872ea5c77295cdcd3453d77da443662af8f563290842ff23ac`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** The first route concerns the first nonzero derivative. The second works for every fixed order.
2. **Logic** A denominator bounded below survives the uniform relative error.
3. **Conventions** Four factorial and the Tamagawa to torsion ratio yield 96.
4. **Dependencies** Analytic continuation uses the stated Rankin–Selberg input.
5. **Derivation** The rounding exponent is minus seven plus three times seven quarters.
6. **Boundary** The prime two is among the supplied local factors.
7. **Limits** Mellin differentiation takes place on a smaller fixed disk.
8. **Reconstruction** The rational character ratio cancels the signed-family period.
9. **Consequences** Finite sample recovery preserves forward differences wherever all indices fit.
10. **Challenge** No bound for long positive runs follows solely from reconstruction.
11. **Computation** The floor for Z uses algebraic arithmetic.
12. **Formal scope** Formal coverage is limited to identities and abstract implications.
13. **Repair** Step 15 avoids confusing D fourth with L fourth when the second derivative survives.
14. **Release** The transform makes no general rank-zero assumption in the CM case.

Compiled snapshot text has 2523 words by whitespace. Final visual review controls the rendered release.

## Review after 20

Draft SHA-256 `72886ac0edf3d33341a700582a2c145c3c0bebed8c693bc0f3e3aafd32e3cac1`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** The common representative concerns the regulator.
2. **Logic** Neither logarithm uses the central derivative.
3. **Conventions** The factor 16 is required by the polarization convention.
4. **Dependencies** F18 proves numerator reduction. F29 supplies the coefficient bounds.
5. **Derivation** The remaining three determinant entries each contribute a p.
6. **Boundary** The primes divide p plus one into n and are good and inert.
7. **Limits** Integer evaluations of the filter prevent local losses even with denominators.
8. **Reconstruction** Each n uses the same set of points at all places.
9. **Consequences** The local and real estimates hold at once.
10. **Challenge** The auxiliary calculation omitted a minus sign for each denominator. Step 19 restores it.
11. **Computation** Four determinant values agree via integer arithmetic and Wolfram.
12. **Formal scope** The interval bounds use rational operations outside Lean.
13. **Repair** The common ambient space does not supply an equality of limits.
14. **Release** The unfiltered experiment and analytic acceleration are distinguished.

Compiled snapshot text has 3336 words by whitespace. Final visual review controls the rendered release.

## Review after 25

Draft SHA-256 `ffe6986d4cddecb01901299306cef67b53eaf1d4bcfcb7a05dd2af7d99c54488`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** The two local roots are handled conditionally on the comparison theorems and previous CM inputs.
2. **Logic** Primary finiteness is a case split.
3. **Conventions** Use T over delta in the augmentation quotient and both signs.
4. **Dependencies** The detailed specializations are listed in the local note.
5. **Derivation** Multiplying the two eigenline coordinates cancels the root choice in the ratio.
6. **Boundary** A zero pair prevents division.
7. **Limits** The convergence bound works in arbitrary fixed degree.
8. **Reconstruction** The main conjecture determines ideals.
9. **Consequences** No algebraic embedding of W is inferred from the ideal.
10. **Challenge** Infinite primary groups require both signed orders.
11. **Computation** The local residue experiment does not supply the source theorem.
12. **Formal scope** The adjugate identities and support implication were checked in Lean.
13. **Repair** The first assertion of Corollary 4.3 avoids a false ordinarity requirement.
14. **Release** The real comparison remains explicitly open.

Compiled snapshot text has 4185 words by whitespace. Final visual review controls the rendered release.

## Review after 30

Draft SHA-256 `694534c9624217276eb4e9619dcfd9d9a099b7078f4ceb59fe5a4ff49629a8fd`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** Steps 26 to 29 state a proposal with detailed proofs under the stated inputs.
2. **Logic** The full Selmer space enters the existence proof. The point matrix uses only four classes.
3. **Conventions** Both omission factors and the conductor p squared are recorded.
4. **Dependencies** F31 supplies the single-prime implication for 1019 independently of the new density result.
5. **Derivation** Finite prime lists allow simultaneous variation via coprime second derived groups.
6. **Boundary** The determinant comparison does not identify a global rational scalar.
7. **Limits** Taking a growing prime list inside fixed-field Chebotarev is prohibited.
8. **Reconstruction** The height and derivative constructions use separate arithmetic data.
9. **Consequences** The 1000 inequality is a target only.
10. **Challenge** The sequence of lambda values refutes an unsupported passage between places.
11. **Computation** The centered moments are checked independently of the statistical claim.
12. **Formal scope** Lean contains the abstract orthogonal adjustment and lift-kernel lemma. The duality application remains on paper.
13. **Repair** The extra sign in the Gaussian evaluation is included. Conditions on analytic order remain visible.
14. **Release** No independent community referee or end-to-end Lean proof is claimed.

Compiled snapshot text has 5818 words by whitespace. Final visual review controls the rendered release.
