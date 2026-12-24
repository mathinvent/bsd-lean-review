# F46. A two-point count, one real value and collisions between descent levels

## 1. Statement

Let \(E/\mathbf Q\) be given by an integral Weierstrass equation, and let \(C\) be its finite Tamagawa product and \(\Omega\) its full real Néron period. Fix the conductor \(N_E\), \(A=\sqrt{N_E}/(2\pi)\), and
\[
 F(z)=A^z\Gamma(1+z)L(E,1+z).
\]
The inputs are the ones in F42 general42 §§2–4, including modularity and finite-level descent. We use no theorem asserting the equality of ranks or finiteness of the whole Tate–Shafarevich group. In particular we do not import the December rank and finiteness announcements.

For each integer \(n\ge 2\), the following construction produces a rational \(V_n\). It uses one ordinary Selmer level n, a finite count of ordered pairs of rational points with dyadic weights, and one approximation to the completed function away from the central point. There is no input rank, basis, regulator, order of vanishing, group exponent or clipping endpoint. Put
\[
 b_n=\lfloor\log_2 n\rfloor,\qquad
 \kappa_n=\lfloor\sqrt{b_n^3}\rfloor,\qquad
 u_n=\kappa_n(V_n-1),\qquad
 \psi(u)=(1-|u|)_+-(-u)_+ .
\]
Here \(x_+=\max(x,0)\). Call n a hit if \(|u_n|\le 1\). The following are consequences of the construction.

1. If the analytic and algebraic ranks differ, then for any two different fixed positive integers b and c, \(bk,ck\) cannot both be hits for arbitrarily large k. In fact the hits have upper natural density zero.
2. With \(\mathcal S=\mathrm{Sha}(E/\mathbf Q)\), we have
\[
 \boxed{\quad \limsup_{M\to\infty}\frac1M
       \sum_{M\le n<2M}\psi(u_n)>0
       \quad\Longleftrightarrow\quad\text{full BSD for E}.\quad}       \tag{1}
\]
When BSD holds the average tends to \(1/\exp(\mathcal S)\), where \(\exp\) here denotes the group exponent, one for the trivial group. If BSD fails its upper limit is nonpositive. In particular a positive result need not be supplied with a quantitative lower bound depending on the curve.
3. There is a second version with only bounded nonnegative summands, given in §6. It uses products of ordinary levels. A deterministic two-level version there uses no averaging.

The novelty sought here is a proof of the comparison. Our results prove the rank separation and the reductions in (1) and §6. We do not establish the necessary lower bound in (1), nor assert priority for any method.

## 2. A finite count with rational weights

