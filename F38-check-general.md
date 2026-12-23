# F38. Review of general38 and a single-index alternative

## 1. Scope and inputs

Sections 2–5 check on the stated inputs. The transfer in §1 retains F37's low-rank twist results as hypotheses for general E. The marked small-derivative issue is handled by the imaginary-part calculation. Below I give an alternative requiring just one sparse index at a time, with no low-rank inputs. It changes the statistic and does not establish any new hits.

The reduced groups in [Dokchitser–Dokchitser Theorem 4.3](https://arxiv.org/pdf/math/0610290) allow infinite divisible parts. The geometric target normalizations were computed independently of any finiteness premise, as required. The marked twists have maximal Gaussian CM for [Burungale–Flach Corollary 2](https://arxiv.org/pdf/2206.09874), and the converse in [Burungale–Tian Theorem 1.1](https://arxiv.org/pdf/2506.03465) permits 2. The inserted factors in [Radziwiłł–Soundararajan Proposition 2](https://arxiv.org/pdf/1403.7067) and the square correction from [Sheth (4.1)](https://arxiv.org/pdf/2312.05236) have the stated signs. In particular \(-\log2\) in the marked statistic cancels the correction after multiplying the log Euler product by \(-2\).

## 2. Marked proof and an elementary shortcut

From F37's primitive identity and \(F(0)=0\),
\[
 g(z)=2\int_0^\infty tH(t)\int_0^1\cosh(vzt)\,dv\,dt.
\]
Taking imaginary parts gives exactly J after division by \(2\sigma\tau\). The sine lower multiplier through 11 is nonnegative and at least \(1/3\) through 10. Thus the lower bound through 11 is \(J_0(6)(P/3-N)>27\) by F37's interval certificate. Beyond 11 the bound \(1331e^{-5/2}/(7.5-3/11)<16\) suffices. Taking the imaginary part limit gives the claimed derivative inequality. In the negative case continuity and positivity past \(1/2\) give a real zero, unique and simple by this inequality. Its logarithmic singularity has leading multiplier \(+2\kappa/\sigma_0\) on \(w_0^{-j}/j\), excluding cancellation by any nonnegative arithmetic excess. The other cases give the constant or the drift \(-4H_j\).

In §3 an old prime p producing a jump has an element of order above the previous cutoff, which exceeds \(X_{Y-1}^3/p\ge X_{Y-1}\). This proves the claimed jump lower bound. The mean and variance follow from the pole expansions for the first two moment kernels, yielding normalized mean \(k/\kappa+O(1)\) and second moment \(k^2/\kappa^2+O(k)\).

One can avoid Stirling in the exponential lower bound. The logarithm of \(e^{u/2}\mu_k(u)\) is concave in u by the rising product. At \(u_*=8k/126\), put \(x=k/126-1>0\). Then
\[
 \frac1k\log\frac{(u_*/8)_k}{k!}
 =\frac1k\sum_{n=1}^k\log(1+x/n)
 \ge \frac{x}{k}\log\frac{k+1+x}{1+x}
\]
by \(\log(1+v)\ge v/(1+v)\) and integral comparison. Restoring the remaining factors gives lower limiting exponent at least
\(\log(127)/126+\log(63/64)-(\log64-4)/126>0.02\).
At \(128k+1\) the rising factorial ratio is at least \(16^k\). The lower exponent there tends to \(\log16+\log(63/64)-16(\log64-4)>0.02\). Concavity gives the whole interval. A jump at Y therefore contributes exponentially on \([\log Y,\log Y+1]\), since \(2\log s_Y\ge2Y\) dominates a constant times \(e^{u/2}\) there.

The \(O(1/k)\) tail probability controls the lost constant term \(L_k\), but would not control the full weighted remainder. The consecutive density ratio strictly above 16 on that tail gives \(R_k\ge16R_{k-1}\) and \(R_j=o(1)\). The final contradiction is strict since \(15(4\log2-2)>11\). All three tests play their stated roles for the original observations.

## 3. Continuation and diagonal

For fixed k write \(z=x+iy'\). For \(x\le1/2\), \(|z|<0.64\). Since m is even and \(m\ge8\), horizontal integration gives \(|\Im z^m|/k\le x m(0.64)^{m-1}/2<x/2\). For \(x\ge1/2\), \(|z|<1\) suffices for positivity. Thus p lies in the right half-plane in the open disk. At an interior L-zero, approaching radially from a disk free of closer zeros, the real part of the corresponding logarithmic singularity diverges to positive infinity because \(\Re(1/p)>0\), with the same sign from the conjugate series if both vanish. Taking absolute values of the exponentials bounds the real coefficients, which suffices for the analytic contradiction. Boundary zeros away from 1 give convergent logarithm sums at 1 and the stated \(o(1)\) coefficient after pole subtraction.

For the diagonal let \(N=2^{k^2}\le j^{1/100}\). On \(|w|\le1+1/(2N)\) the log argument has real part at least \(1/2\) and \(|z|\le1\) for large k. Only 1 maps to zero. A sequence at distance \(o(1/k)\) from noncentral zeros would approach a fixed positive real zero \(\beta\) after passing to a subsequence, impossible since \(k\Im p\to\beta^m\). The implied separation constant can depend on the fixed m as well as E. On the outer circle \(|N-(N-1)w-1|\ge(N-1)/(2N)\), whence \(|p|\gg k^{-2}\). Thus \(p'/p+1/(1-w)=O_m(Nk^2)\) there and throughout by removability. Factoring the finitely many nearby zeros gives the other logarithmic derivative \(O_{E,m}(Nk)\). Integration from 1 for the first logarithm and 0 for the other gives both branch bounds \(O_{E,m}(N^2)\).

The analytic coefficient of \(\log(1-w)\) after subtraction is
\[
 -2(r_0-r)\left(\frac{\kappa}{p(w)}-\frac1{1-w}\right).
\]
It is regular at 1 and bounded by \(O(N^2)\) on the outer circle. Including the other logarithms gives \(O_{E,m}(N^4)\) for the analytic part. Convolving with the central log costs \(O(N^2 N/j)\) for analytic coefficient indices through \(j/2\), and exponentially little for the rest by a geometric tail. Branch changes disappear under exponentiation.

The segment derivative contributes \(u|z|^m/k\), and the boundary Gaussian integral gives
\[
 |\nu_j-\mu_j|\ll_m (\kappa/k)u N^m(k/\sqrt u)^{m+1}
 \ll_m N^{2m+2}u^{-(m-1)/2}.
\]
For \(u\le j/(20N)\) the larger-circle bound decreases exponentially in \(j/N\) since \(\log(1+1/(2N))\ge1/(3N)\). On the remaining interval the stated weighted integral has j exponent at most
\((2m+2)/100-99(m-5)/200=-0.475m+2.495<-A\).
Together these estimates pass locally integrable errors tending to zero. The small-circle tail estimate is necessary on \(f_0\), where total variation alone would be inadequate. Finally \(j=\lceil(\log y)^2\rceil\) gives \(j/(20N)>\log y\) eventually and \(H_j-\log\kappa\to\infty\), justifying the diagonal converse.


## 4. A single sparse index suffices after changing the observations

Here is an alternative criterion for **every rational elliptic curve** using just modularity, elementary height and Selmer facts, finite Euler data and the diagonal analysis. It does not require either low-rank twist input or any noncentral zero condition. It separates the rational primary count from the averaging integral. No proof of the required sparse hit follows.

Write \(S_m=\#\operatorname{Sel}_m(E/\mathbf Q)\), \(S_1=1\). For each positive integer j choose the largest factorial \(m=m(j)\) satisfying
\[
             m^2\le j,\qquad S_m^2\le j .
 \tag{R}
\]
This selection uses a finite list of finite groups, with 1 always available. The selected integers form a divisibility chain and are cofinal for divisibility. Indeed each fixed factorial passes both inequalities eventually by ordinary finite-level Selmer finiteness. No finiteness of the whole obstruction group is used. Put
\[
 s(j)=\frac{S_{m(j)}}{m(j)^r\# E(\mathbf Q)[m(j)]}
       =\#\Sha(E/\mathbf Q)[m(j)].
\]
The equality is precisely Kummer, so \(1\le s(j)\le\sqrt j\). This growth bound holds even for infinite groups. The sequence tends to the full order if finite and tends to infinity otherwise.

For the baseline put \(y=\lfloor e^u\rfloor\) and use
\[
 f_{\rm dir}(u)=-2S(u)-2r H_{\lfloor\log y\rfloor}
         -2\log\!\left(\frac{(Q_y/B_y)^2}{\Omega_y C}\right).
\]
Here \(S(u)\) is the finite prime-power sum of general38 §1, not a Selmer order. Its summand at \(p^\ell\) is the sum of the \(\ell\)-th powers of the local reciprocal roots divided by \(\ell p^\ell\), rational by the local recurrence. Set \(H_0=0\), and take \(Q_y,B_y\) including O as in F37. Positive \(\Omega_y\to\Omega\) can be the F37 inner areas on dyadic grids, with 1 whenever an initial count vanishes. Indeed after completing the square \(Y^2=f(x)\), the full real period is \(\int_{f(x)>0}dx/\sqrt{f(x)}\), approached by inner area counts for \(0<v,\ v^2 f(x)<1,\ f(x)>0\) in expanding boxes. The boundaries have zero area. If r is to be inferred from counts, use the nearest integer to \(2\log Q_y/\log H_y\) whenever defined with \(H_y>1\), taking zero initially. This equals r eventually by the ellipsoid asymptotic. For \(s(j)\) one can take the rank estimate at \(y=j\), which is eventually exact. These substitutions affect no limit.

By \(H_{\lfloor\log y\rfloor}=\log u+\gamma+o(1)\) and \((Q_y/B_y)^2\to t^2/R\), the new baseline has the same main term in (2) as \(f_0\), with a locally integrable ordinary \(o(1)\) error. It is \(O_E(e^{u/2})\) by summing the Hasse bound on prime powers. This choice needs no prime-square or prime Mertens theorem since the prime-power cutoff enters directly. Use the diagonal weights of general38 §5, for example \(A=1,m_{\rm weight}=16\). Define
\[
 \mathcal B_j=\frac{1}{s(j)}
   \exp\left(-\tfrac12\int_0^{j^2} f_{\rm dir}(u)\nu_j(u)\,du\right).
\]
Only finitely many observation levels enter each expression. The diagonal coefficient calculation applies with zero excess and gives
\[
 \mathcal B_j=\frac{B L^*}{s(j)}
 \exp\!\left((r-r_0)(H_j-\log\kappa_j)\right)(1+o(1)).
 \tag{S}
\]
In particular
\[
 \boxed{\quad\liminf_{j\to\infty}|\mathcal B_j-1|=0
    \quad\Longleftrightarrow\quad\text{full BSD for E}.\quad}
\]
For \(r_0<r\), the absolute value diverges since \(H_j\ge\log j\), \(\kappa_j\le j^{1/100}\) and \(s(j)\le\sqrt j\). For \(r_0>r\) the absolute value tends to zero. At equal ranks the limit is zero for infinite obstruction order, or the signed ratio \(BL^*/\#\Sha\) for finite order. The exponentiation preserves the sign as in §3. These alternatives prove both implications. One can keep the original twist baseline instead if one wants the quadratic observations and is willing to retain their two low-rank inputs.

For the **marked curve**, even the original positive weights of F37 suffice for the changed statistic
\[
      U_j=T_j^0+2\log s(j).
\]
Here \(T_j^0\) can use either the original baseline or the direct one. In the negative-a case \(U_j\to+\infty\) by §2. For positive a the upper bound \(U_j\le-3\log j+O_E(1)\) follows from (R). When \(a=0\), \(U_j=2\log(s(j)/W)+o(1)\). Thus \(|U_j|\le1\) infinitely often forces analytic rank four and trivial obstruction group by the F30 window, since \(2\log(2/1.001)>1\). A subsequence \(U_j\to0\) is equivalent to full marked BSD. There is no claimed estimate comparing \(U_j\) to the original \(T_j\) in the infinite-group case.

### A choice without inspecting Selmer sizes

The same conclusions hold if \(m(j)\) is simply the largest factorial with \(m(j)^5\le\log j\), and 1 initially. Here is a justification of the size condition asymptotically. Set \(F=\mathbf Q(E[m])\), \(d=[F:\mathbf Q]\le m^4\), \(m\ge2\). The Weil pairing gives \(\mu_m\subset F\). Ramification is confined to primes dividing \(mN_E\) by good reduction and the étale torsion property. One has \(\log|\Delta_F|\ll_E d\log m\). Indeed the local different exponent is at most \(e-1+e v_\ell(e)\) by differentiating an Eisenstein polynomial above the maximal unramified subfield. The nonzero derivative terms have distinct valuations modulo e, with the leading one giving this upper bound. Since \(e\mid d\) in the Galois extension, summing gives the claim.

Inflation-restriction costs at most \(m^{2d}\) in kernel size by counting all maps from the finite Galois group to \(E[m]\). The image is in two copies of \(F^\times/F^{\times m}\) by Kummer, with valuations divisible by m outside the primes S over \(mN_E\). Indeed the original local Kummer classes are unramified there by good reduction and étaleness of multiplication by m. Each copy of this restricted group has size at most \(m^{d+\# S} h_F\) by the S-unit bound and the m-torsion of the S-class group. Here \(\#S\ll_E d\log m\). For the unit and class bounds see [Milne, Algebraic Number Theory, Chapters 4–5](https://www.jmilne.org/math/CourseNotes/ANT.pdf). In detail Minkowski gives a class representative of norm at most \(2^d\sqrt{|\Delta_F|}\). The number of integral ideals up to that norm is at most \(4^d|\Delta_F|\zeta_F(2)\le4^d|\Delta_F|\zeta(2)^d\). Thus
\[
       \log S_m\ll_E m^4\log^2(2m).
\]
The stated slower choice gives \(\log S_{m(j)}=o(\log j)\), which suffices in place of (R). The adaptive choice (R) avoids this quantitative number-field estimate and usually permits larger levels. Both variants require a new arithmetic bound to prove their actual hits. None of the analytic or arithmetic arguments here is claimed as a Lean verification.

