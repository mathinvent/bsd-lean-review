# F37. Independent audit of the two-direction argument

The frozen version checks relative to its stated inputs. The initial reversal of restriction and corestriction in §2 has been corrected. Two strengthenings below reduce the hypotheses. Neither determines the rational Selmer dimension $s$ or the real leading coefficient.

## A. A transfer test using only finite Selmer groups

Retain the hypotheses of §§1–2. For *every* degree-$p$ subfield $L$ of the abelian extension $K$, with $t=\sigma-1$ for a generator of its cyclic Galois group, suppose
$$
t^{p-2}\operatorname{Sel}_p(E/L)=0.
$$
Then (8) and (9) hold, including equality of the norm operator on $Y_K$ with scalar degree. In particular it suffices that each such group have dimension at most $p+s-3$, or simply at most $p+1$. There is no comparison to modular symbols in this test.

Indeed the dual at $L$ modulo $p$ is presented over $\mathbf F_p[t]/t^p$ by projecting $B$ from §2. The dual action uses $\sigma^{-1}-1=-\sigma^{-1}t$, giving the same nilpotence bound. After imposing $t^{p-1}=0$, the cokernel is therefore killed by $t^{p-2}$. Let $\chi$ be any nontrivial character of order $p^j$ and $L$ its bottom line. Write $\chi(g)=\zeta_{p^j}^{m_g}$ so $g$ projects to $\sigma^{m_g}$ for a suitable generator. Modulo $\pi_j^{p-1}$ the integer ring is $\mathbf F_p[t]/t^{p-1}$ with $\pi_j\mapsto t$, so $B(\chi)$ reduces precisely to this projected presentation. A zero Smith diagonal or one of valuation at least $p-1$ would give a summand of length $p-1$, impossible. All Smith exponents are at most $p-2$. Every entry of $B(\chi)^{-1}$ belongs to $\pi_j^{-(p-2)}\mathcal O_j$, enough for the inverse different in §6. The Fourier inversion and lattice injection there prove (8). The numerical bound implies the test since there are exactly $s$ Jordan blocks by (4), each of length at least one.

Under the relative comparison at degree $p$ only, imposing $v_p(P)\le p+s-3$ on each line suffices by the same Smith argument with $s$ positive exponents summing to $v_p(P)$. Reducing this presentation modulo $\pi_1^{p-1}$ gives the dual at $L$ modulo $p,t^{p-1}$. Truncating a block of size $p$ to $p-1$ still leaves size $p-1$, so the stated nilpotence follows on the original mod-$p$ Selmer group. The direct Smith criterion allows several nonminimal exponents even when their sum is larger. No higher-conductor projection assertion is needed.

## B. Direct selection using only the necessary obstruction

