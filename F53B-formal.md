# Lean verification record

The recorded project ran on Sprites using Lean 4.37.1 and the pinned Mathlib dependency. Use the tree from the review archive. With the indicated toolchain and the dependencies available, change into formal, run `lake exe cache get` if needed and execute `bash run.sh`. Check the recorded hashes with `sha256sum -c sources.sha256` before rebuilding. The existing dependency cache was reused. Rebuilding replaces logs.

All 48 named theorems passed together and in 48 separate type and axiom checks. For 25 the axiom list is empty. The others use only subsets of propext, Classical.choice and Quot.sound. The single-check script imports the defining module in a separate process and assigns the compiled declaration to its expected proposition. This is a type comparison, not a second proof. The ratio types are extracted from the row statements. The finite replay and Wolfram comparison are separate checks of their data.

| File | Theorems | Scope |
| --- | ---: | --- |
| Relations | 11 | Dimension and parity implications including the required inclusion, an abstract additive correction, telescoping and counting inequalities |
| Paths | 4 | Abstract reachability by sums from two images, the exact connectivity criterion, common additive translates and closing a word |
| Signs | 9 | Decay for the all-indices scalar trace test, estimates, numerical margins and conditional algebraic isolation |
| Rows A through C | 24 | Twelve explicit moment lists and twelve determinant identities and nonzero congruences |

The proof of the subsequence variant uses the paper's limit argument. The additive paths require the field and graph identifications to be supplied separately. Lean has not verified the ideal reduction, analytic integrals, character or Selmer identifications, source of the rounded integer vectors, transfer, or the entire historical paper. See Combined.lean, total.log, separate.jsonl, modules.json, expected and setup.log for the exact boundaries.
