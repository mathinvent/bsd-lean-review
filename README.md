# Birch and Swinnerton-Dyer research through F43

Andrew S. Rice · 24 December 2026 · Private research record

**Partial results. Full BSD has not been proved in this project.** The 1,270 Lean reports verify selected formal statements. Many require explicit hypotheses. There is no end-to-end Lean proof of the paper.

## What changed in F43

The [six-page supplement](BSD-F43-Validation.pdf) compares the minimum valuation of a family of CM character products with the marked Selmer dimension on stated inputs. An independent elliptic-unit argument gives the minimum length of a nonzero mixed moment. The unresolved step is to prove that length is four uniformly. At most three evaluations test the fourth degree on each fixed short list. The separate finite tests reach 2539, with the next prime 2543. Absolute normalization and the general arithmetic inequalities remain open.

- [Step-by-step claim ledger and Lean links](F43-claims.md) · [Reading guide and minimum and character tests](F43.md) · [Scope and corrections](F43-review.md)
- [Local proof](F43-tame.md) · [Coefficient review](F43-check-units.md) · [Twist recovery](F43-local.md) · [CM review](F43-check-cm.md)
- [Analytic and general arguments](F43-general.md) · [Cutoff and sign review](F43-check-general.md)
- [Runnable project](F43/) · [Theorem reports](F43/total.log) · [83 separate checks](F43/separate.jsonl)
- [Research LaTeX and evidence](BSD-F43-Overleaf.zip) · [Checksums](F43-SHA256SUMS.txt) · [F43 release and checkpoint](https://github.com/mathinvent/bsd-lean-review/releases/tag/F43)
- [Earlier F42 record](F42.md) · [Earlier F41 record](F41.md)

## Rebuild from the pinned tag

Use a GitHub account with access to this repository, elan, Git and Python 3. The tag pins the exact revision. The working branch is main.

~~~bash
set -e
git clone --branch F43 --single-branch https://github.com/mathinvent/bsd-lean-review.git
cd bsd-lean-review/F43
lake exe cache get
lake build +PaperAudit
lake env lean -j2 -DwarningAsError=true Combined.lean >fresh.log 2>&1
python3 -B check-report.py fresh.log
~~~

Read the theorem statements as well as the reports. Start with [minimumCriterion43](F43/PaperAudit/Minimum43.lean) and [Combined.lean](F43/Combined.lean). The former checks the abstract minimum implication with explicit hypotheses. The CM and Selmer inputs and the identification of analytic values with torsion sums are paper arguments. See [the arithmetic sign implication](F43/PaperAudit/Interpol43.lean) for another example of the boundary between a conditional theorem and its missing arithmetic hypotheses.
