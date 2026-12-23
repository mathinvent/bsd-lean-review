## Corrections and review limits

* A preliminary calculation retained the previous prime-range guard. It was updated before the final numerical replay. A draft square in the support bound also used a stale expression. The required square is 1601² = 2,563,201. The prior lower bound 1439² = 2,070,721 still applies to the older range. The corrected new bound is checked by F38.newFloor.
* The true analytic cutoff after rounding is bounded below by 2999. The numerical code chooses 3000 divided by a grid value. Use the weaker true cutoff in the inner tail proof. Floating-point selection of a positive block size affects the partition only. The summation itself uses integer fixed-point arithmetic.
* The precision review gives hardening recommendations on the initial scripts. The outer replay now enforces the header, row count, derivative labels, exact integer residual threshold and regeneration in full mode. The residual signs depend on rounding. Neither nonvanishing nor exact equality can be inferred from them.
* In the field note, dividing by a residue logarithm requires its nonvanishing. Both field examples use primary triviality at 109 already obtained in F29. These examples are not evidence that all missing primary groups vanish.
* Numerical replay, analytic estimates and Lean declarations have different scopes. The auxiliary proof notes were written before final Lean checks and disclaim formal verification of their full arguments. The ledger records the exact subclaims checked subsequently. The expected Lean types were extracted from the formalization. A separate Lean invocation tests those types, leaving the correspondence with prose to mathematical review.
* The 30-step dependency graph has 16 named external nodes. These are coarse inputs, not a full dependency graph of all antecedent papers. All 67 edge reversals added individually as negative controls cause a cycle. The scope check bars the zero-line, external rank and F30 from the ancestry of Steps 1–14 and 16–29 in this graph. F30 enters Step 15 after rank four. Step 20 uses a stated floor as a premise. Step 22 supplies the floor independently of Step 20 on F31 and the inherited inputs. The use of BSD in the converse tests only the reverse implication. There is no cycle found in these checks. An exhaustive guarantee about the entire earlier manuscript or hidden informal assumptions is unavailable.

# F38 review through Step 5

Revision `3c980a7caa41689961bd3dc82333477af623847d4e02eedb11f83f575d1f0b33`. Internal cumulative review, with later corrections tracked separately.

- Step 1. Only the arithmetic rank is fixed. The target equivalence is used to identify the question.
- Step 2. The square-root cap is above the baseline eventually. It is essential to keep the base factor.
- Step 3. The prime-square correction cancels the log two. Contributions on a fixed initial interval escape.
- Step 4. The opposite sign of the negative portion requires the upper kernel bound. The endpoint on the imaginary axis is excluded.
- Step 5. The branch of the logarithm must be fixed before the first real zero. Its coefficients have positive leading sign.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

# F38 review through Step 10

Revision `5a414340807562e8f83cc1af16dc1f4c76f8338ccccb4ef4603931803bca6d29`. Internal cumulative review, with later corrections tracked separately.

- Step 6. The log jump uses the previous p-power, independent of any base finiteness claim. The band includes both endpoints.
- Step 7. The residue includes the factor q from the chain rule. The first two leading coefficients give variance of order at most j.
- Step 8. Apply the bound to the tilted integrand. A cell intersecting the edge may be put in the complement at negligible cost.
- Step 9. Indices in a band are comparable with log Y, so Chebyshev is uniform. The finite case needs the prime-count upper bound.
- Step 10. The band ratio is 11/7, strictly greater than 3/2. Disjoint selection only needs unbounded jump indices.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

# F38 review through Step 15

Revision `381732e45545f6087b78533eaf806682e145e3c29aa3adca0da5f429f6625886`. Internal cumulative review, with later corrections tracked separately.

- Step 11. Mass above the half mean tends to one. Earlier jumps persist by inclusion.
- Step 12. The entropy bound uses a closed interval bounded away from zero.
- Step 13. The omitted constant over the tail costs O(log k/k).
- Step 14. The ratio is used on the positive tail alone. Three bounds suffice.
- Step 15. Step 15 uses the earlier F30 window and an unproved recurrence of triples.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

# F38 review through Step 20

Revision `d45b61220f31bff709c766160a03ba16e20ff504ac574d9cb420a4a3721e992c`. Internal cumulative review, with later corrections tracked separately.

- Step 16. Height grid and period use both components and the F18 height convention.
- Step 17. The meshes agree within error. They share the same modular inputs.
- Step 18. Independent truncation and roundoff estimates carry the bound, not mesh agreement.
- Step 19. Conditional on order four when applied to W. The lift estimate is finite.
- Step 20. The support premise is explicit. Step 22 checks it without using Step 20.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

# F38 review through Step 25

Revision `5899f1ea19994b135802b24929d8861d8814944b2c97bc9e23427439494751a5`. Internal cumulative review, with later corrections tracked separately.

- Step 21. Use the full new row interval with signed traces. The independent modular check is finite.
- Step 22. Use the F31 implication as a separate input.
- Step 23. The first-line bound is a hypothesis. No tower is inferred merely from a short conductor.
- Step 24. Both examples import F29 at 109. They cannot prove that input.
- Step 25. The primitive forms and the new representatives have different roles. The latter alone cannot transfer equality.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

# F38 review through Step 30

Revision `21acbac62bc0811408132a2be07cb698aa572d23a1cd3940e55eda4da8c649af`. Internal cumulative review, with later corrections tracked separately.

- Step 26. Cofinality uses only fixed finite Selmer groups.
- Step 27. Point count normalization uses a full abscissa regulator.
- Step 28. The complex comparison is analytic. A small change of measure alone does not bound its effect on f.
- Step 29. The real part suffices because the leading term is real and nonzero. Lean starts after the asymptotic alternatives.
- Step 30. The original Step 28 and this supplement's Step 28 are different. No claim of full BSD is made.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

