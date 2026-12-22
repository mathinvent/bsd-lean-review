# F25 claim inventory

Final main.tex SHA-256 c82d92120207bb5e812e4430f3de26ff7c8e5a823b59a523a9db9edd8f3e8f2c. Numbers refer to the final supplement. “Paper” indicates a mathematical deduction on its stated inputs. Numbered premises and external inputs are in records/dependencies.py. The right column lists only the part actually formalized. No row claims an independent proof of full BSD.

|Step|Result and inputs|Lean coverage and unresolved scope|
|---|---|---|
|1|Paper. Kummer and the F20 height expansion imply uniform relative control of the positive mean.|F24.localRatio verifies the scalar ratio. Kummer, heights and the limiting comparison are external.|
|2|Paper. Dual structure, Cassels–Tate and all-prime parity give the common defect parity.|No cohomology or duality proof in Lean.|
|3|Paper. Odd defect gives a triangular lower sum. A supplementary pair improves it.|oddCost checks the sum with one-based indices shifted down by one. The equality case is on paper.|
|4|Paper. Two divisors force strict excess in the even infinite case.|twoSpikes proves the scalar inequality from the two contributions. No universal upper estimate has been proved.|
|5|Paper. Sampling with bounded ratios and an abstract sparse countermodel.|No group realization asserted. Finite models are in controls.py.|
|6|Paper. Normal tame subgroup removes the restriction on the entire group order.|Uses CM and Hochschild–Serre. No formal cohomology.|
|7|Paper. Residual action at the bad primes and the two cases at p.|Uniform ray character argument added after review. CM formula and logarithm are external.|
|8|Paper. Class field theory and local restriction identify strict classes at every layer.|F24.zeroLocal checks only a fixed-image implication. Class field theory and Lang's theorem are external.|
|9|Paper. Rank four, conjugation descent and localization give exact lengths and increments.|No formal Selmer transition maps.|
|10|Paper. Successive dimensions recover exponents by parity.|layerFormula checks the integer inversion. singleLevel bounds total excess on the strict branch. Monotonicity and elementary divisors remain on paper.|
|11|Paper. Image of a nontorsion point bounds the localization defect.|No proof of the local formal logarithm in this build.|
|12|Paper. Kummer lifting bounds the loss by the available exponent.|No formal Kummer diagram.|
|13|Paper. One-unit tolerance when n>d, zero tolerance otherwise.|localDefect checks the first branch on the supplied integer inequalities. The second branch and group interpretation remain on paper.|
|14|Paper. Duplication yields the absolute height bound over the CM field.|No formal local height proof.|
|15|Paper. Pigeonhole and the four earlier points control d.|No bound on the class groups themselves follows.|
|16|Paper. Mellin majorant and maximum principle give a one-sided test.|rankTest verifies the final implication for a positive sample. The complex analysis is external.|
|17|Paper. Poisson summation and truncation budget.|No kernel proof of the analytic comparison. Wolfram checks a scalar bound.|
|18|Computer-assisted with the CM coefficient formula. Python and compiled Lean give the same integer.|sampleNonzero checks the exact final inequality with the declared error. The program is separate from the proof.|
|19|Paper. Low-order theorem and inherited enclosures give two branches and a localized pair of zeros in one branch.|jetWindow and roucheBudget check the scalar windows and annulus estimate. Neither proves the enclosures, the analytic continuation, or the zero count.|
|20|Paper. Finite sign changes imply a second upper criterion.|No formal integral result or count of actual sign changes.|
|21|Paper. Level, integrality and prime-power support of perturbations.|Dilation indices tested in controls.py. No formal modular forms.|
|22|Paper. Mellin scaling preserves the sign and inert eigenrelations.|No formal functional equation or Hecke action.|
|23|Paper. Two Taylor coordinates, transcendence and change of basis.|jetBasis checks the cleared polynomial identities. Gelfond–Schneider is external.|
|24|Paper. Kronecker implies density of the two coefficients.|No formal density or exact vanishing result.|
|25|Paper with integer checks. One Hecke relation at 13 kills this family.|heckeAt13 verifies scalar separation. The traces were recomputed separately.|
|26|Conditional. External rank and finiteness imply bounds but leave the exact leading coefficient. Denominator test uses F24 prime exclusions.|halfInteger checks the final implication for the positive integral multiple. External proofs were not imported or rerun. Existence of the multiple is unproved.|
|27|Paper on earlier numerical windows. Quadratic phase separates all failures.|phaseGap and phaseCutoff check the linear branch and the scalar cutoff. Weyl differencing is on paper. The lower bound is open.|
|28|Paper. F24 asymptotics give small total angular input on success.|normStep, slowStep, prefixDrift and blockLower check the preservation law and finite bounds. The asymptotics must be supplied.|
|29|Paper. Reciprocal variation distinguishes all failure branches.|transportIdentity and transportBound give cancellation. boundedAlternative and rotationCriterion check the abstract equivalence from eventual input conditions. The estimates linking those conditions to the curve are on paper.|
|30|Paper. Summable perturbations preserve the dichotomy. A complete turn refutes mere pointwise control.|Formal criterion applies given its stated inputs. No proof of the sought unboundedness or the full formula.|

