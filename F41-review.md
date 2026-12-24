# F41 corrections, verification and limitations

## Corrections and refinements

* The first comparison in the general note keeps F40's older sufficient lower-limit threshold of 10⁻¹². Step 20 uses the sharper 4.8 × 10⁻¹⁴ after the 24 new rows. This does not lower the required **upper** limit to that level. Drift can still return to almost 0.295.
* The tame note begins at 1987, the old boundary for support. Its three-draw bound is valid but weaker than the bound in the units review and the extension. The current untested range begins at 2143. The elementary three-event expansion applies directly to four columns. The extension supplies the separate argument for arbitrary even dimension.
* In the local note, “integral values” on Farey edges refers to values of integrals. Integrality after centering follows from the separate cusp grid. “Products” in the ambiguity example means products over Galois-stable sets. Only specified signed data suffice for reconstruction.
* The rescaled recurrence in the general review must include the factor β to the power −k. Its cost analysis excludes the Selmer-order query. No running-time claim is made for computing the Selmer group.
* Trial Lean builds exposed a binder error in the reverse implication of gapTransfer, a context dependency in the induction in survival, an unavailable lemma name in shortProduct, and an unused tactic in largeEnvelope. The arithmetic floor theorem is named newFloor41 to avoid an earlier file-name collision. Only the corrected build and matching separate reports count as evidence.

## Internal review

1. The supplement has 30 numbered claims or tasks. The ledger names the selected declarations. A title, summary or open task does not add a formal theorem.
2. The reciprocal in the marked center is s/W. At s greater than one the score is (W/s) squared. At s equal to one the absolute value must remain. No sign of the tiny real error is assumed.
3. The prime average retains its original centering. Bounded variation gives the integral approximation for the bounded score. It does not by itself control an unbounded mean.
4. The declared dependency graph has 48 nodes, including 18 named external inputs. Injecting a reversed edge at each of its 72 arrows produced a cycle every time. The test also isolates the finite rows, order selection and absolute recovery from their target conclusions. Undeclared assumptions and the full contents of older papers are outside this graph.
5. A forward citation from Step 18 to Step 27 is acyclic. The order selector uses the Euler logarithm and continuation without J, rank equality or the marked ratio.
6. Unknown Selmer dimension remains a variable in the determinant proof. Starting from dimension four to infer support exclusion would be circular. The row multiplier and different comparison rely on the exact local hypotheses of the two proof notes.
7. Working first with split rational primes at a fixed set of coefficient primes is essential. Independence of a derivative from the point determinant is never used. The first successful auxiliary length is a minimum over all admissible lists. A finite search may miss it.
8. The arbitrary-dimension probability proof conditions on one invertible basis before using disjoint two-column tests. The finite check recomputes the two-, three- and four-block counts over the two-element field and inclusion-exclusion in six fields. Small fields are algebra controls only.
9. The point-only cutoff cannot be used to claim positive arithmetic success. All ratios are taken before any limit in Y. A single nonzero primary component destroys the entire simultaneous fraction.
10. The table uses the inherited F37 bridge. Quadratures, logarithms, weight intervals, point data, Gauss sums and modular identities are checked in separate layers. The formal moment types use fixed lists. They do not prove the construction of the lists from the curve.
11. The orbit computation uses a growing ring, a specified generator and exact sign conventions. The fourth derivative of the completed function agrees with that of the original L-function under the requisite lower vanishings. No ideal-only comparison is asserted.
12. Rank-zero, mismatched ranks and infinite group are allowed for the real recurrence. Its convergence to a ratio is distinct from evaluating that ratio. A fixed positive rank and eventual inclusion of a basis justify the uniform determinant threshold.
13. Lean checked the 988 inherited types and 99 new types in the combined run. All new ones also passed separate checks. There are 502 axiom-free reports, including the 48 new row checks. The other declarations use subsets of propext, Classical.choice and Quot.sound. No new axioms or proof placeholders were accepted. Source extraction of expected types cannot check semantic fidelity to a paper.
14. The six cumulative reviews and three cross-reviews concern this round and the specific inputs cited. The paper has no complete Lean verification. No exhaustive absence of circularity across all previously written material is claimed.

# F41 review through Step 5

