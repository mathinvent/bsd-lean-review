# F43. Corrections and scope of the review

- The earlier cyclic choice can lose all four shifts for inert p with the new inert auxiliary primes. A separate split ideal supplies the shift. Its extra constant is retained in the geometric derivation and removed only with the independent lattice identity. Steps 11–15 use the direct character sum instead.
- The two derivations both identify the shortest nonzero mixed length. The stronger valuation bound at shorter lengths here uses the trace kernel. Chebotarev supplies a list of size s, not necessarily four. A proof demanding a four-row basis of the entire Selmer group in advance would assume the result.
- The original twist argument uses 5/16. The improved 13/44 applies to reconstruction by rounding, with the clipping error separated. No such improvement is asserted for each intermediate estimate in the original derivation. The bin and interpolation positivity controls an analytic error. It does not supply the two arithmetic comparisons.
- The finite rows satisfy q congruent to 1 modulo p. They cannot be used as evaluations of the new inert lists. The special prime in the F42 formal order is relevant to the cyclic normalizer. The valuation proof in the CM review does not divide by this normalizer.
- The dependency audit tests the declared graph, the module imports and all selected reports. It checks the failure of each individual reversed edge added to the declared graph. No cycle was found in this scope. This cannot certify that every unstated dependency in the historical manuscript or in an external proof is free of circularity. The external rank input is isolated at Step 17. No result from Step 29 is used to prove its hypotheses.

# F43 revision 5

Cumulative source SHA-256 1a9620595a34b80015fcf7980f867aa8729bf129b3da8a03d7903acdab75381e

Grouped editorial scope review. The separate reviewer notes give the mathematical checks.

**1. One rational row per prime.** Uses the earlier rank and torsion data. Whole Selmer rank t can exceed point rank r.

**2. A family of products.** Class number one and unit invariance justify the character. Divide by a period in every factor.

**3. A formula only on nonvanishing.** The second equality is an independent check. Lean verifies its numerical consequences. Base finiteness is not assumed.

**4. Before imposing nonvanishing.** The intersection uses totally ramified reduction. The equality needs surjectivity. Neither uses P nonzero.

**5. The lower bound.** The inequality is conditional on the preceding arithmetic statements. There is no conclusion yet about sharpness.
# F43 revision 10

Cumulative source SHA-256 c0bf0c578627db4d1092689e35ccdf7355c6c445db5f684dd04b9fc263ec40c1

Grouped editorial scope review. The separate reviewer notes give the mathematical checks.

**6. Reaching the unknown dimension.** Existence uses the full CM image and does not bound the least prime. The construction may take more than four rows.

**7. Both minima.** The Lean minimum theorem includes the necessary existence and converse as hypotheses. The rank-zero converse concerns auxiliary forms.

**8. A common integral sum.** The analytic identity uses the known central zero. Cyclotomic conjugation here fixes the torsion values.

**9. The shortest mixed moment.** The bar on u is residue. The estimate works beyond length p. The second route concerns the shortest length only.

**10. A separate cyclic calculation.** The formal scalar cancellation assumes nonzero factors. This extra ideal is outside the derivative list.
# F43 revision 15

Cumulative source SHA-256 204d92e8ffee49039d71e471cf257eb25af65a3421d45dd2395be19e564fbfcc

Grouped editorial scope review. The separate reviewer notes give the mathematical checks.

**11. A fourth-order term at every short length.** Lean checks the fourth falling power and the error collection. Ramification and the order bound are paper inputs.

**12. One and two primes.** The one-prime moment is for an inert auxiliary with p dividing its successor. It differs from the earlier rational tests.

**13. Descent to the prime field.** The formal statement proves invariance under a supplied affine permutation. The geometric identification is in the extension note.

**14. Three evaluations suffice.** The bound is for a fixed list and a nonzero polynomial. The three-variable subtraction is a paper step. Synthetic controls exhibit two cancellations.

**15. What success proves.** The two-prime implication is formalized. The general case uses the auxiliary kernel dimension. Uniform success remains open.
# F43 revision 20

Cumulative source SHA-256 ee5e7a629105e99e827eb05ef897ecf8e37c4946a5d42b7ec6f12454ac0ac192

Grouped editorial scope review. The separate reviewer notes give the mathematical checks.

**16. The alternatives at four.** Parity is an additional input. The basic lower bound does not require it.

**17. A conditional analytic shortcut.** The checked implication is numerical. It does not certify the external rank manuscript or an absolute leading formula.

**18. Two distinct families.** The table supplies no sample for the shorter character tests.

**19. New finite exclusions.** The 48 formal checks cover the rows and ratios. The Selmer interpretation depends on the prior comparison. These are not the inert lists of Step 1.

**20. New threshold.** Square divisibility and the earlier limit theorem are required. This tightens a sufficient threshold without proving it.
# F43 revision 25

Cumulative source SHA-256 c75430e7e764075655de8f37707512c89cb1149c06fbac1d90ee0813ea0ae536

Grouped editorial scope review. The separate reviewer notes give the mathematical checks.

**21. Finite arithmetic weights.** This is a bound on individual prime powers, not on M. The clipping argument uses the twist note and its independent review.

**22. A ratio recovers the trace.** The ratio algebra and CM trace polynomial are checked separately. The asymptotic is a paper input.

**23. A shorter cutoff.** The improved exponent applies to rounding. No effective starting threshold or feasible running time follows.

**24. Absolute derivatives.** The gamma normalization and factorial are retained. This is a reconstruction theorem, with no equality to a regulator yet.

**25. The remaining comparison.** The target is recorded as an obligation. The auxiliary order formula is used only on different curves.
# F43 revision 30

Cumulative source SHA-256 91812a02b4b153522e09019d8e37fca8b51338ee32d3848011c55ba19a1a73d9

Grouped editorial scope review. The separate reviewer notes give the mathematical checks.

**26. A positive integrated kernel.** The kernel is integrated twice in the displayed weight. Signs of the underlying primitive need not all be positive.

**27. Interpolation away from the center.** See the general note for the interpolation remainder. Lean checks numerical budgets only. No 600-sample evaluation is claimed.

**28. Preserving both signs.** The estimates are for the specified nodes. The signs relative to the analytic coefficients remain different from the unproved arithmetic signs.

**29. An arithmetic implication.** Lean proves the limiting implication with cofinal inequalities supplied as hypotheses. Substituting one for the order without proof would be circular.

**30. General curves.** The extension needs curve-specific data. The marked minimum formula is not asserted for arbitrary curves.
