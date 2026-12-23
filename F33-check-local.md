# F33 independent check of the inert comparison and shared height tensor

## Height tensor with a common arithmetic representative

Let E and P_i be as in F18. For any even n>0 and each of the ten points P_i, P_i+P_j with i<j, write x(nP)=a_n(P)/d_n(P)² in lowest terms with d_n>0. F18 Step 4 gives a_n(P)>0 and coprime to 2·7585. In V=Q_{>0}^× ⊗ Q write [a] for the multiplicative symbol, using addition in V. Define

\[
 q_n(P)=[a_n(P)]/n^2,\quad
 B_{ii}=q_n(P_i),\quad
 B_{ij}=\tfrac12(q_n(P_i+P_j)-q_n(P_i)-q_n(P_j)),\qquad
 \mathcal R_n=\det B\ \in\operatorname{Sym}^4_{\mathbf Q}V.
\]

The determinant uses the commutative symmetric algebra. A logarithm at a place v acts by the induced algebra map, denoted ev_v. Use the real logarithm and log_p normalized by log_p(p)=0. In the full abscissa regulator convention,

\[
 |\operatorname{ev}_\infty\mathcal R_n-R|
 \le 96\cdot6^3(\log 2)/n^2.
 \tag{1}
\]

Indeed apply F18 Steps 4–5 to the already doubled point nP. The discarded tail in the real numerator is bounded by \(2\sum_{j\ge1}4^{-j}\log 2=(2/3)\log 2\). Thus each diagonal error is at most this divided by n², and half polarization bounds each entry error by log(2)/n². The four limiting diagonal entries are below 5 by F18 (1) and the corresponding values of C, and the other entries are bounded by 5 by Cauchy–Schwarz. Telescoping each of the 24 determinant products gives (1).

Take a good inert p≥7 and (p+1)|n. Write v=v_p(n). Set s=x^(−1/2) with the branch at the origin in F29, z=log_ω. The point (p+1)P is formal. Since z(s)=s+… is an isometry on the p-disc, v_p(s(nP))=v_p(z(nP))≥1+v. The identity in F29 Step 3 gives

\[
 \operatorname{ev}_p q_n(P)-h_\eta(P)
  =2n^{-2}\log_p(\sigma(s(nP))/s(nP)).
 \tag{2}
\]

The terms in log(σ/s) of degree 4i have coefficients of valuation ≥−2⌊log_p(4i)⌋ by the displayed F29 integration. Hence the error has valuation at least 4+2v. In fact the first coefficient is 7585/12. To see it, multiply \(s^{-1}-(7585/6)s^3+\cdots\) by \(1+(7585/2)s^4+\cdots\), remove 1/s and integrate. At good p≥7 this is a unit, and all subsequent terms have strictly larger valuation. Thus the bound is attained when v_p(z(P))=1.

The limiting entries are in pZ_p by F29 or the n=p+1 case of (2). Half polarization preserves the error bound. A telescoping expansion of the determinant has three additional factors in pZ_p, and therefore

\[
 v_p\!\left(\operatorname{ev}_p\mathcal R_n-\frac{p^4}{16}\widehat A\right)
 \ge 7+2v,\quad
 v_p\!\left(\frac{16}{p^4}\operatorname{ev}_p\mathcal R_n-\widehat A\right)
 \ge 3+2v .
 \tag{3}
\]

These inequalities require no primary finiteness or regulator nondegeneracy. They hold simultaneously at every good inert p≥7 with p+1 dividing n.

## Additional uniform improvement by doubling

One can make the local precision grow even if v_p(n)=0. Define the dilation operator Dq_n=q_{2n} on the sequence. For K≥1 let M=2K−1 and

\[
 F_M(X)=\prod_{j=1}^M\frac{X-4^j}{1-4^j}.
\]

