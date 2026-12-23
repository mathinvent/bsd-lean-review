# F32 · Claim ledger

Each link opens a Lean theorem at its source line. An entry marked “Paper” has no new F32 Lean subclaim. Even where a theorem is linked, the mathematical interpretation and the listed hypotheses require review. See the [paper](BSD-F32-Validation.pdf) and [review guide](F32.md).

| Step | Topic | Lean subclaims | Scope and limitations |
| --- | --- | --- | --- |
| 1 | Set-up | Paper | Evenness requires Selmer parity and the paired finite quotient. |
| 2 | Independence after restriction | Paper | Centralizer and conjugation plus restriction. Compare the point count. |
| 3 | Prescribing local values | Paper | Existence only. Full-basis selection may depend on unknown classes. |
| 4 | Adjacent traces | Paper | Adjacent trace lattice over the algebraic closure. |
| 5 | The local intersection | [normIntersection](F32/PaperAudit/Descent32.lean#L7) | Cocycle subtraction is formal. Local norm and index are on paper. |
| 6 | Reciprocity with prescribed images | [transverse](F32/PaperAudit/Descent32.lean#L24) · [strictQuotient](F32/PaperAudit/Descent32.lean#L43) | Abstract reciprocity implication and subtraction. Local duality is input. |
| 7 | Torsion and the rational representation | [nilKernel](F32/PaperAudit/Descent32.lean#L58) | Nilpotence argument only. Torsion, Kummer and comparison are on paper. |
| 8 | Complex nonvanishing in the required direction | Paper | Apply the rank-zero converse to CM twists only after rational Selmer vanishes. |
| 9 | Valuation formula | Paper | Apply the CM value theorem only on nonzero norms. Volumes inherited. |
| 10 | An attained minimum | [selectedMinimum](F32/PaperAudit/Descent32.lean#L68) | Abstract finite minimum with existence supplied. Zero norms separate. |
| 11 | A two-way criterion with four known points | Paper | Criterion on point-selected pairs. No assertion of uniform success. |
| 12 | A tower computation | [towerStep](F32/PaperAudit/Descent32.lean#L75) · [adjacentNorm](F32/PaperAudit/Descent32.lean#L88) | Two group identities. Surjectivity and the corestriction kernel size require primary duality. |
| 13 | The first remaining tame test | [gap32](F32/PaperAudit/Descent32.lean#L93) · [at1013](F32/PaperAudit/Finite32.lean#L12) | Moment through degree four on supplied residues. Bound for squares given the lower bound on their roots. |
| 14 | Integral recurrence | Paper | Integral jet recurrence from the earlier trace. |
| 15 | The two coordinates | Paper | Convergence and interpolation with fixed normalization. |
| 16 | Two splittings, one comparison | Paper | Rank-one determinant and chosen sign. Bernardi input on paper. |
| 17 | Why collinearity matters | [rootRatio](F32/PaperAudit/Local32.lean#L20) · [commonVector](F32/PaperAudit/Local32.lean#L31) · [localScalar](F32/PaperAudit/Local32.lean#L55) | Conditional normalization. Common vector proportionality with injectivity supplied. |
| 18 | Eliminating the other height direction | [averageElimination](F32/PaperAudit/Local32.lean#L76) · [traceElimination](F32/PaperAudit/Local32.lean#L83) | Formal trace elimination requires common scalar. |
| 19 | The next two residues | [signedDet](F32/PaperAudit/Local32.lean#L38) · [thirdResidue](F32/PaperAudit/Local32.lean#L43) · [towerCongruence](F32/PaperAudit/Local32.lean#L49) · [firstFailure](F32/PaperAudit/Local32.lean#L90) | Algebra and divisibility only. Identity of actual height functions and lifting on paper. |
| 20 | A shorter independent contraction | [fiberQuartic](F32/PaperAudit/Local32.lean#L7) · [fiberSum](F32/PaperAudit/Local32.lean#L14) | Expansion and cancellation. Lucas step and lower divisibility checked separately. |
| 21 | Restoring imprimitive terms | Paper | Numerical raw sums plus analytic descent of imprimitive terms. |
| 22 | Error audit | Paper | Integer interval bounds with the inherited grid and shell estimates. |
| 23 | Signed data | [lucas7](F32/PaperAudit/Finite32.lean#L17) · [digit7](F32/PaperAudit/Finite32.lean#L20) · [lucas11](F32/PaperAudit/Finite32.lean#L31) · [digit11](F32/PaperAudit/Finite32.lean#L34) · [lucas19](F32/PaperAudit/Finite32.lean#L45) · [digit19](F32/PaperAudit/Finite32.lean#L48) · [lucas23](F32/PaperAudit/Finite32.lean#L59) · [digit23](F32/PaperAudit/Finite32.lean#L62) · [lucas31](F32/PaperAudit/Finite32.lean#L73) · [digit31](F32/PaperAudit/Finite32.lean#L76) · [lucas43](F32/PaperAudit/Finite32.lean#L82) · [digit43](F32/PaperAudit/Finite32.lean#L85) · [lucas103](F32/PaperAudit/Finite32.lean#L91) · [digit103](F32/PaperAudit/Finite32.lean#L94) | Shared measured inputs. Seven compressed lists and both sign checks. |
| 24 | An additional rational digit | [extra7](F32/PaperAudit/Finite32.lean#L24) · [extra11](F32/PaperAudit/Finite32.lean#L38) · [extra19](F32/PaperAudit/Finite32.lean#L52) · [extra23](F32/PaperAudit/Finite32.lean#L66) | Four measured rows modulo p squared. Interpretation additionally needs Step 19. |
| 25 | A conditional extension of F31 (16) | [polynomialWindow](F32/PaperAudit/Local32.lean#L61) | Divisibility and size imply zero. Inputs including support are open. M is specified directly. |
| 26 | Statement and finite angles | Paper | Statement and finite-angle branch assuming F28. Proof completed in Step 30. |
| 27 | Regular intervals for positive discrepancy | Paper | Regular stretches and parity of coranks. |
| 28 | An interval containing a jump | Paper | First jump and normalized crossing. An infinite primary part falls under Step 27. |
| 29 | Controlling second differences across the jump | Paper | Uniform differences use little-oh after the jump. No formal asymptotic proof. |
| 30 | Excluding a triple zero | [alternatingBlock](F32/PaperAudit/Runs32.lean#L7) · [stationary](F32/PaperAudit/Runs32.lean#L21) · [uniformRun](F32/PaperAudit/Runs32.lean#L26) | Stationary inequality, sign block and quantifier logic. Existence of runs remains open. |
