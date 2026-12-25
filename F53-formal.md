# F53 formal record

Lean 4.37.1 and Mathlib v4.37.1 on the existing Sprite. In this directory use the pinned toolchain, fetch the pinned dependencies and cache if needed, then run `bash run.sh` in a copy. The script records hashes, builds PaperAudit, runs Combined.lean with warnings as errors and checks each expected proposition in its own Lean process. The pinned sources and expected types are included. The unused historical helper tools/expected52.py is retained only because it was present in the hashed environment. Use the supplied expected directory and modules.json.

- Lower.lean checks eight statements on limits, dyadic bounds, the arithmetic gap, upper budget and strict decrease.
- Signs.lean checks twelve statements on error intervals, failure, scalar constants, mismatch thresholds, length and depth, and the integer gap. Variables in these theorems are abstract.
- RowsA53.lean and RowsB53.lean check eight supplied moment vectors and eight expanded determinant congruences using Moments.lean. The determinant expressions are generated with the rows and independently compared with Python and Wolfram results. Testing expected types guards against a statement change. It does not independently derive the expressions.
- 36/36 statements passed in both runs. The 16 row statements have empty axiom lists. The remaining dependencies are subsets of propext, Classical.choice and Quot.sound. No placeholders, project axioms, native decision or unsafe proofs were used.

Read setup.log, build53.log, total.log and separate.jsonl. The latter contains the proposition and dependency list for each check. Logs from developing the proof are included. Check sources.sha256 before rerunning. A clean dependency build can take substantial time.

The analytic interchange and tails, the local and global arithmetic, all external number-theoretic inputs, identification of the vectors with modular symbols, support transfer and the BSD conclusions remain outside the Lean proof. The paper contains no claim that these 36 statements cover every argument.