Use the modified symbol \(q_{n,K}=F_M(D)q_n\) in the above half-polarization before taking the determinant, producing \(\mathcal R_{n,K}\). The coefficient sum is one. The absolute coefficient sum is at most \(\prod_{j\ge1}(1+4^{-j})/(1-4^{-j})<3\), since the logarithm is at most \(2\sum 4^{-j}/(1-1/4)=8/9\). Thus the real error in (1) changes by at most a factor of three, with all perturbed entries still bounded by 6 for n≥2. For every p as in (3),

\[
 v_p(\operatorname{ev}_p q_{n,K}(P)-h_\eta(P))
   \ \ge\ (4K+2)v_p(n)+8(K+1)/3.
 \tag{4}
\]

Consequently the normalized determinant error in (3) has the lower bound in (4) minus one. No p-adic loss occurs from the denominators of F_M.

To prove (4), write z(s)=s+\sum_{i>0}w_i s^{4i+1}/(4i+1) with w_i integral. Its inverse s(z)=z+\sum_{i>0}u_i z^{4i+1} has v_p(u_i)≥−4i/(p−1). Indeed v_p(4i+1)≤4i/(p−1), and after rescaling s and z by an element of valuation 1/(p−1) both direct and inverse series are integral by monic linear reversion. The composed \(\log(\sigma(s(z))/s(z))=\sum_{i\ge1}c_i z^{4i}\) has v_p(c_i)≥−8i/(p−1). Each degree 4j term in s has loss ≤2⌊log_p(4j)⌋≤8j/(p−1), and raising its degree to 4i by substitution adds loss at most 4(i−j)/(p−1). All series converge on v_p(z)≥1.

The error in (2) is now \(2\sum_i c_i n^{4i-2}z(P)^{4i}\). The operator multiplies its ith term by F_M(4^{2i−1}), vanishing for i≤K. For a>M,

\[
 F_M(4^a)=(-1)^M 4^{M(M+1)/2}\prod_{j=1}^M
 \frac{4^{a-j}-1}{4^j-1}
 =(-1)^M 4^{M(M+1)/2}{a-1\brack M}_{4}\in\mathbf Z.
\]

The Gaussian binomial is integral by the usual Pascal recursion or by counting M-dimensional subspaces of a vector space over the field of four elements. The series is convergent and the operator finite. All surviving terms have valuation at least \((4i-2)v+4i-8i/(p-1)\), proving (4). For a simultaneous family one can for instance take n=lcm(1,…,m+1) and K=m. This is a precision improvement for an arithmetic representative, with no assertion of computational efficiency.

## Audit of local.md

I found no blocking normalization error using its cited inputs. The following checks concern the mathematical interfaces, without independently proving the imported theorems or formalizing their application.

