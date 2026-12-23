# F26 claim and verification register

Final main.tex SHA-256 b0831ff797aac0b10a18ed9de2fd50f3eaf05f9bcccc890ccd42a487dfc2731e

Read each line with its premises. A Lean name means the precise proposition in formal/expected/ of that name, in namespace F26. It covers only the part described. The manuscript is a partial research result. No row establishes full BSD for the marked curve or universally.

|Step|Result and dependency|Evidence and gap|
|---|---|---|
|1|Single path formula from F24 and F25|Paper. Common input essential.|
|2|Failure gives finite variation on all three defect branches|Paper using (1), exhaustion and monotonicity.|
|3|Bounded sums for the starting and endpoint phases|Paper summation by parts.|
|4|Uniform interval cancellation on failure|triangleSum and intervalBound check reversal and estimate with column and endpoint bounds assumed. Complex specialization on paper.|
|5|Dyadic main term on success and sufficient growth criterion|Paper. Independent unbounded growth open.|
|6|Infinite-group case when d=0 has extreme limits ±1|Paper using jumps and four lengths.|
|7|Convergence of the unweighted series exactly for positive defect|Paper per branch. No sign of defect inferred.|
|8|Arbitrary finite block error budget on failure|errorStep and noisyBlock prove real algebra and sum inequality with transport hypotheses.|
|9|Lower order at the critical budget on success|criticalScale checks scale balance. Convexity, trigonometry and uniform error on paper.|
|10|Matching construction and larger budget obstruction|Paper. Errors may depend on block.|
|11|Two local necessary conditions in Gaussian descent|residueTests checks supplied residues. controls.py recomputes residues. Descent on paper.|
|12|Row kernel exhausted and primary consequences|rowCount checks the finite count. Rank, Kummer and sign splitting on paper. Group order assertion requires finiteness.|
|13|Point subgroup index 16|normIndex checks the numerical relation. Norm witnesses and group indices on paper.|
|14|Relative regulator and local comparison at two|Paper using Step 13. controls.py counts reductions at 3 and 7.|
|15|Normalized scalar after field change equals W squared|relativePeriod checks a scalar equality. Period lattice, Euler products and factorization on paper. No equality with the group order inferred.|
|16|Dyadic denominator plus support test suffices|dyadicBudgets and squareRound check margins and real rounding. External rank and finiteness assumed. Denominator and support tests open.|
|17|Two different localizations suffice|sixthSupport checks a positive integer identity implies g=W=1. Ring intersection on paper and both inputs open.|
|18|One exception and finite local success need not suffice|Paper scalar examples. No elliptic curve counterexample.|
|19|Bound on reductions of one algebraic scalar|Paper determinant argument, conditional on algebraicity.|
|20|An abundance of small orders would imply equality with one|Paper. Algebraicity, common reductions and support still missing.|
|21|Derivative formula and discretization error|Paper, conditional on inherited modular and contour data.|
|22|Coefficient truncation and fixed point exponential bounds|Paper with integer controls. No formal analytic error propagation.|
|23|Mesh evaluation|Compiled Lean program agrees with dense GMP calculation on both integers. CM formula and approximation analysis remain external or on paper.|
|24|Regulator independently from points|compare.py and paper. Requires F18 saturation and height identity.|
|25|Strict residual and normalized intervals|numericWindow checks integer comparisons with supplied mesh sums and truncated D4. phaseWindow checks the real implication. Margins.lean checks exponent 1393. Bounds on errors remain on paper.|
|26|Signed finite lower bound from 102 through 10^208|phaseCounts and phaseFloor check scalar estimates. Prime exclusions inherited. Pairing, distortion and stage cancellation on paper.|
|27|Two finite ranges, failure obstruction and countermodel|lateCrossing uses an eventual bound as a premise. Margins.lean checks endpoint products. F25 shift bound and geometric sum on paper. No arbitrarily late crossings proved.|
|28|Strict dyadic recovery and finite range through 693|tinyInt, initialPair, carryFree, lockPair, separateModes, boundedPowers and dyadicRecovery prove real and integer lemmas. phaseCounts handles 690. Margins.lean checks 693.|
|29|Joint approximation and prime divisibility criterion|supportExclusion and pairedCriterion prove the abstract statements for a predicate supported on odd primes. Curve interpretation uses F18 and F25. Neither infinite premise constructed.|
|30|Weak endpoint fails even with empty support|Margins.lean checks scale, controls.py checks examples, paper proves recurrence for all indices. Abstract scalars only.|

## What has been validated

The project contains 25 F23, 13 F24, 22 F25 and 26 F26 named theorem declarations. Its scope is the explicit type list. The new type files and source headers were prepared together. The type check guards reproducibility and the reviewers checked coverage separately. It cannot detect every mistranslation. The four additional closed arithmetic examples in checks/Margins.lean are outside that count. The compiled Mesh26.lean executable is a calculation. Its output comparison alone is insufficient to prove the analytic bounds. See README.md for independent replay.
