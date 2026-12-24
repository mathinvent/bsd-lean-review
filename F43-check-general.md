# F43. Review of the auxiliary twists and strict arithmetic bounds for the first two unknown coefficients

## 1. Verification of local43 and a shorter cutoff

This review uses positive squarefree discriminants \(d\equiv1\bmod N\), \(N=32\cdot 7585^2\), and the smooth weight in local43 §1. The lowercase index m below denotes interpolation length. Write \(M_b=\operatorname{lcm}(1,\ldots,b)\) for the Selmer level denoted by m in local43. The conductor condition includes \(d\equiv1\bmod8\), so the old bad local equations agree up to unit scaling. The discriminant at every new bad prime has valuation six. The 2-adic discriminant of the original equation has valuation six as well. All displayed equations are minimal by the valuation bound. The two type III torsion tests at 5 and 37 exclude odd torsion by applying each one away from its residue characteristic. There is no rational halving of \((0,0)\), by the duplication numerator. This verifies the torsion factor four in the weight with the full real period.

For a nonzero twisted central value [Burungale–Flach, Corollary 8](https://arxiv.org/pdf/2206.09874#page=7) applies to the CM newform factor, followed by isogeny invariance for the twist. For a zero value the [Burungale–Tian rank-zero converse](https://annals.math.princeton.edu/2026/203-1/p01) is available for a CM elliptic curve over the rationals at any prime. In particular the lower bound \(Z_d\ge M_b\) does not require knowing the actual rank at a zero central value. For the nonzero twists, a maximum-order p-primary element and its partner under a perfect alternating pairing span a subgroup of square order equal to the square of their order. Thus every group of order below \(b^2\) in that case is killed by \(M_b\). At larger orders the weight can underestimate the central value even if its truncation survives. The pointwise inequalities (5) of local43 use the correct direction. No pairing on the group of the marked curve is used.

The quadratic large-sieve argument separates \(n=h t^2\). The factor \(\mathbf1_{(d,t)=1}\) may be dropped after taking the absolute value of each t contribution. At fixed t the squared coefficient sum is at most a constant times \(M^\epsilon t^{-2}\) for \(ht^2\le M\), after absorbing the harmonic sum into the exponent. The block maxima and the t-sum lose at most powers of a logarithm beyond this bound. In particular the lost weight estimate from local43 §§2–3 is **uniform in every character insertion**, bounded by \(O_\epsilon(X^{1/2+\epsilon}b^{-2})\).

The normalization of [Radziwiłł–Soundararajan, Proposition 2](https://arxiv.org/pdf/1403.7067#page=7) uses the center \(1/2\). Thus its coefficient at n divided by \(\sqrt n\) is \(a_n/n\) in local43. At a good prime with trace a, write \(D=(\ell+1)^2-a^2\). Evaluating the two signed Euler factors and taking their half-sum and half-difference gives respectively \(\ell(\ell+1)/D\) and \(\ell a/D\). Weighting by the squarefree density gives
\[
 \beta_\ell=\frac{\ell^2(\ell+1)}{\ell^2(\ell+1)+D},\qquad
  \lim_X T_X(\ell)/T_X(\ell^2)=a/(\ell+1).
\]
This explains the plus one in the denominator. It also verifies the polynomial \(V_\ell\) since \((\ell+1)^2\beta_\ell-\ell^2(\ell+1)(1-\beta_\ell)=\beta_\ell a^2\). Two copies give the needed cubic power. The quartic relation follows since the roots are the four signed Gaussian choices. For the uniform growth bound, the remainder coefficient norm of \((10\ell^2)^e\) times \(10\ell^4\) is at most \(\ell^{11e}\) for \(\ell\ge3,\ e\ge1\). Every character argument in either copy divides \(n^2\). Hence the polynomial losses under division in local43 §6 are harmless against the exponential tail. The displayed level \(5/16\) there preserves its stated rate.

**Improvement for exact reconstruction by rounding.** In local43 (1)–(3) one can use
\[
 \boxed{b=\lceil X^{13/44}\rceil}
\]
while retaining the same \(Y=\lfloor X^{1/11-\delta}\rfloor\), \(0<\delta<1/11\). Keep the uniform clipping error separate from the first-moment error. For primes \(\ell\le Y\) the denominator error is
\[
 O_\epsilon(X^{-1/8+\epsilon}Y^{3/4}+X^{1/2+\epsilon}b^{-2})=o(1).
\]
The denominator main term is at least half the fixed positive constant in local43. When subtracting \(a_\ell\) from the reconstruction ratio, the first-moment errors cost \(O_\epsilon(X^{-1/8+\epsilon}Y^{11/8})\) as there. The clipping errors at both \(\ell\) and \(\ell^2\) together cost only \(O_\epsilon(X^{1/2+\epsilon}b^{-2}Y)\), using \(|a_\ell|\le2\sqrt\ell\). These two terms are respectively
\[
      O_\epsilon(X^{-11\delta/8+\epsilon}),\qquad
      O_\epsilon(X^{-\delta+\epsilon}).
\]
Both vanish for \(\epsilon<\delta\), proving the stronger cutoff for simultaneous integer recovery. This sharpening uses no new analytic estimate.

F33, records/general §1, already recovers derivatives of an analytic product with a unit germ at the center from nonnegative Selmer weights, at levels up to \(X^3\) and primes up to \(X^2\). A first nonzero derivative is unchanged by the unit. A fourth derivative before excluding a lower term can be changed by it. The direct coefficient recovery here removes that dependence, reduces the required levels and permits error estimates of a definite sign after composition with the interpolation below. There is no claim of literature priority.

## 2. Two strict bounds from only finitely many auxiliary Selmer counts at each stage

Use the rounded construction of §1 at
\[
 X=m^{12},\qquad \delta=1/253,\qquad
 Y=\lfloor m^{24/23}\rfloor,\qquad b=\lceil m^{39/11}\rceil.
\]
For every sufficiently large m the resulting \(b_n(X)\) equal \(a_n\) simultaneously through Y. At the equally spaced nodes
\[
 x_i=\frac{81(m-1)+19i}{225(m-1)},\qquad 0\le i<m,
\]
put \(z_i=\sqrt{x_i}\), and form
\[
 U_i(m)=\frac1{x_i A}\sum_{n\le Y} b_n(X)
       \int_1^\infty (v^{z_i}+v^{-z_i})e^{-nv/A}\,dv .
\]
This is precisely the two halves of the Fricke integral divided by \(x_i\). No value of a base derivative is needed. Use \(\lambda_i,\nu_i\) from general43 §4 and define
\[
     A_m=\sum_i\lambda_i U_i(m),\qquad B_m=\sum_i\nu_i U_i(m).
\]
Then eventually
\[
\begin{aligned}
 0&<(-1)^{m-1}(A_m-c_2)<2\cdot10^{37}/143^m,\\
 0&<(-1)^m(B_m-c_4)<6m\cdot10^{37}/143^m.
\end{aligned}                                                        \tag{1}
\]

**Proof.** Absolute convergence of the samples alone would not protect the signs. By general43 §4 and the F42 truncation estimate, the perturbation of either linear combination is at most
\[
                 3m\,32^{m-1}\,144A\,e^{-Y/(2A)}.                \tag{2}
\]
The first omitted monomial \(w^m\) in G contributes to the errors of the exact interpolation by amounts of absolute values
\[
          c_{2m+2}\prod_i x_i,\qquad
          c_{2m+2}\left(\prod_i x_i\right)\sum_i x_i^{-1}.
\]
All later terms have those same respective signs by the monomial proof in general43 §3. Both amounts exceed
\[
 \mathcal L_m=(9/25)^m\,\frac{1250\,6^{2m-2}}{(2m+1)!}.         \tag{3}
\]
Indeed \(c_{2m+2}=2\int_0^\infty H(t)t^{2m+1}dt/(2m+1)!\), and F37 puts the positive third moment on 6 to 10 above the negative part before 6 by more than 625, with nonnegative tail. Multiplication by \(t^{2m-2}\) gives the stated bound. Since \(\log(1/\mathcal L_m)=O(m\log m)\) and \(Y/(m\log m)\to\infty\), (2) is below \(\mathcal L_m/2\) eventually. This proves (1), including its strict signs. The same result holds if each integral combination \(U_i\) is enclosed to absolute error at most \(e^{-Y/(2A)}\), by the same comparison with (3). Integral tails on the positive axis decay exponentially in v for each fixed stage, so such enclosures exist by elementary quadrature.

For any fixed \(\theta>0\), taking \(X=\lceil m^{11+\theta}\rceil\) and \(\delta=\theta/(22(11+\theta))\) gives \(Y\asymp m^{1+\theta/22}\) and the same proof. Thus the largest required prime power in any auxiliary descent can be reduced to \(O_\theta(m^{13/4+13\theta/44})\). This is a size statement for the individual prime powers. There is neither an effective starting m in the twist asymptotics here nor a practical overall complexity estimate.

## 3. Arithmetic target and logical limits

For the marked curve let \(s_m=\#\Sha(E/\mathbf Q)[m!]\) and \(\Lambda=4\Omega R\). Strong BSD implies that the two inequalities
\[
             (-1)^{m-1} A_m>0,\qquad
             (-1)^m(B_m-\Lambda s_m)>0                            \tag{4}
\]
hold for all sufficiently large m. Conversely unboundedly many successes of each parity suffice. The even subsequence bounds the nondecreasing \(s_m\), forcing finiteness. The two parities force \(c_2=0\) and \(c_4=\Lambda\lim s_m\), with \(c_4>0\). With the F38 narrow interval the only possible finite order in this equality is one. In that case, to avoid growing factorial levels, one may use \(\Lambda\) in (4) and separately prove the large-prime exclusions. Replacing \(s_m\) by one *without* independent support control would lose the finiteness and order conclusion.

Equations (1) and (4) have different logical status. Equation (1) is the proved approximation with the true analytic coefficients. Equation (4) asks for arithmetic sign bounds and remains open. The use of the rank-zero formula on nonvanishing CM twists is independent of any leading-term comparison on the marked rank-four curve. The small denominators and alternating signs introduced by interpolation have been accounted for by (2)–(3).


**First-layer variant for the marked curve.** In (4) one may take instead
\[
                    s_m=\prod_{p\le m}\#\Sha(E/\mathbf Q)[p].
\]
These integers are nondecreasing. On the independent F38 input \(c_4<2\Lambda\), convergence and the even successes give \(s_m<2\) along an unbounded sequence, hence \(s_m=1\) identically. This excludes every nonzero class by torsion. The two signs then give both analytic identities by taking limits. Conversely the F38 bound and full BSD imply triviality and hence both strict signs from (1). The only analytic size hypothesis here is the loose upper bound \(c_4<2\Lambda\). The signed approximation argument does not require a bound on the rate at which an obstruction prime could appear.
