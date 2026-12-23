# F35 · Claim ledger

Each link opens a Lean theorem at its source line. An entry marked “Paper” has no new F35 Lean subclaim. Even where a theorem is linked, the mathematical interpretation and the listed hypotheses require review. See the [paper](BSD-F35-Validation.pdf) and [review guide](F35.md).

| Step | Topic | Lean subclaims | Scope and limitations |
| --- | --- | --- | --- |
| 1 | Fixed normalization | Paper | Marked inputs and conditional window. External rank build separate |
| 2 | What the full strict estimate would assert | Paper | Full existential test equivalent to W=1 and normalized residue one everywhere |
| 3 | Counting candidate denominators | Paper | Definition only |
| 4 | Difference coverage | [overlap](F35/PaperAudit/Dense35.lean#L8) · [translatedLift](F35/PaperAudit/Dense35.lean#L31) | Finite set overlap and paired lifts |
| 5 | Rigidity | [noCarry](F35/PaperAudit/Dense35.lean#L49) · [progression](F35/PaperAudit/Dense35.lean#L63) · [denseBlock](F35/PaperAudit/Dense35.lean#L94) | Full finite rigidity with the stated density and tolerance |
| 6 | A first infinite consequence | [blockLimit](F35/PaperAudit/Dense35.lean#L123) | Passage to the limit on a sequence of successful blocks |
| 7 | Rotation of the residue classes | Paper | Circle comparison with a translated rational grid |
| 8 | Exact constants | [gridWidth](F35/PaperAudit/Grid35.lean#L7) · [gridLower](F35/PaperAudit/Grid35.lean#L12) · [smallGrid](F35/PaperAudit/Grid35.lean#L27) · [broadGrid](F35/PaperAudit/Grid35.lean#L17) · [wideLower](F35/PaperAudit/Grid35.lean#L22) · [intervalEdge](F35/PaperAudit/Grid35.lean#L58) | Numerical integer bounds after the arc counts |
| 9 | Detecting a real discrepancy when the finite data agree | Paper | Nonzero real discrepancy and fixed rotation length |
| 10 | The resulting sufficient estimate | Paper | Sharper threshold is a paper implication. Density lower bound unproved |
| 11 | Independent input | Paper | Grid and arithmetic construction |
| 12 | Recovered rows | [at1097](F35/PaperAudit/RowsA35.lean#L12) · [ratio1097](F35/PaperAudit/RowsA35.lean#L15) · [at1103](F35/PaperAudit/RowsA35.lean#L20) · [ratio1103](F35/PaperAudit/RowsA35.lean#L23) · [at1109](F35/PaperAudit/RowsA35.lean#L28) · [ratio1109](F35/PaperAudit/RowsA35.lean#L31) · [at1117](F35/PaperAudit/RowsA35.lean#L36) · [ratio1117](F35/PaperAudit/RowsA35.lean#L39) · [at1123](F35/PaperAudit/RowsB35.lean#L12) · [ratio1123](F35/PaperAudit/RowsB35.lean#L15) · [at1129](F35/PaperAudit/RowsB35.lean#L20) · [ratio1129](F35/PaperAudit/RowsB35.lean#L23) · [at1151](F35/PaperAudit/RowsB35.lean#L28) · [ratio1151](F35/PaperAudit/RowsB35.lean#L31) · [at1153](F35/PaperAudit/RowsB35.lean#L36) · [ratio1153](F35/PaperAudit/RowsB35.lean#L39) · [at1163](F35/PaperAudit/RowsC35.lean#L12) · [ratio1163](F35/PaperAudit/RowsC35.lean#L15) · [at1171](F35/PaperAudit/RowsC35.lean#L20) · [ratio1171](F35/PaperAudit/RowsC35.lean#L23) · [at1181](F35/PaperAudit/RowsC35.lean#L28) · [ratio1181](F35/PaperAudit/RowsC35.lean#L31) · [at1187](F35/PaperAudit/RowsC35.lean#L36) · [ratio1187](F35/PaperAudit/RowsC35.lean#L39) | Five moments and scaled determinant residues on supplied inputs |
| 13 | Exclusion | [firstUnexcluded](F35/PaperAudit/Lift35.lean#L118) | Square computed formally. Exclusions and finite order inference rely on arithmetic inputs |
| 14 | Strict lifts for twelve consecutive extensions | [strictPrefix](F35/PaperAudit/Lift35.lean#L57) | Both numerical strict inequalities for unit pairs under the enclosure |
| 15 | How far this reaches in the counting formulation | [finiteWindow](F35/PaperAudit/Lift35.lean#L44) | Full finite range of the error inequality given the F30 enclosure |
| 16 | A polynomial preserving the real approximation | Paper | Polynomial construction and minimum degree on paper |
| 17 | Specializing the polynomial | Paper | Two separate evaluations, no common rational realization |
| 18 | A single-modulus criterion | [indicatorDivisibility](F35/PaperAudit/Lift35.lean#L9) · [indicatorCollapse](F35/PaperAudit/Lift35.lean#L14) · [indicatorEdge](F35/PaperAudit/Lift35.lean#L21) | Integer product test and sharp boundary. Asymptotic use on paper |
| 19 | What this saves | [sizeTest](F35/PaperAudit/Lift35.lean#L27) | Product estimate, with the remaining consequences in the paper |
| 20 | An obstruction to rounding first | [contactUnit](F35/PaperAudit/Grid35.lean#L39) · [contactRigidity](F35/PaperAudit/Grid35.lean#L44) | Factorization and algebraic nonvanishing argument. Local integrality belongs to prose |
| 21 | An independent calculation at the coefficient prime | [traceCancellation](F35/PaperAudit/Lift35.lean#L103) | Trace algebra only |
| 22 | The symmetric unit | [orbitParity](F35/PaperAudit/Lift35.lean#L87) | Exclusion of low-degree even fixed monomials given equal exponents |
| 23 | The local cochain | [weightedCup](F35/PaperAudit/Lift35.lean#L98) · [flatNormalizer](F35/PaperAudit/Lift35.lean#L65) | Weighted cancellation and uniqueness of unit normalization only |
| 24 | A new comparison on the inherited global inputs | Paper | Cyclotomic comparison proposed on F33 inputs |
| 25 | Higher moments | [diagonalChange](F35/PaperAudit/Grid35.lean#L51) | A common diagonal form calculation, not full Selmer interpolation |
| 26 | Keeping the entire point group fixed | Paper | Tower choice and equality of the point groups |
| 27 | An exact relative coefficient | Paper | Relative Sha order and relative leading formula with arithmetic inputs |
| 28 | Growth and the remaining constant | [towerDefect](F35/PaperAudit/Lift35.lean#L108) · [towerExponent](F35/PaperAudit/Lift35.lean#L113) | Scaling and exponent identity. Extensions in the cross-review remain informal |
| 29 | The next estimate | Paper | Open comparison. No existence inferred |
| 30 | Verification scope | Paper | Cumulative and incremental verification scope |