Revision `93a32e0c664bf12c2e16eb9581b10a67e48960f04bf31916f8800abc2ea13a9e`. Internal cumulative review, with later corrections tracked separately.

- Step 1. The finite sum bound retains the unknown constant. The period is full and R uses the canonical abscissa height.
- Step 2. The jump threshold uses the larger root. The earlier jump lower bound and the transfer remain premises.
- Step 3. Stirling bounds apply in a compact interval, with a decreasing logarithmic derivative for the upper tail. The prime estimate is uniform by bounded variation.
- Step 4. The case of no infinite sequence of jumps is separate. The maximum is strictly below the target.
- Step 5. Both directions use the real window. This does not obtain the lower bound.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

# F41 review through Step 10

Revision `ff7a4ab60930f2b4400502123e129e92417dc743a2b1352cde5ba3c5b7f6d522`. Internal cumulative review, with later corrections tracked separately.

- Step 6. Pairs use full splitting at the first level and the specified exclusions.
- Step 7. Nonzero attainment is an input from F40, without a claim about a fixed value of d.
- Step 8. The determinant multiplier changes with coordinates. Its nonvanishing at the minimum does not give that minimum.
- Step 9. Powers are tested on units. The unramified extension multiplies the first coefficient by a geometric sum congruent to one.
- Step 10. The proof uses arbitrary Selmer classes only to establish the distribution and existence theorem. Computation of the local coordinate requires no given Selmer basis.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

# F41 review through Step 15

Revision `8a1d0aa2e85bf4b9750b7ecb0feeb5f29075d1a958414eaf6498e9d87f34e6de`. Internal cumulative review, with later corrections tracked separately.

- Step 11. Abelianness over K suffices. The degree of the full compositum need not be prime to p.
- Step 12. Only conditional independence of disjoint column blocks was used.
- Step 13. A returned value above four could reflect sampling failure. The exact success probability concerns the true minimum.
- Step 14. The bound holds after fixing the finite set. It gives no absolute cutoff on the sampled rational primes.
- Step 15. An all-deficient list is counted once. Multiplicity for a singleton plane is restored by adding p squared.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

# F41 review through Step 20

Revision `58c08ac3a33bbb5b8597422dd384d650f7abf00d3f60f855448e6e9b40ff8896`. Internal cumulative review, with later corrections tracked separately.

- Step 16. The cutoff is finite for each fixed Y, without a uniform Chebotarev rate.
- Step 17. A single obstructed prime forces zero on every triple. Independence from the obstruction was never assumed.
- Step 18. The analytic-index proof has no dependence on the marked prime estimates. The graph includes its forward dependency.
- Step 19. All 24 rows use regenerated numerical weights and two separate modular checks. Their arithmetic interpretation remains inherited.
- Step 20. The smaller threshold applies to the lower limit. The finite gap uses the prior interval and exclusions. An unbounded sequence with positive B_Y is still needed.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

# F41 review through Step 25

Revision `5be4a3193f57ea90a704f12dcc3286eb5f8cdec56db78e5643e0e1c9bfad70df`. Internal cumulative review, with later corrections tracked separately.

- Step 21. An element with a fixed root label is required. An ideal alone is insufficient.
- Step 22. The diagonal factor is six sevenths and the two rotations are separated using a positive norm.
- Step 23. The exponential remainder controls truncation only.
- Step 24. The sufficient size hypothesis does not follow from products. Integrality at seven alone is weaker than assumed.
- Step 25. The ambiguity concerns formal packets. Individual signs and the law at two need not survive.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

# F41 review through Step 30

Revision `3fd8c1c531aacc103887c845163a609d15eba53bb3e6faebd138eb57eca99fcf`. Internal cumulative review, with later corrections tracked separately.

- Step 26. The apparent logarithm at the center is avoided by continuing the product. The error multiplier is harmless only at the first nonzero Taylor coefficient.
- Step 27. No effective cutoff is obtained. The polynomial variant rescales the coefficient extraction.
- Step 28. The full abscissa convention and half-polarization give the regulator in the given normalization.
- Step 29. The sequence is allowed one Selmer-order query per index. Its value is not an implementation or bound on the cost of that query.
- Step 30. No positive lower bound, universal limit one, or absolute leading formula is asserted.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

