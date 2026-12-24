# F40. A prime mean gap and a power series using the original observations

## 1. Scope and result on the prime sum

Keep F39 Steps 1–14 for \(E:y^2=x^3-7585x\). Write
\[
       e_j=T_j-\Lambda/j,\qquad
       M(X)=\frac1{\pi(X)}\sum_{p\le X}|e_p|.
\]
The p in this sum indexes an observation. It need not divide the order of any obstruction group. The marked results use F39's raw transfer, moment certificate and geometric estimates as inputs. They do not require a rank, finiteness or noncentral zero conjecture. For the numerical separation only, use also the F38 window and F39 support exclusions.

**Prime mean theorem.** There are the following alternatives.

1. If the analytic order is four and \(\Sha\) has finite order s, put \(C=2\log(s/W)\). For some \(\eta>0\),
   \[
      \sum_{p\le X}|e_p|=|C|\pi(X)+K_E+O_E(X^{-\eta}).          \tag{1}
   \]
   In particular the limit of \(M(X)\) is either at most \(5.1\cdot10^{-1207}\) or greater than 29.9. The first case is precisely \(s=1\) on this branch.
2. In every other case
   \[
       \boxed{\ \liminf M(X)\ge4\log2,\qquad
                       \limsup M(X)=+\infty.\ }                 \tag{2}
   \]
   More precisely, for every fixed \(t>0\) the upper relative density among primes with \(|e_p|\le t\) is at most \(1-e^{-t/2}\). This includes the possible order-two branch with arbitrarily sparse but unbounded finite-level orders.

Thus the uncentered prime sum, if divergent, has **positive lower growth relative to the number of primes**, strengthening the reciprocal-mass separation in F39. Conversely the much weaker requirement \(\liminf M(X)=0\) suffices for the full marked formula. Even \(\liminf M(X)<4\log2\) forces order four and trivial \(\Sha\) on the stated inputs. A positive constant as small as the remaining numerical window would still imply divergence.

**Proof.** In the finite order-four case apply \(||e_p|-|C||\le|e_p-C|=O_E(p^{-1-\eta})\) from F39 Step 9. This gives (1) by an absolutely convergent correction series. For every other branch except the negative logarithmic drift, \(|e_j|\to\infty\) by F38–F39. On that drift branch there is a real constant b with
\[
             e_i=b-4\log i+d_i+O_E(i^{-1}),                    \tag{3}
\]
by F39 Step 12 and summation of its error. If \(\Sha\) is finite this tends to minus infinity. If it is infinite the late jumps of F38 Step 6 give infinitely many entire growing intervals on which \(d_i\gg q_*^{-i}\), with \(q_*=(64-e^4)/63<1\). In detail, at a jump Y use \(t_Y=\log Y\) and the intervals \(7t_Y/6\le v i\le 11t_Y/6\) of F38 Steps 7–9 for their fixed \(v>0\). The proof there works directly for the excess since \(\sqrt y-f_0\sim\sqrt y\) on those intervals of u and \(\log s_Y\ge Y\). The tilted excess tends uniformly to the positive tilted mass. The prime number theorem gives a positive proportion of the primes up to the right endpoint in this interval. This proves the limsup assertion independently of the liminf argument.

Fix \(0<\delta<1/4\). Along any sequence of X with \(M(X)\) bounded, the prime number theorem and averaging furnish a prime \(k\in[(1-\delta)X,X]\) with \(|e_k|=O_\delta(1)\), where this constant may also depend on the chosen bound. Then \(d_k=O_E(\log k)\) along the sequence by (3). Apply F39 Step 11. Since \(R_k=O_E(\log k)\) and \(R_{i+1}\ge16 R_i\), we obtain uniformly
\[
         e_i=b+L_k-4\log i+o(1)
          \quad(\delta X\le i\le(1-2\delta)X).
\]
On that interval the normalized prime sum is at least the minimum of
\(4\pi(X)^{-1}\sum|\log(p/X)-a|\) over a, less \(o(1)\). The minimum can be taken within \([\log\delta,\log(1-2\delta)]\). The prime number theorem and uniform Lipschitz dependence on a give the limiting minimum
\[
      4\min_a\int_{\delta}^{1-2\delta}|\log u-a|\,du .
\]
The minimizing a is the log of the midpoint. Letting \(\delta\downarrow0\) gives \(4\int_0^1|\log(2u)|\,du=4\log2\). This proves (2).

