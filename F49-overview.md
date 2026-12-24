# F49 · Paired descent and the full leading term

Andrew S. Rice · 24 December 2026

**Partial results. Full BSD remains open in this work.** The first Selmer count sharpens the depth needed in the paired model. A shared sample detects a fixed local defect in at least half of a balanced family. On the marked curve, a new average of ordinary normalized Selmer sizes is robust under a growing cap and a vanishing fraction of missing entries. An independent bound on this average would settle the group part. No proof of the exact leading coefficient or universal success is supplied.

## Reading order

1. Start with the seven current pages of main.tex. The appendix reproduces the six F48 pages with historical numbering. For the next attack see records/progress.md. The authoritative scope is in records/claims.tsv and records/errata.md.
2. The primary proof notes are records/universal49.md, analytic49.md, arithmetic49.md and finite49.md. The final comparison uses the improvement in referee/mask-review.md. The analytic constants are sharpened in Step 17. Consult the numerical and toric reviews before using the conditional rows. F48 results and references appear under history/.
3. For actual Lean coverage, see formal/README.md, formal/total.log, formal/separate.jsonl and formal/mean.log. There are 81 main results and three elementary supplementary statements. Historical statements are excluded from this count. The fresh run used the existing bsd-f27-lean-check Sprite under bsd-f49/F49/formal.
4. Development drafts, the sequential record, intermediate tests and four cumulative reviews appear in editions/, records/lineage.jsonl, research/ and referee/. The U.S. date is the project date. Checkpoint only additions include the previous archive, release inventory and compiled paper. No auxiliary installation or previous ZIP is needed to compile the current paper.

## Reproduction from a clean extraction

Use pdfLaTeX on main.tex twice, or use latexmk. Run the following with Python 3 and assertions enabled. The first command checks stored evidence, recomputes the local matrices and tests the reported margins. The second also rebuilds every rounded vector from the raw sums. Both use recorded Lean outputs.

```sh
python3 -B checks/audit.py
python3 -B checks/audit.py --cached
```

To repeat the heavy Gaussian computation, work in a separate copy so the recorded outputs remain intact. The code uses GNU C++17 on a 64-bit Linux system with OpenMP and 128-bit integer support.

```sh
cd checks/tame
g++ -O3 -fopenmp -std=c++17 -ftrapv sum.cpp -o sum
OMP_NUM_THREADS=7 python3 -Bu run.py >fresh.txt
cmp fresh.txt answer.txt
cd ..
python3 -B ratio.py >fresh-ratio.txt
cmp fresh-ratio.txt ratio.log
python3 -B finite.py
```

The Wolfram Language input is checks/wolfram.wl. Compare its pairs in order with checks/wolfram.log. The generator checks/make_finite.py rebuilds the eight Lean array sources from the evidence. The review archive contains the standalone Lean project and selected finite evidence. Use the Overleaf or checkpoint archive for checks/audit.py, raw sums, earlier records and the full source tree. See formal/README.md to rebuild the proofs. The full checkpoint includes earlier work recursively. Hashes protect inventory integrity only.
