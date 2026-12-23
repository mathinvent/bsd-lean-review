# F39. The primitive obstruction over the real field of conductor 31

## 1. Exact results and scope

Let $E:y^2=x^3-7585x$, $D=7585$, $N=32D^2$, $L=\mathbf Q(\zeta_{31})^+$ and $L_m$ its degree-$m$ subfield, $m=3,5,15$. Write $Y_F=\Sha(E/F)$, $Y_0=Y_{\mathbf Q}$ and $A_m=\ker(\operatorname{Res}_{L_m/\mathbf Q} E\to E)$ for the connected trace kernel. Put $l=27329$, a prime. On the arithmetic and normalization inputs listed below:

* $E(L)=E(\mathbf Q)$ and the analytic orders over all four fields agree. For $m=3,5$, both restriction and corestriction on $Y$ are isomorphisms.
* Over the compositum the full group has the following direct decomposition, with no finiteness assumption on $Y_0$,
$$
\boxed{Y_L=\operatorname{res}Y_0\ \oplus\ J,\qquad
J=\ker\operatorname{cor}\simeq(\mathbf F_{l^2},+).}
$$
A generator of $\operatorname{Gal}(L/\mathbf Q)$ acts on the new summand by multiplication by a primitive fifteenth root in $\mathbf F_{l^2}$ in suitable coordinates. This does not specify which Frobenius orbit of roots corresponds to the generator 3.
* There are absolute calculations for the auxiliary varieties,
$$
\boxed{\Sha(A_m/\mathbf Q)\simeq(\mathbf Z/m)^4\quad(m=3,5),\qquad
\Sha(A_{15}/\mathbf Q)\simeq(\mathbf Z/15)^4\oplus(\mathbf Z/l)^2.}
$$
All three have zero rational point group and analytic order zero.
* Normalize the first nonzero Taylor coefficient over $F$ by the BSD factor omitting $\Sha$, with summed heights and discriminant included, and denote the result by $W_F^*$. Then
$$
W_{L_3}^*=W_{L_5}^*=W_{\mathbf Q}^*,\qquad
W_L^*=746874241\,W_{\mathbf Q}^*=l^2 W_{\mathbf Q}^* .
$$
On order four $W_{\mathbf Q}^*=W$ as in F38. This is a relative identity even when $Y_0$ is infinite. Exact base equality is still open. In particular, no exclusion of $l$ from the **base** support is asserted.

The arguments use the F18 rank four, rational torsion two, saturated height conventions, additive Tamagawa numbers two at $2,5,37,41$, conductor and sign. For the integer certificate they use the F31 Step 2 paired modular-symbol denominator bound, the F38 precision review §1 Gaussian coefficient formula, and the full period of its §4. The grid argument at conductor 31 uses only coprimality to $2D$ and even character classes, not the lower bound on the coefficient prime used for other conclusions of F31. The external rank-zero and duality inputs are specified below. No $p$-adic to real scalar comparison, nonvanishing of a base derivative, or base BSD formula is used.

## 2. Finite modular computations

More generally let $q$ be a good odd prime and $m>1$ an odd divisor of $q-1$. Use the degree-$m$ subfield $F$ of $\mathbf Q(\zeta_q)$, the logarithm $\lambda$ to $\mathbf Z/m$ sending a primitive root $g$ to 1, and the normalized newform $f$. Put
$$
I(r)=2\pi\int_0^\infty f(r+it)\,dt,\quad
B_j=\sum_{\lambda(a)=j} I(a/q),\quad b_j=(B_j-B_0)/\Omega.
$$
All sums here run over units modulo $q$. The $B_j$ are real since opposite residues are paired. The grid of F31 Step 2 gives $M b_j\in\mathbf Z$, $M=64D^3$. Let
$$
P_m=\prod_{\xi^m=1,\,\xi\ne1}\sum_{j=0}^{m-1} b_j\xi^j.
$$
This product includes **all** nontrivial characters, including those whose order properly divides $m$. It is the determinant of multiplication by $\sum b_j X^j$ modulo $1+X+\cdots+X^{m-1}$. Each character factor is its Gauss sum times the central value of the inverse twist divided by $\Omega$, by the additive Fourier expansion with a positive cutoff followed by passage to zero. Every nontrivial character has conductor $q$, and all are even. Pairing conjugates gives
$$
P_m=q^{(m-1)/2}L(A_m/\mathbf Q,1)/\Omega^{m-1}.
$$