For the density assertion on the drift branch choose k to be the **last** prime at most X with \(|e_k|\le t\). If k stays bounded there is nothing to show. Otherwise apply F39 Step 11 at k again. Apart from \(i<\delta k\) and \(i>k-\sqrt k\), one has \(e_i=b+L_k-4\log i+o(1)\) uniformly for \(\delta k\le i\le k-\sqrt k\). Therefore the qualifying primes in this latter interval lie in a single interval of endpoint ratio at most \(\exp(t/2+o(1))\). Its length is at most \(k(1-\exp(-t/2+o(1)))\). The prime number theorem is uniform for endpoints in \([\delta k,k]\), by monotonicity or the defining asymptotic. Divide by \(\pi(X)\ge\pi(k)\), then let \(\delta\downarrow0\). The other branches have relative density zero. The same arguments work with all positive integers and their counting measure.

## 2. Canceling noncentral zeros for every rank

For any rational elliptic curve use the original F39 general observations, including the clamp and the original F36 levels. Assume the transfer (4) in F39 records/general39, including its auxiliary twist hypotheses. Section 5 gives a direct Euler variant avoiding those twist hypotheses. Let
\[
 t=\#E(\mathbf Q)_{\rm tors},\quad
 B=\frac{t^2}{\Omega C_{\rm fin}R},\quad
 r=\operatorname{rank}E(\mathbf Q),\quad
 r_0=\operatorname{ord}_{s=1} L(E,s),\quad
 W^*=B L^{(r_0)}(E,1)/r_0!.
\]
Use the abscissa regulator and full real period as before. Form **one power series from the original real data**
\[
 \begin{split}
 \mathcal T(w)&=\sum_{j\ge1}T_j w^j,\qquad
 z(w)=\tfrac18\log(64-63w),\quad\kappa=63/8,\\
 F(w)&=\exp\!\left(-\frac{z(w)}{2\kappa}\mathcal T(w)\right),
 \qquad P_n=[w^n]\frac{F(w)}{1-w}.
 \end{split}                                                   \tag{4}
\]
All coefficients through n use only \(T_1,\ldots,T_n\). Explicitly if \(h_j=[w^j](-z\mathcal T/(2\kappa))\) and \(F=\sum f_n w^n\), then
\[
    f_0=1,\qquad n f_n=\sum_{j=1}^n j h_j f_{n-j},\qquad
               P_n=\sum_{k=0}^n f_k.                             \tag{5}
\]
The letter \(f_k\) here denotes coefficients, distinct from the F39 raw integrands.

**Theorem.** No assumption on noncentral zeros is made. If \(\Sha\) is finite of order s and \(d=r-r_0\), then
\[
 P_n=
 \begin{cases}
 \displaystyle
 \frac{W^*}{s\kappa^d}\binom{n+d}{d}
     +O_E((n+1)^{d-1/2}\log(n+2)), & d\ge0,\\
 O_E((n+1)^{-1/2}\log(n+2)),&d<0.
 \end{cases}                                                   \tag{6}
\]
If \(\Sha\) is infinite, the radius of the series with coefficients \(P_n\) is **exactly** \(q_*=(64-e^4)/63\), so
\[
                  \limsup |P_n|^{1/n}=q_*^{-1}>1 .             \tag{7}
\]
Consequently \(P_n\to1\) is equivalent to full BSD on the stated inputs. This retains the original \(T_j\) and includes ranks zero and one. Unlike testing the large original \(T_j\) individually, the series operation cancels logarithmic singularities before extracting the final coefficients. Even in (6) the leading constant is undetermined until an independent normalization is supplied.


## 3. A coefficient estimate at the unit circle

The key analytic fact is that the geometric error can be exponentiated even in rank one. Write \(G(w)=\sum_{n\ge0}g_n w^n\) with
\[
     G(w)=\kappa\int_0^\infty g(u)e^{-z(w)u}\,du + A(w),
       \qquad |g(u)|\ll_E (1+u)^{-1/2},
\]
where A is holomorphic on a disk of radius greater than one. Bounded initial intervals can be changed by altering A. F39 records/general39 (4) has this form for \(g_n=T_n-a_n-d_n\) at positive n, since bounded height shifts and a fixed-width lattice boundary in radius give the stated pointwise logarithmic error. For \(r=0\) the point group is finite and both normalized counts are eventually one. The zeroth coefficient can be chosen arbitrarily by changing A.