Use the fixed integer \(B=512\), or any fixed positive integer B. Define
\[
 H_n=B\lfloor\log_2(n^n)\rfloor,\qquad X_n=\pi H_n/n,\qquad
 J_n=8\lceil\log_2(b_n+1)\rceil .
\]
These floors and ceilings apart from the real scale \(X_n\) are integer computations by bit lengths. Let \(h(P)\) be the maximum of the absolute reduced numerator and the positive denominator of \(x(P)\), with \(h(O)=1\). Define
\[
 T_n=2^{-2J_n}\sum_{P:\,h(P)\le 2^{H_nJ_n}}
          \left\lfloor 2^{2J_n}h(P)^{-1/H_n}\right\rfloor,\qquad
 D_n=\frac{\#\mathrm{Sel}_n(E/\mathbf Q)}{\# E(\mathbf Q)[n]}.
\]
Enumerate coprime numerators and denominators inside the finite box, solve the quadratic in y over the rationals for every x, count a repeated root once and add O. Each floor is the largest nonnegative integer d satisfying \(d^{H_n}h(P)\le 2^{2J_nH_n}\). This avoids comparing approximate logarithms in the count. The torsion denominator can be calculated in the rational fiber of multiplication by n over O. Use ordinary effective finite-level descent for the numerator as in F42 general42 §4. The box has multiplicative height \(\exp(O(n\log n\,\log\log n))\). No practical running time is implied.

For the proof only, let r be the actual rank, t the torsion order, and R the determinant of the pairing defined by half-polarization of the canonical abscissa height \(q=2\widehat h\). Use \(R=1\) at rank zero. Then
\[
 T_n^2=\frac{t^2(nX_n)^r}{R}\{1+O_E((\log n)^{-4})\},\qquad
 D_n=n^r S_n,\qquad S_n=\#\mathcal S[n].                            \tag{2}
\]
The second identity follows from Kummer, including the factor \(\# E(\mathbf Q)[n]\) in the point quotient. For the first, \(q(P)=\log h(P)+O_E(1)\) uniformly. On the free lattice write \(q(v)=v^{\mathsf T}Gv\). Poisson summation of the Gaussian, or the Fourier series of its absolutely convergent periodization, gives
\[
 \sum_P e^{-q(P)/H}
 =\frac{t(\pi H)^{r/2}}{\sqrt R}
    \sum_{w\in\mathbf Z^r}e^{-\pi^2 H w^{\mathsf T}G^{-1}w}.
\]
The nonconstant sum is \(O_E(e^{-c_E H})\) by positive definiteness. In rank zero it is empty. Replacing \(q\) by the logarithmic naïve height incurs relative error \(O_E(H^{-1})\). For \(H=H_n\) the omitted tail of the naïve sum is at most
\[
 2^{-J_n/2}\sum_P h(P)^{-1/(2H)} .
\]
This is a relative error \(O_E(2^{-J_n/2})=O_E((\log n)^{-4})\) by the same Gaussian estimate with scale \(2H\). The individual rounding errors have relative size at most \(2^{-J_n}\) on the retained range. Squaring completes (2). The square takes the product count on two copies of the lattice, producing exactly R in the denominator and \(t^2\) in the numerator.

## 3. Rational evaluation of the real sample

Compute \(V_n\) within \((b_n+1)^{-2}\) of
\[
                \frac{T_n^2 F(1/X_n)}{\Omega C D_n}.               \tag{3}
\]
Take \(\alpha> \max(1,A)\), \(\beta>1/(\Omega C)\) rational, with the latter available by period quadrature. Choose an integer \(N_n\) with
\[
 128\alpha(1+\beta T_n^2/D_n)(b_n+1)^2\le e^{N_n/(2\alpha)}
\]
by taking twice \(\alpha\) times the bit length of the ceiling of the left hand side and rounding up. For \(z=1/X_n\le 1/2\) the Fricke integral is
\[
 F(z)=\int_0^\infty (e^{zu}+\epsilon e^{-zu})x
                         \sum_{k\ge1}a_k e^{-kx}\,du,\qquad x=e^u/A .
\]
Here \(\epsilon\) is the root number. By the Euler bound \(|a_k|\le 2k\) and \(\sum k e^{-kx}\le x^{-2}\), cutting at \(N_n\) costs at most
\[
 16 A e^{-N_n/(2A)}\int_0^\infty e^{-u/2}du
      =32 A e^{-N_n/(2A)}.
\]
Indeed on the omitted part split \(e^{-kx}\le e^{-N_n/(2A)} e^{-kx/2}\). This uses at most one quarter of the error allowance in (3). For the retained integral the tail beyond U is at most \(8 A e^{-U/2}\) by the original Euler bound. Take U large enough after multiplication by \(\beta T_n^2/D_n\), use convergent interval quadrature on the compact interval, and refine the positive period enclosure until the remaining error is within budget. This terminates for rational absolute errors, without a test of exact equality. The bound (2) gives \(T_n^2/D_n=O_E(X_n^r)\), so \(N_n=O_E(1+\log\log n)\). This count of Fourier coefficients excludes the number of operations, integrals and descent costs.

Write a for the actual analytic order and \(c_a=[z^a]F(z)\). It exists since the completed function is entire and nonzero as a function. Its first nonzero coefficient agrees with that of the ordinary L-series at one. Symmetry gives \(F(1/X)=c_a X^{-a}(1+O_E(X^{-2}))\), with no assumed relation between a and r. Define \(W=t^2c_a/(\Omega C R)\) and \(d=r-a\). Then
\[
 V_n=\frac{W X_n^d}{S_n}\{1+O_E((\log n)^{-2})\}
                       +O_E((\log n)^{-2}).                        \tag{4}
\]
The final additive error is important, since a bound relative to a tiny leading term is not required.

## 4. Separation of the ranks by levels with fixed ratios

For any fixed positive integer b, multiplication by k embeds
\(\mathcal S[bk]/\mathcal S[k]\) in \(\mathcal S[b]\). Thus \(S_{bk}/S_k\) is an integer bounded by \(S_b\), without any global finiteness. Suppose \(bk,ck\) are simultaneous hits for arbitrarily large k for fixed \(b\ne c\). At both levels (4) forces \(W>0\) and
\[
 \frac{S_{bk}}{S_{ck}}=\left(\frac{X_{bk}}{X_{ck}}\right)^d
                              \{1+O_E((\log k)^{-3/2})\}.
\]
The left side lies in a fixed finite set and the right side tends to one. Hence the ratio on the left is exactly one on all sufficiently large simultaneous hits. But
\[
  \lim_{k\to\infty}\log k\left\{\left(\frac{X_{bk}}{X_{ck}}\right)^d-1\right\}
          = d\log(b/c),
\]
since \(X_n=B\pi\log_2 n+O(1/n)\). The stated error is smaller than this scale. This proves \(d=0\). Moreover (4) then forces the positive integer values \(S_{bk}=S_{ck}\) to equal W eventually on the hits.

For a proof of the density assertion, let \(\mathcal H\) be the hit set when \(d\ne0\), fix any finite set P of primes and put \(L=\sum_{p\in P}1/p\), \(v(n)=\sum_{p\in P}\mathbf 1_{p\mid n}\). Except for finitely many k, at most one \(pk\), \(p\in P\), lies in \(\mathcal H\). Consequently
\[
 \sum_{n\le Y,\,n\in\mathcal H}v(n)\le Y+O_{E,P}(1),\qquad
 \frac1Y\sum_{n\le Y}(v(n)-L)^2\longrightarrow
          \sum_{p\in P}p^{-1}(1-p^{-1})\le L .
\]
For the variance use counting of multiples and the Chinese remainder theorem on distinct primes. Along any sequence attaining the upper density \(\delta\), Cauchy–Schwarz on the centered sum restricted to hits yields
\(\delta L\le 1+\sqrt{\delta L}\), hence \(\delta L<3\). The divergence of the sum of prime reciprocals gives \(\delta=0\). Only after taking the upper density for fixed P do we enlarge P.

## 5. The sign of the average

The summand \(\psi(u)\) is at most the hit indicator and is at most \(1+u\) for \(u\le0\). If \(d\ne0\), §4 proves that the upper limit in (1) is nonpositive. Suppose \(d=0\). Now (4) has uniformly bounded absolute main term. If \(S_b>W\) for some b, then on all multiples of b one has \(V_n\le1-\eta\) eventually for some fixed \(\eta>0\). Indeed \(S_b\mid S_n\) and \(W/S_n\le\max(0,W/S_b)<1\). Thus a fraction tending to \(1/b\) contributes at most \(1-\eta\kappa_n\), while all other contributions are at most one. The average tends to minus infinity.

Otherwise \(S_n\le W\) for every n. Every finite set of elements of the torsion group \(\mathcal S\) lies in \(\mathcal S[b]\) for some b by taking a common multiple of orders. The group is therefore finite, of order \(s\le W\). If \(s<W\), then \(V_n>1+\eta\) eventually for some \(\eta>0\), so the score is eventually zero. If \(s=W\), the ranks agree and the full formula holds. Write e for its group exponent. We have \(S_n=s\) exactly when \(e\mid n\). On those n, \(u_n=O_E((\log n)^{-1/2})\), so \(\psi(u_n)=1+o_E(1)\). Otherwise \(S_n\) is a proper divisor of s and \(W/S_n\ge2\), so the score is zero eventually. This proves (1) in both directions.

## 6. A bounded average and a sparse pair

Let \(j\ge2\) and average the bounded hit indicator over the ordered \(j\)-tuples in \(\{1,\ldots,j\}^j\), evaluating at \(n=\prod_{i=1}^j k_i\). Give level one weight zero. This average tends to one under full BSD and to zero in every failure case.

For \(d\ne0\), condition on the product U of coordinates 2 through j. For every finite P, §4 forbids two hits \(pUk,qUk\) for distinct \(p,q\in P\) when \(Uk\) exceeds a constant depending only on E and P. The proof by counting \(v(k_1)\) in §4 therefore works uniformly in every U, since the number of exceptional k is bounded independently of U. Equivalently, maximize the first-coordinate hit density over U before taking its upper limit. The same estimate forces this limit to vanish. For \(d=0\), every fixed b divides n with probability tending to one, since the probability of no coordinate divisible by b is \((1-\lfloor j/b\rfloor/j)^j\). Also n tends to infinity in probability by the same argument. Thus if any \(S_b>W\), hits have probability tending to zero. If all \(S_b\le W\), the group is finite by §5, and applying the same reasoning to the exponent gives the desired alternative. No independence of different Selmer orders is used.

Finally, take any sequence \(n_j\to\infty\) divisible eventually by every fixed positive integer, for instance \(n_j=\operatorname{lcm}(1,\ldots,j)\). Full BSD is equivalent to infinitely many simultaneous hits at \(n_j,2n_j\). The forward implication follows from §5. Conversely §4 gives rank equality and \(S_{n_j}=W\) eventually on those simultaneous hits. Every \(S_b\) divides that integer, so finiteness follows as before and the group exponent eventually divides \(n_j\). This short version requires the bound at only two neighboring scales in ratio two. Existence of the required hits has not been proved.
