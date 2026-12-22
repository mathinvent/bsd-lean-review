# What was established

The reviewed F24 supplement has SHA-256 f7eb408d8360724b10d117d7b72536ccef994c8ce42592423fe8533effd1d3c3. Each row is a manuscript step. “Paper” means a mathematical argument on the listed inputs. The Lean column names only the formal portion. All other components in that row are outside formal coverage.

| Step | Argument and inputs | Lean scope and open issue |
|---|---|---|
|1|Paper. Kummer exactness, finite torsion, F20 height asymptotic.|localRatio checks scalar cancellation. Neither Kummer nor heights formalized.|
|2|Paper. CRT and summable product errors, torsion exhaustion.|No group or product limit formalization.|
|3|Paper. F22 split Mellin formula, modularity, Taylor expansion.|No analytic estimates formalized.|
|4|Paper. Positive correction at the trivial level.|protectedBounds proves both absolute inequalities.|
|5|Paper. Branch table and cluster criterion.|oneSample proves the abstract cluster theorem with the specified limits, eventual nonnegativity and growth. Substitution of BSD quantities is on paper.|
|6|Paper. Exponent comparison at both strict windows.|No proof that the windows occur.|
|7|Paper. Divisible abstract example and boundary.|No elliptic counterexample.|
|8|Paper. Direct sum with paired finite primary groups.|No claim the example is realized by a curve.|
|9|Paper. Count elements by order and lower-bound their contributions.|blockExchange only interchanges finite sums with supplied column totals.|
|10|Paper. Mean of reciprocals on ordinary levels.|A bounded subsequence is unknown.|
|11|Imported descent, CM actions and local indices (F18, F20, F23).|Kummer conditions and conjugation descent are absent in Lean.|
|12|Paper. Reverse class-field restriction.|zeroLocal proves the fixed-image step when one operator acts trivially on the source and has no fixed vectors.|
|13|Paper. Selmer parity, primary duality and paired factors.|generatorCriterion uses the dimension equation, parity and local loss at most one.|
|14|Paper. External CM Iwasawa specialization and maps at weight p.|evenBound checks the terminal squeeze using supplied inequalities. No uniform valuation bound or inert extension.|
|15|Computer-assisted. Two CPU paths, compiled Lean, inherited CM and prime arguments.|certificate101 checks the explicit modulus, embedding, prime and order congruences. It takes W as an integer. No kernel proof of the product or of Sha vanishing.|
|16|Paper. F23 first-prime expansion and real optimization.|Historical hankelCancel and resolvent facts do not prove the expansion.|
|17|Paper. Separation in a planar convex hull.|No formal separation proof.|
|18|Paper. Fixed finite interpolation with a late signed correction.|No formal asymptotic coefficient bound.|
|19|Paper. Uniform separation under absolute error strictly below a half.|lpDefect proves the finite dual bound given both residual estimates. The missing independent arithmetic estimate remains open.|
|20|Paper. Positive real modes including the threshold.|slowMode bounds the signed polynomial by the given mass constraints. Interpolation and the log limit are on paper.|
|21|Paper using F18 descent, 2-parity, low-order theorem and inherited F12 intervals.|Endpoint implications rechecked in exact arithmetic. No formal quadrature.|
|22|Conditional. A small polynomial would suffice and is equivalent within the windows.|No polynomial is supplied.|
|23|Paper in a larger analytic class.|markedJetRemainder checks an exact polynomial remainder identity in the first case.|
|24|Paper. Real simple-root persistence.|markedTwoRootModel checks the displayed example and signs. No global zero theorem in Lean.|
|25|Paper. Exponential versus rational tails and uniqueness from gamma poles.|Does not settle the actual marked coefficient.|
|26|Definition and paper convolution calculation.|No Mellin transform proof in Lean.|
|27|Paper using modularity and fixed-strip growth.|The uniform contour and tail integral are outside formal coverage.|
|28|Paper. Moving residue and Cauchy bounds.|tailBudget proves the finite geometric majorant given termwise bounds.|
|29|Paper. Second rank-free statistic and ratio limit.|The [1/2,2] comparison remains to be proved independently.|
|30|Record of open implications.|No declaration proves either formulation of BSD.|
