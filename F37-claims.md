# F37 · Claim ledger

[Manuscript](BSD-F37-Validation.pdf) · [Build](F37/README.md) · [Checks and corrections](F37-review.md)

Links point to the 79 new declarations. Each link verifies the displayed Lean type. Rows without links use paper arguments or inherited results. No end-to-end theorem of BSD is present. The dependencies column lists prior steps and outside inputs, including assumptions in implications.

| Step | Topic | Depends on | Lean declarations | Scope |
|---|---|---|---|---|
| 1 | Marked data | F18 F30 external-rank | — | Window conditional on analytic order four |
| 2 | Which lifts count | F36 | — | Real cosine and CRT interpretation on paper |
| 3 | Expected mass | 2 | [pairUnit](F37/PaperAudit/Law37.lean#L24) [point](F37/PaperAudit/Law37.lean#L29) | Lean checks pointwise polynomial and mass bounds |
| 4 | Exact law | 3 | [totalWalk](F37/PaperAudit/Law37.lean#L55) [wave](F37/PaperAudit/Law37.lean#L69) [finiteLaw](F37/PaperAudit/Law37.lean#L80) | Lean finite sums including both independent draws |
| 5 | Central case | 4 | [geometricChord](F37/PaperAudit/Sine37.lean#L66) [chord](F37/PaperAudit/Sine37.lean#L71) [seriesSine](F37/PaperAudit/Sine37.lean#L79) [twice](F37/PaperAudit/Law37.lean#L117) [evaluate](F37/PaperAudit/Law37.lean#L125) [lawCentral](F37/PaperAudit/Law37.lean#L145) | Lean central specialization for nonnegative displacement |
| 6 | Two estimates for one chord | 5 | [smallSine](F37/PaperAudit/Sine37.lean#L14) [smallDen](F37/PaperAudit/Sine37.lean#L22) [centralRange](F37/PaperAudit/Sine37.lean#L36) | Lean real estimates |
| 7 | Exponential lower bounds | 6 | [scales](F37/PaperAudit/Window37.lean#L9) [scaledLoss](F37/PaperAudit/Window37.lean#L15) [fromLoss](F37/PaperAudit/Window37.lean#L26) [twoPowers](F37/PaperAudit/Window37.lean#L58) | Lean exact decimals and power bounds |
| 8 | Strict finite inequality | 7 | [parabola](F37/PaperAudit/Window37.lean#L50) [margin](F37/PaperAudit/Window37.lean#L78) [strictWindow](F37/PaperAudit/Window37.lean#L111) [strict](F37/PaperAudit/Law37.lean#L166) | Lean normalized sums for the entire finite range |
| 9 | Inverse estimate and failure | 6 | [decay](F37/PaperAudit/Limit37.lean#L9) [centralDecay](F37/PaperAudit/Limit37.lean#L26) [inverse](F37/PaperAudit/Limit37.lean#L37) [limitValue](F37/PaperAudit/Limit37.lean#L58) [boundary](F37/PaperAudit/Limit37.lean#L74) [failure](F37/PaperAudit/Limit37.lean#L85) | Lean failure is for a synthetic displacement |
| 10 | Support obstruction | 2 4 9 | [shiftBound](F37/PaperAudit/Limit37.lean#L99) [otherExcluded](F37/PaperAudit/Limit37.lean#L48) | Lean amplitude implication and paper CRT link |
| 11 | Next twenty directions | F31 F32 F35 point-data | — | Exact arithmetic replay with inherited grid interpretation |
| 12 | Residues | 11 | [at1283](F37/PaperAudit/RowsA37.lean#L12) [ratio1283](F37/PaperAudit/RowsA37.lean#L15) [at1289](F37/PaperAudit/RowsA37.lean#L20) [ratio1289](F37/PaperAudit/RowsA37.lean#L23) [at1291](F37/PaperAudit/RowsA37.lean#L28) [ratio1291](F37/PaperAudit/RowsA37.lean#L31) [at1297](F37/PaperAudit/RowsA37.lean#L36) [ratio1297](F37/PaperAudit/RowsA37.lean#L39) [at1301](F37/PaperAudit/RowsB37.lean#L12) [ratio1301](F37/PaperAudit/RowsB37.lean#L15) [at1303](F37/PaperAudit/RowsB37.lean#L20) [ratio1303](F37/PaperAudit/RowsB37.lean#L23) [at1307](F37/PaperAudit/RowsB37.lean#L28) [ratio1307](F37/PaperAudit/RowsB37.lean#L31) [at1319](F37/PaperAudit/RowsB37.lean#L36) [ratio1319](F37/PaperAudit/RowsB37.lean#L39) [at1321](F37/PaperAudit/RowsC37.lean#L12) [ratio1321](F37/PaperAudit/RowsC37.lean#L15) [at1327](F37/PaperAudit/RowsC37.lean#L20) [ratio1327](F37/PaperAudit/RowsC37.lean#L23) [at1361](F37/PaperAudit/RowsC37.lean#L28) [ratio1361](F37/PaperAudit/RowsC37.lean#L31) [at1367](F37/PaperAudit/RowsC37.lean#L36) [ratio1367](F37/PaperAudit/RowsC37.lean#L39) [at1373](F37/PaperAudit/RowsD37.lean#L12) [ratio1373](F37/PaperAudit/RowsD37.lean#L15) [at1381](F37/PaperAudit/RowsD37.lean#L20) [ratio1381](F37/PaperAudit/RowsD37.lean#L23) [at1399](F37/PaperAudit/RowsD37.lean#L28) [ratio1399](F37/PaperAudit/RowsD37.lean#L31) [at1409](F37/PaperAudit/RowsD37.lean#L36) [ratio1409](F37/PaperAudit/RowsD37.lean#L39) [at1423](F37/PaperAudit/RowsE37.lean#L12) [ratio1423](F37/PaperAudit/RowsE37.lean#L15) [at1427](F37/PaperAudit/RowsE37.lean#L20) [ratio1427](F37/PaperAudit/RowsE37.lean#L23) [at1429](F37/PaperAudit/RowsE37.lean#L28) [ratio1429](F37/PaperAudit/RowsE37.lean#L31) [at1433](F37/PaperAudit/RowsE37.lean#L36) [ratio1433](F37/PaperAudit/RowsE37.lean#L39) | 40 Lean calculations on supplied arrays and integer matrices |
| 13 | First remaining prime | 12 F36 pairing | [supportFloor](F37/PaperAudit/Bridge37.lean#L49) | F31 criterion and alternating pairing retained as inputs |
| 14 | Height outside the sampled range | F18 F33 | — | Formal group and Mobius inversion on paper |
| 15 | A specific obstruction | 14 F35 | — | Restricts one proposed norm argument |
| 16 | Completion and primitive | modularity point-data | — | Mellin and Fricke argument on paper |
| 17 | Interval certificate | 16 | [binSums](F37/PaperAudit/Bridge37.lean#L17) | Lean sums on 80 supplied integers, enclosure via Python and proof |
| 18 | All higher even coefficients | 17 | [highMoment](F37/PaperAudit/Bridge37.lean#L23) [fourthTerm](F37/PaperAudit/Bridge37.lean#L29) | Lean scalar inequalities after moment comparison |
| 19 | A complex estimate | 18 | [cosineCost](F37/PaperAudit/Bridge37.lean#L35) | Lean scalar cosine loss, paper covariance argument |
| 20 | Positive rectangle | 19 | [stripCost](F37/PaperAudit/Bridge37.lean#L42) | Real part bound on the quotient, nonvanishing needs rank |
| 21 | Finite arithmetic input | F36 CM twist-moment F18 | — | Raw asymptotics inherited without a zero-line or base finiteness input |
| 22 | Correcting the square terms | 21 Mertens | — | Prime-square correction and Laplace transform on paper |
| 23 | Choice of positive measure | 22 | [scaleMean](F37/PaperAudit/Bridge37.lean#L69) | Lean constants only, generating argument on paper |
| 24 | Removing the global zero hypothesis | 20 23 | — | Implication with analytic rank four as explicit antecedent |
| 25 | A subsequence suffices on rank four | 24 | [sparseHit](F37/PaperAudit/Bridge37.lean#L59) | Lean subsequence step with limiting alternatives as input |
| 26 | Converse from a one-sided bound | 21 22 23 | — | Paper proof, details in analytic review |
| 27 | Finiteness from growth | 26 | — | Paper proof using the specified fast levels |
| 28 | Criterion without assuming the analytic order | 24 25 27 reports | — | Limit unproved. The zero-line condition belongs only to the separate centered comparison. |
| 29 | A separate uniform target | F32 F33 pairing reports | [selmerFloor](F37/PaperAudit/Bridge37.lean#L53) | Lean numerical deduction, two-direction theorem on paper |
| 30 | Priorities and verification | 8 10 13 15 28 29 | — | Partial verification. No solution of BSD |