- The interpolation argument in §1 matches [BKS §6.1](https://kurihara.math.keio.ac.jp/bks4.pdf). Their class H₁ requires |c_m|_p/m→0, which O(√m) satisfies. At fixed m the displayed valuation tends to infinity. Both differences are divisible by X^(p^j)−1 before the powers of α, since p−ν_{j+1} is a sum of terms 1−X^(k p^j). The conductor of an exact order p^j character is p^(j+1), explaining α^(−j−1). A logarithm term would violate the little-oh condition. The identification of real periods only needs a common factor v=Ω/Ω_ξ. It is a p-unit by BKS §2.1 for the irreducible representation.
- The complement in [BKS (5.1.2)](https://kurihara.math.keio.ac.jp/bks4.pdf) is the α/p eigenline generated by φω−α⁻¹ω, giving t=−1/(αc). [Benois (36), (73), Theorem III and Proposition 6.2.3](https://arxiv.org/pdf/1412.7305) identify the augmentation coordinate 1 with T/log_p κ(γ), and the height with the splitting height for this section. The section appears once in (73) and the following splitting formula. This permits comparison by affine extension from the rational slopes 0,1. The relevant Frobenius slopes on the Tate module, its dual twist and both quotients are −1/2, excluding eigenvalue 1.
- [Besser, Theorem 1.1](https://arxiv.org/pdf/math/0209006) uses the same character and complement. [Balakrishnan–Besser, Theorem 4.1, proof of Corollary 4.2, first assertion of Corollary 4.3](https://arxiv.org/pdf/1201.6016) give the polar sign −1 of the dual differential, local τ''=2(x+t) and global addition +2log_p d. The ordinarity restriction in the second assertion of Corollary 4.3 is unnecessary. Thus with the Bernardi height specified in local.md the positive relative logarithm square follows. A simultaneous sign leaves the degree-four determinant unchanged. The bilinear matrix is the half-polarization of the diagonal. Using p/α=−α and δ=log_p(1−p), its determinant in augmentation coordinates is
\[
 \delta^{-4}\det((p/2)\widehat H+t p^2\widehat l\widehat l^t)
 =\frac{\widehat A+2\alpha c^{-1}\widehat B}{16(\delta/p)^4}.
\]
This also checks that (3) recovers its η determinant before dividing by δ⁴.
- [BKS Hypothesis 2.2, Remark 2.3, Theorems 5.6, 6.2(i)](https://kurihara.math.keio.ac.jp/bks4.pdf) apply in the finite X_p branch using rank four and irreducibility at inert p. The generalized Rubin formula uses β=−α and multiplies by (1−α⁻¹)⁻¹(1+α⁻¹). Combining with interpolation yields (1+1/p)/(1−α)² times v(e+αo), without a factorial. Since G_α is invertible if h is finite and the local logarithm vector is nonzero, both comparisons refer to the same nonzero regulator vector. Therefore root independence follows before any main conjecture.
- For the integral lattice, [Pollack–Rubin Theorem 7.3](https://arxiv.org/pdf/math/0509604) gives signed characteristic ideals. [Kobayashi, preprint Theorem 5.3.1](https://www.ms.u-tokyo.ac.jp/preprint/pdf/2002-4.pdf) has the needed exact sequence on the trivial tame component. Its plus ideal requires no X correction there. The stronger image restriction of the succeeding one-sided divisibility does not enter the equivalence. [BKS Remark 7.2, Theorem 7.8(d), (7.3.2)](https://kurihara.math.keio.ac.jp/bks4.pdf) supply precisely the primary order in the lattice, even though the shorthand of Theorem 7.3 prints the full group. The product of removed Euler factors is 1+1/p. Its nonunit valuation is retained on both sides and cancels. This confirms equality of the ideals of q_p and #X_p, without fixing the unit. If the primary group is infinite, the signed control argument avoids Hypothesis 2.2. In particular Pollack–Rubin Lemma 8.3 gives the needed invariant group comparison directly. Both signs are required for vanishing of both coefficients in that case.
- In §4 the determinant of the displayed 2×2 matrix is 2c⁻¹(1+p)². In the h=0 case D₂/p≡−o mod p, so 2t=q̄_p(A−βB). For h>0 the odd and even stopping depths have the claimed precision h+1 in the two normalized coefficients. At h=0 one uses D₁ directly. The preselection rule uses the normalized pair before reduction, avoiding any need to divide a zero residue by p^h.
- The equivalence of the real comparison with [BKS Proposition 4.14](https://kurihara.math.keio.ac.jp/bks4.pdf) in §5 needs the selected embedding and the nonzero Bockstein vector. Neither the lattice identity nor the fact that both arithmetic representatives lie in the same symmetric algebra supplies that comparison.

## Why a common tensor space does not settle the real identity

For c>0 put \(M_m=\prod_{p\le m}p^m,\ U_m=M_m^2,\ b_m=1+M_m\lfloor U_m/(c M_m)\rfloor\). Then \(U_m/b_m\to c\) in the reals, but at every fixed prime p the valuation of this rational sequence is 2m for all sufficiently large m because b_m is a unit. Multiplying by [2]^4 gives elements of the same symmetric algebra, of fixed symbol support, whose local evaluations vanish in every finite completion and whose real evaluation tends to c(log 2)^4. Arbitrarily fast finite-place precision can be accommodated by increasing m in the exponents. Thus a comparison of limits using this common ambient space requires extra information linking the actual sequences. These abstract perturbations are not alternate arithmetic data for E.

