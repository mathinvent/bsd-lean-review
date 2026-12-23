# F37. An arithmetic obstruction in degree four and a finite excess

The two results below concern F34 Steps 16–20 and F36 Steps 6–10 respectively. The first uses actual primes dividing rational abscissa numerators. The second uses the inherited real window and finite support exclusions. Neither gives the infinite excess.

## 1. Most numerator height lies strictly beyond the Fourier range

Write $D_0=7585$, $T=(0,0)$ on $E:y^2=x^3-D_0x$. For any one of the ten nontorsion points $P$ of F33 Step 16 and positive even $n$, write $x(nP)=a_n/d_n^2$ in lowest terms. F18 Steps 4–5 give $a_n>0$, $(a_n,2D_0)=1$ and
$$
0\le n^2 h(P)-\log a_n\le c=2\log(2)/3,
$$
where $h$ is the full canonical abscissa height. In fact apply F18 (1) at $(n/2)P$, multiply by four and use $a_n=C((n/2)P)^2$.

For a prime $\ell\mid a_n$, reduction gives $nP=T$ over $\mathbf F_\ell$. Indeed $x=0$ determines $T$ and $\ell$ is good and odd. The order of $P$ there is $2j$ with $j\mid n$ and $n/j$ odd, since the subgroup it generates has unique involution $jP=T$. In particular $j$ is even. For every even $m$, $\ell\mid a_m$ precisely for $m=ju$ with $u$ odd, in which case
$$
v_\ell a_m=v_\ell a_j+2v_\ell u.
$$
To check the multiplicity, $x(Q+T)=-D_0/x(Q)$ by the chord formula. Thus $v_\ell a_m=2v_\ell z(mP+T)$ for formal parameter $z=-x/y$, since $x=z^{-2}$ times a unit in the formal group. Here $mP+T=u(jP+T)$. The formal logarithm is an isometry in valuation on $\ell\mathbf Z_\ell$. Integrating the normalized integral invariant differential gives $z+\sum_{i\ge2} b_i z^i/i$ with integral $b_i$, and $i-v_\ell i>1$ for odd $\ell$, $i\ge2$. Invariance gives additivity by differentiating the formal addition formula and setting the second variable to zero to fix the integration constant. These are the usual good reduction formal group facts (Silverman, [*The Arithmetic of Elliptic Curves*, 2nd ed.](https://www.math.brown.edu/johsilve/AECHome.html), IV §§1–2, IV.6.4, VII §2).

Let $C_n$ be the sum of $v_\ell(a_n)\log\ell$ over primes with $j=n$. Then
$$
\left|C_n-n^2h(P)\prod_{p\mid n,\ p\text{ odd}}(1-p^{-2})\right|
\le c\tau(n)+2\log n .
$$
Indeed in $\sum_{k\mid n,\ k\text{ odd}}\mu(k)\log a_{n/k}$ every prime appearing divides $a_n$. Its coefficient at $\log\ell$ is the sum of $\mu(k)(v_\ell a_j+2v_\ell((n/j)/k))$ over $k\mid n/j$. The first summand retains exactly $j=n$. In the second use $v_\ell(b)=\sum_{s\ge1,\ell^s\mid b}1$ and sum the Möbius function over divisors. This contributes two precisely when $n/j$ is a positive power of $\ell$. That correction sums to at most $2\log n$. The height bound gives the rest.

Now take a good odd prime $q$ and $n=\#E(\mathbf F_q)$, even by $T$. For every prime with $j=n$, Hasse (ibid., V.1.1) twice gives
$$
\sqrt\ell\ge\sqrt{2n}-1\ge\sqrt2(\sqrt q-1)-1>\sqrt q\qquad(q\ge49).
$$
Consequently
$$
n^{-2}\sum_{\ell>q} v_\ell(a_n)\log\ell\ge (8/\pi^2-o(1))h(P)
$$
by the Euler product over odd primes, uniformly over the ten points. Even without that product the bound $1-\sum_{k\ge3,\ k\text{ odd}} k^{-2}>3/4$ suffices for the separation below. No analytic rank or tame comparison enters here.

## 2. A bounded deformation annihilating exactly the regulator

For an additive character $L$ of the multiplicative positive rational $q$-units into the reals, form the symmetric matrix $B_n(L)$ of F33 Step 16 by the diagonal $L(a_n(P_i))/n^2$ and half-polarization using the pairwise sums. All $a_n$ are $q$-units because $nP$ reduces to the identity. Put $A=B_n(\log)$ and $B=B_n(L_{>q})$, with $L_{>q}(a)=\sum_{\ell>q}v_\ell(a)\log\ell$. The matrix $A$ tends to the positive definite anchored matrix and hence is positive definite for large $q$. By Section 1, $B_{ii}/A_{ii}>4/5$ eventually. Thus the largest eigenvalue $\lambda$ of $A^{-1/2}BA^{-1/2}$ exceeds $4/5$ by the Rayleigh quotient tested at $A^{1/2}e_i$. No positivity assumption on $B$ is needed. Take
$$
L_* =\log-\lambda^{-1}L_{>q}.
$$
It agrees with the logarithm through primes below $q$, has $|L_*(\ell)|\le\log\ell$ on every generator, and $\mathcal R_n(L_*)=\det(A-\lambda^{-1}B)=0$.

The corrected numerator $\mathcal N_q=(1-3/(4q))\mathcal U_{q,4}$ in F34 is supported on $[j]^4$ for $1\le j<q$. Hence $\mathcal N_q(L_*)=\mathcal N_q(\log)$. In the norm given by the supremum over all $|L(\ell)|\le\log\ell$, we have
$$
\inf_{b\in\mathbf R}\|\mathcal N_q-b\mathcal R_n\|\ge |\mathcal N_q(\log)|\to |L^{(4)}(E,1)/(96\Omega)|
$$
using F34's real convergence. This limit is positive under analytic rank four. Any triangle bound formed by summing absolute coefficients times products of prime logarithms dominates this norm. The obstruction persists for every homogeneous polynomial $F(\mathcal N_q,\mathcal R_n)$ with $F(X,0)=aX^d$, $a\ne0$, against any multiple of $\mathcal R_n$, with lower bound $|a||\mathcal N_q(\log)|^d$ (no uniformity in $a,d$ asserted).

In particular a factorization of a degree-four numerator lift by a regulator lift modulo the fifth augmentation power in the rational group ring of positive rational $q$-units is impossible for large $q$ on this nonvanishing assumption. This group ring is a Laurent polynomial ring on primes other than $q$. Its associated graded ring at augmentation is the polynomial ring on their linear classes, as follows by expanding each inverse to finite degree at 1. Multiplication of a degree-four lift by a ring element acts in degree four by its augmentation alone. An integral factorization would also hold over the rationals. This obstruction concerns the specified lifts and uniform error bounds. It does not exclude cancellation at the single real logarithm or identities after taking residue characters.

### Exact finite evaluations can coexist with this separation

In fact the deformation can be approximated with fixed polynomial denominators while preserving all of F34's chosen residue evaluations. Take a nontrivial squarefree modulus $D\mid q-1$ as in F34 Step 16 with regularity and each $\det H_p\ne0$. Combine the given $\lambda_p$ on the positive rational $q$-units by CRT. For each prime $\ell\ne q$ select an integer $b_\ell$ in this combined class such that
$$
|b_\ell/q^4|\le\log\ell,\qquad
|b_\ell/q^4-L_*(\ell)|\le D/q^4<q^{-3}.
$$
The grid has spacing $D/q^4$ and the allowed interval contains the target with length $2\log\ell$ greater than that spacing, so this also works at the endpoints. Extend additively to obtain $L'(\ell)=b_\ell/q^4$. Since $q^4\equiv1\pmod D$, this character reduces exactly to all prescribed ones. Its rational determinant is nonzero by reduction modulo any $p\mid D$, but
$$
0<|\mathcal R_n(L')|\ll_E q^{-3},\qquad
\mathcal N_q(L')=\mathcal N_q(\log)+O_E(q^{-3/2+o(1)}).
$$
Indeed for any positive integer argument $a$ prime to $q$ the character error is at most $q^{-3}\log a/\log2$. Each normalized matrix entry thus changes by $O_E(q^{-3})$ and remains bounded, giving the determinant bound. For $j<q$ the fourth powers change by $O(q^{-3}\log^4 q)$ and F34 Step 19 bounds each coefficient by $O_{E,\epsilon}(q^{1/2+\epsilon})$. Sum over $j$. In particular under the nonzero limit the absolute quotient on these deformed rational evaluations grows at least as $c_E q^3$ while preserving the exact finite quotients. This rules out transfer arguments uniform over such characters. It does not model a perturbation that is small at the large primes, nor does it preserve the real height determinant.

## 3. Finite excess at almost the full scale allowed by the real window

For $M\ge1021$ with binary residue $r=1\bmod M$, and $\delta=|x-1|\le1.863\cdot10^{-423}$, F36 Step 10's strict inequality holds for **every** integer $1\le K\le7\cdot10^{1687}$. This includes $x=W$ on the real window and all cumulative products through 1279 on the inherited support exclusions, with their original hypotheses.

In F36 notation $-9/16\le f\le1$ gives $1/6\le\mathbf E D\le9/8$ using Step 7. Thus the excess is $(g_1^{20K}+g_2^{20K})/(3\mathbf E D)$. The sine formula gives $g_h\ge1-h^2u$ for $h=1,2$, $u=\pi^2\delta^2/6<5.72\cdot10^{-846}$, also at zero by continuity. For $K\le3$ both powers exceed $0.9$ by Bernoulli, giving excess above $1/2$. Otherwise $20u/(1-u)\le1.145\cdot10^{-844}$ gives excess at least $(8/27)\exp(-1.145\cdot10^{-844}K)$. The concave quadratic $s-1.145\cdot10^{-844}s^2$ exceeds $5/4>\log(27/8)$ at both endpoints $2,\sqrt{7\cdot10^{1687}}$, as required.

For a window-only failure control set $\delta=1.862\cdot10^{-423}$, still inside the F36 window. Then $g_2\le g_1$ by the double angle identity. For independent uniforms $j,k$ on $0,\ldots,M-1$, expand $g_1^2=\mathbf E\cos(2\pi\delta(j-k)/M)$. Since $\mathbf E(j-k)^2=(M^2-1)/6$, the Taylor upper bound $\cos v\le1-(1-10^{-6})v^2/2$ for $|v|<10^{-3}$ gives $g_1\le\exp(-1.64\delta^2)$ using $\pi>3.14$ and $M\ge1021$. Therefore the excess is at most $4\exp(-32.8\delta^2K)$, below $\exp(-\sqrt K)$ at $K=8\cdot10^{1687}$ since $32.8\delta^2K-\sqrt K=(9.097523456-\sqrt{80})10^{843}>\log4$. This example is abstract. It constrains what the window alone establishes and says nothing about whether $W$ actually differs from one.

Lean targets include the divisor convolution of $v_\ell$ with the Möbius function, the order inequality via Hasse, the singular determinant after a common tail rescaling, and the scalar quadratic endpoint comparisons. The arithmetic infinite excess remains open.
