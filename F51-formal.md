# F51 · Lean verification boundary

The existing bsd-f27-lean-check Sprite ran Lean 4.37.1 in ~/bsd-f51/F51/formal with the pinned Lake and mathlib environment. The six new modules were built in stages over the moments helper and aggregated. Combined.lean completed with warnings treated as errors. All 45 declarations were checked again individually. The source hashes generated on the Sprite matched the recovered files. See setup.log, v1.log, cmp1.log, AB.log, CD.log, build51.log, total.log, separate.jsonl, separate.log, stage.ok and sources.sha256.

Run `bash run.sh` in this directory with those dependencies installed. Python 3 is required. The isolated checker imports the defining module in a new Lean process, confirms that the expected type is a proposition, checks the named declaration against that type and checks its axiom report. The type list can be regenerated from the adjacent checks directory with tools/expected51.py. General statements were specified by hand. Row types are generated separately from the integer vectors and matrices. This tests the chosen inputs and does not independently establish their provenance.

| Module | Verified scope |
|---|---|
| Volume | Two finite sum bounds, a count of multiples, a real limit sandwich, conversion of a positive exponential bound to a log bound, and a quadratic identity |
| Comparison | Untwisting and two-digit divisibility, reduction of a primary torsion module to its first layer under the no-lift hypothesis, the real window and a convergent sequence test, the difference identity and five integer comparisons |
| RowsA51 through RowsD51 | 16 five-moment equalities and 16 determinant, fourth-residue and nonvanishing conjunctions, using kernel decisions |

The 32 row declarations have empty axiom lists. The other 13 use only subsets of propext, Quot.sound and Classical.choice. No admissions, custom axioms or native decision procedures occur in the proof sources. The recurrence lemma assumes convergence along a chosen sequence satisfying the window. It does not establish the existence of that sequence.

These checks leave the height and Mellin asymptotics, arithmetic Selmer and local field identifications, index theorem, zero count, numerical enclosures, arithmetic transfer, and all open estimates outside the formal proof. The first-layer and real-variable code does not prove BSD.
