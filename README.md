# Birch and Swinnerton-Dyer research through F42

Andrew S. Rice · 23 December 2026 · Private research record

**Partial results. Full BSD has not been proved in this project.** The 1,187 Lean reports verify selected formal statements. Many require explicit hypotheses. There is no end-to-end Lean proof of the paper.

## What changed in F42

The [six-page supplement](BSD-F42-Validation.pdf) gives a cyclic basis for the local coefficient of the marked curve. For suitable auxiliary pairs, the trace first becomes nonzero at degree 4N, with one exceptional prime requiring 4N+4. The arithmetic value at the origin can have smaller orbit dimension. Proving dimension exactly p−4 for each remaining prime at full point rank is open. The 24 new finite tests extend through 2341. The possible displaced zeros and the absolute leading coefficient remain unresolved.

- [Step-by-step claim ledger and Lean links](F42-claims.md) · [Reading guide and cyclic argument](F42.md) · [Scope and corrections](F42-review.md)
- [Local proof](F42-tame.md) · [Coefficient review](F42-check-units.md) · [Cubic comparison](F42-local.md) · [CM review](F42-check-cm.md)
- [Analytic and general arguments](F42-general.md) · [Zero and basis review](F42-check-general.md)
- [Runnable project](F42/) · [Theorem reports](F42/total.log) · [100 separate checks](F42/separate.jsonl)
- [Research LaTeX and evidence](BSD-F42-Overleaf.zip) · [Checksums](F42-SHA256SUMS.txt) · [F42 release and checkpoint](https://github.com/mathinvent/bsd-lean-review/releases/tag/F42)
- [Earlier F41 record](F41.md) · [Earlier F40 record](F40.md)

## Rebuild from the pinned tag

Use a GitHub account with access to this repository, elan, Git and Python 3. The tag pins the exact revision. The working branch is main.

~~~bash
set -e
git clone --branch F42 --single-branch https://github.com/mathinvent/bsd-lean-review.git
cd bsd-lean-review/F42
lake exe cache get
lake build +PaperAudit
lake env lean -j2 -DwarningAsError=true Combined.lean >fresh.log 2>&1
python3 -B check-report.py fresh.log
~~~

Read the theorem statements as well as the reports. Start with [fourthCoordinate](F42/PaperAudit/Cyclic42.lean) and [Combined.lean](F42/Combined.lean). The former checks the linear argument under the indicated nilpotence and vanishing hypotheses. The passage from the arithmetic data to those hypotheses is a paper argument. The input intervals and curve classifications are also separate from the corresponding formal consequences.
