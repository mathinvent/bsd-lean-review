# F36. Review of the weighted count and two refinements

## Verdict

I find the counting argument in local.md correct, including the strict inequalities in (5) and (6), on the binary residue assumption. The proof that a lower bound on the measured excess would suffice does not prove the lower bound. With a fixed nonzero real discrepancy one must allow the threshold for the onset of cancellation to depend on that discrepancy.

Section 2 below gives a direct bound for the original hard count by using the two complementary divisors built into the binary condition. Sections 3–6 give a further variant. At the **same** \(K=M\) and using exactly the same successful indices, a fixed sequence of positive denominator weights and an increasingly differentiable function of the phase give a discrepancy smaller than every fixed inverse power in the case \(W\ne1\). The smooth weight on a successful index uses its distance to the center of the arc. Thus this version uses more than membership in the successful set. Its lower bound is also open.

## 1. Checks of local.md

- The expansion of the weights is \(w_M(d)=\sum_{q\mid(M,d)}\mu(q)\chi(q)\). In the subcount with \(q\mid d\), the congruence forces \(q\mid a\), so both the interval for d and the arc rescale with the **same K**. The total weight is \(10KM\prod_{p\mid M}(1-\chi(p)/p)\) by the same expansion. Since each factor is positive this denominator is valid.
- For \(b=6k+1,6k+5\), the strict arc contains \(2k+1\) points. Its excess over \(b/3\) is \(2/3,-2/3\) respectively. In the divisor decomposition \(q=gt\) the factor \(\chi(g)\chi(B/g)=\chi(B)\) leaves precisely the vanishing sum \(\sum_{g\mid B}\mu(g)\) when \(B>1\). This calculation includes the boundary modulus one. At equality in (5) the perturbation remains strictly below the minimum endpoint distance since \(d<10KM\).
- The circular-gap argument in (6) permits a repeated phase, in which case the rational approximation is exact. Reducing the approximating fraction can only improve the stated bound on \(|q\alpha-c|\). At the start of each block one translates the grid anew. Within the block the perturbation is below \(1/(Q+1)\), and the incomplete block costs at most \(q/N\). For \(q>\sqrt L/2\) the three terms cost at most \((2+1/5+1)/\sqrt L\). In the other case positivity and the bounds \(0.85\sqrt L,0.35\sqrt L\) follow from \(1/2<x<3/2\) and \(K\ge L\). The identity \(L\mid a(a-q)\) is exactly where the projection onto binary residues is required. Once \(a=q\), reducedness yields the claimed denominator even when \(c=0\).
- The product loss is at most \(M^{1/200}\). I checked \(31^{200}<1021\cdot30^{200}\) as an integer comparison. Independently enumerating the binary assignments for \(5,7,35,385,5005,1193,1201\) gave 36 successful checks. At 1193 and 1201 with zero residue the unweighted counts were 397 and 401, with weighted fraction \(1/3\) in both cases.
- In the no-rate variant the second branch uses \(1/(60M^2)>1/(10M^{7/2})\) eventually. The first-branch necessity caveat is correct. For a strict lower estimate in the other direction, the small but fixed F30 window cannot stand in for convergence to 1 at all scales.

## 2. A direct estimate for the original weights

