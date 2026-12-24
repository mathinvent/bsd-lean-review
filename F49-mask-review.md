# Independent review of the F49 comparison

**Verdict.** Equations (3)–(6) hold under the stated inputs for a fixed curve and finite nonempty families with multiplicities. The constants need not be uniform in the curve. In (3), for \(q=2^{r-a}\ne1\) the difference is \((q-1)z+O_E(k^{-4}|z|)+O(k^{-4})\). Absorb the relative error using \(|q-1|\ge1/2\) before estimating the ratio. This controls arbitrarily large as well as arbitrarily small \(z\). For equal ranks, \(S_n\ge1\) bounds \(z\). The finite-gap argument then excludes growing spurious witnesses uniformly. A single defect saturates the half threshold. Two complementary rows already suffice for (5). Arbitrary balanced rows need not count defects correctly, since two primes can always occur together.

**One shared sample suffices.** For \(k\ge3\) take only the level-one sum \(T_B\), \(B=k^4\). Compute the unique nonnegative integer \(s_k\) by rational comparisons
\[
 B^{2s_k-1}\le T_B^4<B^{2s_k+1}.
\]
The identity point gives \(T_B\ge1\). Since \(T_B^4/B^{2r}\to(\tau^2\pi^r/R)^2>0\), eventually \(s_k=r\). Approximate \(T_B^2 F(1/(\pi B))/(\Omega C)\) by a rational \(Z_k\) to absolute error \(k^{-4}\). Require a positive integer \(b\le k\) within \(1/k\) of \(Z_k\), failing all rows if absent. Indeed
\[
 Z_k=W(\pi B)^{r-a}(1+O_E(k^{-4}))+O(k^{-4}).
\]
For \(r<a\) this tends to zero, for \(r>a\) its magnitude eventually exceeds \(2k\), and for \(r=a\) it is \(W+O_E(k^{-4})\). Thus eventually this gate succeeds exactly for equal ranks and positive integral \(W=b\). In each row simply test
\[
 D_{n_A}=n_A^{s_k}\prod_{p\in A}p^{v_p(b)}.
\]
Kummer and unique factorization give the same eventual masks (6) with either depth rule. All approximation thresholds are independent of \(Y\), row count and descent level. This removes the second scale, the row-dependent height bound and the search for \(h\). Stabilization gives no effective stopping test.

**Dimension safeguard.** To avoid the external parity theorem while retaining one descent size per row, use the least odd depth \(g>e\) for target valuation \(2e\), and depth two for odd target. At odd depth an even observed valuation forces even divisible dimension. Positive even dimension contributes at least \(2g>2e\). The same inequality excludes any plane reaching depth \(g\). At depth two all observed valuations are even. The unmodified depth \(e+1\) without parity information can falsely accept one divisible copy when \(e=1\). Measuring the first layer separately also resolves this issue.

**Sharper row sizes.** Write \(L=\log M\) and use the weights and maximum \(w\) from §5. When the first \(m\) weights sum to at most \(L/2\), start with all \(2^m\) patterns on these primes. For each complementary pair of patterns assign each remaining prime to the lighter of those two rows, breaking ties consistently within the pair. The absolute load difference updates by \(d\mapsto|d-x|\) for weight \(x\). Above \(w\) it decreases by \(x\), and once at most \(w\) it stays there. The remaining mass covers the initial difference. Hence every row satisfies \(|\log n_A-L/2|\le w/2\), independently of \(m\). Complementation preserves half incidence. Uniform patterns on the first \(m\) primes preserve the limiting counts when \(m\to\infty\). The mass condition holds eventually for basic depths if \(m\log Y=o(Y)\). A direct finite check covered 23,912 complementary pairs for lengths two through seven and weights in \(\{1,2,3\}\). The proof is the difference recurrence.

None of these reductions establishes a cofinal frequency lower bound or the marked leading term.
