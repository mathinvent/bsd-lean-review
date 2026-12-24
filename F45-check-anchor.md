# F45. Independent selection, a simultaneous integer formula and review

## 1. A common pair for an arbitrary finite set of coefficient primes

Use the marked curve and hypotheses of anchor45. Let $m>1$ be squarefree with all prime factors at least 2713. Here m is an integer modulus, unrelated to the number of auxiliary primes in F44. Write $X=P_1,Y=P_2,Z=P_3,W=P_4$ for the four fixed points of F18. There are two distinct good rational primes $q,\ell$ inert in $K=\mathbf Q(i)$, satisfying
$$
 q\equiv-1\bmod m,\qquad \ell\equiv-1\bmod m^2,\qquad
 \max(q,\ell)\le (30340\,m^{11})^{620m^{10}},                       \tag{A}
$$
such that, for **every** $p\mid m$ simultaneously,

* the row at q kills $X,Y,Z$ and does not kill W,
* the row at $\ell$ kills $X,Y$ and does not kill Z,
* the normalized lift T of Y in the extension classified by $iX$ has reduction outside $pG(\mathbf F_{\ell^2})$.

The same T works at all $p\mid m$. In anchor45 §2 impose the residue conditions on the valuation exponents at each bad Gaussian place modulo m by the Chinese remainder theorem. At each p the result is p-divisible at every bad place, and integral at every good place. These normalizations suffice throughout. The choice is independent of the unknown groups.

For the anchor, first take $M_0=K(E[m])$. This extension of K is abelian of degree at most $m^2$ since the curve has complex multiplication by $\mathcal O=\mathbf Z[i]$ defined over K, with the mod-p images contained in $(\mathcal O/p)^\times$. For fixed $p\mid m$ the four independent point classes give the full translation image $E[p]^4$ after restriction to $K(E[p])$ as in F44. The same image persists over $M_0$. Indeed, any common quotient with $M_0/K(E[p])$ is acted on trivially by the residual Cartan since $M_0/K$ is abelian, whereas its scalar $-1$ acts by negation on the translation image. This does not require the degree of $M_0$ to be prime to p. The translation extensions over $M_0$ for different p have relatively prime degrees and are Galois, hence linearly disjoint. Adjoining the divisions of X,Y,Z,W at all these p gives a Galois extension over $\mathbf Q$ of degree at most $2m^{10}$. Choose a representative c times a translation, with c complex conjugation. Take the translations to be zero for X,Y,Z and nonzero c-fixed for W at each p. The rational coinvariants give precisely the asserted rows. The cyclotomic character on c gives the first congruence in (A).

For the other prime use $M_1=K(E[m],\mu_{m^2})$. This has degree at most $m^3$ over K by the Weil pairing, and is again abelian over K. The three points X,Y,Z give the full image $E[p]^3$ over $M_1$ for the same reason. For each p add their p-divisions and a division of T projecting to the chosen division of Y. The degree over $M_1$ divides $p^7$, and the extension is Galois as in anchor45 §5. To recall the key conjugation check, T paired with its conjugate over the same Y is a torus scalar by the second biextension law. At every good place this scalar is a unit. At each bad place it has a local pth root because the projections of the two local divisions agree by uniqueness. Hence it has a global pth root by Gaussian principality and the order-four unit group. This makes the p-division field of T stable under complex conjugation. The extensions for the different p are again linearly disjoint over $M_1$. Their compositum has degree at most $2m^{10}$ over $\mathbf Q$. Choose the element $k_0$ and the commutators of anchor45 §4 independently in these p-groups, using the same c. The only change is restriction to $G_{M_1}$, where the full joint point image was just proved. This gives the second congruence and all local tests at $\ell$.

