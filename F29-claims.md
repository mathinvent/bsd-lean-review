# F29 claim map

Manuscript SHA-256 00697d746bde04def4812b3afce5a7f4c1c35c2abf622ea2064e09543f8b3ab3

The combined audit covers 223 exact declaration types, 59 new. A theorem name refers only to the type in formal/expected. The prior checkpoint contains the mappings for 164 earlier declarations. Compiled runs check finite arithmetic and are distinct from kernel proofs.

|Step|Paper result and dependencies|Lean evidence and outstanding verification|
|---|---|---|
|1|Signed valuation gap, F28 Smith and Castella|signedValuation combines finite equalities. The signed theorem and zero-coordinate case remain paper inputs.|
|2|Frobenius via a de Rham transition|Factorial expressions are evaluated. The comparison, cocycle and eigenspaces remain on paper.|
|3|Bernardi and formal log residues|Heights.lean computes the pairs from the basis. The group law, sigma equation and series remain on paper.|
|4|Strict and signed directions|signedUpdate and determinant rows check arithmetic. Basis change and normalization remain on paper.|
|5|Equivalence on the unit locus|signedValuation applies in the finite case. F28 and Castella implications on paper.|
|6|First seventeen primes|17 determinant theorems and the compiled coordinate run. Uses separately inherited moments.|
|7|Specialized sequence|Conditional on F28 (13) and both units. Specialization on paper.|
|8|Graded pieces|towerNorm and towerCancellation check reductions. Weierstrass and quotient maps on paper.|
|9|Elementary divisors and unchanged points|towerFormula and secondLayer223. Group structure, Kummer and reduction are on paper.|
|10|Transition maps|Paper proof from the compatible projections and duality.|
|11|Upper Banach density dichotomy|Proved jointly with Steps 12–15. No lower bound for the actual samples.|
|12|Slope grid|markedDensityBounds checks bounds. Uniform equidistribution remains on paper.|
|13|Drift and small denominator|markedDriftBound and markedZeroShift check reductions. Arc counting on paper.|
|14|Rational exceptions|MarkedInverse has 16 lemmas including markedResultant, markedFixedAccuracy and markedSupportSpacing. Passage to frequency and Selmer support on paper.|
|15|Sharpness and transfer|markedSampleEquivalence covers the rational test. Analytic approximation and examples on paper.|
|16|Pointwise strict lower bound|signGrid covers odd-order counting. Angle, ties and density use earlier analytic arguments.|
|17|Growing-family bounds|averageBound and dilatedFamily combine constants. The limits rely on Steps 18–20 and external theorems.|
|18|Uniform height and Mellin estimates|Paper proof. Rank-zero full BSD on the stated subfamily is an explicit input.|
|19|Integrated positivity|Paper estimates with phase cancellation and integration by parts.|
|20|Resonances|Paper proof using the first correction. The general pointwise lower bound remains open.|
|21|First-layer test|F27–F28 arithmetic reduction on paper.|
|22|Error budget|Exact Python checks in verifyloc.py. The raw sum, analytic estimates and period normalization are outside Lean.|
|23|Exclusions and tower extensions|Eight moment and four determinant theorems plus Replay.lean and Heights.lean. The application uses inherited Selmer results.|
|24|Multiplier and finite intervals|cutoff311 verifies integer margins. No multiplier, infinite-scale bound or finiteness assumed as proved.|
|25|Equivariant presentation|noLocalGenerator checks the final unit deduction. Global reciprocity, localization and module splitting on paper.|
|26|Primitive component|secondIndex gives the polynomial identity. The compiled Primitive.lean handles residue arithmetic. The Fricke split is external.|
|27|Error of one difference|Primitive.lean checks constants and rotations. The raw lattice and analytic truncation estimates are external.|
|28|Nonvanishing at order 49729|Primitive.lean gives the same numerator and enclosure as cert.py. Rationality and irreducibility applied on paper.|
|29|Pointwise dichotomy|Paper proof by dilation, variation, monotone phase speed and bounded convergence. No pointwise gain proved.|
|30|Relative comparison|badGenerators checks 38 primes and 152 residues. relativeOrder removes the rank contribution from a sum. The signed ideal specialization, analytic factorization, norm, height and local arguments remain on paper.|

The first unformalized input already appears at Step 1. No new declaration proves the rank conjecture, finiteness of global Sha, full BSD or the entire relative identity. No external theorem has been added as a Lean axiom.
