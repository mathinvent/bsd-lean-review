# F34 independent check of the local argument and real extrapolation

## 1. The local proof is sound under the F18, F29 and F33 conventions

I find no use of analytic rank, base finiteness or equality of any BSD coefficients in the local construction. The local statements concern the height in the direction \(\eta=x\omega\), not the primary order itself. Relating that direction to a scalar leading term still requires a separate theorem. In particular a second determination of the same sigma germ does not identify a rational scalar.

- The coefficients of \(F\) follow by integrating the F29 Step 3 formula twice, using odd sigma to remove the constant in its logarithmic derivative. The inner positive convolution without the divisors \(4j-1\), including \(j=0\), sums to one by squaring \((1-t)^{-1/2}\). For odd p, only \(2i\) and \(4j-1\) cause the stated losses. The chosen real square lattice has primitive real period \(\omega_0\), full real quasi-period \(\pi/\omega_0\) and \(\wp'=2y\). F18 Step 4 gives \(d(2Q)=2|y(Q)|d^4\) after one doubling. Thus the real term has sign plus, coefficient \(\pi\) and no factor of two missing. The use of full abscissa height with half-polarization is consistent with \(16p^{-4}\det B(h_{\eta,p})=\widehat A_p\) in F33.
- In the duplication argument \(f(1/4)=576/625,\ f(1/3)=3/4,\ f(3/4)=192/2401\). For \(t\) in the proposed interval the angle for \(f(t)\) is \(1-2\theta>1/4\), which proves the claimed linear combination. At the marked point I checked by iterating rational abscissa duplication five times that \(0.422883<t<0.422884,\ 0.549782<f(t)<0.549783\) and \(7\mid d\). The Taylor identity for \(B\) is zero at the formal origin. Truncation after choosing each argument is essential.
- The \(1/\pi\) reference should name both [Jesús Guillera and Wadim Zudilin, equation (2)](https://arxiv.org/pdf/1302.0548). Dividing their equation by 16 and using \((1/2)_i/i!=4^{-i}\binom{2i}i\) gives exactly \(U_K\). The lower bound on the *reduced* denominator assumes \(J_K\ne0\), which follows uniformly for large K by the real estimate. The beta integrals give \(IJ=\pi/4\), so the two factors \(U_K\) and one factor \(\Pi_K\) in the correction supply the required reciprocal of \(\pi\) in the real limit.
- For the growth criterion require nonnegative integer precisions and a nested sequence of finite prime sets. At a newly entering prime the product for a difference uses only the precision at the earlier index. For integrality everywhere either require that every prime enters with integral target or that denominator primes outside the selected set have been excluded independently. Equality to the local limits requires precisions tending to infinity there. This is a product formula obstruction, not a missing estimate that follows from convergence alone.

## 2. A shorter logarithm construction lowers the cost to \(O_E(K N_m^2)\)

Write \(N=N_m,\ L\) as in §3 of local.md. Only the logarithm paragraph needs replacing. For \(r=2\) or \(a/2^b\in[1,2)\), let \(1=k_0<\cdots<k_s=N\) be a binary addition chain, \(s=O(\log N)\). If \(k_i=k_j+k_l\) write \(j=j(i), l=l(i)\). Pick
\[
 \rho_i=\frac{h_i}{L+1}\equiv r^{k_i}\pmod L,\qquad L+1\le h_i\le2L .
\]
These residue representatives exist uniquely and are in \([1,2)\). The bases are units since \(n\) is a multiple of every \(p+1\) under consideration. In particular \(\rho_s=1\) by Fermat and lifting. Form
\[
 u_0=r/\rho_0,\qquad u_i=\rho_j\rho_l/\rho_i \quad (i\ge1).
\]
All are 1 modulo L, in \([1/2,4]\). In the addition tree for N, let \(c_i\) count occurrences of node i. Calculate by sending the weight 1 from the root downwards, adding each weight to both children, counting repetitions. Then \(c_0=N,\ \sum_{i\ge1}c_i=N-1\), and cancellation gives \(r^N=\prod_i u_i^{c_i}\). Set
\[
 L_K(r)=\frac2N\sum_{i=0}^s c_i\sum_{h=0}^K
       \frac{((u_i-1)/(u_i+1))^{2h+1}}{2h+1}.
\]
The proof of the two errors is unchanged since \(|(u_i-1)/(u_i+1)|\le3/5\), the corresponding valuations are at least \(v_p(N)\) and \(\sum c_i<2N\). Only \(u_0\) can have logarithmic height \(O_E(N^2)\). All other \(u_i\) cost \(O(\log N)\) each. The total logarithm of the common denominator is \(O_E(K(N^2+(\log N)^2))\), including the odd index divisors by the same least common multiple estimate. The remaining nonconstant arguments \(t\) and \(d^2/a\) already have logarithmic heights \(O_E(N^2)\) by F18. Thus the regulator before any further rounding has
\[
                         \log H(R_{m,K})\ll_E K N_m^2 .
\]
This shortens the computation even if only the original, weaker height bound is stated.

The local precision can also be sharpened. The logarithm error after division by \(n^2\) has valuation at least
\[
 (2K+2)v_p(N)-2v_p(n)-\log_p(2K+3)
 \ \ge\ 2K-2-\log_p(2K+3).
\]
The \(F\) tail gives at least \(4(K+1)-2\log_p(4K+4)\), and the quasi-period summand gives at least \(4(K+1)+2-4\log_p(4K+4)\) since \(v_p(d)\ge1+v_p(n)\) and \(Z_K\) is locally integral. Both exceed the same lower bound. The latter common bound is at least one for \(K\ge2,\ p\ge7\). Every exact entry belongs to \(p\mathbf Z_p\) by F33 Step 17. Thus three factors each gain one on telescoping each determinant product. After multiplying by \(16p^{-4}\) the bound is
\[
                   v_p(16p^{-4}R_{m,K}-\widehat A_p)
                         \ge 2K-3-\log_p(2K+3).
\]

**Optional compression of the output.** This is independent of the new addition chain. Given the original rational determinant with integral local entries, let \(P=\prod_{\rm selected}p^{2K+4}\), \(\lambda=\log(16/15)\), \(Q=2^{\lceil(\lambda K+\log P)/\log 2\rceil}\). Choose the integer u nearest \(Q R_{m,K}\) in its residue class modulo P. Then
\[
 |u/Q-R_{m,K}|\le P/(2Q),\qquad v_p(u/Q-R_{m,K})\ge2K+4.
\]
This preserves both stated approximation estimates, with logarithmic height at most \(\lambda K+\log P+O_E(1)=O_E(K(m+1))\) by Chebyshev's prime bound. It is a generic congruence rounding step and leaves the cost of computing the input untouched. More generally a denominator \(\exp(\lambda K+\sum_p r_{p,K}\log p+O(1))\) suffices for approximating any integral local targets to the prescribed precisions and any bounded real target to \(O(e^{-\lambda K})\). Dyadic denominators can be taken nested. This clarifies why reaching that scale alone does not trigger the strict criterion in §4.

## 3. Extrapolation using only \(z\ge1\) works without (H)

Use the positive law of general.md (1)–(3), with \(m=n\) unless indicated. The arithmetic inputs are unchanged. Write \(A=\sqrt N/(2\pi)\) with N now the conductor and \(\Lambda(s)=A^s\Gamma(s)L(E,s)\). The general version also handles negative sign. With \(\delta=(1-\epsilon)/2\), put
\[
 f(x)=\frac{\Lambda(1+\sqrt x)}{(\sqrt x)^\delta},\qquad
 c_j=[x^j]f .
\]
The central quotient is taken by continuation. For the marked model \(\delta=0\) and \(6800<A<7000\). The split Mellin integral and functional equation give
\[
 c_j=\frac{2}{(2j+\delta)!}\int_1^\infty
 h(y)(\log y)^{2j+\delta}\,dy,\qquad
 h(y)=\sum_{k\ge1}a_k e^{-ky/A}.
\]
This proves entireness. In fact \(|a_k|\le2k\) gives
\(|h(y)|\le2e^{-y/A}(1-e^{-1/A})^{-2}\) for \(y\ge1\).
On \(|x|=R\ge1\), bound the hyperbolic kernel by \(y^{\sqrt R}\). Thus
\[
 M_f(R)\ll_A A^{1+\sqrt R}\Gamma(1+\sqrt R)
      \le \exp(O_A(\sqrt R\log(2+R))).
\]
For \(z=\sqrt x\ge1\), interpolate from the real samples
\[
 \widetilde f_n(x)=
 \frac{A^{1+z}\Gamma(1+z)}{z^\delta}
 \frac{L_0(1+z)}{M_n(z)}.
\]
They equal \(f(x)(1+O_E(2^{-n^2/2}))\) uniformly by (3) and the omitted Euler tail. The latter log tail is at most \(8/\sqrt Y\) by summing \(2p^{-3/2}/(1-p^{-3/2})\) for \(p>Y\). Every factor is evaluated in the absolutely convergent region.

### Amplification and a faster rate

Let \(\mathcal I_n\) interpolate on \(n+1\) distinct positive nodes \(x_i\in[1,T]\), ordered increasingly, with cardinal polynomials \(\ell_i\). The sign of \([x^j]\ell_i\) is \((-1)^{i+j}\) and its magnitude is at most \(\binom nj|\ell_i(0)|\). For the proposed equispaced nodes \(1+i/n\),
\[
 \sum_i|\ell_i(0)|\le 2^n\binom{2n}n\le8^n
\]
by multiplying the common numerator \(\prod_{i=0}^n(1+i/n)=(2n)!/((n-1)!n^{n+1})\) and the inverse denominators \(n^n/(i!(n-i)!)\). The factor \(\binom nj\) for derivatives should be included if using the cruder \((4e)^n\) bound at zero. The sharper bound absorbs it for fixed j and large n.

A better choice is \(x_i=(T+1-(T-1)\cos(i\pi/n))/2\). By interpolating the Chebyshev polynomial \(T_n((T+1-2x)/(T-1))\), the *exact* amplification for \([x^j]\) is
\[
 \sum_i|[x^j]\ell_i|=
 \frac{(2/(T-1))^j}{j!}\, T_n^{(j)}((T+1)/(T-1)).
\]
This is minimal over nodes in that interval, since the test polynomial has absolute value at most one throughout it. At \(T=2,\ j=0\) the expression is \(T_n(3)\le(3+\sqrt8)^n\). Taking instead \(T=(\log n)^2\) for large n reduces it at \(j=0\) to
\[
 \cosh\left(n\log\frac{\log n+1}{\log n-1}\right)
                    \le\exp(O(n/\log n)).
\]
For fixed j the additional binomial factor is harmless. Completion on this growing interval costs only \(\exp(O_A(\log n\log\log n))\). If algebraic values of the finite twist factors are preferred, round each \(\sqrt{x_i}\) down to a rational multiple of \(n^{-6}\) and square it for the node. The original spacings are at least \((T-1)/n^2\) by the cosine difference formula. Each squared node moves by \(O(\sqrt T n^{-6})\), changing the magnitudes of the individual Lagrange products at zero by relative \(o(1)\) even after n factors. Exact Chebyshev optimality only holds before rounding.

Take \(R=(n/\log n)^2\), which improves the rate over radius n. The Taylor polynomial of degree n is exactly reproduced. Its omitted tail on \([1,T]\) has supremum at most \(M_f(R)(T/R)^{n+1}/(1-T/R)\). Thus for fixed j and fixed \(T=2\), or the growing T and the indicated nodes,
\[
 [x^j]\mathcal I_n\widetilde f_n-c_j
                  =O_{E,j}(n^{-2n+o(n)}).
\]
At \(T=2\) the absolute upper bound is \(n^{-2n}(\log n)^{2n}\exp(O_{E,j}(n))\). The sample error contributes only \(\exp(-(\log2)n^2/2+O_E(n))\) even on the equispaced nodes.

### Alternating bounds on every low coefficient, without dividing out conjectural zeros

For \(y\ge2A\), the first Fourier term gives \(h(y)\ge e^{-y/A}/4\), since \(e^2>7\) and \(2((1-1/7)^{-2}-1)=13/18\). Also \(\int_1^\infty|h(y)|dy\le 2A^2\). For the marked curve restrict the positive part to \([8A,9A]\) and the possible negative part to \([1,2A]\). It follows that
\[
 (2j)!c_j/2\ \ge\ (A/4)e^{-9}(\log(8A))^{2j}
                       -2A^2(\log(2A))^{2j}.
\]
Here the powers refer to powers of the logarithms. For \(j\ge100\) the first term is at least twice the second magnitude. Indeed \(\log(8A)/\log(2A)>1.13\) and \(1.13^{200}>16\cdot7000\cdot3^9\). Hence
\[
 c_j\ \ge\ \frac{A e^{-9}}4\frac{(\log(8A))^{2j}}{(2j)!}>0 .
\]
For any other fixed A the same argument on a sufficiently far interval gives eventual positivity, also with \(\delta=1\). Replacing \([8A,9A]\) by \([jA,(j+1)A]\) for sufficiently large j gives the stronger lower bound \(c_j\ge (A/4)e^{-j-1}(\log(jA))^{2j+\delta}/(2j+\delta)!\). The bounded negative interval is dominated since the ratio of logarithms tends to infinity.

For \(k>n\), the sign of \([x^j]\mathcal I_n x^k\) is \((-1)^{n-j}\). Indeed by Cramer's rule replace column j of the Vandermonde determinant by the exponent k column and move it to the end. All determinants with increasing exponents are positive at strictly increasing positive nodes. They are nonzero by Descartes' rule of signs, and their sign is positive by deforming nodes to \(\varepsilon^{n-i}\) as \(\varepsilon\downarrow0\), where the diagonal product dominates. For \(k=n+1\), subtract \(\prod_i(x-x_i)\) from \(x^{n+1}\) to see that the magnitude is \(e_{n+1-j}(x_0,\ldots,x_n)\ge\binom{n+1}j\).

By entireness the monomial argument can be summed. For exact samples on the marked curve, all \(n\ge99,\ 0\le j\le n\) satisfy
\[
 (-1)^{n-j}\left([x^j]\mathcal I_n f-c_j\right)
                \ \ge\ \binom{n+1}j c_{n+1}>0 .
\]
The quadratic exponential bound on sample errors is smaller than this strict margin eventually. Thus the same alternating sign holds for the actual finite positive twist samples for fixed j and all sufficiently large n. The sharper lower bound on \(c_{n+1}\) matches the fixed-interval upper rate up to \(\exp(O_E(n))\). This supplies alternation for \(f(0), f'(0), f''(0)/2\) **before** any rank-four premise. On the branch \(c_0=c_1=0\), one can instead interpolate \(f(x)/x^2\) at zero with the same alternating sign \((-1)^n\), and
\[
 W=\frac{c_2}{4A\Omega R_{\rm reg}} .
\]
The subscript denotes the real regulator. An alternating interval shrinking around zero does not prove exact vanishing from a finite computation, nor does shrinking around one establish the refined formula. In particular the proof of the interpolation signs uses only far coefficients and cannot restrict the first n Taylor coefficients by itself.

### Robustness to discarding twists in this range

There is a qualitative difference from the rare-event estimate for \(z=1/m\) of general.md. Uniformly for \(z\ge1,\ q\ge2\), large m, and either exponent sign,
\[
              \|F_z^{\pm1}\|_{L^q(\mu_m)}\ll_E\log(2+q).
\]
By (2) it suffices to prove this for the independent product. The factors for \(p\le q\) have pointwise product bounded by \(\prod_{p\le q}(1-1/p)^{-1}(1-1/p^2)^{-1}\ll\log(2+q)\). For an elementary proof compare the first product with \(\zeta(1+1/\log q)\). The log ratio is \(O(1+\sum_{p\le q}\log p/(p\log q))=O(1)\) by bounding \(\sum_{p\le q}\lfloor q/p\rfloor\log p\le\log(\lfloor q\rfloor!)\). For \(p>q\), the signed local logarithm X has \(|X|\ll1/p,\ |\mathbb EX|\ll p^{-3/2}\) by (2). Since \(q|X|\ll1\), Taylor's estimate gives \(\log\mathbb E e^{qX}\ll q p^{-3/2}+q^2 p^{-2}\). Summing over \(p>q\) and dividing by q costs \(O(1)\).

Consequently deleting an arbitrary set of \(\mu_m\)-mass at most \(\eta<1/2\) and renormalizing changes the positive sample mean by relative \(O_E(\eta\log(2+\log(1/\eta)))\), using Hölder with \(q=\max(2,\log(1/\eta))\) and the uniform lower bound for the mean. This controls sets of twists, even those not defined by prime signs, since the moment is a function only of signs. With the growing Chebyshev interval, deleting \(\eta_n\le e^{-cn}\) for any fixed \(c>0\) still gives convergent extrapolations for every fixed j, albeit losing the faster rate. Taking \(\eta_n\le n^{-(2+c)n}\) preserves even the eventual strict alternating signs. This avoids the necessity of controlling exceptional low-mass sets at displacements \(1/m\). It does not remove the cancellation implicit in interpolation or connect the result to the order of the base Tate–Shafarevich group.

### Finite certification caveat

The strict alternation for the pure twist samples is eventual unless one supplies effective first-moment constants. For an optional finite check using additional point counts, set \(P_m(z)=\prod_{p\mid D}(1-a_p p^{-1-z}+p^{-1-2z})\) exactly. For each desired degree \(n\ge99\) use the explicit lower margin above and increase m until the following holds at the finite list of nodes. Bound the absolute sample errors by comparing \(\widetilde f_m(x_i)\) with \(A^{1+z_i}\Gamma(1+z_i)L_0(1+z_i)/(z_i^\delta P_m(z_i))\), adding the latter times \(e^{8/\sqrt Y}-1\) for the missing primes. Check that the sum of these bounds times the absolute interpolation weights is less than the lower margin for the desired coefficient. This is a terminating test by (3), using increasing outward precision and strict inequalities. It adds point counts and is impractical at the stated cutoffs. No effective stabilization of the twist-only estimate is claimed.