Both number fields of definition here are unramified away from the rational primes dividing $15170m$. The integral division torsors outside that set are finite étale. The discriminant argument of anchor45 §5 gives $d_L\le(15170mn)^n$ for $n=[L:\mathbf Q]\le2m^{10}$, so [Kadiri and Wong, Theorem 1](https://arxiv.org/pdf/2105.14181#page=1) gives (A) separately for the two prescribed conjugacy classes. Congruence excludes all the small forbidden primes. The Z rows force the selected primes to be different. The numerical bounds are for a fixed finite modulus, with no assertion of practical size.

## 2. An integral array and its translations

Put $D_0=7585,\ f=(1+i)^3D_0$, and use F42–F43's primitive conductor point $R=\xi(\Omega_0/f)$, conductor character $\epsilon$, and real torsion generators $U_v=\xi(\Omega_0/v)$ for $v=\ell,q$. Write
$$
 H(P)=-\sum_{b\in\ker\epsilon}
      \frac{x([b]R)y([b]R)}{x(P)^2-x([b]R)^2},\qquad H(O)=0,
 \qquad C=16D_0 .
$$
Let $G_v=(\mathcal O/v)^\times$ and choose surjections $\lambda_v:G_v\to\mathbf Z/m$. They exist by cyclicity, and kill rational scalars and Gaussian units by the congruences and oddness. For $x\in G_\ell$, $y\in G_q$, put
$$
                h_{xy}=\frac{C}{f}H([x]U_\ell+[y]U_q).
$$
It would suffice throughout to take $C=1$ and work with rational numbers integral at the primes dividing m. The scale C displayed here gives an integer statement.

**Integrality check.** The point in the argument has both a nonzero $\ell$-component and a nonzero q-component. At any good prime of residue characteristic r its reduction is nonzero, even for $r=\ell$ or q, since the other component has prime-to-r order. Its reduction cannot equal a Gaussian unit multiple of the reduction of a primitive conductor point. The latter order has prime divisors only among $2,5,37,41$. In particular the two factors of the denominator, $x(P)-x(Q)$ and $x(P)-x(iQ)$, are units since $x(iQ)=-x(Q)$ and equal abscissas imply points agree up to sign. Here $Q=[b]R$. Thus h is integral at every good prime.

At the odd bad primes adjoin $u=D_0^{1/4}$ and scale coordinates by $x=u^2 x',\ y=u^3 y'$. This gives good reduction on $y'^2=x'^3-x'$. A primitive conductor point retains nonzero prime-to-r components from other bad primes, so the same unit argument applies to the primed coordinates. Each summand of H then costs a factor u, and $C/f$ is a unit there.

At 2 pass to good reduction, possible by the integral j-invariant. Write $x=u^2 x'+r_0$ for the good model with unit discriminant. The original discriminant $64D_0^3$ gives $v_2(u)=1/2$ in the normalization $v_2(2)=1$. The points P, Q and $iQ$ all have nonzero odd-order components, with the auxiliary and conductor orders disjoint. Hence their good reductions are finite, and the abscissas of P and each of $Q,iQ$ are distinct even in characteristic two. The two differences of original abscissas each have valuation one. The original coordinates of Q are integral. A point with negative abscissa valuation on the integral original model is in the formal group at infinity, whose torsion is 2-primary, whereas Q has nonzero odd-order components. The equation then gives integrality of its ordinate. Thus $v_2(H(P))\ge-2$ and $v_2(C/f)=5/2$. This finishes the integrality check.

Use **centered** integer representatives $[z]_m$ from $-(m-1)/2$ to $(m-1)/2$. In particular $[-z]_m=-[z]_m$. Form the $m^2$ translates
$$
 A_{ab}=\sum_{x\in G_\ell,\ y\in G_q} h_{xy}
                [\lambda_\ell(x)+a]_m^3[\lambda_q(y)+b]_m,
 \qquad a,b\in\mathbf Z/m.                                       \tag{B}
$$
They are algebraic integers and $\sum_{a,b}A_{ab}=0$ exactly by the sum over b.

For Galois over K, the conductor coefficients of H are fixed by the CM permutation of $\ker\epsilon$ in F42 tame42 §2. Each of $U_\ell,U_q$ is multiplied by a unit of its residue ring since complex multiplication commutes with Galois over K. Substituting new x and y therefore permutes the indices of A by translation. For complex conjugation, the kernel of $\epsilon$ is stable and $\bar R=[f/\bar f]R$. Replacing a conductor point by its multiple by a Gaussian unit z multiplies the numerator $xy$ in H by $z^{-1}$ and leaves $x^2$ unchanged. Thus $H/f$ is rational as a function over $\mathbf Q$. The $U_v$ are real and conjugation changes both character signs because $x\bar x$ is a rational scalar. Centering and the even total degree give
$$
                            \overline{A_{ab}}=A_{-a,-b}.
$$
This verifies the action outside the Gaussian Galois group. Every conjugate is among the $m^2$ translates, without any requirement that they be distinct.

## 3. Two small integer moments detect the entire support in m

For integers $d\ge2$ put
$$
                       S_d=\frac1{m^2}\sum_{a,b}A_{ab}^{\,d}.
$$
The sums are rational by the preceding permutations. We prove they are integers despite the division by $m^2$.

Fix $p\mid m$ and a place above p in a common torsion field for (B). This field can be taken unramified at p, since all the torsion used in (B) is prime to p and E has good reduction. This point is important. Vanishing in the residue field then means divisibility by p. Write $\lambda_\ell,\lambda_q$ also for their reductions modulo p. The mixed moments of bidegrees $(1,1),(2,1)$ vanish by F44 local44 §5 for unequal orders $(p^2,p)$. The order-p generator on the first coordinate comes from such a lift because $p^2\mid\ell+1$. Pure moments and the total sum vanish by the coordinate trace law of F43. Omitting a coordinate multiplies the remaining weighted sum by $-(v+1)$ since $-v$ is rational. Expanding the two translated weights now gives
$$
                     A_{ab}\equiv c_p:=\frac{C}{f}M_{31}(\ell,q)
                                  \pmod p                           \tag{C}
$$
for every a and b, after interpreting the right side in the residue field. The same congruence holds for every conjugate, by the permutations above. In particular $c_p\in\mathbf F_p$ by Frobenius, and the residue is independent of the place above p.

Take any integer c lifting $c_p$. Write $B_{ab}=A_{ab}-c$ and $K_2=m^{-2}\sum B_{ab}^2$. Then $\sum B_{ab}=-m^2c$ and $v_p(B_{ab})\ge1$ for all entries. Since m is squarefree, $K_2$ is p-integral. For $j\ge3$, $m^{-2}\sum B_{ab}^j$ vanishes modulo p. The exact binomial expansion therefore gives p-integrality for all $S_d$ and
$$
 S_d\equiv(1-d)c^d+\binom d2 c^{d-2} K_2\pmod p,\qquad d\ge2 .
$$
There are no denominator primes outside m, so $S_d\in\mathbf Z$. In particular
$$
 S_3\equiv-2c^3+3c K_2,\qquad S_4\equiv-3c^4+6c^2K_2,\qquad
               S_4-2c S_3\equiv c^4\pmod p .                        \tag{D}
$$
The last identity eliminates the undetermined second moment of the errors. It avoids dividing a trace modulo p by a multiple of p. By (D), $S_3,S_4$ both vanish modulo p if and only if $c_p=0$. In that case $p^2\mid S_4$ as well, by taking $c=0$ before division.

The hypotheses at the common pair give anchor45 (3) at every $p\mid m$. Combining with (C)–(D) yields the exact integer identity
$$
           \boxed{\ \gcd(m,S_3,S_4)
              =\prod_{\substack{p\mid m\\\mathrm{Sha}(E/\mathbf Q)[p]\ne0}}p\ }.   \tag{E}
$$
If one integer is preferred, choose $\rho\in\mathbf Z$ nonsquare modulo every $p\mid m$ by CRT. The binary form $x^2-\rho y^2$ has no nontrivial zero at those primes. With $J=S_3^2-\rho S_4^2$ one has
$$
                \gcd(m^2,J)=\gcd(m,S_3,S_4)^2 .
$$
The square is a consequence of this encoding. It does not measure higher layers of the obstruction group.

## 4. Referee checks and residual gap

1. **Strict point rank.** For any p the X,Y restrictions vanish at both places, and Z separates the two rows. The rank of the full pair is therefore two even if $s>4$. The strict point plane injects into the full strict kernel. They are identified only on the branch $s=4$.
2. **Local torus test.** At a strict place the tensor splitting on p-torsion uses a local p-division of $iX$. Divisibility of Y is separately used to find the torus representative of T. The test is independent of its choice because $G[p](k)\to E[p](k)$ is surjective. An uncorrected lift T may give spurious contributions at the bad places.
3. **Integral step at p.** Flat cochains are needed in anchor45 §3 even at supersingular p. Merely assuming that the divisions of X, Y or T are unramified there would be unjustified. Over the good local ring the Poincaré biextension and the integral T give the division torsors. Multiplication by p is finite flat on the semiabelian scheme, by factoring through the abelian p-isogeny and the pth-power map on the torus. The triangular module is the unramified descent of a pair of flat p-kernels. The quotient torsor of an integral lift can be identified with the X-division torsor integrally since the projection of the lift has the prescribed flat class. On a common cover the differential relation uses only the biextension interchange law. Hence the two-cocycle extends over the ring. This is a local zero-invariant argument, independent of analytic nonvanishing.
4. **Commutator sign.** The primitive for the pair of rational point cocycles need not be globally anti-invariant. Only its value on a commutator in the division kernel was used. On that value conjugation acts by two cancelling signs. The multiplier two after squaring an inert representative is invertible.
5. **Joint selection.** The argument over $M_1$ uses the action of the residual scalar $-1$ on a common quotient, then coprimality of the remaining prime-power degrees. A prime-to-p assertion for the entire compositum would generally fail. The q and $\ell$ Frobenius conditions use separate primes. Requiring the same Frobenius to do both would be inconsistent on Z.
6. **Conjugates and denominators.** The rational scaling $H/f$ and centered lifts give the exact conjugation rule. Arbitrary noncentered representatives would require a further translation. The condition that a common residue implies p-divisible differences uses the unramified torsion field of (B), not any field containing the auxiliary p-division data of §1. The latter can ramify at p. The integer $C=16D_0$ is a unit at every p tested. The signs in (D) depend on the exact zero sum of the translates.
7. **What remains.** For nested squarefree moduli the right side of (E) is compatible under gcd with smaller moduli, even though the chosen pairs can change. A single gcd larger than one would certify a genuine obstruction under the stated inputs. To prove trivial support across the untested primes one must still prove the gcd equals one for a cofinal family of their partial products. Neither integrality, the existence bound (A), nor a nonzero torus coordinate supplies this. The procedure proves the uniform selection of a decisive pair and reduces each finite set to two integer moments. It leaves the actual nonvanishing inequality and the absolute real leading formula open.

The group-scheme, local-duality and analytic identifications in these two notes are paper arguments. Finite identities or implications formalized separately inherit only their own Lean hypotheses.

## 5. Substitution into the real comparison

There is a direct way to use (E) without computing the dimensions of the individual first layers. For an integer sample count n put
$$
 m_n=\prod_{2713\le p\le n}p,\qquad
 Q_n=\gcd(m_n,S_3,S_4)^2
$$
with primes in the product and $Q_n=1$ for $m_n=1$. The two S values refer to the modulus $m_n$ and can use any pair from §1. Then $Q_n$ is nondecreasing and is either 1 or at least $2713^2$. On the earlier small-prime exclusions it is identically one exactly when the full marked obstruction group is zero. It generally differs from the product of first-layer orders.

Consequently the marked dichotomy in general45 §§3–4 holds with $Q_n$ replacing that product. In detail, a lower Taylor mismatch forces growth for every candidate independently of its size. If there is no lower mismatch but $Q_n$ ever exceeds one, the leading discrepancy $|\Lambda Q_n-c_4|$ is eventually bounded below by $\Lambda(2713^2-1)-10^{-1203}$. If it never does, the actual group is zero and any nonzero leading discrepancy is a fixed real number. Conversely the marked full formula forces order one by the real enclosure, hence true-series feasibility. Therefore on the stated inputs,
$$
 \text{full BSD for the marked curve}\quad\Longleftrightarrow\quad
 \liminf_{n\to\infty}\frac{\sqrt{\mathcal I_n(Q_n)}}{n\log n}=0 .
$$
Here $\mathcal I_n$ is the squared interpolation minimum in general45. Its inputs now use two integer moments of one common auxiliary pair for each nonempty finite range of remaining primes. This reformulates the missing upper bound, without supplying it.
