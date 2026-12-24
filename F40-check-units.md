# F40. Relative class number bound and independent audit of the derivative test

## 1. An absolute upper bound at every prime in range

Let \(D=7585\), \(E:y^2=x^3-Dx\), \(K=\mathbf Q(i)\). In the notation of tame40 take \(p\ge1783\), \(N=N_{K/\mathbf Q}(\mathfrak p)=p^f\), \(F=K(E[\pi])\), \(n=N-1=2m\), \(\Delta=\operatorname{Gal}(F/K)\), and let \(H=F^{\langle\tau\rangle}\) with \(\tau\) the unique involution in \(\Delta\). Here m is a positive integer, independent of the ray modulus notation of tame40. The class number, regulator, absolute discriminant and root count of a field J are denoted by \(h_J,R_J,D_J,w_J\). Logarithms are natural. Let \(a=\ell_R A\) and \(d=\dim_k A/pA\) as in tame40, so \(\#A=N^a\). The following bound uses CM, class field theory, the analytic class number formula and classical Hecke theory. It is independent of the elliptic-unit index equality, the new derivative test, analytic rank equality and finiteness of \(\Sha\).
\[
 \boxed{\quad
     a\log N\le \log(h_F/h_H)
       < m(0.51\log N+10.65),\qquad
     d\le a<0.97(N-1).
       \quad}                                                   \tag{A}
\]
In fact \(a\le (1/4+O(1/\log N))(N-1)\) as N increases. Thus **every split \(p\ge1783\)** satisfies \(s_p\le p-2\) by \(s_p\le d+1\), without a parity assumption. On the favorable-line construction of F37 this supplies the old short-line hypothesis for some regular line at every such split prime. For both types of p one can use \(L=N-1\) in place of \(12p^2\) for the uniform derivative-depth assertion of tame40 §7.

The absolute estimate (A) falls far short of \(d\le4\). At inert primes N is \(p^2\), and the estimate does not imply the old short-line bound.

## 2. Norm, regulator and discriminant

The local formal-group argument in tame40 §2 gives cyclic \(\Delta\) of order n and total ramification over \(\mathfrak p\). In particular \(F/H\) is quadratic ramified at that prime. The ideal norm \(\mathrm{Cl}(F)\to\mathrm{Cl}(H)\) is onto. Indeed F and the Hilbert class field of H are linearly disjoint over H since the quadratic extension ramifies. Chebotarev in their compositum gives an ideal prime in each class of H that splits in F. Its norm preimage has residue degree one. On A the involution acts by \(-1\) since this is the orbit of a faithful character. The norm is invariant under the involution and therefore kills A since p is odd. This proves the first inequality of (A). Merely comparing p-adic valuations of the two class numbers without this surjectivity would require a denominator check.

**A lower bound on relative units.** The field F is abelian over K and unramified above 3 by good reduction. There is a single Frobenius automorphism \(\sigma\) at the inert prime \(3\mathcal O_K\) acting by the ninth power in every residue field above it. For a nontorsion unit v of F,
\[
       v^{27}-(\sigma v)^3\in 9\mathcal O_F\setminus\{0\}.
\]
Indeed \(v^9-\sigma v\in3\mathcal O_F\) and cubing gains a further factor 3. Vanishing contradicts infinite order by iteration or heights. The lower norm bound \(9^{[F:\mathbf Q]}\) and the upper bound \(2^{[F:\mathbf Q]}\exp(30[F:\mathbf Q]h(v))\), for absolute logarithmic height h, give
\[
                      h(v)\ge\log(9/2)/30>1/20.                 \tag{B}
\]
No uniform height theorem is invoked.

All embeddings are complex. Use one from each conjugate pair, namely those extending the chosen embedding of K. For units of F use coordinates \(x_j,y_j\), \(1\le j\le m\), of twice the log of absolute value, with the two extensions of each embedding of H paired by \(\tau\). Consider the difference lattice \(L\) of \((x_j-y_j)_j\). The kernel on units consists of u with \(v=u/\tau u\) a root of unity, by Kronecker's theorem. The kernel modulo the H-units injects into \(\mu_F\) by this same map. The index I of the H-unit log lattice in the diagonal kernel lattice is thus at most \(w_F\). Writing \(s_j=(x_j+y_j)/2,\ d_j=x_j-y_j\), the coordinate change from the log vector with \(y_m\) deleted to \((s_1,\ldots,s_{m-1},d_1,\ldots,d_m)\) has determinant of absolute value 2. Each initial pair contributes one and \(d_m=2x_m+2\sum_{j<m}s_j\). In particular L is a lattice of rank m by Dirichlet's unit theorem and
\[
                  2 R_F=(R_H/I)\operatorname{covol} L .
\]
For every nonzero difference vector the \(\ell^1\) norm is \([F:\mathbf Q]h(u/\tau u)=4m h(u/\tau u)>m/5\) by (B). Packing disjoint open \(\ell^1\)-balls of radius \(m/10\) gives \(\operatorname{covol}L\ge(m/5)^m/m!\).

All prime-to-p roots of unity in F already lie in K by total ramification at \(\mathfrak p\). No primitive \(p^2\)-th root occurs because p does not divide \([F:K]\). Thus \(w_F\le4p,\ w_H\ge4\). Using \(m!\le3\sqrt m(m/e)^m\),
\[
 \frac1m\log\left(\frac{w_F R_H}{w_H R_F}\right)
 \le \log5-1+\frac{\log(24p^2\sqrt m)}m <0.65.                \tag{C}
\]
For the last step \(p\le 2m+1\le3m\), \(m\ge891\), and \((\log216+2.5\log m)/m\) is decreasing here and less than \(0.03\).

**Discriminant.** Use \(D_F/D_H=D_H N_{H/\mathbf Q}\mathfrak D_{F/H}\) where the relative discriminant is an ideal of H. Away from \(2Dp\) there is no ramification. At the split conjugate of \(\mathfrak p\) there is no ramification either, by the étale criterion of tame40. The \(\mathfrak p\)-contribution to \(D_F/D_H\) is \(N^m\) by tame total ramification. At each prime of K over D inertia has order four by the quartic twist of a good curve. Indeed the local valuation of D is one and the order-four character remains faithful on reduction at \(\mathfrak p\). In particular \(F/H\) is ramified above all of these primes. Each contributes its absolute norm to the power m in the ratio, since the tame discriminant exponents over K subtract as \(2m(1-1/4)-m(1-1/2)=m\). Together they give \(D^{2m}\).

For the dyadic term a quadratic different bound by itself does not bound the contribution of \(D_H\). We record a separate check of the needed inertia bound and conductor. The integer \(7585\equiv1\pmod{16}\) is a fourth power over \(\mathbf Q_2\) by the logarithm on \(1+4\mathbf Z_2\). At the dyadic prime the representation is therefore that of \(E_0:y^2=x^3-x\). Its CM character over K has conductor \((1+i)^3\). One direct verification, also valid for the present residual representation, is given below.


For either E or \(E_0\), the residue Frobenius at any good prime \(\mathfrak q\nmid 2p\) of K is a Gaussian integer \(\alpha_\mathfrak q\) generating \(\mathfrak q\). Indeed Frobenius commutes with i, whose centralizer in the geometric endomorphism algebra of the reduction is K, also in the quaternion case by the centralizer theorem. It is integral, of norm \(N\mathfrak q\). Its zero differential implies \(\alpha_\mathfrak q\equiv0\bmod \mathfrak q\) using \([i]^*\omega=i\omega\). The corresponding arithmetic Frobenius acts on \(E[\pi]\) by \(\alpha_\mathfrak q\bmod\pi\), by good reduction and compatibility of endomorphisms.

For \(E_0\) the point \((i,1-i)\) doubles to \((0,0)\), which is killed by \(1+i\). Since \((1+i)^2=2i\), this point has exact annihilator \((1+i)^3\) and generates the full kernel of order eight over K. Thus the Frobenius generator is always 1 modulo \((1+i)^3\). It is uniquely specified by this condition since the four Gaussian units map bijectively to the units of that residue ring. Consequently the action on \(E_0[\pi]\) factors through the ray group modulo \((1+i)^3\mathfrak p\): multiply the primary generators of prime ideals and reduce modulo \(\mathfrak p\). A principal ray ideal gives 1. Equivalently use the ray character so obtained and equality of its Frobenius values with the torsion character off \(2p\), then Chebotarev. The dyadic inertia order is four by the ray group description and the injection of Gaussian units into k. In particular, for E the dyadic conductor of every character of \(\Delta\) divides \((1+i)^3\). In the conductor-discriminant quotient over K just the m characters nontrivial on \(\tau\) occur. Including the factor \(4^m\) from K gives
\[
                         D_F/D_H\le (32 D^2 N)^m .             \tag{D}
\]
For this computation the bound on the dyadic conductor suffices. An upper bound on the order of wild inertia alone would not justify using exponent three.

## 3. Bounding the relative zeta quotient

Put \(\sigma=51/50\). Use the standard Hecke theorem for the nontrivial quadratic character associated with \(F/H\), the analytic class number formula, and Hadamard factorization. For the Hecke analytic input see [Thorner–Zaman, (2.14)–(2.15) and the paragraph following](https://arxiv.org/pdf/1803.02823#page=10). The function
\[
     \mathcal L(z)=(D_F/D_H)^{z/2}
          \left((2\pi)^{-z}\Gamma(z)\right)^m
                              \zeta_F(z)/\zeta_H(z)
\]
is the quotient of the two completed zetas, up to a constant independent of z. It is entire of order one, even about \(1/2\), and its zeros lie in the closed critical strip. It is nondecreasing and positive for real \(z\ge1\). To see monotonicity pair each zero \(\rho\) with \(1-\rho\) in the genus-one product centered at \(1/2\). The two regularizing exponentials cancel and the residual linear exponential is constant by evenness. Each logarithmic derivative has nonnegative real part at real \(z>1\) since \(\Re(1/(z-\rho))\ge0\). The paired series converges absolutely. Central zeros contribute a nonnegative term as well. At \(z=1\) use the positive residues. In particular
\[
 \frac{h_F}{h_H}
 \le \frac{w_F R_H}{w_H R_F}\,(D_F/D_H)^{\sigma/2}
      \left((2\pi)^{-\sigma}\Gamma(\sigma)\right)^m
                              \frac{\zeta_F(\sigma)}{\zeta_H(\sigma)}.
                                                                    \tag{E}
\]
This normalization uses twice the log of absolute value at complex places. Indeed \(\mathcal L(1)=(h_F/h_H)(R_F/R_H)(w_H/w_F)\). No zero-line hypothesis is needed.

Here is the crucial improvement over bounding both zetas by powers of the Riemann zeta. At ramified primes of \(F/H\) the local zeta quotient is one. This includes the primes over \(2D\mathfrak p\) since the inertia there contains \(\tau\). If p splits, the conjugate prime of K over p may be unramified with arbitrary splitting. Bound its contribution to \(m^{-1}\log(\zeta_F/\zeta_H)\) by \(2/(p-1)\), since there are at most \(2m\) primes above it, each of norm at least p. There is no such term if p is inert.

For every prime \(\mathfrak q\nmid 2Dp\) of K set \(j=f_{F/K}(\mathfrak q)\). Its Euler contribution to \(m^{-1}\log\zeta_F(\sigma)\) equals
\[
       \frac2j\log(1-(N\mathfrak q)^{-j\sigma})^{-1}.
\]
The Frobenius computation in §2 gives
\[
  \alpha_\mathfrak q^j=1+\pi\beta_{\mathfrak q},\qquad
     0\ne\beta_\mathfrak q\in\mathbf Z[i],\qquad
     |\alpha_\mathfrak q^j|\ge(\sqrt N-1)|\beta_\mathfrak q|.
\]
The \(\beta_\mathfrak q\) are pairwise distinct, since the principal ideals generated by their corresponding \(\alpha_\mathfrak q^j\) are powers of distinct primes of K. Dropping the denominator zeta at these primes and summing over the larger Gaussian lattice, with \(U=\sqrt N-1\), yields
\[
 \frac1m\log\frac{\zeta_F(\sigma)}{\zeta_H(\sigma)}
 \le\frac2{p-1}+\frac{2}{U^{2\sigma}-1}
         \sum_{0\ne b\in\mathbf Z[i]}|b|^{-2\sigma}
 \le\frac2{1782}+\frac{8\cdot51}{41^2-1}<0.25.                  \tag{F}
\]
Indeed the sum is \(4\zeta(\sigma)L(\sigma,\chi_{-4})\le4(1+1/(\sigma-1))\) by the alternating beta series. Here \(U>41\).

Combining (C)–(F), using \(\Gamma(\sigma)\le1\) by log convexity, \(\log(32D^2)<21.34,\ \log(2\pi)>1.83,\ \log N>7.48\), gives the slightly stronger explicit bound
\[
 \frac1m\log(h_F/h_H)
 \le 0.51\log N+0.51(21.34)-1.02(1.83)+0.65+0.25
 < 0.51\log N +9.95 .
\]
It follows that \(a<0.925(N-1)\) since \(0.51+9.95/7.48<1.85\). Even the looser requested check \(0.51+10.65/7.48<1.94\) has margin \(0.006\) or more. The asymptotic follows by taking \(\sigma=1+N^{-1/2}\) in (E), since the right side in (F) before numerical substitution is \(O(N^{-1/2})+O(1/p)\). In particular \(a\le (N-1)(1/4+O(1/\log N))\).

**Elementary checks for formalization.** In addition to the last displayed numerical arithmetic, one can check \(D=7585\equiv1\bmod16,\ 41^2<1783,\ 2/1782+408/1680<1/4\), the determinant-two coordinate calculation after eliminating the last paired log, and \((0.925)(p-1)+1<p-2\) at \(p\ge1783\). The log bounds need separately verified real inequalities. The cruder direct Minkowski bound suggested in the question is valid asymptotically, since the same conductor computation gives \(D_F\le (32 D^2 N)^n\), and \(h_F\le D_F^{5/8}\zeta(5/4)^{2n}\). That argument gives coefficient \(5/8\) instead of \(1/4\) asymptotically.


## 4. Independent review of tame40 §§1–6

I reviewed the final text. Its two-sided test is valid on the stated CM and finite elliptic-unit inputs. The places where a change of module or normalization could change the rank test are as follows.

**Choice of orbit and local rank.** By good reduction the map \([\pi]\) on the special fiber at \(\mathfrak p\) has the same degree N as generically. Its zero differential and prime degree give purely inseparable reduction at a split prime. For inert p the supersingular criterion gives pure inseparability of \([p]\). Dividing the formal series by its parameter gives constant coefficient of valuation one and first unit coefficient in degree \(N-1\). Weierstrass preparation implies an Eisenstein extension of degree \(N-1\) for a nonzero torsion parameter. This proves the claimed global order and total ramification since the action embeds into \(k^\times\). At the split conjugate prime the differential is a unit, and the order of the reduction group is prime to p by evenness and Hasse's strict upper bound \(<2p\). At additive primes over \(2D\) potential good reduction and the preserved nontrivial inertia imply additive reduction over K. The connected group is uniquely p-divisible and the component order is at most four. The unramified classes vanish as well, since Frobenius on inertia invariants has no fixed vector.

Over K, the plus summand of the p-Selmer group is identified with the rational one by prime-to-p quadratic restriction and transfer. Multiplication by i maps it bijectively to the minus summand, so the group is free of rank s over \(\mathbf Z[i]/p\) with the \(\pi\)-isogeny component of dimension s over k. There is no factor two in this k-dimension at an inert prime. Strict localization at \(\mathfrak p\) cuts out the equivariant unramified homomorphisms in tame40. The unique prime of F there has class killed by \(N-1\) since its power is extended from the principal prime of K. Thus the class field homomorphisms give zero local restriction, as required. Conversely unramifiedness descends at all other places by the prime-to-p inertia index. The remaining local Kummer image has order N by the determinant of \([\pi]\) on an open formal subgroup and the absence of local kernel. Consequently \(d\le s\le d+1\), and the equality \(s=2\lceil d/2\rceil\) uses precisely the inherited parity input. In particular the inequalities allow both \(d=3\) and \(d=4\) on the support-free branch.

**Finite elliptic units.** [Rubin's CM notes, §9 and Remark 9.7](https://swc-math.github.io/notes/files/99RubinCM.pdf#page=43) take the first division field at a prime ideal of good reduction with cyclic degree \(p-1\) or \(p^2-1\). The full finite unit index comparison in that remark is the needed external equality, referring to his Theorem 3.3. The single-system inequality of his Theorem 9.5 by itself would not prove attainment. The hypotheses here have class number one base, \(p\nmid6|\Delta|\), and the selected irreducible component is faithful. In the inert case the roots-of-unity character is the norm, distinct from both characters in the selected orbit. In the split case F cannot contain \(\mu_p\), since it is unramified at the conjugate prime. This verifies that the completed e-unit module has no torsion. Its R-rank is one by the regular archimedean permutation module minus the trivial component.

For the generators and congruences I checked [Oukhaba–Viguié, p. 155 and Remark 4.3](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/0148F81E2EC11C708E2769B9AF48720C/S000843950000062Xa.pdf/on-the-gras-conjecture-for-imaginary-quadratic-fields.pdf#page=8). This direct PDF link includes the article slug. Their \(\Psi_m\) includes the norm to an intersection. In the notation of tame40, proper intersections contribute zero by faithfulness. For larger moduli divisible by the conductor, the distribution factors \(r_n/r_m\) are one since the conductor contains \(\mathfrak p\), and the norm formulas reduce to group-ring multiples of the conductor generators. The resulting e-components generate the full Rubin component by the stated Remark 4.3, since some augmentation element acts by a unit. The conductor has more than one prime by the order-four inertia at a prime over 5. Thus the Robert values here are units. The Stark relation on p. 155 can first be used after multiplication by the ray root count, then that count cancels in the torsion-free e-component. I independently counted \(26\) points modulo 17, giving \(P_{17}(17)=442\). Even an inverted Frobenius convention would give \(17^2 P_{17}(1/17)=5050\), also a unit in range. The fixed \(g=(4+i)\) therefore suffices.

**Descent and the valuation vector.** The ray-field degree ratio upon adjoining q to a nontrivial modulus containing the conductor is \(Nq-1\). The chosen cyclic degree \(M=p^L\) factor exists since \(M\mid Nq-1\) and \(p\nmid4\). The factor is totally ramified at q and independent of earlier extensions. Thus the relative fibers in the norm congruence have size \((Nq-1)/M\), including if this integer is a multiple of p. Norm transitivity gives (3) of tame40. The degree-M fields differ from Rubin's full local ray factors. His Proposition 8.10 is a comparison, and tame40 correctly proves the needed statement directly.

For the descent, \(eH^i(\operatorname{Gal}(F(r)/F),\mu_M(F(r)))=0\) in degrees one and two. Indeed the finite \(\Delta\)-action commutes with the added factors, and its action on the p-torsion of any roots that occur is distinct from e. This suffices by filtration. The identity \((\tau_q-1)D_q=M-N_q\) gives invariance of the projected class, and inflation-restriction now gives unique projected descent. When lowering precision from M to \(M'\mid M\), write the derivative index as \(i_0+M'k\). Modulo \(M'\) this multiplies the lower operator by the subgroup norm. Norm transitivity at the fixed modulus proves the compatibility, essential for the last reduction to precision one.

In the valuation formula, after taking the same e-lift power on both sides, the possible root of unity is killed. The exponent of B in the reduction of \(C^{\tau_q-1}\) is \(Nq\,\phi^{-1}-1\), trivial on the lower residue field because \(\phi\) is arithmetic Frobenius. Since q splits in F, the old representative x reduces in the field of size \(Nq\), so exponent \((Nq-1)/M\) identifies the quotient by Mth powers with the Mth roots. A uniformizer upstairs contributes a primitive Mth root by tameness. Its exponent for C is \(-\operatorname{ord}_Q y\), since ramification index M cancels the M in \(C^M\). This proves equality of the orders of the residue and valuation vectors including at inert coefficient primes.

**Length argument.** For a nonzero derivative of order \(p^{c'}\), the division by \(p^{L-c'}\) takes place in the torsion-free module \(e(F^\times\otimes\mathbf Z_p)\). In fact \(p^{c'}u=p^L v\) in this module implies \(u=p^{L-c'}v\). The q-coordinate of the divided divisor has order \(p^c\) modulo \(p^{c'}\), hence is a unit times \(p^{c'-c}\) in that quotient of R. Mapping to the class group proves (5) without cancellation in the finite class group. For a maximal-order projected class of order \(p^t\) modulo \(U_r\), (5) forces \(t+c\le c'\) since \(c>0\). A unit coordinate on a cyclic summand of length t allows that generator to be replaced by the projected class, retaining the other summands. Iteration therefore removes exactly the successive longest factors. At \(L>a\) the finite index makes \(c_0=L-a>0\). The total available gain is exactly a, proving equality at every chosen step. For a j-generated submodule U the comparison with \(A/p^b A\) at \(b=t_{j+1}\) proves the matching lower bound on remaining length. This verifies the extremal formula and the minimum number of primes in (1). At small L only the upper-bound implication is used. In particular holding L fixed while arbitrarily changing the admissibility requirement would not follow from this proof.

## 5. A sharper success proportion

Tame40 §7 holds on the stated inputs, with a small improvement. At each step one can replace \(1-2/p\) by \((1-1/N)^2\). For four additions followed by a residue test the resulting iterated lower proportion is at least
\[
                          (1-1/N)^9 .                           \tag{G}
\]
This remains conditional on absence of support.

Indeed let \(F_M=F(\mu_M)\). The Kummer restriction used in tame40 is injective, since for the cyclic subgroup of \((\mathbf Z/M)^\times\) over F the norm kernel on \(\mu_M\) is the image of generator minus one. In the case of a nontrivial principal-unit generator with \(v_p(g-1)=t\), the group order is \(p^{L-t}\) and its norm multiplier has valuation \(L-t\), proving the assertion. If the generator is nontrivial modulo p its difference from one is invertible. The p-part of \(F_M/F\) is all inertia at \(\mathfrak p\) by the coprime degree of F over K and local cyclotomic ramification. Hence unramified p-quotients over F keep their full image.

For an old projected derivative of order \(p^c\), its R-span after multiplication by \(p^{c-1}\) is one copy of k. After the indicated restriction this gives f independent Kummer characters of order p on \(G_{F_M}\). Their combined map is onto \(\mathbf F_p^f\) by linear independence, so the kernel has relative measure \(1/N\). Outside this kernel some translate or linear combination detects full order. Since R is generated by \(\Delta\) over \(\mathbf Z_p\), this means the full vector of residues at primes over q has the required order. For the class condition project to one longest cyclic factor of \(A/U_r\) modulo p, using all of k. This is also an onto map to \(\mathbf F_p^f\) when the quotient is nonzero. The two kernels have intersection of relative measure at least \(N^{-2}\), by the product bound for the index of an intersection. Thus simultaneous avoidance has measure at least \((1-1/N)^2\), without assuming independence. If the class condition is vacuous only the first kernel is needed.

Chebotarev over K applies in the common normal closure. For split q the existence of a prime representative satisfying the two conditions suffices. The full residue-vector order and the unit-coordinate test for the class do not depend on the representative, as conjugation permutes primes and the class action is by a unit of R. The same argument with only the Kummer map at the last observation costs at most \(1/N\). Take the last cutoff to infinity first at fixed preceding primes, as in tame40. This proves (G) with \(L=N-1\) by (A). None of these lower proportions gives a bound on the nonvanishing probability in the unresolved support case. The relative class estimate (A) and the conditional density estimate (G) do not prove uniform exclusion or the absolute leading identity.


### Further check on the regulator constant

In (C) one may in fact take $I=1$ and $w_F=w_H$. At a prime over 5 the involution belongs to inertia by the quartic ramification in §2. It acts trivially on the residue field. The order of $\mu_F$ divides $4p$, prime to 5, so reduction on it is injective. Thus all these roots are fixed, and whenever $u/\tau u$ is a root of unity, it reduces to 1 and must be 1. This proves both assertions. The same packing estimate gives the improved upper bound $\log5-1+\log(6\sqrt m)/m<0.616$ for $m\ge891$. The last expression decreases on this range by differentiation and the inequality at 891 follows from $\log5<1.60944$ and $\log(6\sqrt{891})<5.19$. The main text retains the weaker bound.