Suppose \(0<\delta=|x-1|<1/2\). Put \(B=L/\gcd(L,r-1)\), \(C=L/B\) for any \(L\mid M\). Because the residues are binary and L is squarefree, the fractions \((r-1)/L\) and \(r/L\) have reduced denominators B and C respectively. Pick either
\[
           (D,y)=(B,\delta),\qquad (D,y)=(C,x).
\]
Within each fixed class of d modulo D, the phases of local.md advance, up to sign, by \(\rho=Dy/L\). There are \(J=10KL/D\) such steps per class. The number of sample points in an arc of length \(1/3\) differs from the continuous count on the interval of length \(J\rho\), divided by \(\rho\), by at most \(J\rho+2\). Indeed at most that many unit translates of the arc meet the interval, each costing at most one point. This remains true with the strict endpoints. The continuous integral of the centered arc indicator over any interval is at most \(2/9\) in absolute value, by removing complete periods and bounding the overlap on the remainder. Thus
\[
 |U_L(x)-1/3|\le \rho+2/J+1/(45Ky).
\]
Choose the smaller of \(\delta/C\) and \(x/B\), bounded by their geometric mean. Since \(x>\delta\),
\[
             |U_L(x)-1/3|\le
       \sqrt{x\delta/L}+1/(5K)+1/(45K\delta).                        \tag{A}
\]
The choice of D is only for the proof. No factorization of the unknown support is required to define the weights. Applying the divisor identity (3) of local.md gives
\[
 |P_M(x)-1/3|\le M^{1/200}
     \left(\sqrt{x\delta/M}+1/(5K)+1/(45K\delta)\right).             \tag{B}
\]
Indeed both relevant Euler products are bounded by \(\prod_{p\mid M}(1-p^{-1/2})^{-1}\). On the finite premise \(\delta\ge\sqrt M/(10K),\ K\ge M\ge1021\), the coefficient after removing \(M^{-99/200}\) is at most \(\sqrt{3/4}+1/(5\sqrt{1021})+2/9<1.1\). On the actual \(W\ne1\) branch and \(K=M\) the limiting upper bound on this coefficient is at most \(\sqrt{W|W-1|}<10^{-211}\) by F30. The \(1/\delta\) term prohibits a uniform starting modulus inferred from F30 alone.

With finite support and \(x_M\to W\ne1\), the hard count has weighted discrepancy \(M^{-1+o(1)}\) as an upper bound. Keep \(D=B\) in every divisor term, since B is then bounded by the fixed product of all supported primes. The resulting sum of the \(1/L\) terms in (3) costs at most \(2^{\omega(M)}/(M\Pi_M)\) times a fixed constant. The terms in \(1/K\) cost \(M^{-1+o(1)}\) as well. This improvement uses finite support only here.

## 3. Smooth count at the same length

The following variant needs no finiteness and no change of K. Let \(M\) be any squarefree product of primes at least 1021, \(H=10M^2\), \(m=\lfloor\sqrt M\rfloor\), \(n=4+2m\). On the unit circle let \(\phi=\phi_M\) be the convolution of n centered uniform probability densities on intervals of the following widths.

- Four widths equal \(1/24\).
- For \(1\le j<m\) use two widths \(2^{-j}/12\) each.
- Use the last two widths \(2^{1-m}/12\) each.

The widths sum to \(1/3\). Hence \(\phi\) is positive exactly on \(\|t\|<1/6\), and has mean one. Writing \(e(t)=\exp(2\pi i t)\), the Fourier coefficients are products of \(\sin(\pi k b)/(\pi k b)\) over the widths b. They are nonnegative by the equal pairs and
\[
      0\le\widehat\phi(k)\le 4096 |k|^{-4}\quad (k\ne0),
  \qquad \widehat\phi(k)\ll_j |k|^{-j}
           \text{ for each fixed j and all sufficiently large M}.   \tag{C}
\]
The first bound uses \(24/\pi<8\). For the second keep just the first j fixed widths. The remaining factors have absolute value at most one. These bounds justify Fourier summation and give a uniform Lipschitz constant. The maximum is at zero by nonnegativity of the coefficients. Since the density is supported on length \(1/3\), \(3\le\phi(0)\le24\), the upper bound also following from convolution by probability measures.

Choose positive integers \(k_i\) with sum \(10M\), differing by at most one. Let d have the distribution of the sum of independent uniforms on \(\{0,\ldots,k_iM-1\}\) for \(1\le i\le n\), and a final independent uniform on \(\{0,\ldots,n-1\}\). This distribution has positive rational mass on every integer \(0\le d<H\) and nowhere else by adding the endpoints. It is uniform modulo M. This is a deterministic average expressible by counting tuples. No sampling or equidistribution hypothesis is involved.

In §4 we construct a positive weight \(w(d)\) depending only on \((d,M)\), with \(\mathbf E w=1\). Define
\[
              V_M(x)=\tfrac13\mathbf E\,
                   w(d)\phi\big(d(r-x)/M\big).
\]
The denominator weights, including the mass function of d, are rational and can be multiplied by a common denominator to become integers. Indeed the convolutions are piecewise polynomials with rational coefficients at rational knots, by successive integration over rational-width boxes. The function applied to the phase uses x and need not be rational for real x. Its nonzero terms are exactly the successful indices. This statistic is a weighted sum, not necessarily a proportion.

