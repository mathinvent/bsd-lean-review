# F46. A positive trace with one cyclic coordinate

## 1. What is established

Let $E:y^2=x^3-7585x$, $K=\mathbf Q(i)$ and $\mathcal O=\mathbf Z[i]$. Let $d>1$ be squarefree, with prime divisors at least 3041. Assume the marked basis, Kummer, local duality and CM inputs specified in F43–F45. In particular, write
$$
 P_p=E(\mathbf Q)/p,\quad D_p=\operatorname{Sel}_p(E/\mathbf Q),
 \qquad s_p=4+e_p,\quad e_p=\dim_{\mathbf F_p}\mathrm{Sha}(E/\mathbf Q)[p].
$$
Here $\dim P_p=4$, $\dim D_p=s_p$ and $e_p$ is even. No value of $e_p$ is imposed. The central-value inputs concern auxiliary twists of the curve, with the analytic and arithmetic hypotheses of F44. Add the nonnegativity theorem of Lapid and Rallis as specified below.

We use two distinct good inert primes $\ell,q\equiv-1\bmod d$, with no need to impose a congruence modulo $d^2$. We construct nonnegative even integers $T_d(t)$ indexed by a unit slope $t\bmod d$. Put
$$
                       D_* = 15170\,\ell q .
$$
Each $T_d(t)$ is divisible by $2D_*$. The pair and a slope can be chosen from rational points and reductions of a torus extension, without inspecting any central value or unknown Selmer class. Then
$$
 \gcd(d,T_d(t))=\prod_{\substack{p\mid d\\e_p>0}}p.                    \tag{1}
$$
The auxiliary primes can both be taken at most $(30340\,d^{10})^{620d^9}$. This bound is impractically large. The same prime selection admits two slopes $t,u$ different at every divisor prime. Let $k$ be any positive integer with $-k$ a nonsquare at each such prime, obtainable by CRT. Write $J=T_d(t)+kT_d(u)$. Equation (1) holds with $J$ in place of $T_d(t)$.

Moreover, for every such d there are common pairs with
$$
 \boxed{\quad J/D_*\ \ge\
       \sum_{p\mid d}(p-1)+\sum_{\substack{p\mid d\\e_p>0}}(3p+1)>0 .\quad}        \tag{2}
$$
The proof gives limiting probability greater than $0.9996$ for simultaneous applicability of (1) and (2), for the sampling procedure in §6 at fixed d. The small explicit least-prime bound above concerns (1) only. The sign and lower bound in (2) hold without assuming absence of obstructions. Crucially, positivity here is in the real numbers. It is compatible with every remaining prime being an obstruction.

## 2. Trace construction and arithmetic descent

Use the F45 anchor review §2 conventions. Thus $D_0=7585$, $f=(1+i)^3D_0$, $C=16D_0$, and
$$
 h_{xy}=\frac C f H([x]U_\ell+[y]U_q),
 \quad H(P)=-\sum_{a\in\ker\epsilon}
 \frac{x([a]R)y([a]R)}{x(P)^2-x([a]R)^2},
 \quad R=\xi(\Omega_0/f),\quad U_v=\xi(\Omega_0/v).
$$
Here $\xi$ is the marked uniformization, $\epsilon$ the conductor character and $\Omega_0$ the primitive positive period. Variables $x,y$ range over $G_\ell,G_q$ respectively, where $G_v=(\mathcal O/v)^\times$. Choose surjections $\lambda_v:G_v\to\mathbf Z/d$. They kill rational residue units and Gaussian units because $d\mid v+1$ is odd and prime to $v-1$. For a unit $t\bmod d$, $b\mid d$ with $b>1$, and $r\in(\mathbf Z/b)^\times$, define
$$
 B_{b,r}=\sum_{x,y}h_{xy}\,\zeta_b^{r(\lambda_\ell(x)+t\lambda_q(y))},
 \qquad
 \alpha_{b,r}=\frac{B_{b,r}B_{b,-r}}
 {[(1-\zeta_b^r)(1-\zeta_b^{-r})]^4},
 \qquad \zeta_b=\exp(2\pi i/b).
$$
Use
$$
 L_b(t)=\sum_{r\in(\mathbf Z/b)^\times}\alpha_{b,r},
 \qquad T_d(t)=\sum_{\substack{b\mid d\\b>1}}L_b(t).
$$
The denominator is $|1-\zeta_b^r|^8$ in the chosen complex embedding. To evaluate the sums one can first group $h_{xy}$ by the **one** combined label modulo d. The calculation is exact in the cyclotomic and torsion fields. Counting labels does not bound the number of underlying torsion evaluations.