Put \(H=-zG/(2\kappa)\), \(U=H/(1-w)\). We claim
\[
  \|H\|_\infty<\infty\quad(|w|<1),\qquad
  [w^n]U=O_E((n+1)^{-1/2}),\qquad [w^n]H=O_E((n+1)^{-1}).        \tag{8}
\]
Indeed \(|64-63w|^2=1+126\Re(1-w)+63^2|1-w|^2\), so \(\Re z\gg |1-w|^2\) on the closed disk and \(|z|\ll|1-w|\). The integral is \(O_E((\Re z)^{-1/2})\). For the coefficient of G, F39's exponential concentration of \(\mu_n\) at \(u=n/\kappa+O_{\rm rms}(\sqrt n)\) gives \(g_n=O_E((n+1)^{-1/2})\). Its first difference gains another inverse square root by
\[
    \frac{\mu_{n+1}(u)}{\mu_n(u)}-1
       =\frac{(63/512)(u-n/\kappa)-1}{n+1}.
\]
On the bulk interval \(n/(2\kappa)<u<2n/\kappa\) apply Cauchy–Schwarz and the \(O_E(n)\) centered second moment. Outside it both measures have exponentially small mass. Multiplication by \(z/(1-w)\), analytic on a larger disk, preserves either bound. This proves (8).

Let \(\Phi(X)=(e^X-1)/X\) with the removable value 1 and \(V(w)=\Phi(H(w))=\sum v_n w^n\). Its derivative obeys \(|V'|\ll_E|H'|\) throughout the disk. Parseval on radius \(1-1/N\), \(N\ge2\), and (8) give
\[
       \sum_{n\le N} n^2|v_n|^2\ll_E N .
\]
Thus on \(N\le n<2N\) the \(\ell^2\) norm of \(v_n\) is \(O_E(N^{-1/2})\) and the \(\ell^1\) norm is bounded. In the convolution \(UV\), use the partial \(\ell^1\) bound \(O_E(\log(n+2))\) on V up to \(n/2\). For the rest use the indicated \(\ell^2\) bound against the partial \(\ell^2\) norm \(O_E(\sqrt{\log(n+2)})\) of U. This proves
\[
       [w^n]\frac{e^H-1}{1-w}
               = O_E((n+1)^{-1/2}\log(n+2)).                    \tag{9}
\]
This argument avoids assuming absolute summability of the first differences of the rank-one discrepancy.

## 4. Proof of the series theorem

Use the analytic germ at w equal to zero,
\[
 \mathcal A(w)=\frac{-2\kappa}z
      \log\left(\frac{B L(E,1+z)}{z^r}\right),\qquad
 \mathcal D(w)=\kappa\int_0^\infty D(u)e^{-zu}du,\quad
                       D(u)=(f-f_0)_+ .
\]
Here \(f,f_0\) are the original integrands and \(z(0)>1/2\). Euler convergence selects the real germ. Choose \(G=\mathcal T-\mathcal A-\mathcal D\) as in §3. Exponentiation gives, initially as an identity of analytic germs,
\[
 F(w)=B L(E,1+z) z^{-r}\,
              \exp\!\left(-z\mathcal D/(2\kappa)\right)e^H.       \tag{10}
\]
The exponent of the logarithm of L is precisely one. Thus zeros of any positive multiplicity away from \(z=0\) cause no pole and need no choice of logarithm beyond the initial germ.

If \(\Sha\) is finite, \(D(u)=2\log s\) outside a bounded interval. Consequently \(\mathcal D=2\kappa\log s/z+A_1\) with \(A_1\) analytic past the closed disk. The first two factors of (10) are \((1-w)^{-d}J(w)\), where J is analytic on a disk of radius greater than one and \(J(1)=W^*/(s\kappa^d)\). This uses modular continuation and \(z/(1-w)\) nonzero there after choosing the radius sufficiently close to one. Here J includes the analytic factor from \(A_1\). For \(d\ge0\) multiply \(1/(1-w)+(e^H-1)/(1-w)\) by J and take d successive partial sums. Exponential coefficient decay of J, together with \(J(w)-J(1)=(1-w)J_1(w)\), gives (6). For \(d<0\) the corresponding operation is a fixed finite difference, giving the second bound in (6).

