# F34 · Claim ledger

Each link opens a Lean theorem at its source line. An entry marked “Paper” has no new F34 Lean subclaim. Even where a theorem is linked, the mathematical interpretation and the listed hypotheses require review. See the [paper](BSD-F34-Validation.pdf) and [review guide](F34.md).

| Step | Topic | Lean subclaims | Scope and limitations |
| --- | --- | --- | --- |
| 1 | Normalization | Paper | Marked model and input normalization |
| 2 | Separate rank from the coefficient | Paper | External analytic rank or conditional branch. No local replay of it |
| 3 | Support | Paper | Definition by support. F33 comparison required only to use the minimum |
| 4 | An equivalence | [stepThirty](F34/PaperAudit/Bounds34.lean#L8) | Formal equivalence assuming convergence, eventual positivity, monotonicity, window and gap |
| 5 | What a real bound can prove | Paper | Scope of the inequality |
| 6 | Moment convention | Paper | Single-prime implication is an inherited theorem |
| 7 | Matrix convention | Paper | Homogeneous division polynomials and no cancellation |
| 8 | Results | [at1021](F34/PaperAudit/RowsA34.lean#L12) · [at1031](F34/PaperAudit/RowsA34.lean#L20) · [at1033](F34/PaperAudit/RowsA34.lean#L28) · [at1039](F34/PaperAudit/RowsA34.lean#L36) · [at1049](F34/PaperAudit/RowsB34.lean#L12) · [at1051](F34/PaperAudit/RowsB34.lean#L20) · [at1061](F34/PaperAudit/RowsB34.lean#L28) · [at1063](F34/PaperAudit/RowsB34.lean#L36) · [at1069](F34/PaperAudit/RowsC34.lean#L12) · [at1087](F34/PaperAudit/RowsC34.lean#L20) · [at1091](F34/PaperAudit/RowsC34.lean#L28) · [at1093](F34/PaperAudit/RowsC34.lean#L36) | Kernel checks the first five moments of each supplied array |
| 9 | Recovery and verification | Paper | Python error enclosures on the arithmetic inputs |
| 10 | Implications | [numericalThreshold](F34/PaperAudit/Bounds34.lean#L146) · [ratio1021](F34/PaperAudit/RowsA34.lean#L15) · [ratio1031](F34/PaperAudit/RowsA34.lean#L23) · [ratio1033](F34/PaperAudit/RowsA34.lean#L31) · [ratio1039](F34/PaperAudit/RowsA34.lean#L39) · [ratio1049](F34/PaperAudit/RowsB34.lean#L15) · [ratio1051](F34/PaperAudit/RowsB34.lean#L23) · [ratio1061](F34/PaperAudit/RowsB34.lean#L31) · [ratio1063](F34/PaperAudit/RowsB34.lean#L39) · [ratio1069](F34/PaperAudit/RowsC34.lean#L15) · [ratio1087](F34/PaperAudit/RowsC34.lean#L23) · [ratio1091](F34/PaperAudit/RowsC34.lean#L31) · [ratio1093](F34/PaperAudit/RowsC34.lean#L39) | Integer determinant expansions and congruences. Order bound uses pairing if finite |
| 11 | A local obstruction formula | Paper | Cochain model with named obstruction assumptions |
| 12 | The only surviving place | Paper | Commutator calculation and places away from the coefficient prime |
| 13 | Removing the splitting condition at the coefficient prime | [cochainNormalize](F34/PaperAudit/Bounds34.lean#L120) · [cochainInverse](F34/PaperAudit/Bounds34.lean#L128) | Two group identities only. Flat extension is proposed |
| 14 | Choosing the prime | Paper | Conditional prime search. Smaller exponent requires flat calculation |
| 15 | Exact finite evaluation | Paper | Use the comparison and determinant test for support |
| 16 | A rational Fourier transform | Paper | Domain is integral at the selected primes |
| 17 | A single choice of smoothing | Paper | Cutoff approximation and denominator conditions |
| 18 | Exact and asymptotic values | [fourthShift](F34/PaperAudit/Bounds34.lean#L104) | Abstract fourth shift only. Lower vanishings are supplied |
| 19 | Proof of the real estimate | Paper | Asymmetric split and moving Mellin contour |
| 20 | A common quotient | [normalizeQuotient](F34/PaperAudit/Stability34.lean#L8) | Finite scalar normalization algebra. Real rate and comparison on paper |
| 21 | Positive observations far from the center | [twistFactor](F34/PaperAudit/Bounds34.lean#L98) | Two-sign expectation algebra only |
| 22 | Extrapolation without (H) | Paper | Contour and absolute recovery, no zero line |
| 23 | Alternating bounds before the rank input | Paper | Eventual sign and low coefficients |
| 24 | A positive lower expression on (H) | Paper | Completed product under external zero line |
| 25 | Eliminating the unknown zero ordinates | [finiteProductLoss](F34/PaperAudit/Bounds34.lean#L33) · [oneSided](F34/PaperAudit/Bounds34.lean#L52) · [lowerProduct](F34/PaperAudit/Bounds34.lean#L59) | Finite product loss and algebraic passage to lower bound, without log estimates |
| 26 | How much local accuracy is sufficient | Paper | Addition chain and local precision arguments on paper |
| 27 | A countertest from the same height series | [duplicationPolynomial](F34/PaperAudit/Bounds34.lean#L136) · [realFold](F34/PaperAudit/Bounds34.lean#L141) | Algebra of the threshold and the folded angle |
| 28 | An inductive criterion using only the twelve new rows | [rigidDifference](F34/PaperAudit/Bounds34.lean#L73) · [liftInduction](F34/PaperAudit/Bounds34.lean#L83) · [scaledExclusion](F34/PaperAudit/Bounds34.lean#L93) | Integer induction and divisibility, no existence of short lifts |
| 29 | A joint criterion for the exact coefficient | [commonDivisor](F34/PaperAudit/Stability34.lean#L20) · [crossRigidity](F34/PaperAudit/Stability34.lean#L26) · [jointLimit](F34/PaperAudit/Stability34.lean#L39) | Product criterion with initial equality and consecutive divisibility as hypotheses |
| 30 | Remaining obligations | Paper | Remaining goals and scope |
