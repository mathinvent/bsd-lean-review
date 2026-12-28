# Birch and Swinnerton-Dyer research record

**Andrew S. Rice · Through F59 · 27 December 2026**

[Public Lean archives](#public-lean-archives) · [Reproduce the checks](#reproduce-the-lean-checks) · [Research timeline](#research-timeline) · [All releases](https://github.com/mathinvent/bsd-lean-review/releases)

For an elliptic curve over the rationals, does the order of vanishing of its $L$-function at $s=1$ equal the rank of its rational points? Does the first nonzero Taylor coefficient equal the value predicted by the Birch and Swinnerton-Dyer formula?

**Full BSD remains unproved in this work.** The papers contain reductions, conditional arguments and finite computations. Lean checks selected statements with their hypotheses.

## Where F59 leaves the problem

Two supplements start from [F58](F58.md). They use different tests for the leading coefficient and share some finite computations.

| Supplement | What to examine | What remains open in this work |
| --- | --- | --- |
| [F59-Signed](F59-Signed.md) · [paper](BSD-F59-Signed-Validation.pdf) · [one-page audit](BSD-F59-Signed-Audit.pdf) | Steps 5 and 12 study signed logarithmic means. Steps 13–15 reduce the test to an approximate congruence at one index per selected modulus. | Produce arbitrarily large successful indices for every curve by an arithmetic argument independent of the desired leading term. |
| [F59 residual](https://github.com/mathinvent/bsd-lean-review/releases/tag/F59-residual) · [paper](https://github.com/mathinvent/bsd-lean-review/releases/download/F59-residual/BSD-F59-Residual.pdf) · [comparison](https://github.com/mathinvent/bsd-lean-review/releases/download/F59-residual/BSD-F59-Comparison.md) | The supplement studies separation by residues and interpolation from higher integer samples. Its comparison identifies the external inputs. | Relate the chosen embeddings to arithmetic maps and establish the required normalized comparison. The external argument has not been independently verified here. |

For the **marked curve** $y^2=x^3-7585x$, the finite calculations reach prime **5441**. Under the inherited transfer and exclusion hypotheses, **5443** is the first unresolved prime on this route. Exact order four at the center and the fourth-coefficient identity remain open in this argument.

## Public Lean archives

Both Sprites serve read-only downloads without sign-in. Select a project on either page or download the complete snapshot. To rerun Lean, use your own machine or an isolated development environment.

| Browse on Sprites | Download | Project folders | Lean files | Index and hashes |
| --- | --- | ---: | ---: | --- |
| [Earlier projects through F26](https://mathinvent-lean-verification-b5abr.sprites.app/) | [BSD-Lean-Early.zip](https://mathinvent-lean-verification-b5abr.sprites.app/BSD-Lean-Early.zip) | 156 | 1,473 | [Manifest](https://mathinvent-lean-verification-b5abr.sprites.app/manifest.json) · [Checksums](https://mathinvent-lean-verification-b5abr.sprites.app/SHA256SUMS.txt) |
| [F27 through both F59 projects](https://bsd-f27-lean-check-b5abr.sprites.app/) | [BSD-Lean-F27-F59.zip](https://bsd-f27-lean-check-b5abr.sprites.app/BSD-Lean-F27-F59.zip) | 35 | 2,959 | [Manifest](https://bsd-f27-lean-check-b5abr.sprites.app/manifest.json) · [Checksums](https://bsd-f27-lean-check-b5abr.sprites.app/SHA256SUMS.txt) |

The [GitHub mirror](https://github.com/mathinvent/bsd-lean-review/releases/tag/lean-archive-2026-12-27) includes both ZIPs and [their SHA-256 hashes](https://github.com/mathinvent/bsd-lean-review/releases/download/lean-archive-2026-12-27/BSD-Lean-SHA256SUMS.txt). The 4,432 Lean files include repeated runs, exploratory files and earlier versions. The saved reports contain 10,692 accepted and 15 rejected records, counting repeats. For example, two recorded runs of the same 36 signed declarations account for 72 entries.

## Reproduce the Lean checks

Use Bash on Linux with Git, curl, unzip, GNU `sha256sum`, Python 3.10 or newer and [Lean via elan](https://lean-lang.org/install/). Make sure `lean` and `lake` are on your path. Run each example in a **fresh directory**. Inspect the Lake configuration and scripts before running them. Keep each project’s `lean-toolchain` and `lake-manifest.json` where supplied. Running `lake update` can change the dependencies.

### A small example from the early archive

This example builds a single module using Lean 4.37.0. It does not need Mathlib.

```bash
set -euo pipefail
base=https://mathinvent-lean-verification-b5abr.sprites.app
curl -fsSLO "$base/bsd-593d-core.zip"
curl -fsSLO "$base/SHA256SUMS.txt"
grep '  bsd-593d-core.zip$' SHA256SUMS.txt | sha256sum -c -
unzip -q bsd-593d-core.zip
cd bsd-593d-core
lean --version
lake build PaperAudit.PacketAD
lake env lean -DwarningAsError=true All.lean
```

Expect a successful build and **12 axiom reports**. Open `All.lean` to compare the types with the proofs in `PaperAudit/PacketAD.lean`. For example, trace `PacketAD.depthDecay` from its hypotheses to its conclusion. The default build alone omits this example’s explicit checks.

### Replay both F59 supplements

Use the **named release assets** below. The Sprite snapshots preserve source and selected reports. The release packages also contain the isolation scripts and expected types. For a quick source comparison, the individual Sprite ZIPs are [signed](https://bsd-f27-lean-check-b5abr.sprites.app/bsd-f59-signed.zip) and [residual](https://bsd-f27-lean-check-b5abr.sprites.app/bsd-f59.zip). Keep the two projects in separate directories because both use `PaperAudit` and the `F59` namespace.

```bash
set -euo pipefail
base=https://github.com/mathinvent/bsd-lean-review/releases/download
curl -fsSL "$base/F59-Signed/BSD-F59-Signed-Review.zip" -o signed.zip
curl -fsSL "$base/F59-residual/BSD-F59-Residual-Overleaf.zip" -o residual.zip
echo 'ea97ec8ebc13f7d9e8f5e68492af822d7225deac42a9f4aec22fc19915ac4917  signed.zip
9f77f320d19b80ec555d13749a6cc6c74decf947dea0f36fc17378e439d227e3  residual.zip' | sha256sum -c -
unzip -q signed.zip 'rounds/F59-Signed/formal/*' -d signed
unzip -q residual.zip 'formal/*' -d residual
```

Both packages specify Lean **4.37.1** and Mathlib revision `58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf`. From the directory containing `signed/` and `residual/`, run the following. The first build needs network access to fetch missing dependencies. If the pinned packages and compiled dependencies are already available, you can omit `lake exe cache get`.

```bash
set -euo pipefail
for project in signed/rounds/F59-Signed/formal residual/formal
do
  (
    cd "$project"
    lean --version
    mv separate.jsonl archived.jsonl
    mv total.log archived-total.log
    if test -f stage.ok; then mv stage.ok archived.ok; fi
    lake exe cache get
    bash run.sh
    grep -Fx PASS stage.ok
    wc -l separate.jsonl
    diff -u archived-total.log total.log
    diff -u archived.jsonl separate.jsonl
  )
done
```

| Expected fresh output | Accepted declarations | No axioms reported | Scope |
| --- | ---: | ---: | --- |
| F59-Signed | 36 | 25 | 24 supplied-data checks and 12 auxiliary statements on grids, inequalities and arithmetic bounds |
| F59 residual | 34 | 24 | 24 supplied-data checks and 10 elementary implications or calculations |

A successful exact replay gives `PASS` for each project and no differences. If it stops, read `build59.log`, `total.log`, `separate.log` and `separate.jsonl` in that project. Distinguish an output-format change from a change in a proposition, its acceptance or its axioms. Report the two rows separately because their finite computations overlap.

### What the commands establish

1. `lake build +PaperAudit` compiles the imported modules. In these two F59 projects, `Combined.lean` asks Lean to print each declaration’s transitive axioms.
2. `tools/isolate.py` starts a fresh Lean process per declaration, imports the named module, checks its proof against the supplied `expected/*.type` and treats warnings as errors. Inspect `accepted`, `exit_code`, `expected_type` and `axioms`. The permitted foundational axioms are `propext`, `Classical.choice` and `Quot.sound`.
3. Compare the hypotheses and normalization in the paper with the actual Lean type. For instance, find `F59.diagonalHit` in `PaperAudit/Diagonal.lean`, read `expected/diagonalHit.type`, then compare Step 14 with the [formal scope](F59-Signed-Lean.md) and [claim ledger](F59-Signed-claims.tsv). Here Lean assumes convergence of the two sequences, eventual positivity of the tolerance and a condition on integer limits. The arithmetic application must supply those hypotheses. Since the expected types were derived from the statements, a reviewer must also check the translation from paper to Lean.

The [F59-Signed replay records](F59-Signed-Lean.jsonl), [review ZIP](BSD-F59-Signed-Review.zip) and [checksums](F59-Signed-SHA256SUMS.txt) support a line-by-line comparison. For the residual supplement use `formal/README.md` and `records/progress.md` in the full Overleaf ZIP. Download the named residual asset directly. Its tag alone points to the earlier repository tree.

### Reproduce another round

- **Working snapshots.** Unpack the outer ZIP, open `index.html`, then unpack one project ZIP. Read `READ-FIRST.md` and find the applicable `lean-toolchain` and Lake file. Some folders contain several projects or experiments with missing shared inputs. `SOURCE-FILES.tsv` lists source hashes and original filesystem times. `RECORDED-CHECKS.jsonl`, when present, records prior runs.
- **F59 from Sprites.** For a source-only check, enter `bsd-f59-signed/F59/formal` or `bsd-f59/F59/formal`, then run `lake exe cache get`, `lake build +PaperAudit` and `lake env lean -DwarningAsError=true Combined.lean` in order. This prints axioms and skips the separate type checks. Use the release packages above for the full replay.
- **F2–F23.** Download `BSD-F23-Sources.zip` from [F23](https://github.com/mathinvent/bsd-lean-review/releases/tag/F23). At its root read `REVIEW.md` and `history/README.md`. Run `python3 -B replay.py --records-only` to inspect saved evidence. Run `python3 -B formal/rebuild.py` for a fresh F23 Lean build. The [earlier inventory](prior-lean.md) and [historical declarations](Historical-claims.jsonl) distinguish the 858 stored F2–F22 records from F23’s 25 declarations.
- **F24–F48.** Follow each release’s build guide. [F32](F32/README.md) gives a pinned cumulative replay for F23–F32, including the exact types and the report comparison. [F47](F47/PaperAudit) has modules on GitHub. Its complete checkpoint is inside the [F48 checkpoint](https://github.com/mathinvent/bsd-lean-review/releases/tag/F48) at `previous/BSD-F47-Checkpoint.zip`.
- **F49–F58.** Use each round’s review package and its formal instructions. For [F58](F58.md), which builds on [F57](https://github.com/mathinvent/bsd-lean-review/releases/tag/F57), see the [paper](BSD-F58-Validation.pdf), [progress](F58-progress.md), [claims](F58-claims.tsv), [formal limits](F58-formal.md), [review ZIP](BSD-F58-Review.zip), [Overleaf sources](BSD-F58-Overleaf.zip) and [checksums](F58-SHA256SUMS.txt). For F58 the 40 checks cover auxiliary implications, inequalities and finite identities. The prefixed Lean files at repository root are reading copies. The extracted projects preserve import paths.

## Research timeline

[Early manuscripts](#from-the-first-models-to-the-rank-two-manuscripts) · [A2 and B1](#parallel-a2-and-b1-studies) · [F1–F22](#f1-through-f22) · [F23–F59](#github-record-from-f23-through-f59) · [Generate the project index](#check-the-dates-and-source-files-yourself)

**How to read the dates.** All dates below are in 2026. The preliminary study uses draft dates. The R rounds use saved manuscript milestones in UTC. A2, B1 and the early F rounds use available source times in UTC. The release table uses GitHub’s release times in UTC, except where a commit is identified. The date printed on a manuscript can be a day earlier. A file time may reflect a copy or restoration. None of these dates establishes when an idea was first conceived.

R52, A2.52 and F52 belong to different sequences. Some early revisions share a manuscript or survive only as references in later work. The earliest dated project in the public snapshots is [R592D](https://mathinvent-lean-verification-b5abr.sprites.app/bsd-592d.zip), and this repository’s release sequence begins at F23. There is no separate public download for every early revision.

### From the first models to the rank-two manuscripts

| Date | Record | Question, method and outcome |
| --- | --- | --- |
| Sep 20–24 | Preliminary model and transfer audit | A symbolic prime-pair series failed the first-coefficient test. Its coefficient was zero where the elliptic $L$-series requires one. The audit rejected the proposed transfer to BSD. |
| Nov 26 | Initial CM study through R6 | The study of curves with complex multiplication (CM) began with $y^2=x^3-17x$ and auxiliary twists by $-111$ and $-263$. Cyclotomic coefficients at 5 and 37, heights and numerical bounds addressed the real leading quotient. |
| Nov 27 | R7–R13 | A companion curve and a real cubic field gave tests for individual primary components of the Tate–Shafarevich group. |
| Nov 28–30 | R14–R39 | The work moved to cyclic quintic fields of conductors 181 and 281, Cassels–Tate pairings, 2-isogeny descent and a compositum involving conductor 331. |
| Dec 2 | R40–R48 | Higher descent and lifts of marked classes tested which local data survived passage to larger fields. |
| Dec 3 | R49–R65 | Two explicit points entered the rank calculation across 64 intermediate fields. R52 separated rank evidence from the leading-term question. R65 tracked the 2-primary group across 384 fields. |
| Dec 4–6 | R66–R78 and journal draft | A two-prime Frobenius collision limit isolated potential obstruction primes. An independent bound was still required. |
| Dec 10 | R79–R108 | Selmer averages, complementary minors, ray classes and three-twist tests supplied several routes to rank bounds. |
| Dec 11 | R109–R184 | Finite exclusions and 13-primary comparisons left integrality of the real leading quotient open. |
| Dec 12 | R185–R266 | Anticyclotomic norms and traces gave a comparison criterion. The record also examined 42 rank examples involving 3-isogenies. |
| Dec 13 | R267–R592B | Grouped revisions developed trace points, signs, CM periods and height tests. The final independent point and the divisible obstruction remained issues in this sequence. |
| Dec 14–15 | R592C–R593W1 | Sign changes and precision bounds for the parameters 6497 and 7585 sharpened the distinction between central orders two and four. The [R593D example](#a-small-example-from-the-early-archive) comes from this period. |

### Parallel A2 and B1 studies

These studies pursued the marked curve and the general question over the rationals in parallel. For the marked family the equation is $y^2=x^3-Dx$. In particular, $D=7585$ and $D=7585^2$ specify different curves.

| Date | Record | Development |
| --- | --- | --- |
| Dec 15 | A2.01–A2.10 and B1.01–B1.20 | A2 studied signs and point classes. B1 examined 13-adic limits, Kummer calculations, Smith forms and normalization. The two sequences overlap. |
| Dec 15 | A2.11–A2.18 | Signed cyclotomic norms, local lifts and modular paths connected the two marked examples with central derivatives. |
| Dec 16 | A2.19–A2.32 | Moment identities and modular symbols near cusps led to integer tests requiring success at unbounded indices. |
| Dec 17 | A2.33–A2.49 | The height and prime tests compared algebraic and analytic ranks. A2.42 left a rounding threshold unresolved. A2.48 distinguished positive weights from the signed coefficients being averaged. |
| Dec 18 | A2.50–A2.58, including A2.51b | Moment determinants exposed a problem with inferring independence from varying multiples. Second descent, cubic fields, twists and Cassels–Tate pairings followed. |
| Dec 19 | A2.59–A2.66 | The work compared heights and precision under splitting, then studied Hecke projections, 2-isogeny descent, local Selmer groups and cyclotomic data at 13 and 17. |
| Dec 20 | A2.67–A2.77 | Traces, orbit bounds, parity and four-point signed convolution addressed cancellation. The A2.77 enclosure for the second derivative still contained zero. It could not decide between orders two and four. |

Use the [early manifest](https://mathinvent-lean-verification-b5abr.sprites.app/manifest.json) to find the corresponding projects. For example, `bsd-a230-dec16.zip` contains work through A2.36. The transition to F1 and F2 shares [the A2.77 project](https://mathinvent-lean-verification-b5abr.sprites.app/bsd-a277-formal.zip).

### F1 through F22

Dates here follow the early source records in UTC. [F23’s source bundle](https://github.com/mathinvent/bsd-lean-review/releases/download/F23/BSD-F23-Sources.zip) provides a historical index for F2–F22. Its `previous/` directory preserves the nested checkpoints back through F3, which includes the F2 paper and source.

| Date | Round | Main development |
| --- | --- | --- |
| Dec 21 | F1 | The focus shifted to the full formula. The marked basis, fourth derivative and 5-primary component were studied with rank equality taken as an external input. |
| Dec 21 | F2 | The paper treated 5, 37 and 41 and bounded the normalized quotient close to one. Exact equality remained open. |
| Dec 21 | F3 | Selmer localization tests identified what fixed division fields can miss. |
| Dec 21 | F4 | Signed local data in a 3-isogeny descent exposed a loss of sign at repeated discriminant factors. |
| Dec 21 | F5 | Eight signed Selmer tests addressed the 43-primary obstruction and a quotient of a point field. |
| Dec 21 | F6 | A cubic point and six layers of signed symbols entered the study of rank and the 3-primary group in a cyclotomic tower. |
| Dec 21 | F7 | Four local tests left the complex identity open. F7 corrected F6’s summary of the earlier unit argument in F2. |
| Dec 21 | F8 | Moving congruence classes and rational cusps gave a modular-symbol approach to recovering the coefficient. |
| Dec 21 | F9 | A lattice index over the Gaussian field clarified the arithmetic scale of the fourth derivative. |
| Dec 21 | F10 | Seven division towers gave local tests. Numerical proximity still required an exact separation argument. |
| Dec 21 | F11 | Height calculations and leading units linked cyclotomic rank bounds to recovery of the fourth derivative. |
| Dec 22 | F12 | Signed prime sums and Selmer growth in two directions distinguished finite primary calculations from analytic rank. |
| Dec 22 | F13 | Four points, finite twists and a relative comparison in six towers led to a prime-sum test for central order four. |
| Dec 22 | F14 | Finite blocks of good primes gave limiting tests for analytic rank. The marked lower bound remained open. |
| Dec 22 | F15 | Two averaged rank tests isolated the contribution from squares of primes in the CM case. |
| Dec 22 | F16 | A conditional signed inequality held on a finite interval. The height comparison and unbounded estimate remained open. |
| Dec 22 | F17 | Signed translations and remainder bounds refined the marked-curve test. |
| Dec 22 | F18 | A basis audit and finite-kernel criterion addressed the leading coefficient without assuming the analytic order. |
| Dec 22 | F19 | The 3-primary descent and Gaussian construction included an integer quotient calculation and a separate transfer problem. |
| Dec 22 | F20 | Inert-prime descent gave finite tests and a conditional density criterion. |
| Dec 22 | F21 | Residue distributions, short prime sums and sparse tests included certificates at 31, 43 and 47. |
| Dec 22 | F22 | Selmer densities, prime powers and determinant approximation added tests at 59, 67, 71, 79 and 83. |

### GitHub record from F23 through F59

Each round links to its release, except F47, which links to the last module commit. The [commit history](https://github.com/mathinvent/bsd-lean-review/commits/main/) preserves the individual changes. Ranges of prime exclusions below depend on the arithmetic hypotheses of the corresponding paper. The timeline records revisions and corrections as they occurred.

| UTC date and time | Round | Main development |
| --- | --- | --- |
| Dec 22 22:20:00 | [F23](https://github.com/mathinvent/bsd-lean-review/releases/tag/F23) | The first repository release collected the manuscript, 25 Lean declarations, 11 compiled calculations and earlier records. It separated prime tests from the general Selmer and height comparison. |
| Dec 22 23:02:33 | [F24](https://github.com/mathinvent/bsd-lean-review/releases/tag/F24) | Local dimensions and a rank comparison led to a single test for the full formula. Two C++ methods checked the Lean calculation at 101. |
| Dec 22 23:41:19 | [F25](https://github.com/mathinvent/bsd-lean-review/releases/tag/F25) | Primary layers and a one-sided rank certificate reduced the question to a growth estimate. |
| Dec 23 00:38:55 | [F26](https://github.com/mathinvent/bsd-lean-review/releases/tag/F26) | Block cancellation bounded partial sums on failure. The signed lower bound for the marked curve covered a finite range. |
| Dec 23 01:57:09 | [F27](https://github.com/mathinvent/bsd-lean-review/releases/tag/F27) | Modular-symbol fourth moments tested 21 primes from 103 to 211. The direct criterion still needed a uniform bound. |
| Dec 23 02:54:21 | [F28](https://github.com/mathinvent/bsd-lean-review/releases/tag/F28) | Cyclotomic Selmer calculations and a sign criterion extended the marked tests through 263. |
| Dec 23 04:45:45 | [F29](https://github.com/mathinvent/bsd-lean-review/releases/tag/F29) | Signed heights gave relative leading-term comparisons in 38 cyclotomic towers. The absolute coefficient remained undetermined. |
| Dec 23 05:25:51 | [F30](https://github.com/mathinvent/bsd-lean-review/releases/tag/F30) | The relative comparison grew to 52 towers alongside bounds on primitive Selmer groups. |
| Dec 23 06:13:27 | [F31](https://github.com/mathinvent/bsd-lean-review/releases/tag/F31) | Simultaneous descent and tame prime calculations extended the marked tests through 1009. |
| Dec 23 16:08:10 | [F32](https://github.com/mathinvent/bsd-lean-review/releases/tag/F32) | Two auxiliary primes and higher cyclotomic coefficients entered the descent. The tame calculation at 1013 added a finite check. |
| Dec 23 17:01:06 | [F33](https://github.com/mathinvent/bsd-lean-review/releases/tag/F33) | Signed quadratic twists linked real and local height determinants. The proposed support argument still required arithmetic input. |
| Dec 23 17:41:58 | [F34](https://github.com/mathinvent/bsd-lean-review/releases/tag/F34) | The Step 30 lower bound was related to primary support. Step 29 isolated a strict integer-lifting estimate. |
| Dec 23 18:10:02 | [F35](https://github.com/mathinvent/bsd-lean-review/releases/tag/F35) | Density thresholds sharpened the lifting test. The relative twist comparison in Steps 26–28 still allowed common rescaling. |
| Dec 23 20:33:57 | [F36](https://github.com/mathinvent/bsd-lean-review/releases/tag/F36) | Two harmonics and a projected density calculation refined the bound. Strict excess remained open. |
| Dec 23 22:08:12 | [F37](https://github.com/mathinvent/bsd-lean-review/releases/tag/F37) | Finite lifting and an absolute Selmer average led to the uncentered limit in Step 28. |
| Dec 23 22:48:19 | [F38](https://github.com/mathinvent/bsd-lean-review/releases/tag/F38) | A lower bound and sparse criterion addressed that average. A zero limit was still needed. |
| Dec 23 23:37:37 | [F39](https://github.com/mathinvent/bsd-lean-review/releases/tag/F39) | A first correction, sparse estimates and a fixed-prime stopping rule left the uniform Selmer bound open. |
| Dec 24 01:00:50 | [F40](https://github.com/mathinvent/bsd-lean-review/releases/tag/F40) | A conditional gap for the prime average and an elliptic-unit comparison connected the analytic and local tests. |
| Dec 24 02:57:31 | [F41](https://github.com/mathinvent/bsd-lean-review/releases/tag/F41) | Local tests related upper and lower limiting thresholds for the prime average. Positivity remained open. |
| Dec 24 07:03:41 | [F42](https://github.com/mathinvent/bsd-lean-review/releases/tag/F42) | A cyclic basis isolated a fourth coordinate. The needed nonvanishing at the origin was still conditional. |
| Dec 24 08:08:35 | [F43](https://github.com/mathinvent/bsd-lean-review/releases/tag/F43) | Minimum valuations of auxiliary CM character products were related to Selmer dimension under stated inputs. |
| Dec 24 15:27:21 | [F44](https://github.com/mathinvent/bsd-lean-review/releases/tag/F44) | Two inert primes entered the minimum formula. Central vanishing for odd lists corrected the F43 search. Interpolation supplied a separate analytic bound. |
| Dec 24 16:15:40 | [F45](https://github.com/mathinvent/bsd-lean-review/releases/tag/F45) | A point-selected pair reduced a finite block to two integer moments. Steps 21–22 used exact higher integer samples and bounded holomorphic interpolation. |
| Dec 24 17:20:33 | [F46](https://github.com/mathinvent/bsd-lean-review/releases/tag/F46) | Two simultaneous tests at factorial levels and strict interpolation brackets isolated the need for arbitrarily large successes. |
| Dec 24 18:39:17 | [F47](https://github.com/mathinvent/bsd-lean-review/commit/0f0fb44f76b8e6f7f385fa13cba3151b78cdfc57) | Two weighted point sums at the same Selmer level gave a block criterion. The marked test covered indices 537–3570 conditionally. |
| Dec 24 20:07:50 | [F48](https://github.com/mathinvent/bsd-lean-review/releases/tag/F48) | A prime-power test gave finite witnesses for failure under the stated inputs. The cumulative Lean build covered 1,811 statements across 229 modules. |
| Dec 24 22:03:17 | [F49](https://github.com/mathinvent/bsd-lean-review/releases/tag/F49) | Paired descent and a capped Selmer average led to a lower-bound problem for the fraction of passing samples. |
| Dec 25 00:45:00 | [F50](https://github.com/mathinvent/bsd-lean-review/releases/tag/F50) | Correlations between adjacent Selmer levels gave thresholds in a torsion model. A reverse inequality for the complex comparison remained open. |
| Dec 25 02:31:41 | [F51](https://github.com/mathinvent/bsd-lean-review/releases/tag/F51) | Step 10 expressed the problem using growth rates of positive sums over heights and Selmer data. |
| Dec 25 03:05:17 | [F52](https://github.com/mathinvent/bsd-lean-review/releases/tag/F52) | External hypotheses supplied the first growth estimate. The second retained the exact leading-value problem. Step 15 proposed two inequalities. |
| Dec 25 05:25:57 | [F53](https://github.com/mathinvent/bsd-lean-review/releases/tag/F53) | Under inherited hypotheses, the first inequality held for indices 50–4720 on the marked curve. Step 19 proposed an ideal certificate. |
| Dec 25 06:34:38 | [F53B](https://github.com/mathinvent/bsd-lean-review/releases/tag/F53B) | Bounded ideal relations led to a graph test for that certificate. Uniform connectivity and a separate sign comparison remained open. |
| Dec 26 02:31:49 | [F54](https://github.com/mathinvent/bsd-lean-review/releases/tag/F54) | A finite Selmer construction led to a test for arbitrarily late adjacent successes. A paired model showed why isolated successes can mislead. |
| Dec 26 03:28:31 | [F55](https://github.com/mathinvent/bsd-lean-review/releases/tag/F55) | A weighted criterion separated a success rate above 90% from one at most 1/17. An independent lower bound above 1/17 remained open. |
| Dec 26 06:14:33 | [F56](https://github.com/mathinvent/bsd-lean-review/releases/tag/F56) | Order counts and signed averages separated a lower inequality sufficient for finiteness from the upper comparison. |
| Dec 26 07:05:19 | [F57](https://github.com/mathinvent/bsd-lean-review/releases/tag/F57) | Prime-power counts led to a mean inequality and an eventual congruence. Both still required arithmetic proofs. |
| Dec 27 04:37:12 | [F58](https://github.com/mathinvent/bsd-lean-review/releases/tag/F58) | A bounded cosine average and progression tests isolated the missing positive bias. The [formal record](F58-formal.md) covers 40 selected declarations. |
| Dec 27 23:24:18 | [F59-Signed](https://github.com/mathinvent/bsd-lean-review/releases/tag/F59-Signed) | Signed means, a doubling grid and a strict approximate congruence replaced several samples with a single-index test. The Lean replay covers 36 declarations. |
| Dec 27 23:24:43 | [F59-residual](https://github.com/mathinvent/bsd-lean-review/releases/tag/F59-residual) | A parallel supplement studied residue separation, interpolation and signs of high coefficients. Its 34 declarations include 24 finite checks. |
| Dec 27 23:59:06 | [Lean archive](https://github.com/mathinvent/bsd-lean-review/releases/tag/lean-archive-2026-12-27) | The two working snapshots and their checksums were collected in a GitHub release, with earlier attempts and repeat runs preserved. |

### Check the dates and source files yourself

For a project-by-project timeline, put both [snapshot ZIPs and their checksum file](https://github.com/mathinvent/bsd-lean-review/releases/tag/lean-archive-2026-12-27) in one directory. These commands check the downloads, verify each of the 191 project ZIPs against its manifest and print a chronological index without extracting the files.

```bash
set -euo pipefail
sha256sum -c BSD-Lean-SHA256SUMS.txt
python3 - <<'PY'
import hashlib, json, zipfile
from datetime import datetime

rows = []
for filename in ("BSD-Lean-Early.zip", "BSD-Lean-F27-F59.zip"):
    with zipfile.ZipFile(filename) as archive:
        for entry in json.loads(archive.read("manifest.json"))["archives"]:
            name = entry["file"]
            digest = hashlib.sha256(archive.read(name)).hexdigest()
            if digest != entry["sha256"]:
                raise SystemExit(f"Checksum mismatch in {filename} for {name}")
            when = datetime.fromisoformat(entry["last_source_utc"])
            rows.append((when, name, entry["lean"], digest))
print("last_source_utc", "project", "lean_files", "sha256", sep="\t")
for when, name, count, digest in sorted(rows):
    print(when.isoformat(), name, count, digest, sep="\t")
PY
```

The index sorts each folder by its **last saved source time**. For individual files, consult the project’s `SOURCE-FILES.tsv`. For citations, record the round, release or commit, asset digest, and paper step or fully qualified Lean declaration. This distinguishes similarly named statements across revisions.
