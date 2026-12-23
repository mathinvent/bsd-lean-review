# F36 claim ledger

[Supplement](BSD-F36-Validation.pdf) · [Project](F36/README.md) · [Review](F36-review.md)

Numbers in the inputs column are prior steps. Other entries are imported premises or records. A linked name covers only the indicated subclaim. All 55 new names use the F36 namespace.

| Step | Topic | Inputs | Checked subclaims | Scope |
|---|---|---|---|---|
| 1 | Arithmetic specialization | F18 F30 F31 F35 external-rank | — | Window and interpretation are arithmetic inputs |
| 2 | Integer coordinates | 1 | [projected](F36/PaperAudit/Count36.lean#L132), [blockDistinct](F36/PaperAudit/Count36.lean#L52) | Arithmetic split given. Witness map and injectivity checked |
| 3 | Width in a block | 2 | [span](F36/PaperAudit/Count36.lean#L8), [fiber](F36/PaperAudit/Count36.lean#L29), [rangeGap](F36/PaperAudit/Count36.lean#L43), [blockCap](F36/PaperAudit/Count36.lean#L64), [variableCap](F36/PaperAudit/Count36.lean#L152) | Arbitrary offset and tolerance. Full finite inequalities |
| 4 | The obstruction at a finite prime | 3 F35 | [sharpCap](F36/PaperAudit/Count36.lean#L88), [pack](F36/PaperAudit/Count36.lean#L105) | Full projected threshold on the given range for S |
| 5 | The real obstruction | 4 | [driftCap](F36/PaperAudit/Count36.lean#L171), [driftNumerical](F36/PaperAudit/Count36.lean#L217), [density](F36/PaperAudit/Count36.lean#L229), [densityLimit](F36/PaperAudit/Count36.lean#L260) | Lean implication for any sequence of successful blocks. Existence remains open |
| 6 | A weighting with a fixed sign | 2 | [mass](F36/PaperAudit/Energy36.lean#L14) | Polynomial sign, classification and pointwise bounds. Angle interpretation on paper |
| 7 | The square identity | 6 | [squareSum](F36/PaperAudit/Energy36.lean#L8), [gram](F36/PaperAudit/Energy36.lean#L36), [doubleAngle](F36/PaperAudit/Energy36.lean#L47), [tripleAngle](F36/PaperAudit/Energy36.lean#L52), [pairEnergy](F36/PaperAudit/Energy36.lean#L58), [gain](F36/PaperAudit/Energy36.lean#L95) | Finite real vector identity. No assumptions about elliptic curves |
| 8 | An exact finite law | 7 | [FourierStep](F36/PaperAudit/Bridges36.lean#L67) | Telescoping norm algebra checked. Convolution and attenuation in prose |
| 9 | Eliminating either failure | 8 | — | Exponential estimate in the paper. No lower excess inferred |
| 10 | A sufficient decaying margin | 5 9 | — | New sufficient margin with a converse under the stated speed |
| 11 | Separating the two demands | 9 1 | — | Fixed-size K test isolates support alone. Uniform arithmetic input missing |
| 12 | Removing the residue bias | 2 | [localWeight](F36/PaperAudit/Bridges36.lean#L19) | Prime grid identity checked. Divisor expansion on paper |
| 13 | Exact cancellation | 12 | — | Full cancellation given the grid formula. Observation error bounded separately |
| 14 | Real displacement | 12 | [idempotent](F36/PaperAudit/Bridges36.lean#L8), [inverseCollapse](F36/PaperAudit/Bridges36.lean#L14), [growth](F36/PaperAudit/Bridges36.lean#L24) | Dirichlet estimate informal. Divisibility, collapse and factor growth checked |
| 15 | What is independent of the unknown answer | 13 14 | — | Uniform two-sided control in the displaced case. Strict lower bound open |
| 16 | Reconstruction from the marked points | F18 F31 F32 F34 raw-data | — | Numerical evidence. External grid derivation retained |
| 17 | New rows | 16 | [at1193](F36/PaperAudit/RowsA36.lean#L12), [ratio1193](F36/PaperAudit/RowsA36.lean#L15), [at1201](F36/PaperAudit/RowsA36.lean#L20), [ratio1201](F36/PaperAudit/RowsA36.lean#L23), [at1213](F36/PaperAudit/RowsA36.lean#L28), [ratio1213](F36/PaperAudit/RowsA36.lean#L31), [at1217](F36/PaperAudit/RowsA36.lean#L36), [ratio1217](F36/PaperAudit/RowsA36.lean#L39), [at1223](F36/PaperAudit/RowsB36.lean#L12), [ratio1223](F36/PaperAudit/RowsB36.lean#L15), [at1229](F36/PaperAudit/RowsB36.lean#L20), [ratio1229](F36/PaperAudit/RowsB36.lean#L23), [at1231](F36/PaperAudit/RowsB36.lean#L28), [ratio1231](F36/PaperAudit/RowsB36.lean#L31), [at1237](F36/PaperAudit/RowsB36.lean#L36), [ratio1237](F36/PaperAudit/RowsB36.lean#L39), [at1249](F36/PaperAudit/RowsC36.lean#L12), [ratio1249](F36/PaperAudit/RowsC36.lean#L15), [at1259](F36/PaperAudit/RowsC36.lean#L20), [ratio1259](F36/PaperAudit/RowsC36.lean#L23), [at1277](F36/PaperAudit/RowsC36.lean#L28), [ratio1277](F36/PaperAudit/RowsC36.lean#L31), [at1279](F36/PaperAudit/RowsC36.lean#L36), [ratio1279](F36/PaperAudit/RowsC36.lean#L39) | 24 exact moment and determinant checks on supplied arrays |
| 18 | What follows arithmetically | 17 F31 F35 pairing | [firstGap](F36/PaperAudit/Bridges36.lean#L74) | Single-prime implication inherited. Square and endpoint arithmetic checked |
| 19 | Updated endpoints | 4 5 18 | — | Rational maximization in the replay. The stronger threshold is informal |
| 20 | An eventual lower bound on the original fraction | 13 14 18 19 | — | Uniform lower endpoint on the given observation speed. Gap to the upper endpoint persists |
| 21 | The relevant dimension | F18 F32 F33 | — | Kummer and obstruction prerequisites carried as inputs |
| 22 | Why higher degrees require integral information | 21 | — | Integral group ring calculation on paper |
| 23 | Squarefree moments | 22 F31 | — | Requires spanning and valuation hypotheses. No universal nonvanishing |
| 24 | The field controlling the minimum | 21 F33 | [dimension](F36/PaperAudit/Bridges36.lean#L43), [pivot](F36/PaperAudit/Bridges36.lean#L61) | Dimension identity and simple probability bounds only. Field argument informal |
| 25 | A criterion avoiding the value of the minimum | 21 24 F34 F35 | — | Conditional limiting atom, no proof of concentration for all p |
| 26 | An absolute statistic | F18 F35 CM isogeny | — | Proposed finite Selmer counts. Arithmetic substitution needs independent review |
| 27 | Normalization | 26 twist-moment Mertens | [absoluteFactor](F36/PaperAudit/Bridges36.lean#L26) | Substitution constant formal. Analytic asymptotic on paper |
| 28 | What the averages would recover | 27 zero-line | — | Conditional mean square and one-sided converse in proof notes only |
| 29 | An alternative target | 28 18 | [jumps](F36/PaperAudit/Bridges36.lean#L35), [markov](F36/PaperAudit/Bridges36.lean#L55) | Integer jump and selection arithmetic only. Vanishing mean open |
| 30 | Verification and next step | 5 10 15 20 25 29 reports | — | 617 checked statements. Partial coverage only |
