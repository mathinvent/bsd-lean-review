# Birch and Swinnerton-Dyer research through F48

Andrew S. Rice · Private review copy · 24 December 2026

**Full BSD remains unproved in this project.** Lean on Sprites checked 1,811 selected statements, including 115 new statements. The [claim ledger](F48-claims.md) links each addition to its source and identifies the assumptions and gaps. The historical manuscript has partial formal coverage.

## What changed

For a given curve the proposed order can be selected without first computing a basis for the entire Mordell–Weil group. Under standard effectiveness inputs, any failure of full BSD would have a finite witness. Passing every test requires an unbounded family of comparisons. No finite stopping rule for success is known here.

[Prime48.lean](Prime48.lean) proves that one prime power per prime suffices for the abstract torsion group criterion. [Witness48.lean](Witness48.lean) connects the group counts with rank, rounding and the leading term under two explicit implications of the regulator bound. The heights, analytic estimates and specialization to elliptic curves are paper arguments.

For $y^2=x^3-7585x$ the 32 additional moment calculations reach 3823. On the inherited arithmetic and analytic inputs the nested test passes for factorial indices 537 through 3832. The next prime is 3833. Uniform prime control, exact second-coefficient vanishing and the exact fourth-coefficient formula remain unresolved.

## Review and reproduce

- [Six-page supplement](BSD-F48-Validation.pdf) · [TeX](F48-manuscript.tex) · [Proof notes and scripts](BSD-F48-Overleaf.zip)
- [Detailed witness argument, assumptions and next priorities](F48.md) · [Scope of each claim](F48-claims.md) · [Corrections and limitations](F48-review.md)
- [Ordinary levels](F48-general.md) and [arithmetic review](F48-check-general.md)
- [Persistent inequalities](F48-analytic.md) and [analytic review](F48-check-analytic.md)
- [Conditional order ideal](F48-anchor.md) and [trace and norm review](F48-check-anchor.md)
- [Complete pinned Lean project for the selections](BSD-F48-Review.zip) · [Combined types](F48-Combined.lean) · [Axiom reports](F48-Combined.log) · [Checksums](F48-SHA256SUMS.txt)

Run the following commands in a checkout with Python 3.10 or later and elan. The first command checks the archived records. The second downloads the pinned dependencies and checks the combined statements in Lean.

~~~bash
python3 -B F48-replay.py --audit-only
python3 -B F48-replay.py
~~~

For separate checks of all 115 additions, extract the review archive and run the following commands in its F48 directory.

~~~bash
lake exe cache get
bash run.sh
python3 -B check-report.py total.log
~~~

The 15 new modules are exposed here for direct line references. The review archive includes the 214 earlier modules, all 15 additions, the Lake project, individual types and replay tools. Earlier directories are historical. Paths in the research notes refer to the extracted research archives.
