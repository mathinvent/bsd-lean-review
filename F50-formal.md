# F50 · Verification boundary

The existing bsd-f27-lean-check Sprite ran Lean 4.37.1 and Lake in ~/bsd-f50/F50/formal. setup.log identifies the toolchain. The aggregated module build, Combined.lean with warnings treated as errors, and 92 separate Lean checks succeeded. The project is pinned by lean-toolchain, lakefile.toml and lake-manifest.json. The run used the existing dependency cache. The project modules were built in stages and then aggregated. Source hashes were recomputed in the Sprite and checked on the recovered files.

Run `bash run.sh` here with the pinned environment and mathlib cache. The scripts require Python 3. Each entry in modules.json maps a proof to its module. tools/isolate.py imports only that module in a separate Lean process, checks the expected expression is a proposition, applies the named declaration at that type and checks its axiom list. tools/expected50.py records the general types manually and constructs finite targets from the stored vectors and matrices. It can regenerate these files from the adjacent checks/ directory. Combined.lean prints the axiom lists after importing all modules. The independent process tests and the combined log agree. 81 lists are empty. The remaining 11 contain only propext, Quot.sound or Classical.choice. No admissions, added axioms or native decision procedures occur in the project proof sources.

| Scope | What was checked |
|---|---|
| Steps 2, 5, 7 | Natural-number edge inequality, cross-multiplied monotonicity in the integer model, and cancellation in the jump argument |
| Steps 6–10 | Rotation as an integer recurrence, preservation of its norm up to scale, residue invariant, imaginary nonvanishing and the scalar loss identity over integers |
| Steps 12–16 | A depth recurrence, the scaled lattice equivalence over a commutative ring with an endomorphism fixing p, and the final polynomial congruence identity |
| Step 17 | Two final integer comparisons for the finite certificate |
| Step 20 | 40 lists of five binomial moments and 40 determinant, fourth-residue and nonzero conjunctions by kernel reduction |

The lattice proof is for X=p x and Y=p y in the integral coordinates. Its generator shape, invertibility and the fixed element are hypotheses. In the application one uses k=5. The code does not prove the global class-group statement, logarithm filtration, analytic continuation, error estimates, group limits, full BSD, or the implication from residues to Selmer orders. The analytic upper sum and its inputs are checked separately by Python.

The exploratory logs tr.log through tr4.log are retained for traceability. tr.log has a module warning and tr3.log contains the repaired successor rewrite. The final evidence is build50.log, total.log, separate.jsonl, separate.log, stage.ok and sources.sha256. Historical records are outside this count.