For a Galois automorphism fixing K, the CM action multiplies each $U_v$ by a residue unit. Reindexing each unit group in the sum multiplies $B_{b,r}$ by a phase, and $B_{b,-r}$ by the reciprocal phase, with the exponent r also changed by the cyclotomic action. An automorphism inducing conjugation on K uses the same rule followed by simultaneous negation of the two labels. This follows from rationality of $H/f$ in F43 extension §4, the reality of $U_v$, and $\lambda_v(\bar x)=-\lambda_v(x)$. Hence any automorphism acting on $\zeta_b$ by exponent a takes $\alpha_{b,r}$ to $\alpha_{b,ar}$. In particular
$$
 \alpha_{b,1}\in\mathbf Q(\zeta_b)^+,\qquad
 L_b(t)=\operatorname{Tr}_{\mathbf Q(\zeta_b)/\mathbf Q}\alpha_{b,1}.
$$
It is important to take the full trace, which counts both signs. There is no assertion that $B_{b,r}$ itself lies in the cyclotomic field.

The F43 lattice identity (check-units43 §§8–9 and local44 §5) gives
$$
 B_{b,r}=C\,\epsilon(\ell q)\,\ell q\ L(1,\bar\psi\chi_{b,r})/\Omega_0,
$$
where $\chi_{b,r}$ is defined by the two exponents above on an ideal generator. The proof works for composite b since each local character is nontrivial, kills the units and rational scalars, and is primitive at its own residue prime. These are the properties used in the substitution. Both factors at $r,-r$ have the same real prefactor since $\epsilon$ on rational units is quadratic. The Hecke characters give cuspidal weight-two CM forms by their distinct infinity types from the conjugate characters, with trivial central character in unitary normalization, since the finite twist is trivial on rational ideles. By [Lapid–Rallis, Theorem 1 and the discussion for GL2](https://annals.math.princeton.edu/wp-content/uploads/annals-v157-n3-p05.pdf#page=1), the central values at unitary $1/2$, equivalently classical 1, are nonnegative. Any archimedean completion multiplier here is positive. Thus every $\alpha_{b,r}\ge0$. If one is nonzero all conjugates are strictly positive. The argument uses positivity for two separately twisted central values, rather than an identification of those values as complex conjugates.

## 3. Integrality and a fixed divisor

The $h_{xy}$ are algebraic integers by F45 check-anchor45 §2. For squarefree composite b, $1-\zeta_b^r$ is a unit by $\Phi_b(1)=1$. For $b=p$ prime, put $\pi=1-\zeta_p$, normalized to have valuation one at a chosen place. All $h_{xy}$ are in an extension unramified at p, since the marked curve has good reduction there and the torsion in the sum has order prime to p. The primitive cyclotomic conjugates over this unramified field have equal valuation. By F44 local44 §§1,4–5 with both local orders p, that valuation for $B_{p,r}$ is the primitive normalized product valuation v and
$$
                             v\ge s_p\ge 4 .
$$
The convention for zero is infinity. This proves integrality of $\alpha_{p,r}$ also at p and gives $v_\pi(\alpha_{p,r})\ge 2e_p$.

We verify a common divisor even at the auxiliary primes. At $\ell$ the reduction of every $\ell$-division point is zero, since rational Frobenius squares to $[-\ell]$ and Frobenius is injective on geometric points. The q-component retains its order and is disjoint from the conductor poles. Thus $h_{xy}$ modulo this place is independent of x. The nontrivial x-character sums to zero, so $B_{b,r}$ has positive valuation. This also holds at q by exchanging the coordinates. Both denominator factors are units at these primes. The product quotient belongs to a cyclotomic field unramified at both primes. Strict positivity of the valuation there implies integrality after division by $\ell q$.

At $r_0=5,37,41$, the good model obtained using $u=D_0^{1/4}$ and $x=u^2x', y=u^3y'$ gives $v_{r_0}(h_{xy})\ge1/4$ with $v_{r_0}(r_0)=1$. Indeed the distinct abscissa factors are units in the new model by the disjoint orders of the surviving components, the numerator and denominator carry $u^5$ and $u^4$, and $C/f$ is a unit. At 2 the corresponding bound is $v_2(h_{xy})\ge1/2$ by the two abscissa differences of valuation one and the multiplier of valuation $5/2$, as proved in F45. These primes are also unramified in $\mathbf Q(\zeta_b)$ and absent from the denominator. This gives
$$
             \alpha_{b,r}/D_*\in\mathbf Z[\zeta_b]^+,\qquad
             L_b(t)/D_*\in 2\mathbf Z_{\ge0}.                        \tag{3}
$$
The superscript plus denotes invariants of complex conjugation. The factor two follows from the full trace. The proof uses unramifiedness of the **target cyclotomic field**, not of the larger torsion field at the bad primes.

## 4. A cancellation for each composite order

For $p\mid d$ and $A>1$ dividing $d/p$, reduction at p sends the primitive $Ap$-th roots to each primitive A-th root with multiplicity $p-1$. This follows directly by writing a primitive root as a product of independent primitive A-th and p-th roots. The denominators stay units because the A-part remains nontrivial in the residue field. The arrays and labels are fixed for every divisor, so
$$
 L_{Ap}(t)\equiv -L_A(t)\pmod p,\qquad
 T_d(t)\equiv L_p(t)\pmod p.                                         \tag{4}
$$
These are rational integer congruences. In particular, if $A>1$, $AP\mid d$ and $(A,P)=1$, then $\sum_{B\mid P} L_{AB}(t)/D_*$ is a nonnegative multiple of $2P$ by pairing the divisors at each prime of P.

At order p use the reduction of $h_{xy}$ at p to set
$$
   c_p(t)=\frac1{24}\sum_{x,y}\bar h_{xy}
                       [\lambda_\ell(x)+t\lambda_q(y)]^4 .
$$
The powers here are taken in the residue field. Expand $B_{p,1}$ in $\zeta_p-1$ using nonnegative integer representatives. Its order at least four forces the first four binomial coefficients of the expansion to vanish modulo p, since a coefficient divisible by p costs $p-1$ orders. The lower power moments therefore vanish as well, and the degree-four coefficient is $c_p(t)$. This value is fixed by Frobenius, because Frobenius acts by a translation of the combined label, possibly with a simultaneous sign change, and the lower moments vanish. It belongs to $\mathbf F_p$. The same argument at r gives residue $r^4c_p(t)$ after division by $\pi^4$. The denominator of $\alpha_{p,r}$ divided by $\pi^8$ has residue $r^8$. Consequently
$$
           \boxed{\quad T_d(t)\equiv L_p(t)\equiv-c_p(t)^2\pmod p.\quad}           \tag{5}
$$
No division of a sum by p in characteristic p has occurred. The sign in (5) comes from $p-1$ equal terms.

## 5. Selecting the primes and the slope

Let W be one fixed marked basis point. Choose q with nonzero ordinary row on W at every $p\mid d$. By CRT choose rational points X,Y,Z giving a basis of the point kernel at q for each p. Use a lift T of Y in the extension classified by $iX$ as in F45 anchor45 §§2–3, imposing local divisibility at every bad place for every p by CRT. It is integral at all good places. Choose the other prime $\ell$ with the rows killing X,Y but not Z, and $\bar T\notin pG(\mathbf F_{\ell^2})$, at all these p. The construction below uses no condition above depth one.

For q, over $K(E[d])$ the W-translations are full at every p by F44's Kummer image and disjointness from an abelian extension over K. The scalar $-1$ acts by negation on translations and trivially on an abelian quotient, ruling out a nontrivial intersection. The different prime extensions have coprime degrees. Complex conjugation c times a translation with a nonzero fixed component at each p gives the required representative. The total degree over $\mathbf Q$ is at most $2d^4$. For $\ell$ start with the same torsion field. The three translation images for X,Y,Z are full by the same argument. For each p, adjoining their divisions and a compatible division of T has degree dividing $p^7$ over this field. F45 anchor45 §5 proves Galois stability by the complementary conjugate lift. The fields for different p are again disjoint over the torsion field. The commutators in F45 anchor45 §4 change the T-coordinate by arbitrary doubled values with fixed translations, since all needed point translations remain available. Choose zero translations for X,Y and a nonzero c-fixed one for Z. The common degree is at most $2d^9$. Inertness and the two congruences modulo d come from c. The primes are distinct by Z. These fields ramify only over $15170d$. For either field of degree n, the discriminant bound of F45 gives $|\Delta|\le(15170dn)^n$. With [Kadiri–Wong, Theorem 1](https://arxiv.org/pdf/2105.14181#page=1), the upper bound for each selected prime is $(30340d^{10})^{620d^9}$.

At each p let $A_p,B_p$ be the alternating entries of the two individual characters on the common point plane spanned by X,Y, in the order $\ell,q$. We have $A_p\ne0$. Both entries can be obtained up to one common sign from the point data. Indeed for $v=\ell,q$ choose $R_v\in G(\mathbf F_{v^2})$ over a p-division of $\bar Y$. The torus coordinate $u_v=\bar T-pR_v$ is well defined modulo p-th powers by the splitting from a division of $iX$. The unramified Kummer class of this unit agrees up to the fixed Weil-pairing sign with the primitive in F45 anchor45 §3. The local cup invariant against the ray character is thus $\pm\lambda_v(u_v)$ modulo p by local reciprocity, with the same sign at both places as in F44 check-tame44 §3. The character at the other place is trivial because its generator is rational. The one-place form restricts to the common strict space by F44 check-local44 §2. No normalization depending on v is allowed in comparing the entries.

Choose $t_p\in\{1,-1\}$ such that $A_p+t_p B_p\ne0$, and combine these choices by CRT. More generally, if the point rows have rank two and the entries on a common point basis are not both zero, at most one slope in $\mathbf F_p^\times$ is forbidden. Two distinct permissible slopes are then available among $1,-1,2$. For such a slope, $s_p=4$ makes the strict point plane equal to the full strict space. The form there is nonsingular. F44 tame44 §5 and local44 §4 give $v=4$. If $s_p>4$ the independent lower bound gives $v>4$. Thus $c_p(t)\ne0$ exactly when $e_p=0$, proving (1) by (5). For two slopes $J$ has residue $-c_p(t)^2-k c_p(u)^2$, zero exactly when both coefficients vanish. In fact using simply $1,-1$ suffices for J, since at least one is permissible. This version requires only the zero versus nonzero character of the point entries, without evaluating their relative sizes.

## 6. Simultaneous positive mass without the vanishing hypothesis

For a fixed d, draw two distinct good inert primes congruent to $-1$ modulo d uniformly up to a common cutoff, and at each draw a uniform surjection to $\mathbf Z/d$. Let the cutoff tend to infinity. Use $t=1,u=-1$ for J, and k as above. We prove the stated probability for this version. It suffices that for every $p\mid d$ the two point rows have rank two and at least one of the two full alternating forms, for the two signs, is nonsingular on the strict space. If $s_p=4$, such a successful sign automatically gives a nonzero point entry. If $s_p>4$, both fourth moments vanish regardless of the point entries. Thus on this event (1) for J is valid even without any separate requirement on the two point entries.

Here are the distributions used. At a single $p\mid d$, the probability that the two rows on the point space have rank two is $(1-p^{-4})(1-p^{-3})$. Conditional on the ordinary row data with this rank, the two forms on the full strict space are independent uniform alternating forms by F44 check-tame44 §3. This remains true in the congruence family used here. In the proof there, append $K(\mu_d)$ to the fields on which one conditions. Its Galois group over K is abelian. Over $M=K(E[p])$ the added abelian field, jointly with the fixed radical and torsion fields, still has trivial action of the Cartan scalar $-1$ by conjugation. On the radical field the action is through the determinant, which is one on that scalar. Thus the full Selmer translations persist over the enlarged field by the negation argument. The chosen commutators of elements of $G_M$ fix the entire enlarged field, since each part is abelian over M. They still vary every alternating entry by arbitrary doubled values. The offsets at exceptional places remain fixed on each fiber, as required in F44. Restricting to the determinant congruence modulo d instead of a prescribed p-depth is permissible because these arguments use only the mod-p involution on $E[p]$ and the chosen unramified offsets. The projection of a uniform surjection to its p-component is a uniform nonzero generator by CRT. These are marginal laws. No cross-prime independence is needed.

Addition and subtraction give an invertible linear change on a pair of forms. In dimension $2a=s_p-2$ a uniform alternating form is nonsingular with probability $\rho=\prod_{j=1}^a(1-p^{1-2j})$ by successive pivoting. Thus both signs fail with probability $(1-\rho)^2\le[p/(p^2-1)]^2$ conditionally. If one also wants the point-only acceptance check, the two entries on the point plane are simultaneously zero with probability $p^{-2}$ conditionally, since this plane is a specified subspace. The total failure cost, including this additional requirement, is at most
$$
 p^{-4}+p^{-3}+p^{-2}+\frac{p^2}{(p^2-1)^2}
 \ <\ \frac{2}{p^2-1}+\frac{2}{p^3}.
$$
Summing even over all odd integers at least 3041 gives at most $1/3040+1/3040^2<0.0004$, by telescoping the first term and using the integral bound for the second. This proves the simultaneous probability. If two *individually* permissible slopes are preferred, choose them as functions only of the point entries, separately at each p. Conditional on the entries their remaining alternating coordinates are independent uniform for these two combinations by the invertible two-by-two transformation. Splitting off the nonsingular point block by the Schur complement leaves two independent uniform alternating forms of dimension $e_p$. The same failure estimate applies with the empty block allowed.

A successful sign gives $v=s_p<\infty$, so $L_p/D_*$ is a positive integer. The trace lemma of the companion review proves $L_p/D_*\ge p-1$, improved to $4p$ if $e_p>0$. All remaining terms of J are nonnegative. Summing over $p\mid d$ proves (2). Neither the high probability of this lower bound nor the explicit choice in §5 supplies the uniform nondivisibility needed for full BSD.