At $q=31$, $g=3$, the centered coefficients for $m=15$ are
$$
(0,-9,0,-12,-16,-8,-16,-13,-13,-13,-13,-16,-8,-16,-12).
$$
Projecting by the index modulo 3 or 5 and recentering gives $(0,-18,0)$ and $(0,-20,0,-20,-20)$ respectively. The exact values are

| $m$ | $P_m$ | Numbers of primes over $2,5,37,41$ | $P_m/(m^4\cdot 2^{\sum g_v-4})$ |
|---:|---:|---|---:|
| 3 | 324 | 3,1,1,1 | 1 |
| 5 | 160000 | 1,5,5,1 | 1 |
| 15 | 38717960653440000 | 3,5,5,1 | 746874241 |

Here $g_v=\gcd(m,\lambda(v))$, since Frobenius at $v$ is its class. The new number is $27329^2$ and $27329\equiv-1\pmod{15}$. The product over exact order 15 alone is $P_{15}/(P_3P_5)=27329^2$.

For comparison, applying the same computation at the following other prime conductors gives four more relative factors one:

| $m,q,g$ | $b$ | $P_m$ | $g_2,g_5,g_{37},g_{41}$ |
|---|---|---:|---|
| 3,7,3 | $(0,-18,-18)$ | 324 | 1,1,1,3 |
| 5,11,2 | $(0,-15,0,-10,-10)$ | 625 | 1,1,1,1 |
| 3,19,2 | $(0,-18,-18)$ | 324 | 1,1,3,1 |
| 7,71,7 | $(0,-24,-16,10,-16,-24,0)$ | 153664 | 1,7,1,1 |

In each row points and analytic order stay fixed, both maps on the full obstruction groups are isomorphisms, and $W_F^*=W_{\mathbf Q}^*$. The assertion about the absolute groups of $A_m$ in §1 refers only to conductor 31.

## 3. Applying the auxiliary CM theorem at composite degree

Write $C=\operatorname{Res}_{F/\mathbf Q} E$, $A=\ker(C\to E)$ and $G=\operatorname{Gal}(F/\mathbf Q)$ cyclic with generator $\sigma$. Over the algebraic closure the map adds $m$ copies of $E$, with connected kernel. The dual inclusion is the diagonal for the product polarizations. The difference operator $\sigma-1$ identifies the quotient by the diagonal with the kernel, by successive partial sums. Thus $A^\vee\simeq A$ and its integral twist lattice is the augmentation ideal.

For every $d\mid m$, $d>1$, take the twist of $E^{\varphi(d)}$ by the free lattice $\mathbf Z[\zeta_d]$ with $\sigma$ acting as $\zeta_d$. This is ordinary Galois descent with integral matrix automorphisms. Denote this variety by $A(d)$. The rational decomposition of the augmentation representation gives a $\mathbf Q$-isogeny between $A$ and $\prod A(d)$ by clearing denominators. This argument does **not** assume the integral augmentation lattice is a product of maximal orders.

