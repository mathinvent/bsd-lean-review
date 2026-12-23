# F38. Selmer dimensions from one cyclic direction and a square decomposition

## Scope and results

Write \(E:y^2=x^3-7585x\), \(p\ge103\), \(X_J=\Sha(E/J)[p^\infty]\), \(Y_J=\operatorname{Sel}_{p^\infty}(E/J)\), \(D_J=Y_J^\vee\). A subscript 0 denotes the rational base and \(s=\dim Y_0[p]\). I use F37 records/tame37 §§1–2, including the inherited curve inputs. In particular \(s=4+d\) is even, with \(d=\dim X_0[p]\). All auxiliary extensions below are finite abelian p-extensions of the rationals ramified only at good primes q with \(q\equiv1\bmod p\) and \(p\nmid\#E(\mathbf F_q)\). The algebra does not require any assumption on analytic order, base finiteness or the BSD leading term. The specialization to particular fields uses further inputs identified separately.

* Take a cyclic extension \(L_a\) of degree \(p^a\), with subfields \(L_i\) of degree \(p^i\). Let F be an independent extension with group H of exponent \(p^b\), allowing the trivial group, and \(K_i=L_i F\). Suppose **only on the first cyclic line** that \(\lambda=\dim Y_{L_1}[p]\le p-2\). Then for every \(b<i\le a\),
\[
 \boxed{\dim Y_{K_i}[p]=\lambda |H|,\quad
   E(K_i)=E(K_{i-1}),\quad p X_{K_i}=\operatorname{res}X_{K_{i-1}}.}
 \tag{1}
\]
The norm on the upper Selmer group is precisely multiplication by p. There are no size or rank hypotheses on the short directions, including the mixed lines. For \(H=C_{p^b}\) this gives an exact upper bound in the nonsquare case of F37 Step 29. A more flexible version allows \(\lambda>p-2\).
* For a square with group \(C_p^2\), suppose one line has dimension s. I give a simultaneous direct-sum formula for the kernels of corestriction on divisible-coefficient Selmer groups, including **all singular lines**. When \(X_0=0\) it gives
\[
           pX_K\simeq\bigoplus_{[L:\mathbf Q]=p,\ L\subset K}X_L.
 \tag{2}
\]
This is an abstract group isomorphism. The corresponding decomposition (6) below requires no hypothesis on \(X_0\). Formula (2) cannot be used to assume away the target primary group.
* For fixed \(0<\delta<7/45\), any sufficiently large primes \(p,q\) with \(q\equiv1\bmod p\) and \(q\le p^{1+\delta}\) give a regular line with \(\lambda\le(1/2+\delta+o(1))p\) by the cited nonvanishing and relative comparison. I do not prove there is such a prime q for every p. In particular this bound still grows with p.
* For \(p=109\), the example of conductors 71287 and 1091 has exactly one singular direction. The compositum of the degree-\(109^2\) field of the first conductor and the degree-109 field of the second has p-Selmer dimension 436 and a two-case primary structure computed below. The example uses inherited primary triviality at 109 and the marked point comparison.

## 1. A single long direction

F37 gives restriction descent on Y for every subfield, the identification \(Y_J[p]=\operatorname{Sel}_p(E/J)\) and a square presentation B of \(D_{K_i}\) of size s over \(\mathbf Z_p[C_{p^i}\times H]\). Projection gives presentations on all subfields. These use the relaxed and strict Selmer argument in that note, in particular global duality as in [Milne I.4.10](https://www.jmilne.org/math/Books/ADTnot.pdf). The groups have no p-torsion points. The common rational torsion of order two over every field follows by the inertia and CM argument of F37 §4 independently of the rank.

Here is the more general hypothesis. At a layer \(1\le m\le a\) let \(\lambda=\dim Y_{L_m}[p]\) and let \(\rho\) be the largest Jordan length of a generator minus one on it. Put
\[
 h_H=1+\sum_j (p^{b_j}-1),\quad
 H\simeq\prod_j C_{p^{b_j}},\qquad
 R=\min(\lambda p^b,\rho h_H).
\]
For the trivial group take \(h_H=1\). For \(i\ge b+m\) sufficient conditions for (1) are
\[
       \rho<\varphi(p^m),\qquad R\le(p-2)p^{i-1}.
 \tag{3}
\]
Taking \(m=1\), \(\lambda\le p-2\) implies both conditions for every \(i>b\). For cyclic H one needs only \(\rho\le p-2\) at the first layer, regardless of the sum of the lengths.

**Dimension.** Write \(t=\gamma-1\) in the long direction and \(A=\mathbf F_p[H]\) with augmentation ideal J. Lift the reduced presentation arbitrarily to a polynomial matrix over \(A[t]\), and take its cokernel M over \(A[[t]]\) before imposing \(t^{p^i}=0\). Modulo J its Smith lengths are exactly those at \(L_m\). Indeed truncation at \(t^{p^m}\) gives that presentation, and no length reaches the truncation point. The dual and original lengths agree since inversion changes t by a unit factor. Thus the determinant modulo J is t to power \(\lambda\) times a unit.

There are two bounds on the nilpotence of t on M. One has \(t^\rho M\subset JM\), so \(t^{\rho h_H}M=0\) by the truncated polynomial description of A. Also the determinant kills M by the adjugate. Raising it to power \(p^b\) kills every augmentation correction by Frobenius, giving \(t^{\lambda p^b}M=0\). Hence \(t^R M=0\), so (3) ensures the desired finite quotient already equals M.

In fact M is A-free of rank \(\lambda\). Filter both copies of \(A[[t]]^s\) by powers of J. On each graded piece the matrix is a direct sum of copies of the reduced matrix over \(\mathbf F_p[[t]]\), injective by its nonzero determinant. Consequently the induced filtration on the cokernel has graded pieces equal to the graded cokernels. Indeed any vector mapping into the jth filtration term was in that term, by injectivity on all earlier graded terms. The dimensions add to \(\lambda |H|\). Lifting generators from the \(\lambda\)-dimensional reduction modulo J gives a surjection from \(A^\lambda\), necessarily an isomorphism. This proves the first assertion.

**Top character evaluations.** For each character of \(C_{p^i}\times H\) nontrivial on the last subgroup of order p in the long direction, write \(\gamma\mapsto\zeta\) primitive of order \(p^i\), \(\pi=\zeta-1\). Every element of H has value congruent to one modulo \(\pi^{p^{i-b}}\). Reduction of B modulo \(\pi^{\varphi(p^m)}\) therefore gives the same matrix as on the long line modulo \(p,t^{\varphi(p^m)}\), identifying t with \(\pi\). Here \(p\) has valuation \(\varphi(p^i)\). Since every Smith exponent is below this truncation threshold, all exponents are preserved, the matrix has full rank and its determinant valuation is \(\lambda\). There are exactly \(|H|\) Galois orbits of these characters because each admits a unique representative with a fixed primitive value on \(\gamma\).

By F37 §4, applied with the last subgroup, corestriction is onto and its kernel on Y has order \(p^{\lambda|H|}\). Explicitly, the group-ring quotient by the subgroup norm is a free integer lattice over \(\mathbf Z_p\). On this quotient the matrix is rationally invertible, and its determinant has valuation \(\lambda |H|\) by the orbit count. The snake lemma across the norm injection from the lower lattice gives exactly the dual kernel length. Rational invertibility at these characters also proves equality of point ranks in this adjacent step. Every conjugate difference of a point is therefore rational torsion, so the odd-order subgroup acts trivially.

**Operator identity.** Let \(U=Y_{K_i}\), let \(g=\gamma^{p^{i-1}}\), and put \(z=g-1\). Write the norm as \(N=\sum_{j=0}^{p-1}g^j\). On \(U[p]\) one has \(z^{p-2}=0\), by the bound \(R\) and Frobenius, transferring from the dual by inversion. Hence \(N=z^{p-1}=0\) there. Since the kernel of N and \(U[p]\) have the same order by the preceding calculations, they coincide. Now \(zU\subset U[p]\), so \(pz=0\) and \(z^{p-1}=0\) on all of U. The binomial expansion of N gives \(N=p\) on all of U. Surjectivity and descent identify \(pU\) with the lower group by restriction. The common divisible subgroup contributed by points can be factored out, proving the last assertion in (1) with the actual restriction image.

**Exact exponents.** Let \(i_0\) be an index such that (3) applies to all steps strictly above \(i_0\), and write \(n=i-i_0>0\). For the first-layer hypothesis in (1) take \(i_0=b\). In passing from \(X_{K_{i_0}}\) to \(X_{K_i}\) the divisible corank is unchanged, every positive finite cyclic exponent increases by n and there are exactly
\[
         \lambda |H|-\dim Y_{K_{i_0}}[p]
 \tag{4}
\]
additional exponents n. This follows from the elementary divisor theorem on the compact dual, since multiplication by p lowers finite exponents by one, and upper p-rank and point rank are constant after the first step. In particular for a cyclic line with \(\lambda\le p-2\), the assertion \(X_0=0\) is equivalent to \(p^a X_{L_a}=0\) and also to
\[
       \log_p\#\operatorname{Sel}_{p^2}(E/L_1)<\lambda+6.
 \tag{5}
\]
Indeed \(\#Y_{L_1}[p^2]=p^{\lambda+s}\) since \(pY_{L_1}=Y_0\), and s is even and at least four. The finite level identification follows from absence of p-torsion points. This last equivalence detects support even at a nonminimal line, without requiring that \(\lambda=4\).

## 2. The square with one minimal line

Take \(K/\mathbf Q\) with group \(C_p^2\) generated by \(\gamma,\tau\). Write \(t=\gamma-1,\ u=\tau-1\). Assume that \(L_\infty=K^{\langle\tau\rangle}\) has \(\dim Y_{L_\infty}[p]=s\). For \(j=0,\ldots,p-1\) let \(L_j\) now denote the line where \(\gamma=\tau^j\), using the subscripts locally to this section only. Define
\[
 Q_K=\operatorname{coker}(D_{L_\infty}\xrightarrow{\mathrm{cor}^\vee}D_K),\qquad
 Q_j=\operatorname{coker}(D_0^{\rm base}\xrightarrow{\mathrm{cor}^\vee}D_{L_j}).
\]
Here \(D_0^{\rm base}=D_{\mathbf Q}\), not the line with \(j=0\). These are modules for \(\mathcal O=\mathbf Z_p[\zeta_p]\) with \(\tau=\zeta_p\), since the maps have image the corresponding subgroup norm times the full upper module by F37 §2. Put \(\pi=\zeta_p-1\). Then
\[
       \boxed{\pi^p Q_K\simeq\bigoplus_{j=0}^{p-1}\pi Q_j.}
 \tag{6}
\]
Moreover \(Q_K\) has exactly s Smith entries, each a free summand or a nonzero cyclic summand of length at least p. To reconstruct them from (6), append zero lengths to the right side up to s entries and increase finite lengths by p. The free entries remain free. All assertions use only the one minimal line.

For the proof let \(W=\mathbf Z_p[\langle\tau\rangle]\), \(\mathfrak m=(p,u)\), \(R(t)=(1+t)^p-1\). Lift the presentation matrix to \(B(t)=\sum B_i t^i\) over \(W[t]\). Its constant coefficient belongs to \(\mathfrak m\), and \(B_1\) is invertible by minimality on the long line after reduction modulo \(\mathfrak m,t^2\). There is a matrix T with entries in \(\mathfrak m\) satisfying
\[
     B_0+B_1 T+\sum_{i\ge2}B_i T^i=0.
\]
Indeed iteration of \(-B_1^{-1}(B_0+\sum_{i\ge2}B_i T^i)\) raises the precision of differences by a power of \(\mathfrak m\), and W is complete since \(u^p\in pW\). Subtracting this identity gives a right factor \(t\mathbf1-T\) of B. The left factor is invertible modulo \((\mathfrak m,t)\), hence over the group ring, which is local. Consequently
\[
  D_K\simeq W^s/R(T)W^s,\qquad
  D_{L_j}\simeq W^s/(T-((1+u)^j-1)\mathbf1)W^s.
 \tag{7}
\]
The first elimination amounts to sending \(t^k v\) to \(T^k v\), and the second follows by projecting to each line.

Apply \(W\to\mathcal O\) at \(u=\pi\) to obtain the presentations of Q. Write \(T(\pi)=\pi A\), \(c_j=(\zeta_p^j-1)/\pi\), and \(P(A)=\prod_j(A-c_j\mathbf1)\). The matrices for \(Q_K,Q_j\) are respectively
\[
              \pi^p P(A),\qquad \pi(A-c_j\mathbf1).
\]
The scalars \(c_j\) have pairwise distinct residues j. Chinese remaindering for the action of the polynomial variable by A therefore gives
\[
   \mathcal O^s/P(A)\mathcal O^s
   \simeq\bigoplus_j \mathcal O^s/(A-c_j\mathbf1)\mathcal O^s .
\]
This proves (6), including the assertion about zero lengths, even when some of the matrices have nonzero rational kernels.

Now suppose \(X_0=0\). Then \(D_{\mathbf Q}=\mathbf Z_p^4\) and \(s=4\), so the augmentation of the square matrix B is exactly zero. The iteration shows \(T(0)=0\) in W under \(u\mapsto0\). Both matrices in (7) land in \(uW^s\). Evaluation at \(\pi\) identifies \(uW\) with \(\pi\mathcal O\) since its kernel in W is generated by the norm vector and that vector has nonzero augmentation. Splitting the free augmentation quotient over \(\mathbf Z_p\) gives
\[
 D_K\simeq\mathbf Z_p^4\oplus\pi Q_K,\qquad
 D_{L_j}\simeq\mathbf Z_p^4\oplus\pi Q_j
 \quad\text{as }\mathbf Z_p\text{-modules}.
 \tag{8}
\]
On the first extra summand multiplication by p has image \(\pi^p Q_K\), since \(p\mathcal O=\pi^{p-1}\mathcal O\). On the minimal line \(Y_{L_\infty}=Y_{\mathbf Q}\) by (1), the common divisibility and the rank-four p-rank. Equivalently its dual is free of rank four.

The finite elementary divisors of \(D_J\) are exactly those of the reduced primary group \(X_J\) by Kummer and divisibility of the point subgroup. The divisible corank of \(Y_K\) minus four is the sum of the corresponding differences on the lines by (6)–(8). The point ranks have the same relation by the rational character decomposition of \(C_p^2\), since each nontrivial character factors through exactly one line. Subtraction gives the corank relation for X as well. Combining these facts proves (2), since the minimal line contributes no primary group. In particular, each positive finite exponent on any line increases by one, and the extra exponents one are determined from \(\dim Y_K[p]=4p\) and the common rank and corank relations. This dimension also follows directly from (8) since every summand of \(\pi Q_K\) has length at least \(p-1\) or is free.

## 3. Quantitative upper bounds at small conductors

For \(q\equiv1\bmod p\) write \(k=(q-1)/p\). If \(2\sqrt q<p-2\) and \(q<p^2\), q is regular. Indeed Hasse and nonregularity would give \(a_q=2\). Inert primes have trace zero. At split primes the Gaussian CM Frobenius of norm q would have real part one, giving \(q=1+v^2\) with \(p\mid v\), impossible.

Use the F31 Steps 1–4 notation for degree p. Let
\[
   b_j=(B_j-B_0)/\Omega,\quad
   \theta=\sum_j b_j\zeta_p^j,\quad P=N_{\mathbf Q(\zeta_p)/\mathbf Q}(\theta),
   \quad P_0=64\cdot7585^3.
\]
Assume \(P\ne0\). The grid \(P_0 b_j\in\mathbf Z\) and Parseval give the fully finite bound with \(\bar b=p^{-1}\sum b_j\)
\[
 v_p(P)\le\frac{p-1}{2}\log_p\!\left(
   \frac{p P_0^2}{p-1}\sum_j |b_j-\bar b|^2\right).
 \tag{9}
\]
Indeed the norm of \(P_0\theta\) is a nonzero integer of the same p-valuation. The geometric mean of its squared conjugate absolute values is at most the displayed arithmetic mean by orthogonality. One can remove any common factor of the integral coefficients that is prime to p before this step.

When \(v_p(P)\le p-2\) and q is regular, one has the equality
\[
                     \lambda=v_p(P).
 \tag{10}
\]
For precision about the external input, F31's nonzero relative comparison uses [Burungale–Flach Theorem 1.2 and Corollary 7](https://arxiv.org/pdf/2206.09874) on the adjacent trace kernel, with [Milne I.6.26, I.7](https://www.jmilne.org/math/Books/ADTnot.pdf) and the volume computation in F30. It requires no base group finiteness. The augmentation lattice over \(\mathbf Q(i)\) gives the full integer ring \(\mathbf Z[i,\zeta_p]\) of degree twice the dimension, and the CM-field quadratic twist is isomorphic through i. Nonvanishing follows for the kernel over the CM field by squaring its rational L-value. The relative comparison gives surjective corestriction on X with kernel length \(v_p(P)-4\) and no point growth. The point contribution to the kernel on Y is four, since norm on the unchanged divisible point group is multiplication by p. Hence the full Y-kernel is finite of length \(v_p(P)\). The group-ring quotient by the norm gives its dual as the cokernel of the projected matrix B at \(\zeta_p\). All Smith lengths therefore sum to \(v_p(P)\). Reduction modulo \(\pi^{p-1}\) identifies this cokernel with the reduction of \(D_{L_1}\) modulo \(p,t^{p-1}\). Since no length reaches \(p-1\), truncating the original Jordan lengths has not shortened any of them. This proves (10).

For a uniform version take \(0<\delta<7/45\) and \(q\le p^{1+\delta}\) as above. Then \(p>q^{45/52+\epsilon}\) for some fixed \(\epsilon>0\), so [Dasgupta and Khan, Theorem 1.2](https://arxiv.org/pdf/2502.19566) gives \(P\ne0\) for all sufficiently large such primes. Their normalized central point is \(1/2\), corresponding to 1 here. The form is holomorphic with rational Fourier coefficients and trivial nebentypus. The characters are primitive, of prime modulus q and order p. This application uses their stated theorem. It does not require the sharper recent claimed exponent.

One has \(|I(a/q)|\ll_E\log(2q)\). To see this, split the path into Farey edges using consecutive continued fraction convergents and the initial edge from infinity. There are \(O(\log(2q))\) edges by Fibonacci growth. Each integral is among finitely many values up to orientation, since the edges are translates under \(\mathrm{SL}_2(\mathbf Z)\) and the form is invariant as a differential under a finite-index subgroup. Thus \(b_j\ll_E k\log(2q)\). Equation (9) gives
\[
     v_p(P)\le(1/2+\delta+o(1))p.
\]
Regularity and the strict bound below \(p-2\) are automatic eventually. This proves the asserted upper bound by (10). For a prime q in this size range, the p-part of its tame group is only order p. The estimate alone does **not** give a longer cyclic extension ramified at the same q. In particular one must not use this q as the start of an arbitrarily deep tame tower. The elementary finite bounds (9)–(10) themselves apply at larger conductors too.

## 4. Two explicit tests

For a regular line L let \(\mathcal A=\ker(\mathrm{Res}_{L/\mathbf Q}E\to E)\) be its trace kernel. Then
\[
 Q(L)=(\ker(Y_L\to Y_0))^\vee
 \simeq\operatorname{Sel}_{p^\infty}(\mathcal A/\mathbf Q)^\vee.
 \tag{11}
\]
The trace sequence has connected kernel, so it is exact on geometric p-divisible torsion. There is a global injection on first cohomology since \(E(\mathbf Q)[p^\infty]=0\). Local Kummer conditions pull back exactly because the kernel of \(H^1(\mathbf Q_v,\mathcal A)\to H^1(\mathbf Q_v,\mathrm{Res}\,E)\) is the quotient of the local points by trace. This quotient vanishes. It is killed by p, and at ramified regular and additive bad primes the local points are p-divisible. At unramified good primes the norm on residue points is onto by Lang's theorem, and on the formal filtration one lifts the residue-field traces successively by completeness. The other places split. Shapiro gives (11) up to action inversion, preserving lengths.

By F33's two-layer lift result the number of Smith entries of \(Q(L)\) of length at least two, including free entries, is the nullity of the full obstruction matrix. Indeed the first and second kernel layers are the corresponding torsion subgroups of the divisible-coefficient Selmer group by absence of global p-power torsion on the trace kernel and local Kummer pullback. Multiplication by \(T=\sigma-1\) from the second to first layer has image the obstruction kernel by F33. Each entry of length at least two contributes one to that dimension. An invertible matrix thus gives s entries of length one, hence \(\dim Y_L[p]=s\) by reduction modulo \(\pi^{p-1}\) as in (10).

Use the inherited exclusion at 109 in F29 Step 24 and the point comparison F34–F35 marked (T) there. Thus \(s=4\) and \(X_0=0\) at this p. For conductors 71287, 1091 and 3271 all primes are inert and regular, with \(n=q+1\). Taking the logarithm sending 2 to one, the half-polarized matrices from \(n^{-2}\lambda_q(a_n(P))\) on the F18 basis are
\[
 A=\begin{pmatrix}
 32&89&102&100\\89&21&26&51\\102&26&46&72\\100&51&72&16
 \end{pmatrix},\qquad
 B=\begin{pmatrix}
 88&18&25&48\\18&95&55&96\\25&55&39&57\\48&96&57&19
 \end{pmatrix},\qquad
 C=\begin{pmatrix}
 92&40&63&70\\40&82&34&28\\63&34&97&20\\70&28&20&59
 \end{pmatrix}.
\]
The determinants are \(84,64,51\) modulo 109. The pencil \(A+tB\) has exactly one singular member over the base field at \(t=102\), with leading three-by-three minor 89. The pencil \(A+tC\) has none. Independent nonzero scalings preserve the counts and ranks.

Take \(L_2\) the degree-\(109^2\) subfield of the conductor-71287 field since \(71287-1=6\cdot109^2\), and \(L_1\) its first layer. For F use the degree-109 field of conductor 1091 or 3271. Independence follows by disjoint ramification. At both \(K_i=L_i F\), \(i=1,2\), the p-Selmer dimension is 436. Indeed (11) gives minimality of the long line, (8) the first dimension and (1) the second, with \(E(K_2)=E(K_1)\), \(pX_{K_2}=\operatorname{res}X_{K_1}\).

* For 3271 every line is minimal, so the point groups stay rational. Equations (6)–(8) give \(X_{K_1}\simeq C_p^{432}\) and (4) gives \(X_{K_2}\simeq C_{p^2}^{432}\).
* For 1091 exactly one factor \(\pi Q_j\) is nonzero. It has one generator by (11) and the minor test, so is \(\mathcal O/\pi^e\), \(1\le e<\infty\), or free of rank one. In the finite case no rank growth occurs and \(X_{K_1}\) is the additive group of \((\mathcal O/\pi^{108})^3\oplus\mathcal O/\pi^{108+e}\). Its p-length is \(432+e\), that of \(X_{K_2}\) is \(864+e\), and all 432 exponents increase by one. Alternation forces e even. In the free case the Selmer corank is \(4+108=112\) at both fields. The point rank is 4 or 112 by rational character decomposition. The primary divisible corank is 112 minus that point rank and the reduced primary groups are \(C_p^{324}\) and \(C_{p^2}^{324}\). This calculation does not distinguish the alternatives.

The local replay below uses the inherited homogeneous division-polynomial implementation in checks/coord.py (run in checks/). It starts at twice each point, as in F34–F35. Only inert primes are needed.

```python
from coord import *
from math import isqrt
p=109
def prime(n):return n>1 and all(n%i for i in range(2,isqrt(n)+1))
def mats(q):
 assert prime(q) and q%p==1
 if q%4==3:n=q+1
 else:
  vals={i*i%q for i in range(q)}
  n=1+sum(0 if (v:=(x*x-D)*x%q) not in vals else 1 if v==0 else 2 for x in range(q))
 assert n%p
 g=next(i for i in range(2,q) if pow(i,(q-1)//p,q)!=1)
 logs={pow(g,j*((q-1)//p),q):j for j in range(p)}
 def h(P):return logs[pow(num(P,q,n),(q-1)//p,q)]*pow(n,-2,p)%p
 diag=[h(P) for P in Ps]
 H=[[diag[i] if i==j else (h(add(Ps[i],Ps[j]))-diag[i]-diag[j])*pow(2,-1,p)%p for j in range(4)] for i in range(4)]
 return n,g,H,det(H,p)
def zeros(A,B):
 return [t for t in range(p) if not det([[x+t*y for x,y in zip(a,b)] for a,b in zip(A,B)],p)]

n,g,A,d=mats(71287)
for q in [71287,1091,3271]:
 n,g,B,d=mats(q)
 print(q,n,g,d,B)
 if q!=71287:
  print(zeros(A,B),[det([[x+t*y for x,y in zip(a,b)] for a,b in zip(A,B)],p) for t in range(5)])
 if q==1091:
  print(det([[(x+102*y)%p for x,y in zip(a,b)][:3] for a,b in zip(A,B)][:3],p))

```

## 5. Limits

The tests give no uniform bound \(\lambda<6\) or bound \(<\lambda+6\) in (5). In particular (2) is proved on a known trivial base and cannot be used to assume away the support. If (5) held on one eligible line for every unexcluded prime, then \(s_y=1\) in F37 Step 28 and its integrand would eventually agree with its base-free version, since \(f_0=o(\sqrt y)\). The uncentered limit would still have to give the analytic rank and exact leading coefficient. Neither the uniform exclusion nor this limit is proved here. The arguments and finite replay are outside any Lean verification. Useful finite algebra includes the binomial norm when \(pz=0\) and \(z^{p-1}=0\), the two determinant pencils and \(4\cdot109-4=432\).