The favorable degree-$p$ layers in §7 can be obtained without the full F33 obstruction equivalence, a trace-kernel Selmer identification or a relative rank-zero theorem. This is a one-way reciprocity argument using the cocycles of F33 §§26–28. It uses [local Tate duality](https://www.jmilne.org/math/Books/ADTnot.pdf), [Brauer reciprocity and Chebotarev](https://www.jmilne.org/math/CourseNotes/CFT.pdf), and the F32 residual facts. It works for any prescribed $r\le s$ cyclic directions, in particular four without knowing $s$ beyond the four points. Formula (3) still concerns only two directions.

Fix a rational Selmer basis with cocycles $c_i$ valued in $V=E[p]$. Write $e$ for the additive Weil pairing. Kummer isotropy makes every $c_i\cup c_j$ locally zero in cohomology, hence globally zero by Brauer reciprocity. Choose symmetric continuous cochains $z_{ij}$ with
$$
d z_{ij}=\tfrac12(c_i\cup c_j+c_j\cup c_i),\qquad
h_{ij}(g)=z_{ij}(g)-\tfrac12 e(c_i(g),c_j(g)).
$$
Direct expansion gives $d h_{ij}=c_i\cup c_j$. All these finite-valued cochains factor through one finite Galois quotient by compactness and continuity. Enlarge a finite set $S$ containing the primes dividing $pN$ and infinity to include all ramified places of this quotient. No unramifiedness assumption on the primitives outside $pN$ is needed.

Choose distinct rational primes $q_k$ outside $S$ inert in $\mathbf Q(i)$, congruent to 1 modulo $p^a$ for the required depth and with every finite prime in $S$ a $p$th power modulo $q_k$. Require that at appropriate places above $q_k$ the Frobenius have all $c_i=0$ and prescribed symmetric matrix $z=Z_k$. Their existence is verified below. Let $\chi_k$ be a nontrivial additive degree-$p$ character of conductor $q_k$. These characters vanish locally at $S$. Let $\chi=\sum_k a_k\chi_k\ne0$, with field $L$ of degree $p$. The primes $q_k$ are regular since inert primes have trace zero and $q_k+1\equiv2\pmod p$.

Suppose $\operatorname{Sel}_p(E/L)$ has dimension greater than $s$. Its invariant space has dimension $s$ by (4). Nilpotence of $t=\sigma-1$ therefore gives a class $u$ killed by $t^2$ with $tu\ne0$. Shapiro realizes $u$ in $H^1(\mathbf Q,M)$ with $M=V\otimes\mathbf F_p[C_p]$ and action on the second factor by $\sigma^{\chi(g)}$, choosing the generator convention accordingly. Reversing the convention only changes the sign of the character. All successive $t$-graded factors are $V$, so global $H^0$ vanishes on every consecutive subquotient. In particular $H^1(\mathbf Q,t^2M)\to H^1(\mathbf Q,M)$ is injective, and exactness for multiplication by $t^2$ lifts $u$ to $H^1(\mathbf Q,t^{p-2}M)$. In basis $t^{p-1},t^{p-2}$ write the lift as $(b,c)$. Its equations are
$$
dc=0,\qquad db=-\chi\cup c.
$$
Multiplication by $t$ gives the diagonal class of $c$, since $t^{p-1}=\sum\sigma^i$. Under Shapiro this is restriction. Hence $c$ represents a nonzero rational Selmer class by (4) and global restriction injectivity. Subtract a global coboundary in the two-layer module to arrange $c=\sum_i x_i c_i$ exactly, $x\ne0$.

For each $j$, the cochain rule makes
$$
W_j=b\cup c_j-\chi\cup\sum_i x_i h_{ij}
$$
a global two-cocycle valued in $\mu_p$. At $S$, $\chi$ is trivial locally. In the split Shapiro coordinates the components of $u$ are Kummer classes and extracting $b$ is a scalar linear combination of these classes, so the invariant vanishes by Kummer isotropy. At a finite prime outside $S\cup\{q_k\}$, inertia acts trivially on $M$ and the class of $u$ is unramified by the local good-reduction condition. Indeed restriction to inertia in the induced module gives the tuple of inertia restrictions at the upper primes, all zero. The injection of the two-layer module into $M$ remains injective on inertia $H^1$ because the action is trivial. Thus $b,c$ are unramified there and the unramified two-cocycle has zero invariant.

At $q_k$ every $c_i$ vanishes on the chosen decomposition group by the Frobenius condition and unramifiedness. The restrictions of $h_{ij}$ are unramified homomorphisms with Frobenius values $(Z_k)_{ij}$. Local duality pairs this unramified line trivially with the unramified part of $\chi$ and nontrivially with a ramified character, since both local coefficient modules are trivial and the local first cohomology spaces have dimension two. Thus the row of invariants is $a_k u_k x^t Z_k$ with $u_k\in\mathbf F_p^\times$ independent of $i,j,x$. Summing globally gives
$$
x^t\sum_k a_k u_k Z_k=0.
$$
Choose the $Z_k$ as trace-form matrices on $\mathbf F_{p^s}$ in one fixed basis, for $(v,w)\mapsto\operatorname{Tr}(z_k v w)$ with $r$ linearly independent $z_k$. Every nonzero combination is nonsingular by nondegeneracy of finite-field trace. This contradicts $x\ne0$, proving equality of all bottom dimensions with $s$.

### Frobenius prescriptions

The image on residual, vector and symmetric cochain coordinates has product law
$$
(g,v,z)(g',v',z')=(gg',v+gv',z+\det(g)z'-B(v,gv')),
\qquad B_{ij}(v,w)=(e(v_i,w_j)+e(v_j,w_i))/2.
$$
Over the residual kernel all vectors occur by F32 Step 2. Commuting their lifts with a lift of Frobenius at 17 produces all vectors in the first derived subgroup over the residual kernel since $1-g_{17}$ is invertible. Their mutual commutators give pure translations $-2B(v,w)$ spanning the symmetric matrices, now in the second derived subgroup. The latter is a $p$-group since the residual quotient is metabelian. For several $p$, the second derived group of the combined image projects surjectively to each such group, hence onto their direct product by coprimality of the orders.

Adjoin the required $p$-power roots of unity and the $p$th roots of the finite primes in $S$ for each $p$. This auxiliary Galois extension is metabelian, so all second-derived translations remain available fixing it. Its kernel over the combined cyclotomic field has odd order and the cyclotomic conductor is odd. Thus it does not contain $\mathbf Q(i)$, since any quadratic subfield descends to the cyclotomic field unramified at 2. Start with an element fixing the auxiliary field and acting nontrivially on $i$. For each $p$ its residual matrix has trace zero and determinant one, so $1-g$ is invertible. In its individual quotient, conjugation by a vector lift over the residual kernel kills the vector coordinate. These conjugations can be made separately after projection since places above a given rational prime can be chosen separately for different $p$. In each quotient this conjugation leaves subsequent pure matrix translations unchanged, having residual determinant one. Prescribe the remaining matrix coordinates simultaneously by the second-derived translations, then apply Chebotarev to the resulting conjugacy class in the full compositum. Read each matrix at a suitable choice of place. Repeat for each $k$, avoiding the already used primes. The prime-conductor cyclic fields are independent by disjoint ramification.

## C. Checks of the main algebra

1. At a good prime away from $p$, the Kummer condition is unramified by [Česnavičius, Proposition 2.7(d)](https://arxiv.org/pdf/1301.4724). At a regular ramification prime there is no $p$-torsion after any residue extension of $p$-power degree, since a $p$-group acting on a nonzero fixed space has invariants downstairs. The formal filtration then gives zero Kummer group and finite local duality gives zero full first cohomology. The argument at additive primes uses component orders prime to $p$ after **unramified** extension, as required. At $p$, the rational involution excludes residue order $p$ and Hasse excludes $2p$ or larger. The formal logarithm identifies the formal group with the maximal ideal over each unramified field, and additive descent follows from trace and Frobenius minus one on each residue layer. This establishes (4) via the local Kummer kernel in $H^1(E)$, without requiring local coefficient injection at arbitrary places.

2. The split-prime selection over $\mathbf Q(E[p^n])K$ is justified by the abelian action over $\mathbf Q(i)$ and invertibility of $1-g_{17}$. The same primes can be used at levels $p$ and $p^n$ for fixed $n$. At a split place in this set, $H^1(E[p])\to H^1(E[p^n])$ is injective because both coefficient modules are trivial there. The strict group therefore vanishes at every level used. For the relaxed group one may take a **finite** set of places containing all exceptional places and the chosen split primes, using unramified conditions outside it. [Milne, Arithmetic Duality Theorems, I.4.10](https://www.jmilne.org/math/Books/ADTnot.pdf) identifies the global image in the finite sum with its orthogonal complement. Intersect it with the unrestricted-at-split, Kummer-elsewhere subgroup and project to the split places. This gives a self-annihilating subgroup there, since the orthogonal of the intersection is the sum with the zero-at-split, Kummer-elsewhere subgroup. This avoids any topological questions in the restricted product. The resulting order $p^{ns|G|}$ and dual generator count $s$ force freeness. Compactness for the matrix and the finitely branching tree of isomorphisms suffice for the limiting presentation. The transition maps between sets of isomorphisms need not be surjective.

3. On the upper group the norm is restriction **after** corestriction, $\operatorname{res}\circ\operatorname{cor}$. The opposite composite is scalar degree downstairs. The displayed map on dual coinvariants is correct in the final version. In §3, modulo $u$ the cokernel is generated by $s$ standard vectors, hence also over $A_0$ by nilpotence. The lower bound $sQ$ already forces this surjection $A_0^s\to\operatorname{coker} B$ to be an isomorphism.

4. The trivial-character quotient determines the rational rank only after nontrivial character matrices have been shown invertible. This follows directly from the bottom tangent criterion (5). Rank equality plus rational torsion gives point equality, since the odd-order group acts via conjugate differences in a two-element group. For ramified $q$ a nonzero $q$-torsion point and its $i$-multiple would span $E[q]$ by real conjugation, forcing $\mu_q\subset K(i)$, impossible by the unique quadratic subfield and ramification at 2. For unramified torsion primes inertia generation suffices.

5. The norm lattice in §4 is saturated by the primitive sum vector on each coset. Injectivity of $B$ on the last lattice, with no hypothesis on its trivial-character kernel, suffices by the snake lemma. Determinant valuation can be evaluated after extending scalars since it is a determinant of an endomorphism of the same lattice on source and target. There is no character-lattice index correction. Each orbit contributes $s$ because $v_p(\pi_j)=1/\varphi(p^j)$. The two differences of $\ell$ are $p^b$ and $(p+1)p^{b-1}-p^{b-1}=p^b$, respectively.

6. In the square step $J[p]$ has log-order $sp^b-sp^{b-1}$ by the norm on the free regular subgroup module. Thus $pJ$ has log-order $sp^{b-1}$, matching $U'[p]$. The inclusion $U'=pV'\subset pU$ and triviality of $H$ on $V'$ prove equality. The binomial step acts only on $pU$, an important distinction. Since $(pU)[p]=U'[p]$ there are no hidden length-two summands. Increasing old lengths twice and adjoining $s(p^b-p^{b-1})$ lengths one gives (3). Restriction on $X$ is injective because the point subgroup is common and divisible and (4) holds on $Y$.

7. The trace-dual proof of §6 has the correct derivative valuation $j\varphi(p^j)-p^{j-1}$. Fourier division by $|G|$ cancels the scalar in $C$, and the trivial component of $BC$ vanishes even if $B(1)$ is singular. The relative comparison with a cyclic norm requires the inherited auxiliary rank-zero and trace theorems. At order $p$, all ramified primes are totally ramified, so no variable-conductor generalization is needed. Surjectivity on $X$ and on the rank-four point subgroup gives a kernel on $Y$ whose log-order is $(v_p(P)-4)+4=v_p(P)$. The order-$p$ version of §6 and the direct condition in part A make the higher-level analytic argument optional.

8. The §7 trace pencil is valid in dimensions $s$ and $d\ge2$, including when $p\mid s$ or $p\mid d$. Nondegeneracy is by separability. Prescribing the four-point block and an independent complementary block really does allow the same four-point pattern with hypothetical support. This is a conditional countertest to a proposed implication and provides no example of actual support on the marked curve. Its existential Chebotarev selection depends on all rational Selmer classes.

The inherited full F33 and relative BSD inputs have not been independently reproved here. Parts A and B avoid them for the indicated claims. No machine verification of the cohomological argument is claimed.
