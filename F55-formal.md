# Lean record for F55

The run used Lean 4.37.1 on the existing Sprite bsd-f27-lean-check in ~/bsd-f55/F55/formal. Toolchain, manifest, module names, sources, expected types and recorded output are included. Use a working copy with matching mathlib dependencies and cache. From formal/ run

    sha256sum --quiet -c sources.sha256
    bash run.sh

The script updates the source inventory and logs. Preserve the originals first. Combined.lean prints the dependencies of the declarations after the build. The isolated replay imports the corresponding compiled module, checks each declaration against its stored type with implicit parameters exposed and prints its axioms. This verifies exact type agreement in the given environment. The types were derived from the declaration headers. Reading the hypotheses is necessary for judging the translation. The isolated import retains dependencies of that module.

40 declarations passed both ways. Twenty-four had empty axiom lists. Sixteen used only a subset of propext, Classical.choice and Quot.sound. No admitted proofs or additional axioms were used in these sources. The child invocations and status are in separate.jsonl. setup.log identifies the installation. The initial transfer required smaller chunks and a redundant build was stopped. An unused hypothesis was removed from tripleBound before the reported build.

| Scope | What Lean checks | Outside the checked theorem |
|---|---|---|
| Levels, Gap | closeAtHit, largeEnough, sameInteger, massLimit, stableExhaustion, finiteCapture and captureCriterion | Construction of the readings and proof of the analytic error for curves |
| Gap | outerMass, deficient, signedShortfall, signedEquality, tilt | Primary decomposition, the pairing, distributional limits and occurrence |
| Gap | tripleBound, survive, separator, signedDerivative | Only scalar implications. No formal principal relation, interpolation theorem or analytic continuation |
| RowsA55 to RowsC55 | Twelve lists reduced modulo the relevant prime give the five specified residues. Twelve determinant arithmetic identities give the nonzero fourth residues | Source of lists, pairing entries, point evaluation, analytic grid and arithmetic transfer |

For captureCriterion take the increasing finite sets of elements killed by factorials. The index type for readings is nonempty. The scale dominates the index, the uniform error against its limiting readings is eventually below 1/4, and late hits require all distances below 1/2. Lean proves their equivalence to finite exhaustion with each limiting reading equal to the total cardinality. Applying this to elliptic curves still requires the informal work in Steps 1–5. There is no Lean proof of full BSD, of the full manuscript or of agreement at unbounded levels.