If \(\Sha\) is infinite, \(D(u)\ll_E e^{u/2}\), so \(\mathcal D\) is analytic for \(|w|<q_*\) by \(\Re z>1/2\) there. The right hand side of (10) is analytic on that disk. Take arbitrarily late jumps \(s_Y>s_{Y-1}\) and \(t=\log Y\). By F38 Step 6,
\[
     D(u)\ge c e^{u/2} \quad(t\le u\le 2t)
\]
for an absolute \(c>0\) and sufficiently late jumps. For \(z(w_t)=1/2+1/t\) on the real axis one has \(q_*-w_t\asymp1/t\) and \(\mathcal D(w_t)\gg t\) by integration on the indicated interval. The remaining factors are bounded near \(q_*\). Thus \(|F(w_t)|\ll_E e^{-c' t}\) along this sequence. Analytic continuation through \(q_*\) would force a zero of infinite order, impossible since \(F(0)=1\). The radius is exactly \(q_*\), also after division by \(1-w\), proving (7). This proof needs no lower-bound density of jumps.

**Marked refinement.** In the finite order-four case F39 Step 9 gives
\(g_n=\Lambda/n+O_E(n^{-1-\eta})\), \(0<\eta\le1/4\), and therefore
\[
       P_n=\frac Ws\left(1-\frac{\Lambda}{2n}\right)
                     +O_E(n^{-1-\eta}\log(n+2)).                \tag{11}
\]
Indeed \(U_n=[w^n]U=-\Lambda/(2n)+O_E(n^{-1-\eta})\) for positive n by \(z/(1-w)\) analytic with value \(\kappa\). The coefficients of \(H=(1-w)U\) are \(O_E((n+1)^{-1-\eta})\). The same holds for V by expanding the entire function \(\Phi\), since convolution of the majorant \((n+1)^{-1-\eta}\) with itself costs at most a fixed multiple of that majorant by splitting the sum at \(n/2\). Also \(V(1)=1\) since \(H(1)=0\). For \(k\le n/2\) in \(\sum v_k U_{n-k}\), replacing \(1/(n-k)\) by \(1/n\) costs \(O_E(n^{-1-\eta})\) in total by the truncated first moment of \(|v_k|\). For \(k>n/2\) the cost is \(O_E(n^{-1-\eta}\log n)\). Multiplication by J proves (11). The sign is opposite to the first correction for the original \(T_n\), as the factor \(-1/2\) in the logarithm requires.

## 5. Direct variant for arbitrary rational curves, with an exponential rate

This section changes the observations, while keeping the positive weights, clamp and original fast levels. It removes the auxiliary twist hypotheses. In addition to (4)–(5) use the classical inputs of modularity and the analytic continuation of the Hasse–Weil L-function, Hasse's bound, Mordell–Weil and the bounded difference between canonical and naive logarithmic height. It needs no imported rank equality or finiteness.

Fix any rational elliptic curve E in an integral Weierstrass model with the usual full real Néron period and abscissa regulator. Use its known or abstract algebraic rank r. For \(y=\lfloor e^u\rfloor\), count
\[
 Q'_y=\#\{P\in E(\mathbf Q):H(x(P))\le 2^y\},\qquad
 B'_y=\#\{v\in\mathbf Z^r: |v|^2\le y\log 2\},
\]
including O with height one. The enlarged radius is deliberate. By bounding the number of fundamental lattice cells intersecting the boundary via fixed-width annuli, and using that the abscissa height has bounded squared-radius shift,
\[
                (Q'_y/B'_y)^2=(t^2/R)(1+O_E(y^{-1/2})).
\]
The estimate is also valid when \(r=0\). One may use \(\Omega\) itself or a positive approximation \(\Omega_y=\Omega+O_E(y^{-1/2})\) from the real period integral with the cutoff rule of F39 records/general39 §2. Use the local reciprocal roots \(\alpha_{p,l}\) of the usual elliptic Euler factors, omitting absent roots, and put
\[
 S(u)=\sum_{p^k\le y}\frac{\sum_l\alpha_{p,l}^k}{kp^k},\qquad
 f'_0=-2S(u)-2r H_{\lfloor u\rfloor}
             -2\log\frac{(Q'_y/B'_y)^2}{\Omega_y C_{\rm fin}} .
\]
Here \(H_0=0\), \(H_j\) is the jth harmonic number. For definiteness one can take F36's levels with \(X_y=(\prod_{\ell\le y,\ell\nmid2N}\ell)^8\), and \(m_y\) the product over primes \(p\le X_y^2\) of the largest powers of p at most \(X_y^3\). Then \(s_y=\#\operatorname{Sel}_{m_y}(E/\mathbf Q)/(m_y^r\# E(\mathbf Q)[m_y])\) by Kummer. Set
\[
 f'=\min(f'_0+2\log s_y,\sqrt y),\quad
 T'_j=\int_0^{j^2} f'\mu_j\,du,
\]
and take \(P'_n\) by (4)–(5) with these observations.

For \(\Re z>1/2\) absolute summation gives
\[
 \int_0^\infty S(u)e^{-zu}\,du=\frac{\log L(E,1+z)}{z},
 \qquad
 \int_0^\infty H_{\lfloor u\rfloor}e^{-zu}\,du
                   =\frac{-\log(1-e^{-z})}{z}.
\]
The latter follows by summing \(1/k\) over \(u\ge k\). The difference of its right side from \(-\log z/z\) is analytic through zero because \((1-e^{-z})/z=1+O(z)\). Composed with \(z(w)\) it is analytic past the closed unit disk, which maps into \(\Re z>0\) except at 1. The geometric error now has an absolutely convergent transform for \(\Re z>-1/2\) by the enlarged radius. Hasse's bound and partial summation give \(f'_0=O_E(\sqrt y/\log y)\) eventually. Thus the initial clamp discrepancy is supported on a bounded interval, and the omitted integral above \(j^2\) costs \(O_E(e^{-cj})\) by comparison at any small positive w with \(z(w)>1/2\). This proves that the entire error G in §3 extends to a larger disk. No estimate on twists is used.

It follows from (10) that for finite \(\Sha\) the new \(P'_n\) equal a polynomial in n plus \(O_E(e^{-c n})\) for some \(c>0\). Indeed the generating function is \((1-w)^{-d-1}\) times a function analytic past the closed disk with value \(W^*/(s\kappa^d)\) at 1. For \(d<0\) the polynomial is zero. Otherwise its degree is d with leading coefficient \(W^*/(s\kappa^d d!)\). In particular at rank equality
\[
                     P'_n=W^*/s+O_E(e^{-cn}).                  \tag{12}
\]
The same proof of (7) applies for infinite \(\Sha\). To check its jump input directly, \(\log X_y\sim8y\) by the prime number theorem. A new prime exceeds \(X_{Y-1}^2\). For an old prime p, the previous power exceeded \(X_{Y-1}^3/p\ge X_{Y-1}\). If the torsion order grew, the new subgroup contains a cyclic subgroup larger than that previous power. Thus \(\log s_Y\ge Y\) at late jumps. The upper excess is at least \(\sqrt y/2\) there and up to \(y\le Y^2\).

The exponential rate here can be fixed independently of E. On \(|w|\le 101/100\), \(\Re z\ge(\log(37/100))/8>-1/2\) and \(|\Im z|<\pi/16\), so the transform of the count error and the regular harmonic correction both extend to a neighborhood of this disk. The truncation error at \(j^2\) has entire generating function, since the same positive-w comparison bounds its absolute value by \(O_E(c_1^j e^{-c_2j^2})\) for fixed \(c_1,c_2>0\). After subtraction of the polar part at 1, Cauchy's estimate permits \(e^{-cn}=(100/101)^n\) in (12) and in the polynomial remainder. This exponent is explicit even though its implied constant is unknown.

The same conclusion holds if each real \(T'_j\) is supplied only to absolute accuracy \(2^{-j}\). Such changes multiply F by an analytic nonzero factor on the indicated disk equal to one at 1, preserving the leading term and the infinite-group radius. There is no analogous permission here to round the data with a fixed relative precision.

We obtain the all-rank statement
\[
   \sum_{n\ge1}|P'_n-1|<\infty
       \quad\Longleftrightarrow\quad P'_n\to1
       \quad\Longleftrightarrow\quad\text{full BSD for E}.
\]
The exponential rate in (12) is asymptotic. The unknown last jump affects its implied constant. This observation does not provide an effective finite certificate of equality. The enlarged point counts are finite but much more expensive than those of F39.

## 6. Input audit and finite formal targets

The [MIT comparison page, dated 20 December 2026](https://math.mit.edu/~drew/openai-bsd/index.html) reports separate checks for rational rank equality, rational \(\Sha\)-finiteness and elliptic RH. The full coefficient there is for global function fields. The rational higher-rank coefficient was not among the listed checks. I did not replay those exports. None of these three comparator claims is needed for the conditional implications in §1 or for §§2–5. Importing rank equality and finiteness gives (1) for the marked curve and (12) for every rational curve, still with an undetermined constant. The exact real window, slope estimate and exclusions are inherited separately. No independent bound forcing zero prime mean or \(W=s\) has been proved here.

Elementary targets include the formal derivative recurrence (5), the identity for \(|64-63w|^2\), the density ratio in (8), the integer inequalities for new and old primes at a jump, and the median integral \( \int_0^1 |\log(2u)|\,du=\log2 \). For the median minimization one can pair \(u\) and \(1-u\) on \((0,1/2)\). For any a, \(|\log u-a|+|\log(1-u)-a|\ge\log(1-u)-\log u\), with equality throughout for \(a=\log(1/2)\). The same pairing works on the truncated interval reflected about its own midpoint. No end-to-end formal verification is claimed.