The conclusions are
\[
 \begin{aligned}
 V_M(1)&=\begin{cases}\phi(0)/3\ge1 & r\equiv1\pmod M,\\
                                      1/3&\text{otherwise},\end{cases}\\
 V_M(x_M)&=1/3+O_{A,W}(M^{-A-1})\qquad
               (x_M\to W\ne1,\ |W-1|<1/2)
 \end{aligned}                                                        \tag{D}
\]
for every fixed positive integer A. A single choice of weights works for every A. For \(W=1\) perturbing the input costs \(O(M|x_M-1|)\) by (C), positivity and normalization. Therefore for each fixed A, on \(|x_M-W|=o(M^{-A-1})\),
\[
    V_M(x_M)>1/3+M^{-A}\ \text{infinitely often}
    \quad\Longleftrightarrow\quad W=1\ \text{and no tested support}. \tag{E}
\]
Here use cumulative moduli and compatibility. The forward implication follows because any supported prime persists. On the curve, F35 Step 17 at exponent \(A+2\) supplies the stated rate on its own hypotheses. The estimate on the left of (E) is not established.

## 4. Positive denominator correction

For a divisor t of M define
\[
      g(t)=\frac1t\sum_{j=0}^{t-1}\phi(j/t)-1
           =2\sum_{k\ge1}\widehat\phi(kt).
\]
By (C), \(g(1)\ge2\), \(0\le g(t)/g(1)\le8192 t^{-4}\), using \(\sum k^{-4}<2\). For every fixed j at least 2 one also has \(g(t)\ll_j t^{-j}\) for all sufficiently large M. Put
\[
 h(v)=\sum_{t\mid v}\mu(t)g(t)/g(1),\qquad
           \sum_{u\mid v} a_u =1/h(v)\quad(v\mid M).
\]
The second equation determines \(a_u\) recursively. All denominators are nonzero because
\[
        D=\sum_{t\mid M,\ t>1} t\,g(t)/g(1)
          \le 8192\sum_{t\ge1021}t^{-3}
          \le \frac{8192}{2\cdot1020^2}<1/200 .
\]
In particular \(a_1=1\).

For a direct bound on the coefficients let \(b_1=0\), \(b_t=-\mu(t)g(t)/g(1)\) for \(t>1\). On functions of divisors use the product
\[
    (b*c)_u=\sum_{\operatorname{lcm}(v,t)=u} b_v c_t.
\]
Divisor sums turn this into ordinary multiplication. For any positive weight \(\nu\) with \(\nu(1)=1\) and \(\nu(\operatorname{lcm}(v,t))\le\nu(v)\nu(t)\), the norm \(\sum_u \nu(u)|b_u|\) is submultiplicative by the triangle inequality. The series \(a=\sum_{j\ge0} b^{*j}\), starting at the unit concentrated at 1, converges for \(\nu(u)=u\). It has the required divisor sums by the geometric series. Thus \(\sum_{u>1}u|a_u|\le D/(1-D)<1/199\).

Set
\[
          w(d)=\sum_{u\mid M}a_u\prod_{p\mid u}(1-p\mathbf1_{p\mid d}).
\]
It lies strictly between \(1-1/199\) and \(1+1/199\), as the product is bounded by u in absolute value. Uniformity modulo M and independence of its residue coordinates give expectation one. Only the term \(u=1\) contributes to the mean.

At \(x=1\) let \(B=M/\gcd(M,r-1)\). Expanding the product for each u gives \(\sum_{q\mid u}\mu(q)q\mathbf1_{q\mid d}\). Given \(q\mid d\), the phases at 1 form the uniform grid of denominator \(B/(B,q)\), thus
\[
  3V_M(1)-1=\sum_{u\mid M} a_u
                       \sum_{q\mid u}\mu(q)g(B/(B,q)).
\]
Write \(g(t)=\sum_{v\mid t} c_v\). By Möbius inversion on the squarefree divisors, \(c_v=\mu(v)g(1)h(v)\). For a fixed \(v\mid B\) the inner q-sum on expanding g becomes \(\sum_{q\mid u,(q,v)=1}\mu(q)=\mathbf1_{u\mid v}\). The excess is therefore
\[
            \sum_{v\mid B} c_v\sum_{u\mid v} a_u
                   = g(1)\sum_{v\mid B}\mu(v).
\]
This proves the exact part of (D) and does not need binary residues.

