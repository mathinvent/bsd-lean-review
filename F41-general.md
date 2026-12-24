# F41. When the original bounded prime average can return

## 1. Scope and inherited inputs

For \(E:y^2=x^3-7585x\) keep the F40 Steps 1–5 statistic unchanged,
\[
 e_j=T_j-\Lambda/j,\qquad
 J(X)=\frac{1}{\pi(X)}\sum_{p\le X}e^{-|e_p|}.
\]
All marked results below use the transfers and analytic alternatives of F38–F40 as hypotheses. In particular these include the moment bounds of F38 and the arithmetic input for F39's sharp twist count. We do not import a claim of rank equality, finiteness or elliptic RH. In §5 we give a separate all-rank construction, explicitly changing the data.

Write \(s_y=\#\mathrm{Sha}[m_y]\) for the F36 levels. These are nested, cofinal for divisibility and finite at each level. Use \(y=\lfloor e^u\rfloor\), \(\kappa=63/8\), and
\[
 \mu_j(u)=\kappa\,64^{-u/8}(63/64)^j\frac{(u/8)_j}{j!},
 \qquad d_j=\int_0^\infty D(u)\mu_j(u)\,du.
\]
Here the product in parentheses is the rising factorial. F38 Steps 2, 6 give \(0\le D\ll_E e^{u/2}\) and eventually
\[
 D(u)=\min(2\log s_y,\sqrt y-f_0(u)),\qquad \sqrt y-f_0(u)\sim e^{u/2}.
\]
At every sufficiently late strict jump \(s_Y>s_{Y-1}\) one has \(\log s_Y\ge Y\) and \(D(u)\gg e^{u/2}\) on \([\log Y,2\log Y]\).

By F40 Step 1 the finite group and analytic order four give \(J(X)=\exp(-|2\log(s/W)|)+O_E(1/\pi(X))\) with \(s=\#\mathrm{Sha}\) and \(W=L^{(4)}(E,1)/(96\Omega R)\). Absolute escape gives \(J(X)\to0\). It remains to analyze exactly the negative drift of F40 Step 2,
\[
 e_j=b-4\log j+d_j+O_E(1/j),                                      \tag{1}
\]
where \(b\) is fixed. A finite group in (1) gives \(J(X)\to0\). The numerical separation for the marked case additionally uses F40 Step 20. None of those imported claims is established anew here.

## 2. A uniform formula for all large X on the drift branch

Define
\[
 \phi(v)=(1+v/8)\log(1+v/8)-(v/8)\log(v/8)
     +\log(63/64)-(\log64-4)v/8.
\]
Write \(v_+\) for its larger positive root. Strict concavity, \(\phi(0+)<0\), \(\phi(4/63)>0\) and \(\phi(\infty)=-\infty\) give existence and uniqueness on \((4/63,\infty)\). For the positive sign use \(-\log(63/64)<1/63\), \(\log126>\log64\) and discard the positive first term at \(v=4/63\). Numerically \(216<v_+<217\), a location unnecessary for the proof.

For large X set
\[
 \begin{split}
 Y_0&=\lfloor10\log X\rfloor,\quad L_X=2\log s_{Y_0},
      \quad A_X=\exp((b+L_X)/4),\\
 t_X&=\log\min\{Y>Y_0:s_Y>s_{Y-1}\},\qquad
 U_X=\min(X,t_X/v_+).
 \end{split}
\]
Use \(t_X=+\infty\) for the empty set. With \(g(x)=\min(x^4,x^{-4})\) for \(x>0\), \(g(0)=0\), the claim is
\[
 \boxed{\displaystyle
 J(X)=\frac{1}{\pi(X)}\sum_{p\le U_X}g(p/A_X)+O_E(X^{-1/2})
      =\frac{U_X}{X}\,I(U_X/A_X)+o_E(1) }                       \tag{2}
\]
where \(I(0)=0\) and
\[
 I(c)=\frac{1}{c}\int_0^c g(x)\,dx
 =\begin{cases}c^4/5&0<c\le1,\\
             8/(15c)-1/(3c^4)&c\ge1.
 \end{cases}
\]
This uses the size at one level and the time of the next jump. The latter may be extremely expensive to determine. No information about subsequent jumps is used.

**Proof.** Write \(K_j(u)=e^{u/2}\mu_j(u)\) and \(a=1/(2\kappa)=4/63\). Stirling's bounds for the three gamma factors give
\[
 K_j(vj)\asymp j^{-1/2}\exp(j\phi(v))
\]
uniformly on any compact subinterval of \(v>0\). Also
\[
 (\log K_j)'(u)=-\frac{\log64-4}{8}
                 +\frac18\sum_{\ell=0}^{j-1}\frac{1}{u/8+\ell}.
\]
This derivative decreases, and at \(u=v_+j\) it tends to \(\phi'(v_+)<0\) by a Riemann sum. Thus for \(\sqrt X\le j\le X\) and some absolute H sufficiently large,
\[
 \int_t^\infty K_j(u)\,du\ll X^{-10}\quad(t\ge v_+j+H\log X),
 \qquad
 \int_t^{t+1}K_j(u)\,du\gg X^{10}\quad(aj\le t\le v_+j-H\log X).
                                                                  \tag{3}
\]
For the second bound use the chord from \((a,\phi(a))\) to \((v_+,0)\) and the constant lower bound for the logarithmic derivative on \([t,t+1]\).

The mass of \(\mu_j\) is \(1+O(e^{-cj})\) and the mass outside \([aj,2j/\kappa]\) is \(O(e^{-cj})\). For completeness the generating function for its exponential moments at small real h is \(\kappa/(z(w)-h)\), \(z(w)=\log(64-63w)/8\). Its unique pole in a fixed slightly enlarged disk is \(w_h=(64-e^{8h})/63\) and \(-\log w_h=h/\kappa+O(h^2)\). At zero the principal part is \(1/(1-w)\). Using either sign of small h and Markov's inequality proves the tail bounds.

If \(L_X>12\log X\), the bulk and monotonicity imply \(d_j\ge(12-o(1))\log X\) uniformly on this range of j. Both \(e^{-|e_j|}\) and \(g(j/A_X)\) are \(O_E(X^{-7})\). Otherwise suppose \(t_X\ge v_+j+H\log X\). On \([\log X,t_X)\) we have \(D=L_X\), since the cap there exceeds \(12\log X\). The omitted first interval costs \(O_E(\sqrt X e^{-cj})\) using the untilted tail. The last interval costs \(O_E(X^{-10})\) for D by (3), and is also harmless for the constant \(L_X\) by \(\mu_j=e^{-u/2}K_j\). Hence \(d_j=L_X+O_E(X^{-8})\), giving
\[
 e^{-|e_j|}=g(j/A_X)+O_E(1/j).
\]
If \(aj\le t_X\le v_+j-H\log X\), use the jump bound on \([t_X,t_X+1]\) and (3) to get \(d_j\gg X^{10}\). If \(t_X<aj\), monotonicity after the jump gives \(D\ge20\log X\) on the bulk, since the new level is an integer exceeding \(\lfloor10\log X\rfloor\). Thus in both cases \(e^{-|e_j|}\ll_E X^{-7}\).

Only \(O(\log X)\) indices remain in the transition, each bounded in the average by one. The primes below \(\sqrt X\) cost \(O(X^{-1/2})\) after division by \(\pi(X)\). This proves the first formula of (2). The prime number theorem gives uniform convergence of \(\pi(vX)/\pi(X)\) to v on \([0,1]\) by monotonicity. The functions \(g(vX/A_X)\mathbf1_{v\le U_X/X}\) have uniformly bounded variation, so integration by parts gives the second formula. This argument requires no lower bound on J and no prior return index.

## 3. Exact upper and lower limits in terms of the support

Suppose (1) holds and the group is infinite. Enumerate all strict jumps as \(Y_i\), write \(s_i^+=s_{Y_i}\) and \(A_i^+=e^{b/4}\sqrt{s_i^+}\), and put
\[
 \rho=\limsup_{i\to\infty}\frac{\log Y_{i+1}}{v_+A_i^+}.
\]
The following are exact in the extended nonnegative reals,
\[
 \begin{split}
 \liminf J(X)&=0,\quad
 \limsup J(X)= I\big(\min(\rho,(5/2)^{1/3})\big),\\
 \liminf M(X)&=4 Q(\min(\rho,2)),\qquad
 M(X)=\frac{1}{\pi(X)}\sum_{p\le X}|e_p|,\\
 Q(c)&=\int_0^1|\log(cu)|\,du=
 \begin{cases}
  +\infty& c=0,\\
  1-\log c&0<c\le1,\\
  \log c-1+2/c&c\ge1 .
 \end{cases}                                                     \tag{4}
 \end{split}
\]
In particular J converges on this branch precisely when \(\rho=0\). Its subsequential limits fill the interval between its two limits in (4), since jumps of a mean of numbers in \([0,1]\) are bounded by the inverse sample size.

To prove (4), take \(X=\exp(Y_i/5)\) so \(Y_0\ge Y_i\) and \(A_X\ge e^{b/4+Y_i/2}\). Then \(X/A_X\to0\), giving the lower limit of J. For arbitrary X the level \(Y_0\) is on some plateau i and \(U_X/A_X\le\log Y_{i+1}/(v_+ A_i^+)\). Hence the upper limit is at most \(\sup_{0\le c\le \rho}I(c)\). Differentiation gives the indicated maximizer. For any \(0<c<\rho\) choose infinitely many i with \(\log Y_{i+1}/(v_+ A_i^+)>c+\epsilon\) for some fixed \(\epsilon>0\). Let \(X=c A_i^+\). We have \(Y_i\le\lfloor10\log X\rfloor<Y_{i+1}\) eventually by \(\log s_i^+\ge Y_i\) and the chosen gap. Thus \(U_X=X\) and (2) gives \(J(X)\to I(c)\). Continuity treats the endpoints.

On these same subsequences \(M(X)\to4 Q(c)\). Indeed \(L_X=4\log(X/c)-b\) and \(t_X-v_+X\gg X\), so the error approximation used in (2) holds uniformly on \([\sqrt X,X]\) before taking the bounded exponential. For \(j<\sqrt X\) we have \(d_j=O_E(\log X)\) as well. Up to \(t_X\) use \(D\le L_X+O_E(1)\). Beyond \(t_X\) use the decreasing logarithmic derivative bound in (3) for all sufficiently large j and ordinary exponential decay for the finitely many remaining j. These early primes thus cost \(o(1)\) in M. For the integral at zero, partial summation with \(\pi(u)\ll u/\log u\) on \([\sqrt X,\delta X]\) bounds the omitted average of \(|\log(p/X)|\) by \(O(\delta(1+|\log\delta|))\). The prime number theorem now gives the claim.

Conversely any subsequence with M bounded has J bounded below by Jensen's inequality, \(J\ge e^{-M}\). By (2) the ratios \(U_X/X\) are bounded away from zero and \(U_X/A_X\) lie in a compact subinterval of \((0,\infty)\). Also \(U_X/X\to1\), since otherwise a positive fraction of primes lie beyond the transition in (3), where \(|e_j|\gg\log X\). On passing to a subsequence let \(X/A_X\to c>0\), necessarily \(c\le \rho\). Then \(L_X=4\log X+O(1)\), and restricting the sum to \([\delta X,(1-\delta)X]\) and letting \(\delta\downarrow0\) gives \(\liminf M\ge4Q(c)\) along that subsequence. Minimization and the preceding examples of subsequences prove (4). If \(\rho=0\) Jensen already gives \(M\to\infty\).

**Eliminating the fast levels from \(\rho\).** If any primary part is infinite then \(\rho=0\). Indeed for a fixed such p the finite groups killed by powers of p must have unbounded exponents, so there exist elements of every p-power order. The largest p-power allowed by the cutoff increases between levels Y and \(2Y\) for every sufficiently large Y by \(\log X_Y\sim8Y\) in F38 Step 6. Thus \(Y_{i+1}\le2Y_i\) eventually, and \(A_i^+\gg e^{Y_i/2}\).

Otherwise write \(p_h\) for the support primes in increasing order and \(S_h=\prod_{\ell\le h}\#\mathrm{Sha}[p_\ell^\infty]\). Then
\[
 \boxed{\displaystyle
 \rho=\frac{e^{-b/4}}{v_+}
       \limsup_{h\to\infty}\frac{\log\log p_{h+1}}{\sqrt{S_h}}.}  \tag{5}
\]
The first entry level \(Y(p)\) of a support prime satisfies \(Y(p)\sim\log p/16\) by the prime number theorem and F36's cutoff \(p\le X_y^2\). Immediately before entry of \(p_{h+1}\) the order is at most \(S_h\), so the left side dominates the right, even if several primes enter together. For the reverse inequality it suffices to consider subsequences on which \(\log Y_{i+1}\gg\sqrt{s_i^+}\). At level \(Y_{i+1}-1\) every previously included primary part must already have been counted in full. Otherwise for some included p the group contains an element of order at least the largest permitted p-power, which exceeds \(X_{Y_{i+1}-1}^3/p\ge X_{Y_{i+1}-1}\). Its cyclic subgroup of that permitted order is counted. Thus \(\log s_i^+\gg Y_{i+1}\), a contradiction. Consequently \(s_i^+=S_h\) and \(Y_{i+1}=Y(p_{h+1})\) for the last included h, proving (5).

For example, \(\log\log p_{h+1}=o(\sqrt{p_h})\) suffices for convergence here. If the finite primaries have square order, one can replace \(\sqrt{p_h}\) by \(p_h\) or even by \(\prod_{\ell\le h}p_\ell\). The result with \(\sqrt{p_h}\) only uses nontriviality of that primary.

## 4. Sharpness and the unresolved marked inequality

On the precise numerical and transfer assumptions in F40 we obtain
\[
 \limsup J>0.30
 \quad\Longleftrightarrow\quad
 \liminf J>10^{-12}
 \quad\Longleftrightarrow\quad
 r_0=4,\ \mathrm{Sha}=0 .                                        \tag{6}
\]
Indeed (4) gives lower limit zero even on the ambiguous infinite drift branch. All other escaping branches give zero. On the finite order-four branch apply \(e^{-29.9}<10^{-12}\) and the window of F40 Step 20. This argument also gives \(\liminf J>0\) exactly at order four with finite group. The analytic rank and finiteness claims in the external comparator, if accepted, would give the latter strict positivity. Quantifying it at \(10^{-12}\) still requires excluding all nontrivial primary parts. Finiteness alone gives no such uniform estimate.

The upper bound in F40 cannot be improved using only (1), the cap and the growth and pairing constraints for the groups. As a countertest, use an abstract torsion group \(\bigoplus_h(\mathbf Z/p_h)^2\) with the direct sum of standard alternating pairings, omitting all primes below an arbitrary initial bound. Use the same levels and any fixed b. For prescribed \(0<\rho_0<\infty\), choose recursively a prime in \([x,2x]\) with \(\log\log x=\rho_0 v_+ e^{b/4}\sqrt{S_h}\), starting sufficiently far out. Bertrand's postulate gives each choice. Taking \(D=\min(2\log s_y,\sqrt y)\) and defining the sequence by (1) with zero remainder gives \(\rho=\rho_0\) by (5). Taking \(\rho_0\) at or above the maximizer realizes \((2/5)^{4/3}\), and taking instead \(\log\log x=S_h^{1/4}\) gives zero. These abstract sequences do not assert the existence of curves with such groups. Even a single extra finite symplectic pair at an arbitrarily late support prime changes the limiting J on the finite order-four model without affecting any prescribed finite prefix of the truncated observations. This is the obstacle to inferring the desired lower bound from finite checks alone.

## 5. A convergent sequence for arbitrary rational elliptic curves

This is a different statistic. The objective here is ordinary convergence for every curve, even allowing failure of rank equality or infinite obstruction group. F38 Steps 26–29 used a varying complex path, algebraic rank and an adaptive Selmer cutoff. F40 Step 10 kept the fast levels, with exponential growth in the infinite case. The construction below uses only real weights, no input rank or basis, one predetermined Selmer level at most n, and Euler data through \(e^{6n}\). It returns the full coefficient ratio when the ranks agree and the group is finite. The limit is zero in every other case. This leaves open the assertion that the limit always equals one.

**Standard external inputs.** Use the modular continuation of \(L(E,s)\) for elliptic curves over \(\mathbf Q\), the Euler factors with the Hasse bound, Mordell–Weil, the positive definite canonical abscissa height modulo torsion and its bounded difference from naive logarithmic height, and finite-level Kummer theory including finiteness of each Selmer group. These are the standard inputs of F38 and F40. We assume the finite Selmer orders available as arithmetic data, with no cost or uniform time estimate. Period, Tamagawa numbers and torsion order use the usual full BSD conventions of F40. All proofs below are on paper.

### 5.1. Extract the first nonzero coefficient from truncated real prime sums

Write
\[
 S(u)=\sum_{p^\ell\le e^u}\frac{\sum_k\alpha_{p,k}^\ell}{\ell p^\ell},
 \qquad
 T_j^0=\int_0^{6j} S(u)e^{-u}\frac{u^j}{j!}\,du
 \qquad (j\ge0),
\]
using the reciprocal roots of the usual local factors, including bad factors. Take \(T_0^0=0\). Form coefficients recursively by
\[
 h_j=T_j^0-T_{j-1}^0\quad(j\ge1),\qquad
 g_0=1,\qquad jg_j=\sum_{i=1}^j i h_i g_{j-i}.
\]
For \(0\le k\le n\) put
\[
 D_{n,k}=(-1)^k\sum_{j=k}^n\binom jk g_j.
\]
Let \(k_n\) be the least such k with \(|D_{n,k}|>(9/10)^n\), initially 0 if none. Then for \(r_0=\operatorname{ord}_{s=1}L(E,s)\) we have
\[
 k_n=r_0 \ \text{eventually},\qquad
 D_{n,k_n}=\frac{L^{(r_0)}(E,1)}{r_0!}+O_E((9/10)^n).             \tag{7}
\]
Neither the sign of the first nonzero coefficient nor the location of any other zeros is assumed.

Indeed \(|S(u)|\ll e^{u/2}\) by comparison with the sum of \(2m^{-1/2}\) over integers up to \(e^u\). The full integral to infinity has generating series \(\log L(E,2-w)/(1-w)\) near \(w=0\) by absolute summation. For \(u\ge6j\) and \(j\ge1\) the logarithmic derivative of \(e^{-u/2}u^j\) is at most \(-1/3\). Thus the discarded absolute integral is at most a fixed multiple of
\[
 3e^{-3j}(6j)^j/j!\ \le\ 3(6/e^2)^j.
\]
With \(A(w)\) the series of truncated minus full integrals, the recurrence therefore gives
\[
 \sum_{j\ge0}g_jw^j
 =\exp\!\left((1-w)\sum_{j\ge0}T_j^0w^j\right)
 =L(E,2-w)\exp((1-w)A(w)).                                       \tag{8}
\]
The first identity and the second are initially identities of germs. The rightmost side continues to \(|w|<e^2/6>6/5\), and the exponential factor equals one at \(w=1\). The same holds if each \(T_j^0\), \(j\ge1\), is changed by at most \(2^{-j}\). Thus \(|g_j|\ll_E(5/6)^j\) and for each fixed k the tail in the expansion at \(w=1\) costs \(O_{E,k}((n+1)^k(5/6)^n)=o_{E,k}((9/10)^n)\). The coefficients in powers of \(1-w\) below order \(r_0\) vanish and the next equals the first nonzero Taylor coefficient of \(L(E,1+z)\) in z. This proves (7), using only finitely many fixed k even though the search range grows. Ties or approximations in the comparisons do not matter if each comparison uses an absolute error \(o((9/10)^n)\).

The factor \(1-w\) **before exponentiation** is essential to this truncation argument. An additive error made directly on the series for L could alter its value at the center. Also (8) preserves the first nonzero coefficient only. Reading off a higher derivative without first proving lower vanishings would introduce the unknown factor A.

### 5.2. Recover the rank and regulator without a supplied basis

Write \(h(P)=\log H(x(P))\) for the naive abscissa height and \(h(O)=0\), with \(H\) the maximum of the absolute reduced numerator and positive denominator. Let \(Q(V)\) count points with \(h(P)\le\log V\). Set
\[
 r_n=\text{nearest nonnegative integer to }\log_2(Q(n^4)/Q(n)).
\]
This uses only finite point searches. With \(r=\operatorname{rank}E(\mathbf Q)\), \(t=\#E(\mathbf Q)_{\rm tors}\), R the regulator for the canonical abscissa height \(h_x\) and \(v_r\) the Euclidean unit-ball volume,
\[
 Q(V)=\frac{t v_r}{\sqrt R}(\log V)^{r/2}
             (1+O_E((\log V)^{-1/2})).
\]
Indeed translate a fixed fundamental domain of the point lattice through the ball, bounding the boundary error by fixed-width annuli, and use \(h=h_x+O_E(1)\). At rank zero the count is eventually t. Thus \(r_n=r\) eventually.

For a faster asymptotic error than the volume estimate, take all \(r_n\)-tuples of points counted by \(Q(n)\). For each tuple approximate the Gram matrix by half-polarizing
\[
 \widetilde h_n(P)=4^{-n}h([2^n]P).
\]
Use the same rule on pairwise sums, with \(O\) treated as above. Let \(R_n\) be the smallest determinant exceeding \(2^{-n}\), initially one if the set is empty and one at rank zero. Then \(R_n=R+O_E(2^{-n})\).

To see this, \(\widetilde h_n=h_x+O_E(4^{-n})\) uniformly on all points. Once \(r_n=r\ge1\), the true Gram entries are \(O_E(1+\log n)\) by Cauchy–Schwarz. The determinant error is uniformly \(O_E((1+\log n)^{r-1}4^{-n})\), independently of the number of tuples. True determinants are either zero or \(R\) times a positive integer square by the integral change of basis on the free quotient. A fixed basis is included eventually. The threshold rejects all zero determinants and the minimum recovers R to the claimed accuracy. Rounding each determinant to absolute error \(4^{-n}\) is harmless. There is no known stabilization index in this proof.

### 5.3. Combine with one finite Selmer order

For \(n\ge1\) let \(m_n\) be the largest factorial at most n and let
\[
 s_n'=\frac{\#\operatorname{Sel}_{m_n}(E/\mathbf Q)}
                 {m_n^{r_n}\# E(\mathbf Q)[m_n]}.
\]
By Kummer and eventual rank recovery these are eventually \(\#\mathrm{Sha}[m_n]\). Cofinality implies stabilization at the full order s for a finite group, and divergence to infinity otherwise. Define the real sequence
\[
 Z_n=\mathbf1_{\{r_n=k_n\}}\,
          \frac{t^2D_{n,k_n}}{\Omega C_{\rm fin} R_n s_n'}.
\]
Then
\[
 \boxed{\displaystyle
 Z_n\ \longrightarrow\
 \begin{cases}
 \dfrac{t^2 L^{(r)}(E,1)}
       {\Omega C_{\rm fin}R\,r!\,\#\mathrm{Sha}},
     & r=r_0,\quad\#\mathrm{Sha}<\infty,\\[3pt]
 0,&\text{otherwise}.
 \end{cases}}                                                   \tag{9}
\]
The proof follows immediately from (7), eventual recovery of r and the determinant bound. When \(r\ne r_0\) the sequence is eventually zero. For \(r=r_0\), including the infinite case, its difference from \(t^2L^{(r)}(E,1)/(\Omega C_{\rm fin}R\,r!\,\#\mathrm{Sha}[m_n])\) is \(O_E((9/10)^n)\). An \(O_E(2^{-n})\) absolute period approximation makes the same estimate valid. Even when the group is finite the implied constants and the last stabilization index are unspecified.

Thus ordinary convergence in (9) requires no prior rank, twist, finiteness or noncentral zero assumptions. A limit equal to one is precisely full BSD and is unresolved. This does not establish convergence to one of the original F40 series or a lower bound for the original marked J. Its numerical appeal depends on the cost of Selmer data, point enumeration and the accuracy required by the recurrence. No polynomial-time claim is made.

## 6. Checks suitable for formalization

The algebraic and elementary components include the ratio defining the logarithmic derivative in (3), the chord estimate at the larger root, the formulas and maxima of I and minimum of Q, the identity \(jg_j=\sum_{i=1}^j i h_i g_{j-i}\), the truncation majorant \(3(6/e^2)^j\), the finite Taylor shift in (7), and the determinant square-index identity. The transfer, analytic continuation, prime number theorem and arithmetic rank and support assertions need separate inputs. No Lean verification is claimed in this note.