Over $K=\mathbf Q(i)$ the geometric endomorphisms of $E$ are defined, with ring $\mathbf Z[i]$. The fields $F$ and $K$ are disjoint. The endomorphisms of $A(d)$ over $K$ are therefore the centralizer of the $\sigma$-action on the extended lattice, precisely $\mathbf Z[i,\zeta_d]$. Indeed the lattice is free of rank one over that ring. For odd $d$ this is the full integer ring of $\mathbf Q(\zeta_{4d})$, of degree $2\varphi(d)$. Artin formalism gives the exact-order-$d$ factors of the nonzero product in §2. Moreover $[i]$ commutes with the twisting matrices and changes sign under conjugation, giving the isomorphism with the quadratic twist by $K$. Consequently
$$
L(A(d)/K,1)=L(A(d)/\mathbf Q,1)^2\ne0.
$$
The CM Hecke constituents, including the conjugate Serre–Tate character, are regular and nonzero there. Apply [Burungale–Flach, Theorem 1.2 and Corollary 7](https://arxiv.org/pdf/2206.09874#page=7) to each $A(d)$. This gives finite point and Tate–Shafarevich groups and the full rank-zero formula over $\mathbf Q$. Isogeny invariance in the finite case [Milne, Arithmetic Duality Theorems I.7.1, I.7.3](https://jmilne.org/math/Books/ADTnot.pdf) gives the same statements for $A$. Only rank-zero varieties occur in this invocation.

Since $C\sim A\times E$, the rational rank over $F$ stays four and the analytic order also stays fixed. All prime-to-$q$ torsion is rational by good reduction at $q$ and total ramification. A nonzero $q$-torsion point over $F$ and its $[i]$-multiple would be independent by conjugation signs since $F$ is real. The Weil pairing would put $\mu_q$ in $F(i)$, impossible since the latter has unique quadratic subfield $\mathbf Q(i)$ ramified at 2. Differences of conjugates of any point are now rational two-torsion by equality of ranks. They define a homomorphism from the odd group $G$ to the two-element group. Hence $E(F)=E(\mathbf Q)$, $A(\mathbf Q)=A^\vee(\mathbf Q)=0$ and the global norm quotient $U$ is $(\mathbf Z/m)^4$.

## 4. Full relative order and module structure

Here is the F30 Steps 6–9 argument specialized to a cyclic degree $m$, so no prime-power hypothesis is tacitly extended. Since $\Sha(A)$ is finite and $A^\vee(\mathbf Q)=0$, [Milne, Arithmetic Duality Theorems I.6.26(b),(c)](https://jmilne.org/math/Books/ADTnot.pdf#page=100) gives surjective localization in degree one for $A$ onto the direct sum, and injective localization in degree two. Apply prime by prime, retaining real places. Every class of $Y_0$ has locally zero obstruction to lifting to $H^1(\mathbf Q,C)$, hence lifts globally. Its localizations lift to local classes of $A$, taken zero outside the finite support of the torsor. Subtract a global class of $A$ realizing those localizations. By Shapiro this proves surjectivity of corestriction $Y_F\to Y_0$.

Put $U_v=E(\mathbf Q_v)/NC(\mathbf Q_v)$ with $N$ here denoting trace, $I_v=\#U_v$, and $J_F=\ker(Y_F\to Y_0)$. The boundary map gives the exact sequence
$$
0\longrightarrow\ker\lambda\longrightarrow\Sha(A)\longrightarrow J_F
\longrightarrow\operatorname{coker}\lambda\longrightarrow0,
\qquad \lambda: U\to\bigoplus_vU_v .
$$
Indeed a class of $J_F$ lifts to $H^1(\mathbf Q,A)$ with localizations in the local boundaries, defined modulo global boundaries. It lifts everywhere trivially exactly when that tuple comes from $U$. Every local tuple arises by the degree-one surjectivity. The kernel on $\Sha(A)$ is the locally trivial part of the global boundaries. Counting gives
$$
\#J_F\,m^4=\#\Sha(A)\prod_v I_v .
$$
Only finitely many indices differ from one, by good unramified norm surjectivity.

Use the rational invariant-form volume $\tau$ including the finite local $L$-multipliers of F30 Step 8. Disintegration through the trace gives $\tau(C)=\tau(A)\tau(E)/\prod I_v$ because the image has local index $I_v$ and the $L$-factors multiply. The trace is a smooth submersion in characteristic zero, so tangent-compatible forms give this identity by local translation. By [Milne, On the arithmetic of abelian varieties, Proposition 2(b)](https://jmilne.org/math/articles/1972a.pdf) in the restriction-of-scalars convention,
$$
\tau(C)=\Omega^m c_F/q^{(m-1)/2},\qquad \tau(E)=\Omega c_0.
$$
The discriminant is $q^{m-1}$ by tame total ramification. The four additive component groups keep rational order two under odd unramified extension. Indeed the geometric group has order at most four, and if larger than two, Frobenius fixes the rational involution and can permute at most two remaining elements. Odd powers preserve the same fixed set. Good reduction persists everywhere else. Thus $c_F/c_0=2^{\sum g_v-4}$. The auxiliary rank-zero formula $\#\Sha(A)=L(A,1)/\tau(A)$ now gives
$$
\boxed{\#J_F=\frac{P_m}{m^4\,2^{\sum g_v-4}}.}                 \tag{1}
$$
This uses no finiteness of the base group. Likewise $W_F^*/W_{\mathbf Q}^*$ is exactly (1), since Artin factorization multiplies the first nonzero coefficient by $L(A,1)$, the period-component quotient is as above, torsion is unchanged and the regulator scales by $m^4$.

Restriction is injective by inflation–restriction since $H^1(G,E(F))=\operatorname{Hom}(G,E(\mathbf Q))=0$. Whenever (1) is prime to $m$, $Y_0[m]=0$, since it injects into $J_F$ by restriction. A torsion group without $m$-torsion admits unique division by $m$, by Bézout on each cyclic group. Therefore restriction followed by corestriction, which is multiplication by $m$, is an automorphism downstairs. This yields
$$
Y_F=\operatorname{res}Y_0\oplus J_F .
$$
All the displayed rows meet this coprimality condition.

At conductor 31, $J=J_L$ has order $l^2$. For a subgroup $H$ of $G$ of order 3 or 5, $J^H=0$. Indeed corestriction from $L$ to $L^H$ on $J$ vanishes by transitivity and injective corestriction below. Restricting back acts on $J^H$ by $|H|$, a unit there. If $J$ were cyclic its order-$l$ subgroup would have trivial $G$-action since $\gcd(15,l-1)=1$. This contradicts the fixed-space condition. Hence $J$ is a two-dimensional $\mathbf F_l$-space. The same argument excludes any invariant line. Its generator has eigenvalues of exact order 15 by the two fixed-space exclusions and semisimplicity. Since $l\equiv-1\pmod{15}$ these eigenvalues are inverse conjugates in $\mathbf F_{l^2}$, proving §1. In particular the entire new group disappears under each intermediate trace.

For conductor 31 all local norm indices in (1) are one. At a finite unramified place the residue norm on the connected reduction is onto by Lang's theorem, and on successive formal quotients by the finite-field trace followed by completeness. At additive places the order-two components are reached by tracing rational points since $m$ is odd. This also handles residue characteristics dividing $m$ at the unramified places. At infinity the norm is split. At 31 the point count is 32, by cancellation of the quadratic character under negation. Multiplication by $m$ is invertible on this reduction group and on the pro-31 formal group. The diagonal norm thus already surjects. The exact sequence reduces to
$$
0\to (\mathbf Z/m)^4\to \Sha(A_m/\mathbf Q)\to J_{L_m}\to0.
$$
The two ends have coprime orders, proving the claimed absolute groups. In particular the $l$-primary contribution upstairs is **additional** to any existing base $l$-primary group.

### The absolute primitive group in dimension eight

In fact the exact-order-15 variety $A(15)$ in §3 has
$$
\boxed{\Sha(A(15)/\mathbf Q)\simeq(\mathbf Z/27329)^2.}
$$
To see this integrally, arrange the 15 coordinates over the algebraic closure as a $3\times5$ array. The two partial traces give an exact sequence
$$
0\to A(15)\to A_{15}\to A_3\times A_5\to0 .
$$
Indeed on the zero-total lattice the row and column sums map onto the two zero-sum lattices. Arbitrary such margins can be filled using the last row and column, so the kernel is connected. The kernel lattice is the tensor product of the two augmentation ideals, each isomorphic to $\mathbf Z[\zeta_d]$ for $d=3,5$ by multiplication by a generator minus one. Their tensor is $\mathbf Z[\zeta_{15}]$ with the product action, by the coprime conductors. These integral maps give the stated sequence on twists of powers of $E$.

Since the quotient has zero rational points, the induced map from $\Sha(A(15))$ to $\Sha(A_{15})$ is injective. On boundary subgroups the next map is exactly $U_{15}\to U_3\times U_5$ by trace transitivity and the identity on $E$. This is an isomorphism by CRT, so the primitive image lies in the $l$-part. Conversely, write $N_j$ for the sum over the order-$j$ subgroup of $G$. The endomorphism $(3-N_3)(5-N_5)$ of $A_{15}$ factors through the kernel since both partial traces vanish. It acts as 15 on $\Sha(A_{15})[l^\infty]$ since the two partial traces land in groups of orders $3^4,5^4$. Multiplication by 15 is invertible there. Thus the full $l$-part lies in the primitive image, as required.

## 5. Independent integer certificate

The companion script `verify-local39.py` uses ordinary Python integers and exact fractions. Run with assertions enabled and compare stdout with `local39.log`. The following bounds justify the rounding. They apply to all rows, including $q=71$.

Set $B=2^{200}$ and $R_0=\lfloor\sqrt{80\cdot7000q}\rfloor+1<6400$. Write $A_0=\sqrt N/(2\pi)<7000$, $w_j=\exp(-j^2/(A_0q))$. With $a_n$ the Euler coefficients use
$$
U_k=\sum_{n\le R_0^2,\,\lambda(n)=k}\frac{a_n}{n}e^{-n/(A_0q)},\quad
C_k=\sum_{\lambda(a)=k}\cos(2\pi a/q),\quad c=-\lambda(N).
$$
The computed approximation to $B_j$ is
$$
\sum_k U_k(C_{j+k}+C_{c-j+k}).
$$
To see the reflected class, choose $b$ with $Nab\equiv-1\pmod q$. The matrix
$$
\begin{pmatrix}aN&(-1-aNb)/q\\ qN&-Nb\end{pmatrix}
$$
is in $\Gamma_0(N)W_N$ and carries $b/q+it$ to $a/q+i/(N q^2 t)$. The Fricke eigenvalue is $-1$ since the root number is $+1$. Reversing the integral gives the plus sign at the self-dual cutoff $1/(q\sqrt N)$. Multiples of $q$ contribute equally to all classes and cancel upon centering. This calculation holds for composite $m$ dividing $q-1$. The Gaussian enumeration of $U_k$ uses precisely the formula proved in F38's precision review §1. Each pair $(u,v)$ contributes the indicated signed numerator times $w_u w_v/(u^2+v^2)$.

* The analytic tail in each raw Fourier sum is at most $2A_0 q e^{-80}$ by $|a_n|\le2n$ and geometric summation. Allow a factor $4q$ for reflection and centering. Multiplying by $M/\Omega<6\cdot10^{13}$ gives less than $10^{-11}$ grid units.
* All fixed-point errors below are real errors after dividing the grid integers by $B$. Machin's two 80-term sums cost less than $2000/B$ including the alternating tails, since $5^{161}>B$. The initial square root costs $1/B$. As in F38's precision review §4, the Lipschitz constant two for AGM steps, 12 iterations with final grid separation below 10, and the fourth root with error below $1/B$ give period error below $10^6/B$. In particular both periods are above $1/2$ by the output range with ample slack.
* The input $1/(A_0q)$ has error below $3/B$ by the two initial approximations and flooring. Its magnitude is below $10^{-4}$. Taylor terms through degree 31 give the first exponential with error below $100/B$ by the alternating tail and the term recurrence, each update error at most $1/B$ plus $10^{-4}$ times the preceding error at the fixed grid argument. For the power recurrence the stored $w_j$ represents a product of degree $j^2$ in this initial exponential. Indeed successive ratios increase the exponent by the odd numbers. Unrolling the products on $[0,1]$ charges at most $(j^2-1)/B$ for multiplication rounding when $j\ge1$. Thus every stored weight has error below $10^{10}/B$.
* The Gaussian sum error in the sum of absolute class errors is below $10^{19}/B$. There are fewer than $4.1\cdot10^7$ pairs, the individual absolute signed multiplier divided by the norm is at most two, and each final floor contributes below $1/B$. Also $\sum|U_k|<10^8$ by the same pair count. Each cosine argument has error below $2001/B$ and size below 4. The degree-198 recurrence gives cosine error below $10^6/B$ including the alternating tail $4^{200}/200!<1/B$. For instance, an error in term $j$ contributes to later terms with total multiplier bounded by $\sum_{r\ge0}4^{2r}/(2r)!<28$. Thus $\sum|\Delta C_k|<10^8/B$ and $\sum|C_k|\le71$.
* The dot products, centering and comparison with the candidate integer use exact integer products. Using the preceding bounds, the scaled error from all grid operations including the period division is less than $10^{39}/B<10^{-20}$. The program checks that each pre-rounded grid value is within $10^{-6}$ of the supplied integer. By F31 Step 2 the exact target is on that grid. Hence all integers and the printed vectors are certified. No primality property of 15 was used.

## 6. Remaining obstruction and formal targets

The intermediate fields have identical base-normalized coefficients and base obstruction groups, but their compositum acquires a primitive order-15 component of order $27329^2$. This shows why knowing all prime-degree subextensions have no change cannot justify dropping the mixed component. The whole calculation survives multiplying every $W_F^*$ by the same nonzero real scalar, so no integrality of the base quotient follows from these identities. A claim of integrality of the leading-term quotient upstairs when the corresponding nonzero-order factor already contains $E$ would require a separate theorem. The Burungale–Flach theorem was used only after verifying auxiliary nonvanishing.

Small Lean targets include the determinant of multiplication by the 15-term vector in the rank-14 quotient, the two projected vectors after recentering, the three integer norm identities, primality and congruence of $27329$, and the group implication that a subgroup of order $l^2$ with no invariants under the order-three or order-five subgroups cannot be cyclic. The full cohomology, volume and CM steps are paper arguments.
