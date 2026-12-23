# F38 · Claim ledger

[Manuscript](BSD-F38-Validation.pdf) · [Build](F38/README.md) · [Checks and corrections](F38-review.md)

Links point to the 90 new declarations. Each link verifies the displayed Lean type. Rows without links use paper arguments or inherited results. No end-to-end theorem of BSD is present. The dependencies column lists prior steps and outside inputs, including assumptions in implications.

| Step | Topic | Depends on | Lean declarations | Scope |
|---|---|---|---|---|
| 1 | Target and normalization | F18 F36 F37 | — | Inherited normalization, rank identity excluded |
| 2 | The part that can grow | 1 CM twist-moment | [capRange](F38/PaperAudit/Mass38.lean#L72) | Lean scalar bound, raw count imported |
| 3 | The original positive weights | 2 | — | Power series analysis in the general note |
| 4 | Excluding nonreal zeros in the strip | 1 modularity | [stripDrift](F38/PaperAudit/Fields38.lean#L165) | Lean scalar constants, paper integral |
| 5 | All large indices | 3 4 | — | Direct lower bound, no upper bound inferred |
| 6 | A large jump saturates the cap | 2 | [capEvent](F38/PaperAudit/Mass38.lean#L67) [jumpBand](F38/PaperAudit/Jump38.lean#L9) | Lean band deduction, Kummer and level growth on paper |
| 7 | Changing the measure | 3 | [growthFactor](F38/PaperAudit/Jump38.lean#L45) [expFour](F38/PaperAudit/Jump38.lean#L62) [capAverage](F38/PaperAudit/Mass38.lean#L77) | Lean scalar factors and reweighting, coefficient estimates on paper |
| 8 | Transferring concentration | 7 | [massError](F38/PaperAudit/Mass38.lean#L12) [concentration](F38/PaperAudit/Mass38.lean#L29) [tailMass](F38/PaperAudit/Mass38.lean#L52) | Lean weighted finite-sum estimates and convergence |
| 9 | Sharp dichotomy | 6 8 | [bandIndex](F38/PaperAudit/Jump38.lean#L34) [plateau](F38/PaperAudit/Jump38.lean#L17) | Lean concentration implication, arithmetic peaks on paper |
| 10 | Consequences for sparse bounds | 9 | [sparseNet](F38/PaperAudit/Jump38.lean#L40) | Lean index selection and paper summability |
| 11 | A test on three original observations | 3 5 6 | — | Necessary bounds on large gaps in the support |
| 12 | Ruling out intermediate jumps | 11 | — | Paper estimate with independent elementary check |
| 13 | Charging the far tail | 12 | [lastRatio](F38/PaperAudit/Fields38.lean#L169) | Lean ratio inequality and paper tail decomposition |
| 14 | Forcing the rank | 13 | [tripleGap](F38/PaperAudit/Fields38.lean#L173) | Lean numerical contradiction after asymptotics |
| 15 | What remains of the limit | 14 F30 | — | Conditional on existence of the three observations |
| 16 | Regulator and real period | 1 F18 point-data | [heightStep](F38/PaperAudit/Precision38.lean#L31) [arithmeticValues](F38/PaperAudit/Precision38.lean#L12) | Grid values and height map in Lean, real error on paper |
| 17 | Two independent mesh sizes | 4 16 | [mesh300](F38/PaperAudit/Precision38.lean#L16) [mesh311](F38/PaperAudit/Precision38.lean#L21) | Lean residual arithmetic, modular input and computation separate |
| 18 | Analytic error | 17 | [analyticMargin](F38/PaperAudit/Precision38.lean#L26) [fourBudget](F38/PaperAudit/Precision38.lean#L41) | Lean scalar budget, strip and rounding estimates on paper |
| 19 | Finite strict lifting | 18 F37 | [windowRatio](F38/PaperAudit/Window38.lean#L9) [newWindow](F38/PaperAudit/Window38.lean#L18) | Conditional finite bound for the central residue |
| 20 | Gap for the original average | 18 19 3 pairing | [newFloor](F38/PaperAudit/Window38.lean#L32) [smallCenter](F38/PaperAudit/Window38.lean#L36) [centerGap](F38/PaperAudit/Window38.lean#L48) | Conditional on order four and a prime support floor |
| 21 | New rows | F31 F32 F34 point-data | [at1439](F38/PaperAudit/RowsA38.lean#L12) [ratio1439](F38/PaperAudit/RowsA38.lean#L15) [at1447](F38/PaperAudit/RowsA38.lean#L20) [ratio1447](F38/PaperAudit/RowsA38.lean#L23) [at1451](F38/PaperAudit/RowsA38.lean#L28) [ratio1451](F38/PaperAudit/RowsA38.lean#L31) [at1453](F38/PaperAudit/RowsA38.lean#L36) [ratio1453](F38/PaperAudit/RowsA38.lean#L39) [at1459](F38/PaperAudit/RowsB38.lean#L12) [ratio1459](F38/PaperAudit/RowsB38.lean#L15) [at1471](F38/PaperAudit/RowsB38.lean#L20) [ratio1471](F38/PaperAudit/RowsB38.lean#L23) [at1481](F38/PaperAudit/RowsB38.lean#L28) [ratio1481](F38/PaperAudit/RowsB38.lean#L31) [at1483](F38/PaperAudit/RowsB38.lean#L36) [ratio1483](F38/PaperAudit/RowsB38.lean#L39) [at1487](F38/PaperAudit/RowsC38.lean#L12) [ratio1487](F38/PaperAudit/RowsC38.lean#L15) [at1489](F38/PaperAudit/RowsC38.lean#L20) [ratio1489](F38/PaperAudit/RowsC38.lean#L23) [at1493](F38/PaperAudit/RowsC38.lean#L28) [ratio1493](F38/PaperAudit/RowsC38.lean#L31) [at1499](F38/PaperAudit/RowsC38.lean#L36) [ratio1499](F38/PaperAudit/RowsC38.lean#L39) [at1511](F38/PaperAudit/RowsD38.lean#L12) [ratio1511](F38/PaperAudit/RowsD38.lean#L15) [at1523](F38/PaperAudit/RowsD38.lean#L20) [ratio1523](F38/PaperAudit/RowsD38.lean#L23) [at1531](F38/PaperAudit/RowsD38.lean#L28) [ratio1531](F38/PaperAudit/RowsD38.lean#L31) [at1543](F38/PaperAudit/RowsD38.lean#L36) [ratio1543](F38/PaperAudit/RowsD38.lean#L39) [at1549](F38/PaperAudit/RowsE38.lean#L12) [ratio1549](F38/PaperAudit/RowsE38.lean#L15) [at1553](F38/PaperAudit/RowsE38.lean#L20) [ratio1553](F38/PaperAudit/RowsE38.lean#L23) [at1559](F38/PaperAudit/RowsE38.lean#L28) [ratio1559](F38/PaperAudit/RowsE38.lean#L31) [at1567](F38/PaperAudit/RowsE38.lean#L36) [ratio1567](F38/PaperAudit/RowsE38.lean#L39) [at1571](F38/PaperAudit/RowsF38.lean#L12) [ratio1571](F38/PaperAudit/RowsF38.lean#L15) [at1579](F38/PaperAudit/RowsF38.lean#L20) [ratio1579](F38/PaperAudit/RowsF38.lean#L23) [at1583](F38/PaperAudit/RowsF38.lean#L28) [ratio1583](F38/PaperAudit/RowsF38.lean#L31) [at1597](F38/PaperAudit/RowsF38.lean#L36) [ratio1597](F38/PaperAudit/RowsF38.lean#L39) | Lean finite row identities, trace and weight generation separate |
| 22 | Support through 1597 | 21 F37 F31 | — | Depends on inherited arithmetic exclusion theorem |
| 23 | A single cyclic direction | F37 pairing | [lengthTest](F38/PaperAudit/Fields38.lean#L157) | Lean parity implication, presentation and norms on paper |
| 24 | Two field calculations | 23 F29 F34 F35 | [oneLineRoots](F38/PaperAudit/Fields38.lean#L38) [noLineRoots](F38/PaperAudit/Fields38.lean#L69) [pencilMinor](F38/PaperAudit/Fields38.lean#L72) [pencilEnds](F38/PaperAudit/Fields38.lean#L81) [fieldSizes](F38/PaperAudit/Fields38.lean#L161) | Lean pencil and integer data, field interpretation conditional |
| 25 | Height representatives | F18 F37 | [chordPair](F38/PaperAudit/Levels38.lean#L57) [residuePair](F38/PaperAudit/Levels38.lean#L63) | Polynomial identities in Lean, local arguments on paper |
| 26 | A slow sequence of levels | Kummer | [admitted](F38/PaperAudit/Levels38.lean#L17) [nested](F38/PaperAudit/Levels38.lean#L23) [cofinalLevels](F38/PaperAudit/Levels38.lean#L33) [costBound](F38/PaperAudit/Levels38.lean#L39) [levelSize](F38/PaperAudit/Levels38.lean#L49) | Lean factorial bounds, Kummer supplied separately |
| 27 | A direct input | F37 Hasse | — | Paper argument using lattice counts and local Euler data |
| 28 | Avoiding noncentral zeros | 27 modularity | — | Complex analytic comparison on paper |
| 29 | A subsequence criterion | 26 28 | [integerLimit](F38/PaperAudit/Recover38.lean#L9) [oneHit](F38/PaperAudit/Recover38.lean#L34) [oneHitConverse](F38/PaperAudit/Recover38.lean#L73) | Lean recovery from the three asymptotic cases, no hits established |
| 30 | Unresolved arithmetic step | 10 15 20 22 23 24 25 29 | — | Scope and priorities only |
