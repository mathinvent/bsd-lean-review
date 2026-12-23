# F39. Independent check of general39, the exact marked constant and sharper estimates

## Assessment

The principal implications check on the stated inputs. This review uses F37's interval certificate and F38's transfer, including their explicit low-rank twist hypotheses in the non-CM generality. No additional noncentral-zero hypothesis enters the marked result. I obtain
\[
 \boxed{132.9785951131002608641939<\Lambda_E<
             132.9785951131002608641940}
\]
and, with \(a_j,d_j\) as in general39 §2, the unconditional-on-rank estimate on those inputs
\[
            T_j-a_j-d_j=\frac{\Lambda_E}{j}
                   +O_E\!\left(\frac1{j\log j}\right).
 \tag{A}
\]
The implied constant and threshold are not made effective. The marked test permits 78 in place of 40. For general rank at least two the block length in the criterion can grow arbitrarily slowly if the observations also test two differences. None of these estimates establishes the required uncentered hits.

## 1. Sharp interval and analytic errors

[Radziwiłł–Soundararajan, p. 7 and Proposition 2](https://arxiv.org/pdf/1403.7067) specify nonnegative smooth weights supported on \([1/2,5/2]\) and equal to one on \([1,2]\), with constants depending on the weight. Their exponent gives \(X^{-7/64}J^{3/4}=J^{-1/8}\) after normalization and insertion. The fixed-test extension is valid. Partition the support of the new test into finitely many narrow pieces each dilatable into a compact subinterval of \((1/2,1)\). A smooth weight strictly positive there can be perturbed by a sufficiently small multiple of the transformed piece while retaining the original requirements. Subtraction, with fixed rescaling of X and its main factor, gives the desired bound for that piece.

For completeness on uniformity, take the Fréchet space of smooth functions on the line supported on \([1/2,5]\), with increasing seminorms given by the largest derivative norm through order k. Each scaled error functional is continuous since it uses finitely many evaluations and an integral. The closed sets on which all functionals have absolute value at most n cover that space by the fixed-test bounds. Baire gives one such set with interior. Taking differences and scaling gives a uniform estimate by one seminorm. Thus no assumption of uniform implied constants for shrinking transitions is being added.

In fact one may take the transition width \(J^{-\delta}\) with \(\delta=1/(16(k+1))\). The normalized relative smooth error is \(O_E(J^{-1/8+k\delta+o(1)})=o(J^{-\delta})\), since the main product is \(J^{-o(1)}\). The squarefree error is smaller. Positivity gives the same sharp-cutoff formula with relative error \(O_E(J^{-\delta})\). The order k is unspecified.

The prime-square correction has transform \((U(s)-U(2s))/s\), with a negative constant \(-\log(2)/2\) in the prime product. The residue of the Rankin–Selberg series at one is positive by unfolding the square of the newform at infinity. Its prime term in \(\log D_2(1+s)\) is \(a_p^2/p^{2+s}\). Subtracting \(\log\zeta(1+s)\) gives the stated regularization of the H tail. Using half of the first log instead leaves \(+\tfrac12\log s\), giving the stated difference for U. Higher local powers in the remainders sum normally near zero. Ordinary prime Mertens has the analogous subtraction via \(s\zeta(1+s)\). In each case continuation at the single boundary point zero suffices, because the shifted image of the unit circle has strictly positive real part away from 1. These errors truly become exponentially small in j. The inner-area estimate has the required rate because the cubic has simple roots, its graph has finitely many monotone arcs, and the omitted tail integral is \(O_E(y^{-1/2})\).

The upper clamp produces no negative excess outside a fixed interval since \(f_0=o(\sqrt y)\) and \(s_y\ge1\). Fixed initial intervals and the integral above \(j^2\) cost exponentially little by the two circle estimates of F38. This verifies (4) of general39, including the sign of the difference of count errors.

## 2. Exact marked Haar mean

Put \(D=7585\) and use full abscissa height. In the notation of F18 Steps 4–5 the real part of the difference function away from torsion is
\[
 g(P)=\frac12\log\frac{x(P)^2+D}{\max(1,x(P)^2)}
  +\frac12\sum_{k\ge1}4^{-k}\log(1+D/x(2^kP)^2).
\]
The remaining part is \(-\tfrac12\log(\epsilon d)\). The formula extends by continuity to the adelic closure K in the note, since doubles are on the identity component with \(|x|\ge\sqrt D\), including the pole by continuity. The finite d factor has log mean \((\log D)/2\) since the absolute squareclass homomorphism takes all four values \(1,41,185,7585\). At O the projective class is 1, at T it is D.

**The dyadic factor.** Its log mean is exactly \((\log2)/2\). Translation by \(P_1=(-81,288)\) interchanges points with odd unit abscissa in \(\mathbf Q_2\) and all the others. Here are elementary checks. Set \(u=-81,v=288\). At an even integral x the ordinate is even, the chord slope even and the sum abscissa odd. For nonintegral x use
\[
 x(P+P_1)=\frac{(x+u)(xu-D)-2yv}{(x-u)^2}.
\]
The leading term after division by \(x^2\) is the unit u, as \(v_2(y)=3v_2(x)/2\). At odd integral x the ordinate is divisible by four since \(D\equiv1\bmod8\). If \(x\not\equiv u\bmod4\) the slope is even and the sum abscissa even. If \(x\equiv u\bmod4\), the alternate slope \((x^2+xu+u^2-D)/(y+v)\) is nonintegral since its numerator is 2 modulo four. The coincident points use the tangent or the sum O, giving the same conclusion. In this congruence class a zero denominator in the alternate slope forces \(x=u\), by the nonzero numerator and the cubic difference equation. The point O translates to \(P_1\). Thus the swap holds on the rational group and then on K by continuity. Translation preserves Haar probability.

The real projection of K is the whole group, and every positive power of two sends Haar probability to Haar probability on the identity component. Indeed a nontorsion double generates a dense subgroup of that circle, and T interchanges components. Parameterize the positive abscissa by \(\sqrt D/v\) and its T-translate by \(-\sqrt D\,v\), with \(0<v\le1\). The invariant differential gives density
\[
       c^{-1}v^{-1/2}(1-v^2)^{-1/2}dv,\qquad
       c=\int_0^1 v^{-1/2}(1-v^2)^{-1/2}dv.
\]
Use \(\mathbb E\) for this measure. Averaging the first term in g over the two translates gives
\(\tfrac12\log(1+v^2)+\tfrac12\min(-\log v,\log\sqrt D)\).
The series adds \(\tfrac16\mathbb E\log(1+v^2)\) in the mean. The duplication formula on the identity component sends v to \(4v(1-v^2)/(1+v^2)^2\), preserving the law. Taking logs therefore gives
\[
 \mathbb E\log(1+v^2)=\log2+\tfrac12\mathbb E\log(1-v^2).
\]
The substitution \(t=v^2\) gives the beta law with parameters \(1/4,1/2\). Its log means are \(\mathbb E[-\log v]=\pi/2\), \(\mathbb E\log(1-v^2)=\log2-\pi/2\). For example differentiate the beta integral and use
\(\psi(a)-\psi(b)=\int_0^1(t^{b-1}-t^{a-1})/(1-t)\,dt\),
obtained by the digamma series. Substitution \(t=z^4\) gives integrands \(-4/(1+z^2)\) and \(-4z/((1+z)(1+z^2))\) for the differences against \(b=3/4\).

Writing \(T_D=\mathbb E[(-\log v-\log\sqrt D)_+]\), we conclude
\[
 \boxed{\quad\bar d_x=\tfrac34\log2+\pi/12-\tfrac14\log D-\tfrac12 T_D,
 \qquad\Lambda_E=63(\gamma-\bar d_x).\quad}                         \tag{B}
\]
No independence of real and finite projections is assumed.


## 3. Rational enclosure

The two rapidly converging series are
\[
 c=\frac{\pi}{\sqrt2}\sum_{n\ge0}\binom{2n}{n}^2 32^{-n},
 \qquad
 T_D=\frac{1}{cD^{1/4}}
       \sum_{n\ge0}\frac{4\binom{2n}{n}}{4^n D^n(4n+1)^2}.
\]
For c set \(v=\sin^2\theta\), then expand
\((1+\sin^2\theta)^{-1/2}=2^{-1/2}(1-\cos^2\theta/2)^{-1/2}\)
and integrate cosine powers. For the second series integrate each term of the binomial expansion up to \(D^{-1/2}\). The terms of the two series after removing their respective prefactors are bounded by \(2^{-n}\) and \(4D^{-n}\).

For the Euler constant take \(R(x)=x/2-x^2/12+x^4/120-x^6/252\). At \(x=1/n\),
\[
 R(x)\le H_n-\log n-\gamma\le R(x)+x^8/240.
\]
Indeed for \(f_Q(x)=Q(x)-Q(x/(1+x))-\log(1+x)+x/(1+x)\) the derivatives for the lower and upper Q are respectively
\[
 -\frac{x^8(5x^4+35x^3+98x^2+126x+63)}{210(1+x)^7},
 \quad
 \frac{x^{10}(7x^6+63x^5+247x^4+543x^3+709x^2+525x+175)}
 {210(1+x)^9}.
\]
Use \(f_Q(0)=0\) and telescope. Machin's formula for \(\pi\) and the atanh series for the two logs have errors below \(10^{-50}\) at the displayed truncations by geometric tails. All quantities below are rational or integer.

```python
from fractions import Fraction as Q
from math import comb, isqrt
D=7585
F=10**60
def atan(n):
    return sum(Q((-1)**i,(2*i+1)*n**(2*i+1)) for i in range(80))
def logseries(t):
    return 2*sum(t**(2*i+1)/(2*i+1) for i in range(80))
err=Q(1,10**50)
pi=16*atan(5)-4*atan(239)
l=logseries(Q(1,3))
lD=13*l+logseries(Q(D-8192,D+8192))
s=Q(isqrt(2*F*F),F)
d=Q(isqrt(isqrt(D*F**4)),F)
S=sum(Q(comb(2*i,i)**2,32**i) for i in range(96))
c0=(pi-err)*S/(s+Q(1,F))
c1=(pi+err)*(S+Q(1,2**95))/s
U=sum(Q(4*comb(2*i,i),4**i*D**i*(4*i+1)**2) for i in range(8))
T0=U/((d+Q(1,F))*c1)
T1=(U+Q(4,D**8)*(Q(D,D-1)))/(d*c0)
H=sum(Q(1,i) for i in range(1,1025))
x=Q(1,1024)
R=x/2-x**2/12+x**4/120-x**6/252
g0=H-10*(l+err)-R-x**8/240
g1=H-10*(l-err)-R
M=3*l/4+pi/12-lD/4
a=63*(g0-M-3*err+T0/2)
b=63*(g1-M+3*err+T1/2)
print(a*10**22//1,b*10**22//1+1)
```

The local replay returned `1329785951131002608641939 1329785951131002608641940`, respectively the lower and upper numerators over \(10^{22}\). This is an exact arithmetic calculation in Python. It does not verify the analytic input in Lean.

## 4. Rate in the geometric term

Write \(R=\sqrt j\) in this section, and keep \(W(u)=\chi(u/j)\mu_j(u)u^{-2}\) and the height lattice of general39 §3. The log-density estimates there follow by differentiating the finite rising factorial away from zero. The support is at distance \(O(R)\) in squared length from its center in the sense of rapidly decreasing bounds. In particular a derivative of order l in squared length costs \(R^{-l}\), whereas a spatial derivative of the composed shell weight costs a bounded factor. The claimed tail bound follows by the pole \(w_\theta\) with \(-\log w_\theta=\theta/\kappa+O(\theta^2)\). These estimates justify both the shell Taylor expansion and the smooth cutoff before applying Poisson.

For a quantitative log-linearization error use a bump of scale \(\epsilon=R^{-3/5}\) in the unshifted ball sandwich. The boundary volume error is \(O(R^3\epsilon)\). Summing the ball Fourier bound against this bump costs
\[
 O\left(R^{3/2}\sum_{\xi\ne0}
   |\xi|^{-5/2}(1+\epsilon|\xi|)^{-6}\right)
       =O(R^{3/2}\epsilon^{-3/2})
\]
by dyadic shells in dimension four. Both are \(O_E(R^{12/5})\). A bounded shift of squared length has radial size \(O(R^{-1})\), smaller than the bump. Thus the quadratic log error is \(O_E(R^{-16/5})\). The smoothed unshifted count discrepancy from the radial antiderivative has size \(O_E(R^{-5/2})\) as in general39. Its proof uses integration by parts in the frequency direction, with nonzero spatial derivatives supported on the rapidly decaying shell, and spherical decay \(O((1+R|\xi|)^{-3/2})\). The shift expansion has summed remainder \(O_E(R^{-3})\). The omitted point O costs \(O_E(R^{-4})\). The integral of \(1/u\) against the bulk density equals \(\kappa/j+O_E(R^{-3})\) by the first absolute centered moment \(O_E(R)\).

The only remaining issue for (A) is a rate in the character argument. Here is one independent of deep lower bounds for elliptic logarithms. For the normalized weighted sum on the lattice, write
\[
  \mathcal S(\xi)=\sum_{m\in\mathbf Z^4}W(h(m))e^{2\pi i m\cdot \xi},
\]
where \(h(m)\) is the full quadratic form in a free basis. The torsion translates can be handled separately. The absolute mass is \(O_E(R^{-2})\) by shell covering. For the Euclidean shell transform of \(W(|x|^2)\), the same spherical argument as in general39, with no spatial differentiation at frequencies of norm below one and six differentiations above, gives
\[
 |\widehat{W(|\cdot|^2)}(\xi)|
       \ll_E R^{-2}(1+R|\xi|)^{-3/2}(1+|\xi|)^{-6}.
\]
Indeed the amplitude and each fixed spatial derivative are \(O_E(R^{-5})\) with rapid width-one radial decay, and the shell volume is \(O_E(R^3)\). The angular terms are polynomials of bounded degree after differentiation. Poisson on the shifted dual lattice, whose distance from zero is comparable to the distance of the original frequency from \(\mathbf Z^4\) up to fixed constants, now shows
\[
 \operatorname{dist}(\xi,\mathbf Z^4)\ge R^{-1/2}
       \quad\Longrightarrow\quad
               \mathcal S(\xi)=O_E(R^{-2-3/4}).
\]
The zero frequency gives the polar integral and an error \(O_E(R^{-7/2})\). The finite-place corrections are constant on cosets of a finite-index subgroup by compactness and local constancy, hence have only finitely many frequencies. The torsion average kills characters nontrivial there.

For the real part, identify the identity component with \(\mathbf R/\mathbf Z\) and split the other component using T. Averaging over the two torsion translates leaves a single periodic function of the angle. Its Fourier coefficients are \(O_E((1+|n|)^{-2})\). The first term of g is continuous piecewise smooth with bounded one-sided derivatives, including at infinity after rewriting in \(1/x\). Two integrations by parts over the pieces give the bound. For the series use the smooth function \(\log(1+D/x^2)\) on the identity component. At nonzero n the summed coefficient is bounded by
\[
  O_E\left(\sum_{k\ge1,\ 2^k\mid n}4^{-k}|n/2^k|^{-3}\right)
       =O_E(|n|^{-2}).
\]

Let \(\alpha\) be the angle of the first basis point adjusted by T to the identity component. It is irrational. For any nonzero integer n,
\[
                 \|n\alpha\|\ge\exp(-C_E n^2).
\]
Indeed the abscissa has a double pole at the identity so \(\|n\alpha\|^{-2}\ll_E\max(1,|x(nP)|)\) for the adjusted P. The latter is at most the multiplicative height, bounded by \(\exp(n^2h(P)+O_E(1))\). Consequently the positive integers with \(\|n\alpha\|<R^{-1/2}\) have smallest element and mutual gaps \(\gg_E\sqrt{\log R}\), by taking differences and using \(2R^{-1/2}\). Their Fourier coefficient absolute sum is \(O_E(1/\log R)\), by summing inverse squares of multiples of this gap lower bound. The same holds at negative n. On the complementary frequencies the first coordinate already gives the required separation for \(\mathcal S\). Using the absolute mass only on the exceptional terms gives \(O_E(R^{-2}/\log R)\) for the entire Haar replacement. No product independence between the completions is needed. This proves (A) upon restoring the common factor four and the sign of the difference in general39 (4).


## 5. The consecutive test, with a larger third threshold

The jump exclusion and the consecutive argument of general39 check. The factor \(16\) used there bounds the ratio of tail masses. One can instead bound the ratio of **tail increments** and take 78 in place of 40 in (2) and (3) of general39.

Replace \(128k\) in its proof only on the far side by \(216k\), keeping the same lower endpoint \(u_*=k/(2\kappa)\). The concave exponent
\[
 F(v)=(1+v)\log(1+v)-v\log v+\log(63/64)-(\log64-4)v
\]
exceeds \(0.02\) at \(1/126\) and \(0.008\) at 27. For the latter, elementary rational bounds follow for instance from evaluating the first 20 terms of
\(2\sum_{l\ge0}z^{2l+1}/(2l+1)\) at \(z=(t-1)/(t+1)\) for \(t=2,28/32,27/32,63/64\), reducing the larger logs by \(5\log2\). The absolute remainder is at most \(2|z|^{41}/(41(1-z^2))\). The extra unit interval after the endpoint is harmless by continuity. Thus a jump on the longer interval would still contradict \(d_k=O(\log k)\) by exponential growth. The same proof gives (6) with the new tail beginning at \(216k\). In particular the removed constant term on this tail costs exponentially little by tilting.

For \(q_i(u)=\mu_{i+1}(u)/\mu_i(u)=b(i+u/8)/(i+1)\), \(b=63/64\), one has on this tail
\[
 \frac{\mu_{i+2}(u)-\mu_{i+1}(u)}{\mu_{i+1}(u)-\mu_i(u)}
  =q_i(u)\left(\frac{i+1}{i+2}-
                    \frac{1-b}{(i+2)(q_i(u)-1)}\right).
\]
At \(i=j=k-2\) its infimum is bounded below by \(28b-o(1)=27.5625-o(1)\). Integration against the same nonnegative excess preserves the inequality. If \(r_0=2\), (A) and the coefficient expansion give \(j(R_{j+1}-R_j)\ge3+o(1)\) on the proposed first two observations. Therefore
\[
 j(T_{j+2}-T_{j+1})\ge -4+3\cdot 27.5625+o(1)
                         =78.6875+o(1).
\]
This contradicts the relaxed upper threshold. The exponential positive case is already excluded by the first observation. Rank four then forces finite obstruction order by escaping mass, and the marked window gives the triviality and coefficient conclusions as in general39. Both rescaled consecutive differences tend to zero on the full formula. This proves the claimed strengthening and checks the original constants.

## 6. Generalization and shorter blocks

The bounded-gap returns proof in general39 §6 works because \(\Re(1/z(\xi))>0\) at every interior zero and the finitely many phases of smallest modulus return simultaneously near 1. Compactness shows bounded gaps for the orbit in its closed subgroup, even with rational relations among phases. On the complement of this interior case the analytic discrepancy after its constant and harmonic drift is \(O_E(1/j)\), including the boundary factors by summation by parts. The geometric \(O_E(j^{-1/2})\) bound suffices in general39 (7), where \(h_j/j\asymp j^{-1/4}\) dominates both error and \(j^{-1/3}\). A bounded last observation controls the jumps by (6), so the difference of the first two excess means is exponentially small in \(h_j\) times at most a logarithm, as claimed.

Here is an alternative for all \(r\ge2\), retaining the positive observations. Let \(h=h_j\to\infty\) be **any** positive integer sequence with \(h_j=o(j)\). Under the same arithmetic inputs, full BSD together with \(\mathcal D\) of general39 is equivalent to the following tests holding for unbounded j:
\[
 \begin{gathered}
 |T_j|\le j^{-1/3},\qquad
 \max_{0\le i\le2h} T_{j+i}\le 1,\\
 j|T_{j+h}-T_j|\le h,\qquad
 j(T_{j+2h}-T_{j+h})\le 2h .
 \end{gathered}                                                   \tag{C}
\]
This permits, for example, \(h_j=\max(1,\lfloor\log\log j\rfloor)\) after initial conventions. The additional difference tests matter for this shortening.

Indeed the geometric integral in (4) of general39 has first differences \(o_E(1/j)\) in ranks at least two. The pointwise logarithmic discrepancy there is \(o_E(j^{-1/2})\) on the bulk annulus, by the unshifted ball estimate and the bounded shift sandwich. Multiplication by \(q_j(u)-1\) before integration costs a further \(O_E(j^{-1/2})\) in mean absolute size by the variance estimate, since
\[
        q_j(u)-1=\frac{(b/8)(u-j/\kappa)-1}{j+1}.
\]
The omitted parts are exponentially small under both consecutive measures. Summation over h terms gives \(o_E(h/j)\), and the analytic \(O_E(1/j)\) errors are also \(o_E(h/j)\) at block endpoints.

Under (C), interior zeros are impossible by bounded-gap returns. Take \(k=j+2h\) so \(d_k=O_E(\log k)\) and apply (6) of general39. Each tested forward difference equals
\[
  2(r_0-r)h/j+R_{i+h}-R_i+o_E(h/j),\qquad i=j,\ j+h.
\]
If \(r_0>r\), the first difference contradicts its bound by nonnegativity of the tail increment. If \(r_0<r\), the first tail increment is at least \((1+o(1))h/j\). The second is at least \((16^h-1)R_{j+h}\), contradicting the second bound after subtraction of the fixed drift. Thus the ranks agree. Escaping mass and the first observation force finiteness and the exact coefficient. Conversely, on the full formula and \(\mathcal D\), all values are \(O_E(j^{-1/2})\) on the block, the excess stabilizes exponentially, and both differences are \(o_E(h/j)\). This proves (C). The derivative estimate does not supply \(o(1/j)\) for an arbitrary one-dimensional lattice by this proof.

All the analytic conclusions retain the input scope of general39. In particular the count argument establishes conditional implications and asymptotic corrections, without a proof of the sparse arithmetic observations.

