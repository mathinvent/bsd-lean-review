# F38 independent review of the field and local tracks

## Conclusions and dependency scope

I found no invalid main implication in local38 or tame38 on their stated inputs. Two details should remain explicit. A residue quotient requires the chosen denominator logarithm to be nonzero at every indicated p. In the field calculation the identification of the numerical pencil with the obstruction uses the inherited point comparison. Neither a small-prime representative nor the pencil calculation supplies the missing absolute formula. I give a direct independent check of all 30 numerical inputs, a precision improvement, a weaker condition for primary transfer and a square identity without base-primary triviality.

The [MIT comparator report](https://math.mit.edu/~drew/openai-bsd/index.html) dated December 20 reports 48 successful checks at commit 25d68c071b48, covering six challenges. I read its report and statements, without locally replaying the large proof exports. In particular:

* The weak BSD comparison is rank equality for elliptic curves over the rationals. Its continuation agrees with the Hasse–Weil Dirichlet series on the absolutely convergent half-plane. This fixes the germ at one up to meromorphic equivalence, which suffices for the order. The separately extracted elliptic RH statement concerns elliptic curves over the rationals. It should not automatically be applied to nonreal Dirichlet twists.
* The [elliptic Sha challenge](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/ShaFiniteness.lean) is finiteness for every elliptic curve over the rationals. The [abelian variety Sha challenge](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/ShaAV.lean) is the separate statement for abelian varieties over number fields. The placeholders in challenge files specify propositions. The reported kernel comparisons concern the corresponding solution exports. Number-field finiteness is the relevant external input for the auxiliary fields, beyond the rational-base result. With that input the free branch of the 1091 example has point rank 112. Its rank-four alternative with positive divisible obstruction corank is then impossible. The finite versus free choice itself remains unsettled.
* Neither finiteness result supplies the order of a finite primary group, a certified support cutoff or the rational leading coefficient. The full leading formula challenge in the report concerns global function fields. Even importing both rational rank and finiteness leaves the marked limiting value \(2\log(\#\Sha/W)\) to determine. The small-conductor argument below and the new formal algebra in this review do not invoke the comparator results.

One convention in both Sha statements deserves explanation. They use continuous cohomology on geometric points over the global algebraic closure, restricted to local Galois groups. On global classes this detects the usual local triviality. Suppose a global cocycle z becomes the coboundary of P over an algebraic closure of the completed field in the sense \(P\in A(\overline{K_v})\). Kill its global class by n and write \(nz=\partial Q\) with \(Q\in A(\bar K)\), possible by finite splitting and restriction-corestriction. Then \(nP-Q\in A(K_v)\). The subgroup \(nA(K_v)\) is open by the local inverse function theorem in characteristic zero. Points of \(A(K_v)\) algebraic over K are dense, by local étale coordinates, approximation in K, and quasi-finiteness of étale fibres. Thus \(nP-Q=Q_v+nR\) with \(Q_v\) algebraic and \(R\in A(K_v)\). The point \(P-R\) is algebraic over K since its n-multiple is, and has the same local coboundary. This justifies the coefficient convention for the elementary application to E.

## Local formulas

The binary quadratic identity is correct. In addition to local38 (1), primitivity of both triples gives the **denominator** identity
\[
 b_{X+Y}b_{X-Y}=(a_X b_Y-a_Y b_X)^2.
\]
At an odd prime away from \(2D\) simultaneous vanishing of the first and last coefficients forces equality of finite abscissas, since a common infinite abscissa leaves the first coefficient a unit. At \(x=y,\ x^2=-D\) the middle coefficient is nonzero. At \(2D\) use F18 coprimality. The sign is fixed by positive numerators even if the last coordinate vanishes. The identities cover O and coincident points.

The duplication error series follows by
\(\log a_{2X}=4\log a_X+2\log(1+u(X)^2)\).
Averaging its addition identity is legitimate by uniform convergence and density on the real identity component. The differential becomes
\[
 \frac{|du|}{2D^{1/4}\sqrt u\sqrt{1-u^2}}
\]
on each branch. The two halves of \(0\le t\le\pi\) cover the two branches under \(u=\sin^2t\), so no factor two remains. Analyticity on the stated strip gives the claimed Fourier bound. Rounding the logarithm arguments changes their increments by \(O_E(2^{-q})\) since \(Db_X/a_X\le\sqrt D\). Redistributing the weights preserves the common logarithm of \(a_X\) exactly. All denominators used in this direct version are powers of two at the residue evaluation.

The adjustment fractions use \(q+d_i\equiv q+5d_i\equiv2\bmod4\), and \(5(1+4r)t/q\le1/(4r)\). The derivative estimate, neighboring scale ratio and triple-product argument check. The scaling assertion on each separate integer is literal for finite **ratios**. If evaluating \([B_N]/n^2,[B_R]/n^2\) individually to match specified values, first multiply those specifications by \(n^2\bmod p\). The quotient expression is meaningful only for nonzero denominator values. The four-derivative normalization \(\mathfrak a=[z^4]F/(4\Omega)\) equals \(L^{(4)}(1)/(96\Omega)\) when lower derivatives vanish. Without this hypothesis it is the completed coefficient in the note.

### Two precision improvements

Keep the rows and their ordering. For \(J=\lfloor c_0\log q\rfloor,\ 0<c_0<2/\log 2\), the final step already satisfies
\[
 \log h_{\min}\le-J\log q+O(J\log J)
        =-(c_0-o(1))(\log q)^2
\]
by the small-end bound. Thus the accuracy \(\exp(-c(\log q)^2)\) holds for **every** \(c<2/\log 2\) with \(c>0\), by choosing \(c<c_0\), keeping the odd part \(o(q^2)\) in logarithmic mass. The factor two loss in the weaker estimate is unnecessary.

For the original \(J=\lfloor\log\log q\rfloor\), retain \(200\log q\) rounded upwards as the reserve exponent for only the largest step. For all others use exponent four, sufficient since the preceding half-step discrepancy gives coefficient of absolute value at most \(e+1\). If the largest step is not in the first row, its reserve costs \(O(2^J(\log q)^2)\). The total logarithmic reserve cost is \(O(J2^J(\log q)^2)\). The first adjustment still works because k is chosen after the reserve is fixed. This shortens the odd-part bound, without any change to the arbitrariness of the residues.

## Independent finite pencil check

I used local38 (1) and the denominator identity above as an alternative to homogeneous division polynomials. For each point P let \(A_k,B_k\) be reduced coordinates of \(x(2kP)\) modulo q. For these 30 cases both \(A_1,B_1\) were nonzero. The even step is F18 duplication, and the odd step is
\[
 A_{2k+1}=(A_kA_{k+1}+D B_kB_{k+1})^2/A_1,\quad
 B_{2k+1}=(A_k B_{k+1}-A_{k+1}B_k)^2/B_1 .
\]
This uses the actual reduced rational numerators and denominators. The assertions about primality, inertness and \(q\equiv1\bmod109\) all checked. At \(k=(q+1)/2\) the second coordinate was zero and the first agreed with coord.py in every case. The discrete logarithm in the order-109 quotient is normalized by the image of 2, which has order 109. Inputs after division by \(n^2\) are listed in order \(1,2,3,4,12,13,14,23,24,34\).

| q | ten inputs modulo 109 | determinant |
|---|---|---|
| 71287 | 32, 21, 46, 16, 13, 64, 30, 10, 30, 97 | 84 |
| 1091 | 88, 95, 39, 19, 1, 68, 94, 26, 88, 63 | 64 |
| 3271 | 92, 82, 97, 59, 36, 97, 73, 29, 88, 87 | 51 |

The determinant polynomials over the prime field are
\[
 \det(A+tB)=-45t^4-29t^3+13t^2+41t-25,\quad
 \det(A+tC)=51t^4-32t^3+49t^2-3t-25.
\]
Enumeration gives exactly 102 for the first and no roots for the second. The leading three-row minor at 102 is 89. Neither member at infinity is singular. These checks use exact local integer and rational arithmetic. The arithmetic interpretation invokes F33's two-layer theorem and the marked point comparison. The p-Selmer dimension 436 and the group lengths for both examples agree with the algebra in the note on those inputs.

## Field algebra and source checks

* The mod-p lift over \(A[[t]]\) is valid because no Smith length reaches the first truncation point. The reduced matrix is injective since its determinant is nonzero. The filtration argument proves freeness and no Weierstrass preparation assumption is required. Raising the determinant to \(p^b\) kills its augmentation corrections coefficientwise in characteristic p. In the top-character comparison \(p^{i-b}\ge p^m>\varphi(p^m)\), so all H-images disappear to the required order. The \(|H|\) orbits count uses that all short roots are already powers of a primitive long root.
* On \(U[p]\), \(z^{p-2}=0\) gives \(N=0\) there. The index calculation yields \(\ker N=U[p]\), then \(pz=0\) and \(z^{p-1}=0\) on U, as claimed. Formula (4) counts exponents after passage to the lower group, including the possibility of a divisible part. Formula (5) follows exactly from \(pY_{L_1}=Y_0\) and absence of p-torsion points.
* In the square argument the matrix division is a **right** division, since the coefficients need not commute with T. Left multiplication by the resulting unit gives an isomorphism on cokernels compatible with projection. The subgroup norm quotient is base change to \(\mathcal O\), even when corestriction has a kernel or is not surjective. The CRT argument is valid on the polynomial module with variable acting by A, and does not require diagonalizability of A. At \(X_0=0\) the free augmentation summand splits over \(\mathbf Z_p\). The kernel of evaluation at \(\pi\) on \(uW\) is zero because a multiple of the norm vector with zero augmentation is zero. Thus the shifts by one and by p in the Smith lengths check, including the free case.
* The statement of [Dasgupta–Khan, Theorem 1.2](https://arxiv.org/pdf/2502.19566) uses a strict order threshold \(q^{45/52+\epsilon}\). For \(\delta<7/45\) take \(0<\epsilon<(1+\delta)^{-1}-45/52\). The fixed marked holomorphic newform meets its nebentypus and coefficient hypotheses. Parseval for the integral grid gives (9), with the trivial character removed by subtracting the average. Farey edges give the asserted logarithmic growth via finitely many modular-symbol classes. The resulting upper bound depends on the existence of such a conductor, which was not shown uniformly in p. Identification with the Selmer dimension additionally uses the F30–31 relative comparison and [Burungale–Flach](https://arxiv.org/pdf/2206.09874) on the auxiliary trace kernel. I have not rederived that external theorem.
* For (11), a regular ramification prime is away from p and has good reduction and residue order prime to p. Its local point group is p-divisible. The unramified trace at good places, including above p, is onto by residue-field Lang surjectivity and successive lifting of the additive traces. The bad additive component factors are prime to p. Thus the local cohomological kernel is zero. Pullback of the local Kummer conditions and absence of rational p-power torsion justify using the first two isogeny kernels.

### A weaker sufficient operator bound

For the dimension and actual primary transfer in (1), though not necessarily the identity \(N=p\) on all of U, (3) may be weakened to
\[
 \rho<\varphi(p^m),\qquad R\le(p-1)p^{i-1}.
\]
Indeed this still yields \(z^{p-1}=0\) on \(U[p]\), so \(\ker N=U[p]\) by the same order computation, and \(zU\subset U[p]\). Hence \(pU\subset U^g=V\), the lower group. Surjectivity of N gives abstract isomorphisms \(pU\simeq U/U[p]\simeq V\). The inclusion must be equality. A cofinitely generated discrete p-primary group has no proper isomorphic subgroup, as an injective endomorphism is bijective on each finite p-power torsion layer. Passing to X now works as before. If the stronger operator identity is claimed, retain the original bound.

## Square refinement with a potentially nontrivial base

Retain exactly the one-minimal-line hypothesis and notation of tame38 §2. In particular \(L_\infty\) is minimal, and \(L_j\) for \(0\le j<p\) are the other lines. There exists an exact sequence of abstract groups
\[
 \boxed{\quad
 0\longrightarrow pY_K/Y_0
 \longrightarrow\bigoplus_{0\le j<p}Y_{L_j}/Y_0
 \longrightarrow (\mathbf F_p)^d\longrightarrow0,\quad}           \tag{R}
\]
with
\[
             0\le d\le(p-1)(s-\operatorname{corank}Y_0).
\]
The d here denotes the correction dimension only. Base inclusions in the quotients are the actual restrictions. No claim of canonical comparison maps between the quotients is intended. If \(P(A)\) in tame38 is rationally invertible then d equals this upper endpoint. In all cases (R) also holds abstractly with Y replaced by X and base quotients by the actual restriction images, without base finiteness. Under a trivial base primary group the correction vanishes.

**Proof.** Write \(W=\mathbf Z_p[C_p]\), \(O=\mathbf Z_p[\zeta_p]\), \(\pi=\zeta_p-1\). Under augmentation and evaluation, W is the fibre product
\[
       \{(x,y)\in\mathbf Z_p\times O:\ x\bmod p=y\bmod\pi\}.
\]
Indeed the pair map is injective by the rational factors, and every allowed pair is a constant plus the lift of an element of \(\pi O\) from \(uW\). Let \(T_0=T(0)\in pM_s(\mathbf Z_p)\) be the augmentation of the matrix T in (7), and let \(R(t)=(1+t)^p-1\). Then \(D_0=\operatorname{coker}T_0\). For each finite line the matrix in (7) is the pair
\[
                  (T_0,\ \pi(A-c_j)).
\]
For K it is \((R(T_0),\ \pi^p P(A))\), divisible by p even in the fibre product: the first component lies in \(p^2M_s(\mathbf Z_p)\), the second in \(p\pi M_s(O)\), so both divided residues vanish. Consequently \(pD_K\) is presented over W by the divided matrix
\[
            (R(T_0)/p,\ \pi\,\epsilon P(A)),\qquad
                  \epsilon=\pi^{p-1}/p\in O^\times.
\]
Here \(R(T_0)/p=T_0 V(T_0)\) for a commuting integral unit, since \(T_0\) is divisible by p. Thus its image and kernel are the same as those of \(T_0\).

The augmentation to \(D_0\) on these presentations is dual to the inclusion of \(Y_0\). For K this needs a check. Minimality gives \(\rho=1\) on \(L_\infty\), so (3) with the trivial short factor gives \(pY_{L_\infty}=Y_0\). Hence \(Y_0\subset pY_K\). The dual of \(pY_K\) identifies with \(pD_K\) by representing \(p\psi\) on that subgroup by \(\psi\). In the divided matrix presentation a vector represents p times that same vector in the original presentation, so the augmentation is indeed dual to the actual base inclusion.

Let \(\mathcal L\subset\mathbf F_p^s\) be the reduction of \(\ker T_0\), and \(U\subset O^s\) its inverse image under mod \(\pi\). The kernel of augmentation to \(D_0\) of the cokernel of any such pair \((F,\pi G)\) is
\[
                         O^s/GU.
\]
To see this, subtract a column combination to make its first coordinate zero, lifting a solution to \(F x\) through the fibre product. Its second coordinate then belongs to \(\pi O^s\). The ambiguity in this representation is precisely \(\pi GU\), because the first multiplier must be in \(\ker F=\ker T_0\). Divide by \(\pi\). For K one may also remove the scalar unit \(\epsilon\).

Write \(G_j=A-c_j\), \(P=\prod_j G_j\), \(P_j=\prod_{i\ne j}G_i\). The maps induced by \(P_j\) give a surjection
\[
        \bigoplus_j O^s/G_j U \longrightarrow O^s/P U .
\]
They descend because \(P_jG_j=P\). To prove surjectivity reduce to the maps with \(O^s\) in place of U. These give an isomorphism by CRT, since modulo \(G_i\) the factors \(P_j\) vanish for \(i\ne j\) and \(P_i\) is a scalar unit. The remaining map is the sum
\[
 \bigoplus_j O^s/(U+\ker G_j)\longrightarrow O^s/(U+\ker P).
\]
Indeed each extra kernel \(G_jO^s/G_jU\) identifies with the indicated summand, and likewise for P. Each term is an \(\mathbf F_p\)-space and each summand individually maps onto the target. Thus the full map is surjective with elementary kernel of dimension equal to the dimension difference here. Each summand has dimension at most \(s-\dim\mathcal L\), and deleting any one summand gives an upper bound on the kernel dimension. The kernel of \(T_0\) is saturated and has rank \(\operatorname{corank}Y_0\). Dualizing proves (R).

For rationally invertible P the extra kernels all have dimension \(s-\dim\mathcal L\), giving equality in the d bound. Rationally the only remaining part of \(D_K\) is the base, since the minimal line is stationary in corank. Therefore no new point rank occurs. The torsion argument of F37 gives the same point groups, so the common divisible point subgroup cancels in each quotient, proving the X assertion. 
For completeness the X version persists even if P is singular. Write \(W_J=E(J)\otimes\mathbf Q_p/\mathbf Z_p\). In the natural map
\[
 pY_K/Y_0\longrightarrow pX_K/\operatorname{res}X_0
\]
the kernel is \(W_K/(W_K\cap Y_0)\), since the point subgroup is divisible and contained in \(pY_K\). This kernel is divisible of corank \(\operatorname{rank}E(K)-4\). Indeed \(W_K\cap Y_0\) contains \(W_0\) and the quotient embeds in the kernel of restriction on \(X_0\), which is killed by \(p^2\) and finite. The same holds on each line for \(Y_{L_j}/Y_0\to X_{L_j}/\operatorname{res}X_0\). The point-rank differences add over the lines by rational character decomposition, with zero difference on the minimal line. Factoring out a divisible subgroup preserves the reduced group since the subgroup splits off. In (R) the inclusion identifies the divisible parts, as the cokernel is killed by p, so the same exact sequence holds for the reduced groups. The remaining divisible coranks on the two sides after removing the point contributions agree by the rank sum. Adding isomorphic divisible summands therefore gives the abstract X sequence with the same elementary cokernel. This does not assert that restriction on \(X_0\) is injective when points grow.

This refines the square transfer test but supplies no uniform primary size bound.

