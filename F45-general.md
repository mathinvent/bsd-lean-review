# F45. A parity constraint with integer L-values, and two finite ways to identify the analytic series

## 1. Results and normalization

Use the F44 real period, height and local conventions. Put
\[
 A=\sqrt{N_E}/(2\pi),\quad F(z)=A^z\Gamma(1+z)L(E,1+z)
   =\sum_{j\ge0}c_jz^j,\quad
 \Lambda=\Omega C_{\rm fin} R/\#E(\mathbf Q)_{\rm tors}^{\,2}.
\]
Here \(R\) uses a basis of the free lattice of algebraic rank r. Check the functional equation sign is \((-1)^r\) first, since a different sign precludes full BSD. The variables \(S_m=\#\mathrm{Sha}[m!]\) below are finite descent orders. The shortened choice for the marked curve is specified separately.

The new estimate uses just \(L(E,2),\ldots,L(E,m+1)\), at integers strictly inside the absolutely convergent half-plane. There are no samples of derivatives and no required small error in the decision threshold. Let \(\mathcal I_m(S)\) be the squared minimum in §2. Then, for the actual orders, exactly one of the following holds.

* Under full BSD, \(\sqrt{\mathcal I_m(S_m)}\le36\max(1,A^2)\) eventually.
* In every failure case consistent with parity and the basis input, \(\sqrt{\mathcal I_m(S_m)}\gg_E m\log m\) eventually.

Thus a **linear** upper bound with any fixed implicit constant, even along a single unbounded subsequence, suffices for full BSD. The analytic gap in this dichotomy is proved. The requisite arithmetic upper bound is open. The forced vanishing at degree \(r+1\) of the *completed* series is essential to the gap at the leading coefficient.

For the marked curve the test separates the unit candidate from every possible hidden first layer over an explicit finite range much longer than the current prime exclusions. This does not certify a new prime exclusion by itself. Sections 5–6 independently remove two burdens from the finite-list problem of F44. One can identify the full analytic series just from real periods on a supplied list, or with at most one prime-power Selmer comparison per eliminated alternative on auxiliary rank-zero inputs.

## 2. Bounded analytic function and integer nodes

Put
\[
 z=\frac{w}{1-w},\qquad
 G(w)=\frac{L(E,1+z)}{(1+z/2)^2}
      =M(w) F(z),\qquad
 M(w)=\frac{A^{-z}}{(1+z/2)^2\Gamma(1+z)} .
\]
Write \(\mu=M'(0)=\gamma_{\rm Euler}-1-\log A\). The unit disk maps to \(\Re z>-1/2\). In this disk
\[
                 \|G\|_{H^2}\le\|G\|_\infty\le H=36\max(1,A^2).    \tag{1}
\]
Indeed \(|a_n|\le d(n)\sqrt n\) by the local Euler factors, hence \(|L(E,2+it)|\le\zeta(3/2)^2<9\), and the same upper bound holds further right. At \(z=-1+it\), the functional equation gives
\[
 |L(E,it)|\le9 A^2 |t|\sqrt{1+t^2}.
\]
The gamma quotient here is \(|\Gamma(2-it)/\Gamma(it)|\), with the value at zero taken by continuity. Dividing by \(|1+z/2|^2=(1+t^2)/4\) gives the desired bound. To justify the strip argument, the Fricke integral of F42 bounds F uniformly on \(-1\le\Re z\le1\) by absolute integration with the double exponential tail. The reciprocal gamma factor has at most exponential growth there by Stirling. Apply the maximum principle on growing rectangles to the quotient multiplied by \(\exp(\eta(z^2-1))\) for positive real \(\eta\), then let \(\eta\downarrow0\). The \(H^2\) bound follows by the mean square identity on circles and passage to the limit.

Take \(x_i=i/(i+1)\) for \(1\le i\le m\). The actual samples are
\[
       G(x_i)=4L(E,i+1)/(i+2)^2,\qquad
       b_m=\prod_i x_i=1/(m+1).
\]
Set
\[
 D_m=\sum_i(x_i^{-1}-x_i)=2\sum_{i=1}^m\frac1i-1+\frac1{m+1}
     =2\log m+O(1).
\]
For \(S\ge1\) integral prescribe the Taylor coefficients of G through degree \(r+1\) to be those of
\[
 P_S(w)=\Lambda S w^r\big(1+(r+\mu)w\big).
\]
Indeed when all lower terms vanish and \(c_r=\Lambda S\), the functional equation gives \(c_{r+1}=0\), and the change of variable and analytic multiplier give precisely this jet. Define
\[
 K_{ij}=(1-x_ix_j)^{-1},\quad
 v_i=\frac{G(x_i)-P_S(x_i)}{x_i^{r+2}},\qquad
 \mathcal I_m(S)=(\Lambda S)^2(1+(r+\mu)^2)+v^{\mathsf T}K^{-1}v.
\]
By the projection proof in F44 general44 §2 this is the minimum squared Hardy norm among series matching the jet and all samples. Put
\[
 U_m(S)=\frac{\sqrt{\mathcal I_m(S)}}{m+1},\quad
 B_m(w)=\prod_i\frac{x_i-w}{1-x_iw},\quad
 d_j=[w^j]\frac{b_m}{B_m(w)} .
\]
The same correction argument gives, for \(J_n\) collecting coefficients through n,
\[
 \left|U_m(S)-\left\|J_{r+1}\!\left(\frac{b_m}{B_m}(P_S-G)\right)\right\|\right|
       \le\frac{H}{m+1}.                                        \tag{2}
\]
The minimum and estimate are exact. Inversion in floating point near the boundary is not proposed.

## 3. Elimination of the unknown order and the exact growth gap

Write \(D=D_m\) and \(s_j=\sum_i(x_i^{-j}-x_i^j)\). Logarithmic differentiation gives
\[
 d_0=1,\qquad j d_j=\sum_{a=1}^j s_a d_{j-a},\qquad
 s_1=D,\quad 0<s_a\le a 2^{a-1}D.
\]
The last estimate is the difference of powers with \(1/2\le x_i<1\). Induction gives for each fixed \(j\ge1\)
\[
 d_j=\frac{D^j}{j!}+O_j(D^{j-1}), \qquad 0<d_j\le(D+2)^j.          \tag{3}
\]
For the uniform bound, substitute the induction bounds in the recurrence and use \(a/j\le1\). The resulting upper bound is \(D\sum_{a=1}^j 2^{a-1}(D+2)^{j-a}=(D+2)^j-2^j\).

Let \(g_l=[w^l]G(w)\), \(\alpha=r+\mu\). The last two coordinates of the correction vector in (2) are
\[
 X=\Lambda S-\sum_{l=0}^r d_{r-l}g_l,\qquad
 Y=(D+\alpha)\Lambda S-\sum_{l=0}^{r+1}d_{r+1-l}g_l.
\]
Eliminate S before estimating the absolute values,
\[
 Y-(D+\alpha)X=
    \sum_{l=0}^r \big((D+\alpha)d_{r-l}-d_{r+1-l}\big)g_l-g_{r+1}. \tag{4}
\]
Suppose some \(c_j\ne0\) with \(j<r\) and choose the first such j. Then \(g_l=0\) for \(l<j\), \(g_j=c_j\). For \(a=r-j\ge1\), the right side of (4) is
\[
            \frac{a}{(a+1)!}\,c_jD^{a+1}+O_E(D^a).
\]
Since the left side is bounded by \((1+|D+\alpha|)(U_m(S)+H/(m+1))\), this forces \(U_m(S)\gg_E D^a\) for **every** S, uniformly, eventually. In particular a varying arithmetic order cannot offset a lower coefficient, even at a sparse set of late indices.

If the lower coefficients vanish, \(g_r=c_r\) and \(g_{r+1}=\alpha c_r\). Thus the correction norm in (2) equals
\[
                \sqrt{1+(D+\alpha)^2}\,|\Lambda S-c_r| .         \tag{5}
\]
The factorial subgroups are nested and exhaust the torsion group. Their orders diverge or stabilize to its full finite order. In the failure case \(|\Lambda S_m-c_r|\) is therefore eventually bounded below by a positive constant. This gives the claimed gap \(U_m(S_m)\gg_E\log m\). In the success case the actual G is eventually feasible, proving the upper estimate of §1. This covers rank zero as well. In particular a cofinal \(U_m(S_m)\le1\) would imply exact equality. No lower bound for the size of a nonzero leading discrepancy was required in the proof.

One can use the finite rank and saturation test of F42 general42 §§3–5 first. If it fails, its necessity under full BSD refutes that assertion. If it succeeds it supplies the actual r and R. A parity mismatch then also refutes full BSD. This leaves the arithmetic growth estimate, which remains unproved.

## 4. Explicit marked finite window

For \(E:y^2=x^3-7585x\) set \(r=4\), \(\Lambda=4\Omega R\), and
\[
      S_m=\prod_{p\le m}\#\mathrm{Sha}[p],\qquad H_0=36\cdot7000^2.
\]
From the F44 arithmetic exclusions and even dimension at remaining p, this order is either one or at least \(2713^2\). The F38 bounds \(c_0=0\), \(|c_2|,|c_4-\Lambda|<10^{-1203}\) and \(\Lambda>246\) are the only central data used below. They imply that in (5) exact equality at any positive integer can only have \(S=1\). The actual first-layer orders are nondecreasing. If any is greater than one, they stay separated from the leading coefficient. If all are one, the whole obstruction group is zero by torsion. This verifies the same asymptotic dichotomy for these marked inputs without assuming finiteness.

The finite statement for \(D_m+2\le10^{390}\) is
\[
 \boxed{\quad U_m(S_m)\le1+H_0/(m+1)\quad\Longleftrightarrow\quad S_m=1.\quad}  \tag{6}
\]
It includes \(1\le m\le10^{10^{389}}\), since \(D_m+2\le4+2\log m\) and \(\log10<3\).

For \(S=1\) the jet through degree five of \(P_1-G\) equals that of
\[
                  M(w)\big(-c_2 z^2+(\Lambda-c_4)z^4\big).
\]
On \(|w|=1/4\) we have \(|z|\le1/3,\ 1<A<7000\), and \(|M(w)|<80\). In fact \(A^{1/3}<20\), the rational factor is below two, and the gamma product gives
\[
 |1/\Gamma(1+z)|\le
 \exp\!\left(\tfrac13+\frac{(1/3)^2}{2(1-1/3)}\sum_{n\ge1}n^{-2}\right)<2 .
\]
Each jet coefficient is bounded by \(4^5\cdot80\cdot(1/9+1/81)10^{-1203}<10^{-1198}\) by Cauchy's inequality, and degrees zero and one vanish. By (3) each correction coordinate is bounded by \(6\cdot10^{-1198}(D_m+2)^3\), so its vector norm is less than \(10^{-25}\) throughout the range. This proves the upper estimate in (6) by (2). For a larger candidate S, the degree-four coordinate alone changes by \(\Lambda(S-1)\). Thus
\[
 U_m(S_m)>246(2713^2-1)-1-H_0/(m+1)>1+H_0/(m+1)
\]
in the second case, since \(246(2713^2-1)>36\cdot7000^2+2\). This proves (6) without evaluation of any large matrix or unproved extrapolation from a numerical sequence. Actual success is only certified through the available prime exclusions. In particular the huge upper index in (6) does **not** establish the condition for arbitrarily large m.

## 5. Real period separation without a twist input

For elliptic curves over \(\mathbf Q\) take full real periods of minimal rational Néron differentials. The following consequence of the [analytic subgroup theorem of Wüstholz](https://wglobke.github.io/publications/Wuestholz1989.pdf) applies even if some pairs become isogenous after extending the field.

**Period separation.** Real periods of pairwise nonisogenous curves over \(\mathbf Q\) are linearly independent over \(\mathbf Q\).

Suppose there is a rational relation, discarding all zero coefficients. On the product of these elliptic curves take the rational hyperplane in the Lie algebra given by this relation in the coordinates provided by the rational differentials. It contains the vector of periods divided by three. The exponential is a nonzero torsion point because each full real period is either one or two times the primitive real period of the identity component. The analytic subgroup theorem gives a positive-dimensional algebraic subgroup over \(\overline{\mathbf Q}\) with Lie algebra in this hyperplane. Take its identity component and sum all its finitely many Galois conjugates. The sum is a positive-dimensional abelian subvariety defined over \(\mathbf Q\), with Lie algebra still in the rational hyperplane.

Such a subvariety must contain a coordinate elliptic factor. Indeed take a minimal nonzero abelian subvariety over \(\mathbf Q\) inside it. A nonzero projection to one factor is surjective and its kernel has trivial identity component by minimality. The subvariety is therefore an elliptic curve isogenous to that factor over \(\mathbf Q\). All other projections vanish by nonisogeny. A coordinate factor is impossible since none of the coefficients in the relation is zero. This proves separation. The restriction to rational coefficients is essential for the descent.

Conversely a rational isogeny gives a rational ratio of the full periods. More precisely, choose one of least degree d. Its kernel is cyclic since a noncyclic kernel would contain the full torsion of some prime order, permitting division by that multiplication map. By the [classification of rational cyclic isogenies, Theorem 2.1](https://arxiv.org/pdf/1711.00412#page=3), \(d\le163\). Factor along the characteristic subgroups of the cyclic kernel to obtain rational prime-degree isogenies. At a step of degree p the ratio of full real periods lies in \(\{1,p,1/p\}\) by [Dokchitser and Dokchitser, Theorem 8.2](https://arxiv.org/pdf/1208.5519#page=17). Consequently in reduced form the numerator and denominator of the period ratio have product dividing d.

For a supplied finite list of curves representing distinct rational isogeny classes and promised to contain the target class, form all numbers \((a/b)\Omega_i\) with positive integers \(ab\le163\) and \(\gcd(a,b)=1\). They are distinct. Simultaneously refine rigorous period intervals until these finitely many intervals are pairwise disjoint, then refine the target period until it meets just one. This terminates without testing equality of arbitrary computable reals. The target period must be one of the listed numbers. Thus this single arithmetic real datum identifies the target class and hence all its Euler factors and integer samples. The list can be expensive, and a class promise or verified complete list is required. No auxiliary descent or low-corank assertion is used in this identification.

Period separation is not a linear independence assertion with coefficients involving regulators or derivatives of L-functions. In particular it does not prove that the normalized leading coefficient lies on the line \(\mathbf Q\Omega\).

## 6. A distinct finite comparison using one prime power per rival

Keep the finite list of F44 general44 §7, with h distinct newforms of the given conductor and sign and the target class represented. This alternative uses F44's first-moment separation and its low-rank arithmetic hypotheses for the target twists. For CM targets these are specified there via Burungale–Flach and Burungale–Tian. In the general case retain the hypotheses explicitly.

For each allowed discriminant d write the real period, Tamagawa product and torsion order of the **target** twist as \(\Omega_d,C_d,t_d\). For the different reference curves \(E_i\), compute enclosures of
\[
          Q_{i,d}=\frac{t_d^2 L(E_i\otimes\chi_d,1)}{\Omega_d C_d}.
\]
The target row consists of zero or positive square integers by the auxiliary rank-zero formula and the perfect alternating pairing. The other rows have no assumed integrality. One can find finitely many d, without knowing the first sufficiently large X in F44, such that the candidate vectors are distinguishable. Dovetail enumeration of d and interval refinement. For each pair of different rows, F44 (8) gives some column with distinct entries, so eventually each pair has disjoint enclosures at some column. Positive scaling common to the column preserves distinction. Retain the union of these finitely many columns and refine to widths less than one. Delete any row with an interval containing no nonnegative square integer. For each surviving row record the unique square in each interval. The target survives and these vectors are pairwise distinct.

At most \(h-1\) adaptive single-prime-power Selmer comparisons now suffice. Choose two surviving rows and a column d where their candidate squares u and v differ. If both are positive choose a prime p with different valuations, ordering them so that
\(v_p(u)=2a<v_p(v)=2b\). If one is zero set \(v=0\) and choose any prime not dividing \(u>0\), so \(a=0\). Query only
\[
      Z=\frac{\#\mathrm{Sel}_{p^{a+1}}(E_d/\mathbf Q)}
                  {\#E_d(\mathbf Q)[p^{a+1}]} .
\]
If u is correct then \(Z=p^{2a}\). Indeed the p-primary group has order \(p^{2a}\) with exponent at most \(p^a\) by the perfect alternating pairing. If \(v>0\) is correct then \(Z\ge p^{2a+2}\). Either the whole primary group is killed at the queried depth, or an element of maximum order greater than \(p^{a+1}\) has a partner of the same order with pairing of that order. They generate two independent cyclic groups, each contributing \(p^{a+1}\) at the queried depth. Finally if \(v=0\) is correct, positive \(p^\infty\)-Selmer corank gives \(Z\ge p>1\) as in F43 local43 §2. In all cases a single comparison with \(p^{2a}\) eliminates at least one of the two rivals without eliminating the target. Iterate to identify the class. The proof does not treat every surviving square as the order of an actual auxiliary group. Only the correct row needs to satisfy the implications.

This removes the large composite levels in the finite identification step, with no claim about the global difficulty of an individual descent. The actual base orders in §1 remain separate. Neither identification method supplies the missing arithmetic upper bound on the interpolation minimum.

## 7. Removing the matrix entirely with one finite sum

One can keep the extra derivative supplied by parity and eliminate the need for any analytic sampling or matrix inversion. This also removes the simultaneous use of two sizes to prevent a spurious cancellation by growing arithmetic orders. Let \(B\) be an integer strictly larger than \(4A/\Lambda\), and put \(T_m=\min(B,\#\mathrm{Sha}[m!])\). No bound on the actual group is assumed. By F42 general42 (1), \(|c_r|\le4A\), so the clipped endpoint cannot be correct. Use
\[
 K_r(v)=\frac4{(r+1)!}\int_0^v(v-u)^{r+1}u e^{-2u}\,du\quad(v\ge0),
 \qquad Z_r(X)=\sum_{n\le X}\frac{a_n}{n}K_r(\log(X/n)).
\]
Here \(a_n\) is the ordinary Hasse–Weil coefficient. The kernel is positive for \(v>0\) and is elementary by integration by parts. Write \(q_j=[s^j](4L(E,1+s)/(2+s)^2)\). For every \(X>1\),
\[
 \boxed{\left|Z_r(X)-\sum_{j=0}^{r+1}q_j
         \frac{(\log X)^{r+1-j}}{(r+1-j)!}\right|
       \le\frac{36A^2}{\pi(r+1)X}.}                              \tag{7}
\]
Indeed the Laplace transform of the kernel is \(4/(s^{r+2}(2+s)^2)\) by convolution. Inversion on \(\Re s=1\) and absolute convergence give \(Z_r(X)\) as the upwards line integral divided by \(2\pi i\) of
\[
                    \frac{4L(E,1+s)X^s}{s^{r+2}(2+s)^2}.
\]
The endpoints present no ambiguity since \(K_r(0)=0\). Move to \(\Re s=-1\). The strip bound proved in §2 kills the horizontals even for \(r=0\). The pole at zero contributes exactly the displayed polynomial. On the new line the absolute integral is bounded by
\[
  \frac{36A^2}{2\pi X}
      \int_{-\infty}^{\infty}\frac{|t|\,dt}{(1+t^2)^{(r+3)/2}}
     =\frac{36A^2}{\pi(r+1)X}.
\]

Take \(X_m=10^9m\) for definiteness. Full BSD, after the basis and parity input, is equivalent to the following **one finite-sum inequality on an unbounded subsequence**,
\[
         \left|Z_r(X_m)-\Lambda T_m(\log X_m+\mu)\right|\le1.       \tag{8}
\]
If the formula holds, the clip is eventually inactive and \(q_j=0\) for \(j<r,\ q_r=\Lambda T_m,\ q_{r+1}=\mu\Lambda T_m\) by parity and the multiplier at zero. Thus (7) proves eventual success. Conversely \(T_m\) stabilizes as a bounded nondecreasing integer sequence. On the asserted subsequence a fixed polynomial in \(\log X_m\) is bounded, so all its nonconstant coefficients vanish. This gives \(q_j=0\) for \(j<r\), hence \(c_j=0\) there, and \(c_r=q_r=\Lambda\lim T_m\). In particular \(\lim T_m<B\), proving that the actual orders stabilize, so they exhaust a finite group of exactly that order. This proves both the analytic order and the exact formula. The constant term is then automatically correct by parity. The same proof works with any fixed finite tolerance greater than zero.

For the marked curve substitute \(T_m=\min(2,\prod_{p\le m}\#\mathrm{Sha}[p])\). Even though \(2\) need not exceed \(4A/\Lambda\), the marked enclosure \(c_4<2\Lambda\) guarantees strict separation. Below the clipped endpoint the only possible order is one, which excludes every nonzero torsion class. Moreover for \(\log X_m\le10^{390}\) the inequality (8) holds **precisely** when \(T_m=1\). To see this, on \(|s|=1/4\) the multiplier \(4A^{-s}/((2+s)^2\Gamma(1+s))\) has modulus at most 80 by the same estimate as in §4. Thus the coefficients of the polynomial in (7) through the contribution of \(q_5\), after subtracting \(\Lambda(\log X_m+\mu)\), have the same \(10^{-1198}\) bounds as before, and only powers up to three occur. Its residual has absolute value at most \(4\cdot10^{-28}\). The analytic tail in (7) is below \(1/8\) since \(36\cdot7000^2\cdot8<3\cdot5\cdot10^9\). But \(\log X_m+\mu>10\), using \(\log 7000<9\), \(\log10>20/9\). Replacing one by two consequently moves the target by more than 2460. This version needs no even-dimension input. It requires only the first-layer vanishing tests for the real window in question.

The count of terms in (8) can be very large. Its advantage is a direct explicit arithmetic target with elementary weights and a fixed absolute tolerance. No argument proves its cofinal success for general curves or for the marked curve here.
