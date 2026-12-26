# Lean verification for F54

Sprites machine bsd-f27-lean-check, working directory ~/bsd-f54/F54/formal. Lean 4.37.1 with recorded lock file and matching existing mathlib packages. Use a copy of this directory in a matching Lean environment. Obtain the locked dependencies and mathlib cache, then run `bash run.sh`. The final build uses cached modules. Individual records are rows.log, arith2.log and sign1.log.

Combined.lean imports the modules together and queries the axioms of all 41 selected declarations. tools/isolate.py separately imports each relevant module, checks the proposition against expected/<name>.type, applies the declaration to it and queries its axioms with warnings treated as errors. Expected statements were derived from theorem headers, so this tests agreement and reproducibility. The match to the paper needs human review. All 41 entries of separate.jsonl passed. 25 returned no axioms and the rest used subsets of propext, Classical.choice and Quot.sound. Project sources introduce no new axioms, placeholders or native_decide.

* Arithmetic.lean checks 10 local implications concerning fibres, the common multiplier, projection, cancellation, costs and window inequalities.
* Signs.lean checks 7 implications and margins. In particular zeroOfBoundedRise proves that a positive limiting B with vanishing successive residuals forces zero displacement. Convergence and positivity are hypotheses. The log-concavity input to ratioDecreases is a hypothesis.
* RowsA54 through RowsC54 check 12 moment vectors and 12 explicit determinant and residue calculations. The data are already reduced. Moments.lean contains the recursion.

The formal scope excludes the field and height constructions, the uniform criterion as a whole, marked descent, the sign and oldform proofs as a whole, derivation of the input arrays and BSD.

The first arithmetic build used an incompatible prime-divisibility lemma, replaced by applying prime divisibility to a product. In the isolated type harness unused hypothesis names triggered errors. Prefixing them also changed a numeric literal 356 in one expected statement for 4909. Restoring that literal and rerunning all checks resolved both problems. Final proofs and statement files are pinned in sources.sha256.