## 5. Uniform bounds on the correction at all fixed powers

For every fixed positive integer j, as M increases,
\[
                      \sum_{u\mid M} 2^{\omega(u)}u^j|a_u|\ll_j 1.     \tag{F}
\]
For a large cutoff Y use \(\nu(u)=2^{\omega(u)}\prod_{p\mid u,p>Y}p^j\), which satisfies the required submultiplicativity. The terms \(1<t\le Y\) in the norm of b contribute at most D since \(2^{\omega(t)}\le t\). The remaining terms contribute at most \(\sum_{t>Y}t^{j+1}g(t)/g(1)\), summing over divisors. By (C) with exponent \(j+4\) this is \(O_j(Y^{-2})\) uniformly for sufficiently large M. Choose Y large enough for the norm of b to be below one half. Then \(\sum\nu(u)|a_u|\le2\) by the same geometric series. Restoring the omitted primes costs at most \(\prod_{p\le Y}p^j\), a constant depending only on j. This proves (F).

## 6. Cancellation away from one

Take \(1/2<x<3/2\), \(0<\delta=|x-1|\), and \(q\mid M\), \(L=M/q\). We need the Fourier average
\[
  J_q(k)=\mathbf E\,q\mathbf1_{q\mid d}\, e\big(kd(r-x)/M\big).
\]
Its absolute value is at most one and \(J_q(0)=1\). For \(1\le |k|\le\sqrt L/2\) one has
\[
                  \left\|k(r-x)/L\right\|\ge\delta/L .             \tag{G}
\]
By reflection take k positive. Otherwise for some integer c the integer \(a=kr-cL\) has \(|a-kx|<\delta\). Then \(0<a<2k\) and \(|a-k|<k\) since \(\delta<1/2\). Binarity gives \(L\mid a(a-k)\), whereas \(|a(a-k)|<2k^2\le L/2\). Thus \(a=k\), contradicting \(|a-kx|<\delta\). This is the same elementary divisibility as local.md in a Fourier estimate.

By finite Fourier expansion of the divisibility condition, \(J_q(k)\) is the sum over \(0\le t<q\) of the characteristic functions of d at frequencies \(k(r-x)/M+t/q\). Each frequency has distance at least \(\delta/M\) to an integer by (G), since multiplying by q gives distance at least \(\delta/L\). For a uniform on \(0,\ldots,k_iM-1\) the geometric sum at such a frequency has absolute value at most \(1/(2k_i\delta)\), using \(|\sin\pi z|\ge2\|z\|\). The independent factors multiply. Since every \(k_i\ge\lfloor10M/n\rfloor\ge\sqrt M\) for these M, the low frequencies satisfy
\[
                      |J_q(k)|\le q (2\delta\sqrt M)^{-n}.
\]
The final independent uniform costs at most one. If \(x=x_M\to W\ne1\), then \(\delta\) is eventually bounded below and \(n=4+2\lfloor\sqrt M\rfloor\). The right side is smaller than any fixed inverse power of M uniformly for \(q\le M\).

For \(|k|>\sqrt L/2\), use \(|J_q(k)|\le1\) and (C) with exponent \(2A+4\). The sum of these Fourier tails is \(O_A(L^{-A-1})\), including \(L=1\) by enlargement of the constant. The sum of the low-frequency Fourier coefficients is bounded by \(\phi(0)\le24\). Combining the estimates gives
\[
 \left|\mathbf E\, q\mathbf1_{q\mid d}\,
       \phi\big(d(r-x_M)/M\big)-1\right|\ll_{A,W}
                     M^{-A-1}q^{A+1}.
\]
Expand w using the divisors q of u as in §4 and sum this inequality. Since \(\sum_{q\mid u}q^{A+1}\le 2^{\omega(u)}u^{A+1}\), (F) proves the second part of (D).

This refinement is elementary. It obtains stronger **upper bounds in the alternative cases** and leaves the arithmetic lower estimate in (E) open. The exact primary identification of the residues, the real comparison and any formal verification of these steps remain separate.
