# F27 claim map

Final main.tex SHA-256 3e521132446239545a23601fff40fca178d41df039a8faa40c3c6dc9425310b9

A paper argument is an internal mathematical deduction on stated premises. A computer-assisted result also uses the specified generated inputs. An entry naming Lean theorems refers only to the propositions in formal/expected and their proofs in formal/PaperAudit. The direct test uses the abstract F26 pairedCriterion. Neither an equivalence nor a finite check proves the required uniform condition.

|Step|Result and status|Lean coverage and boundary|
|---|---|---|
|1|Product precision on F24 inputs|Paper. No proof of analytic expansion in Lean|
|2|Strict slope gap on failure|failureSlope after summation by parts and the limiting rotation calculation|
|3|Riemann sum for the deficit|Paper. Independent scalar integral in checks/constant-check.txt|
|4|Asymptotic sign on success|overlapSign checks the final identity given a logarithm bound. The overlap analysis is on paper|
|5|Universal equivalence to repeated strict crossings|twoLengths checks the logic given the success and failure estimates. Crossings remain open|
|6|Second-order reciprocal and finite failure behavior|Paper, with a scalar sharpness example|
|7|Two averages and sign ambiguity|Paper. The ambiguity is for abstract data|
|8|Marked threshold isolates rank four and trivial obstruction|markedSlope and markedOrder check scalar inequalities. Pairing and arithmetic inputs are external|
|9|Strict late rounding criterion|lateInteger proves recovery from index zero. Shift and converse are on paper|
|10|Two-base tests|Paper with the preceding rounding lemma. Uniform estimates are missing|
|11|Character classes and binomial moments|F27.sums is in the Moments module. The formulas for degrees zero through four are explicit. The character interpretation is on paper|
|12|Kim–Kurihara inclusion|External theorem with hypotheses matched on paper. Point count checked by controls.py|
|13|Fourth coefficient gives rational exclusion|orderFour checks the dimension inequality only. Kummer, restriction, module theory and containment are paper inputs|
|14|Full level conclusion at exact order four|Paper. The presentation argument uses invertible matrices without canceling T|
|15|Ordinary propagation|ordinaryPropagation checks prime nondivisibility. The Hecke and norm relations remain on paper|
|16|Rationality and regularized sum|Paper. Modular parametrization, lattice and CM formula required|
|17|Denominator grid|clearDenominator checks the factor identity. Zeta addition, valuations and integrality are on paper|
|18|Accelerated transform|Paper derivation. Replay.lean evaluates the finite integer implementation only|
|19|Uniform numerical budget for 21 primes|scaledPrecision and integralRecovery check scalar budget and unique integer. Code and independent interval calculations accompany the written error proof|
|20|21 exclusions from the arithmetic test|21 moment theorems use kernel evaluation on reduced lists. controls.py checks the connection to signed lists. Computing the lists, the application to X, and the inherited smaller-prime range require separate evidence|
|21|Conditional central normalization and inverse squares|Paper, explicitly assuming R and H|
|22|Logarithmic derivative on R and H|Paper using standard entire function theory. No zeta zero-line assumption|
|23|Conditional smoothing error|smoothedBudget checks the final inequality. Laplace transform and analytic continuation remain on paper|
|24|Prime-field product and surplus|traceCorrection proves the degree-two polynomial identity. The Euler comparison is on paper|
|25|Conditional single-cutoff selection|Paper proof. No numerical evaluation of the enormous product claimed|
|26|Rational normalization independent of R and H|rationalHeight checks scalar constants. Duplication and saturation use F18|
|27|Conditional proxy and divisibility|proxyGap proves recovery from closeness and prime coverage. Kummer interpretation and approximation remain on paper|
|28|Finite analytic and signed improvements|earlyProduct and signedImprovement prove integer and real margins. F27.stageMargin in Prefix.lean, checks the sharper constants separately. Geometric sums and stage identification use the paper|
|29|Exact denominator obstruction|evenCount checks the parity argument after size bounds. Prime number theorem and product estimates are on paper|
|30|Direct criterion, independent of R and H|directTail checks the constant comparisons. directTest proves the abstract equivalence from proxy, window and support hypotheses. F27.directMargin in checks/Prefix.lean checks the 693 cutoff. Constructing inputs, identifying curve invariants and proving the uniform condition are outside these proofs|

## Formal scope

The integrated run checked 127 distinct declarations in 23 source modules. All assignments to expected types passed, with 23 depending on no axioms, seven on propext alone, one on propext and Quot.sound and 96 on propext, Classical.choice and Quot.sound. This includes 86 inherited statements. No additional axioms or proof holes were accepted. The standalone file checks/Prefix.lean adds two numerical theorems with no axioms. Its prime indexing loop and the integer transform in checks/Replay.lean are executions. No external BSD proof exports were imported.

The checks do not amount to a proof of the full paper in Lean. Read the expected types literally. A statement with a real sequence or an abstract predicate assumes its input conditions. The claim map is a human-readable interpretation, separate from kernel checking.
