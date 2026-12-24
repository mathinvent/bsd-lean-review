# F41. Quantization and rigidity of the primitive packets

## 1. Scope and statements

Keep $E:y^2=x^3-7585x$, $N=32\cdot7585^2$, $q=7^r$ with $r\ge2$, $G=(\mathbf Z/q)^\times/\{\pm1\}$, $M=|G|=3\cdot7^{r-1}$. Let $\bar G$ be the corresponding group at modulus $q/7$ and $\pi:G\to\bar G$ the reduction map. Each fiber has seven elements. For the full real period $\Omega$ use the F40 centered symbols $D_r$ and primitive moments
\[
 S_q(m)=\frac1M\sum_{\chi\ {\rm primitive,\ even}\bmod q}
             \chi(m)L(E,\bar\chi,1)/\Omega,\qquad m\in G .
\]
The primitive characters are those nontrivial on $\ker\pi$. Write $[n]$ for the class in G of a unit integer. Identify $D_r$ with a rational group-ring element by $X=[3]$. Its character evaluations are $D_r(\chi(3))$.

**Three paper results.**

1. One 7-adic evaluation at a character of order $7^{r-1}$ suffices for absolute recovery. Its residue modulo $7^{\lceil(1+\epsilon)\log_7 r\rceil}$ in the full local cyclotomic ring recovers all Euler coefficients through $q^{1/4-\delta}$ for every fixed $\epsilon>0$ and $0<\delta<1/4$, eventually. It recovers the completed fourth derivative with error exponentially small in that cutoff. This precision is measured in powers of 7. The ring has growing rank.
2. Suppose a second fixed rational elliptic curve of the same conductor and sign has primitive evaluations differing from those of E by an integral group-ring multiplier. If this multiplier uses at most $\sqrt{\log q}/20$ distinct projected support classes in $\bar G$, it acts by a positive integer constant at every primitive character for all sufficiently large q. There is no bound on the size of the integer coefficients or on their locations. If all primitive products agree the constant is one. In fact the theorem holds when only the coefficient contrasts on the seven lifts have the stated support bound.
3. Without the analytic restrictions on the second packet there is an explicit obstruction. Compatible real cyclotomic units can preserve all products, principal ideals, 7-adic valuations, reflection relations, level projections and any prescribed finite initial segment, yet change the limiting fourth-moment sum strictly by an arbitrarily small amount. The modified packets fail the required Hecke law at 2. They are **not** counterexamples among elliptic curves.

Use F40 records/local40 §§2–3 and 5 for the marked symbol grid, nonvanishing, normalization, split integral and Kloosterman bound. For the second curve only modularity, the good-prime Hecke relations, the Euler coefficient bound and the Fricke sign are needed. The F38 tame note §3 Farey edge estimate is recalled below. None of the packet results uses rank equality, base finiteness, a Selmer estimate or the leading formula. Comparing the recovered derivative to $96\Omega R s$ uses order four and finite $s=\#\Sha$ to state the target. This work gives no independent equality to that quantity or positive lower bound on the prime statistic $J$ of F40 Step 20.

## 2. A uniform estimate over all unit classes

For $2\le H<q/14$ define the contrast
\[
 B(x)=\mathbf1_{x=1}-\tfrac17\mathbf1_{\pi x=1}.
\]
Uniformly in $m\in G$ and H, for each $0<\epsilon<1/4$,
\[
 \boxed{\Omega S_q(m)=
    \sum_{\substack{1\le n\le H\\7\nmid n}}\frac{a_n}{n}B([n]m^{-1})
       +O_{E,\epsilon}(H^{-1/2+\epsilon}+q^{-1/4+\epsilon}).}        \tag{1}
\]
The same holds for the second curve with its own coefficients and period. To see the uniformity, use F40 local (3) and the split at $q^{-3/2}$. The direct term for n has multiplier
$\sum_{\pm}(\mathbf1_{q\mid n\pm m}-\tfrac17\mathbf1_{q/7\mid n\pm m})$.
For a unit m the two signs cannot both contribute, and for $7\mid n$ neither contributes. Thus the multiplier is exactly B. At most one positive $n<q/14$ contributes, since two such indices would be equal up to sign modulo $q/7$. Replacing its exponential by one costs $O_E(q^{-1/2})$ by $|a_n|\le2n$. If beyond H, that term costs $O_{E,\epsilon}(H^{-1/2+\epsilon})$ by the divisor bound. Beyond $q/14$, every interval of length $q/7$ meets at most two contributing progressions, with at most two indices in a half-open interval. Their total is bounded by
\[
  \ll_\nu q^{-1/2+\nu}\sum_{k\ge1} k^{-1/2+\nu}e^{-c k/\sqrt q}
  \ll_\nu q^{-1/4+3\nu/2}.
\]
Take $\nu$ sufficiently small. The reflected sums have a unit linear coefficient for **every** m, so the $2\sqrt{7q}$ bound from F40 local §5 applies. Explicitly the lifted stationary condition is $u x^2=v\bmod 7^{\lfloor r/2\rfloor}$ with u a unit, giving at most two roots on units. Their contribution after summation is $O_{E,\epsilon}(q^{-1/4+\epsilon})$ as there. The estimates $|a_n|\le d(n)\sqrt n\le 2n$ suffice at all levels.

## 3. Recovery from a single wild character

Put $h=7^{r-2}$, choose a primitive $7h$-th root $\zeta$ in an algebraic closure of $\mathbf Q_7$ and specify it as the value on 3. The root is the image of the chosen abstract character value in this embedding. Write $P_0=64\cdot7585^3$, prime to 7. The data used are
\[
       P_0D_r(\zeta) \bmod 7^{l_r}\mathbf Z_7[\zeta],
   \qquad l_r=\lceil(1+\epsilon)\log_7 r\rceil .
\]
This is a residue of a specified element, not just the ideal it generates. Let $b_j$ be the coefficients of $D_r$. Since $\zeta^{7h}=1$ the evaluation has integer coefficients
\[
 A_j=P_0\sum_{i=0}^2 b_{j+7hi},\qquad 0\le j<7h.
\]
Each $A_j$ is $O_E(r)$ by the cusp grid and the uniform estimate $|I(a/q)|\ll_E\log(2q)$. Indeed a continued fraction joins infinity to a reduced cusp by $O(\log(2q))$ Farey edges by Fibonacci growth of the denominators. The differentials of the weight-two form are invariant under a subgroup of finite index, so all oriented edges use only finitely many integral values. Centering and the three-term sum preserve the bound.

The relation $\Phi_{7h}(X)=\sum_{i=0}^6 X^{ih}$ leaves the coefficients in the power basis
\[
         A_{j+ih}-A_{j+6h},\qquad 0\le j<h,\quad 0\le i<6 .
\]
This basis is free over $\mathbf Z_7$ because $\Phi_{7h}(1+X)$ is Eisenstein. The residues therefore determine all the displayed differences modulo $7^{l_r}$, and centered lifting determines the actual integers eventually since $7^{l_r}/r\to\infty$. The exact polynomial remainder recovers all complex conjugate evaluations of order $7h$. Their association to characters is fixed by the choice of generator 3. This argument uses $6h$ residue coordinates and does not claim bounded total information as the conductor grows.

Let T be the order-three subgroup of G. Average only characters trivial on T and primitive, dividing by the order $7h$ of the quotient:
\[
 S_q^0(m)=\frac1{7h}\sum_{\substack{\chi\ {\rm primitive}\\ \chi|_T=1}}
         \chi(m)L(E,\bar\chi,1)/\Omega
       =\sum_{t\in T} S_q(mt).
\]
The evaluations just recovered give the left side exactly by division by the corresponding complex Gauss sums, as in F40 local (1). For a nonidentity t choose the lift of order three modulo q, so $t^2+t+1=0\bmod q$. If $[n]=[mt]$ modulo $q/7$, then
$n^2\pm nm+m^2=0\bmod q/7$ for a suitable sign. The integer on the left is positive and at most $(n+m)^2$. Hence $n+m\ge\sqrt{q/7}$. For $1\le m\le q^{1/4}$, $7\nmid m$, take $H=\sqrt{q/7}/2$ in (1). Only $t=1$, $n=m$ can contribute for large q. This proves
\[
 S_q^0(m)=\frac{6a_m}{7m\Omega}+O_{E,\nu}(q^{-1/4+\nu}) .
\]
For $\nu<\delta$ the nearest integer to $mS_q^0(m)/S_q^0(1)$ is therefore $a_m$ simultaneously for $m\le X=\lfloor q^{1/4-\delta}\rfloor$ prime to 7. Indeed the denominator tends to $6/(7\Omega)>0$ and the numerator after subtracting $a_mS_q^0(1)$ is $O_{E,\nu}(m q^{-1/4+\nu})$. The Hecke relation $a_{7n}=-7a_{n/7}$ supplies the other indices. With $A=\sqrt N/(2\pi)$ and $H_n=(2/A)\int_1^\infty(\log v)^4e^{-nv/A}\,dv$ we obtain F40's completed derivative
\[
              C_4=\sum_{n\le X} a_n H_n+O_E(e^{-c_E X}).
\]
The sum uses the recovered integers. The estimate follows by exponential decay of $H_n$. This transfers the finite precision stated above to actual signed archimedean data. A unit-ambiguous 7-adic comparison does not supply the required residue.

## 4. Rigidity of sparse integral multipliers

Let $E'$ be any fixed rational elliptic curve of the same conductor and sign, with normalized symbols and moments distinguished by primes. Suppose at level r that
\[
    D'_r(\chi(3))=U(\chi)D_r(\chi(3))
    \quad\hbox{for every primitive even }\chi,\qquad
    U=\sum_{x\in G}u_x[x]\in\mathbf Z[G].
\]
Here $[x]$ denotes the group-ring basis element. Define
\[
 c_x=u_x-\tfrac17\sum_{y:\pi y=\pi x}u_y,
 \quad \mathcal S=\{\pi x:c_x\ne0\},\qquad t=|\mathcal S|.
\]
Thus $7c_x\in\mathbf Z$, the fiber sums vanish and the primitive evaluations are unchanged. Suppose
\[
                           t\le\sqrt{\log q}/20.                    \tag{2}
\]
I claim for all sufficiently large q, uniformly over such U, the primitive multiplier is a single positive integer.

First $c_x=c_{x^{-1}}$. In fact the split formula at the self-dual height for root number $+1$ pairs $a$ and $-(Na)^{-1}$ with equal values. For either curve the primitive evaluations satisfy
$D_r(\chi(3))=\chi(-N^{-1})D_r(\bar\chi(3))$
since the centering constants disappear. The same factor occurs for both curves. Nonvanishing from F40 Step 23 gives $U(\chi)=U(\bar\chi)$ on the primitive characters. The transform of the contrast vector vanishes on all imprimitive characters by construction. Finite Fourier inversion proves the claimed symmetry, even if the given representative U was not symmetric.

Put $T=\sqrt{\log q}$, $H=e^T$ and $\rho=\Omega/\Omega'>0$. For large q, (1) with $\epsilon=1/8$ has error $O_E(e^{-3T/8})$. Since $S'_q(m)=\sum_x c_x S_q(mx)$, summing (1) and using the vanishing fiber sums gives for every $g\in G$
\[
 \Omega S'_q(g^{-1})=
     c_g+\sum_{\substack{2\le n\le H\\7\nmid n}}\frac{a_n}n c_{[n]g}
     +O_E(t e^{-3T/8}\|c\|_\infty).                              \tag{3}
\]
The factor at most seven for each projected class is absorbed. On the other hand
\[
 \Omega S'_q(g^{-1})=
 \rho\sum_{\substack{1\le n\le H\\7\nmid n}}\frac{a'_n}n B([n]g)
      +O_{E,E'}(e^{-3T/8}).                                      \tag{4}
\]
The right side is uniformly bounded, since at most one index n contributes. The case $t=0$ is impossible eventually by taking $g=1$.

Draw a directed edge $x\to y$ on the t vertices of $\mathcal S$ when $y=\pi([n])x$ for some unit $2\le n\le H$. There is at most one such index per ordered pair. A directed cycle would give an integer between 2 and $H^t\le q^{1/20}$ congruent to $\pm1\bmod q/7$, impossible for large q. Order the vertices so all outgoing edges point to earlier vertices. If $b_i$ is the largest $|c_g|$ on the ith fiber, (3)–(4) and $|a_n|/n\le2$ give
\[
 b_i\le C_{E,E'}+C_E t e^{-3T/8}\|c\|_\infty
                  +2\sum_{j<i}b_j .
\]
Induction bounds the maximum by $3^t$ times the sum of the first two terms. By (2), $3^t t e^{-3T/8}=o(1)$, hence $\|c\|_\infty\ll_{E,E'}3^t$ and the error in (3) is $o(1)$. No a priori size condition on the coefficients was imposed.

At any vertex x with no outgoing edge, choose a lift g with $c_g\ne0$. Equation (3) has main term $c_g$ with $|c_g|\ge1/7$. Equation (4) then requires $x^{-1}=\pi([n])$ for some $1\le n\le H$. Every vertex leads to such a terminal vertex in at most $t-1$ steps. Multiplying the edge labels and terminal integer gives
\[
          x^{-1}=\pi([d]),\qquad 1\le d\le H^t .
\]
Symmetry makes $x^{-1}$ a vertex too. Thus the analogous representative for x has product with d at most $H^{2t}\le q^{1/10}$, again congruent to $\pm1\bmod q/7$. This forces the product to be 1. Therefore $\mathcal S=\{1\}$.

For $g\in\ker\pi$, (3) and (4) now state
$c_g=\rho(\mathbf1_{g=1}-1/7)+o(1)$.
The six nonidentity coefficients must be equal by discreteness, and their difference from $c_1$ is an integer tending to $\rho$. For large q this difference $a=c_1-c_g$ is positive. Hence $U(\chi)=a$ for every primitive character. If primitive products agree, $a^{\#\{\chi\ {\rm primitive}\}}=1$ so $a=1$. The same conclusion holds if the quotient is known to be an algebraic unit at each primitive evaluation.

An infinite sequence of levels satisfying (2) forces $a=\rho$ eventually and $a_n=a'_n$ for all $7\nmid n$, by taking the limit of $S'_q(n)=aS_q(n)$ for fixed n in (1). For completeness, the Euler-factor ratio $L(E,s)/L(E',s)$ is then a quotient of the two local inverse Euler polynomials at 7. The common conductor and sign give invariance of this quotient under $s\mapsto2-s$ by continuation. Any uncanceled zero or pole of this quotient has real part $1/2$ by the good Euler roots. Its reflection has real part $3/2$, impossible. The polynomials thus agree, so all Euler coefficients and completed derivatives agree.

The hypothesis is about the actual primitive contrasts. In particular it allows an arbitrary constant on each fiber of seven lifts at no cost. No passage from a Fitting ideal to a multiplier with the required sparse support is available here.

## 5. Two-sided ambiguity of the relative arithmetic data

The following construction tests exactly which hypotheses in §4 are essential. Fix an integer $R_0\ge3$ and set
\[
 L=2^{3\cdot7^{R_0-1}},\qquad
 V_-(X)=X^{-2}(1-X+X^2-X^3+X^4),\qquad
 V_+(X)=X^{-12}\Phi_{70}(X).
\]
Both are symmetric Laurent polynomials, take the value 1 at 1, have constant coefficient 1 and have respective coefficients $-1,+1$ at $X$ and $X^{-1}$. In fact $\Phi_{70}(X)=\Phi_{10}(X^7)/\Phi_{10}(X)$, and the coefficients of $V_+$ at degrees $0,\ldots,12$ are
\[
          (1,1,1,0,-1,-1,-1,-1,0,0,0,1,1).
\]
For any root $\xi$ of order dividing $3\cdot7^j$ (including order one), both values are real algebraic units with norm 1 to the rationals. Indeed
\[
 V_-(\xi)=\xi^{-2}(1+\xi^5)/(1+\xi),\qquad
 V_+(\xi)=V_-(\xi^7)/V_-(\xi).
\]
For a nontrivial odd-order root, $1+\xi$ is a unit by the geometric identity $(1+\xi)(1+\xi^2+\cdots+\xi^{d-1})=1$ for odd order d. The fifth-power map is a Galois automorphism at these orders. This proves the norm statement, using also that $\xi$ has norm 1. The case $\xi=1$ follows by substitution.

For either choice V multiply the entire group-ring vector of symbols by $V([L])$ at each level, and recenter by subtracting the new coefficient at the identity from every coefficient. Denote the result by $\widetilde D_r$. These operations preserve the following data.

* Every nontrivial character evaluation is multiplied by a real unit $V(\chi(L))$. It therefore has exactly the same principal ideal and all the same finite valuations. Every product over a Galois-stable set of nontrivial characters is unchanged, in particular every relative product used in F40. This uses the norm at the actual order of $\chi(L)$, raised if necessary to the relative field degree.
* All levels through $R_0$ are unchanged, since the order of G at $R_0$ divides the exponent used in L. All Taylor orders in F40 remain unchanged. Indeed before recentering the multiplier has value 1 at each cubic root modulo 7, since $L\equiv\pm1\bmod7$. The recentering polynomial is a constant vector of order at least $7^{r-1}-1$ at these roots, strictly above the propagated orders for $r>R_0$.
* The grid, reflection and $O_E(r)$ coefficient bound persist, uniformly in $R_0$. Projection is compatible with $V([L])$ at all levels and the seven-term inflation sum commutes with multiplication by the reduced multiplier. Thus the F40 two-level projection recurrence persists modulo constant vectors, with its centered constant fixed by the identity coefficient. More explicitly one can multiply the uncentered symbol vectors first. Their projection relation has no constant, so recentering gives precisely the same rule for the new constants.

Write $V(X)=\sum_{j=-J}^J v_j X^j$. Make the corresponding change in the primitive complex values using (1) of F40 local. The resulting moments are
\[
       \widetilde S_q(m)=\sum_{j=-J}^J v_j S_q(m L^j).
\]
For fixed $m$ prime to 7 and fixed L, (1) gives
\[
 \lim_{r\to\infty}\frac{7m\Omega}{6}\widetilde S_q(m)
     =\widetilde a_m
     =a_m+\sum_{j=1}^J v_j L^j a_{m/L^j},                        \tag{5}
\]
where fractional indices contribute zero. Indeed $a_{mL^j}=0$ for $j>0$ by the missing Euler factor at 2. For the inverse index, a positive n with $L^j n\equiv\pm m\bmod q/7$ and $n\le q^{1/3}$ must eventually satisfy $L^j n=m$ as ordinary integers. Use the cutoff $q^{1/3}$ in (1). The same proof is uniform through $m\le q^{1/4-\delta}$ on using $H=q^{1/2}$ and taking r sufficiently large for the fixed L. Hence the integer rounding of F40 still recovers integers through these cutoffs, now the $\widetilde a_m$. The denominator at $m=1$ has the same positive limit. The other indices are supplied by the unchanged relation at 7 since L is a power of 2.

The resulting split-moment sums are
\[
 \widetilde C_4^{\,V}=\sum_{m\ge1}\widetilde a_m H_m
        =C_4+\sum_{j=1}^J v_j L^j \sum_{n\ge1}a_n H_{L^j n}.         \tag{6}
\]
All series converge absolutely. These are also limits of the modified unrounded packet sums of F40 local (5) multiplied by $\Omega$, since (1) bounds every $S_q(m)$ uniformly and the kernel is exponentially decreasing. From
$H_{xn}\le e^{-x(n-1)/A}H_x$ for $x,n\ge1$ and $a_1=1$ one gets
\[
        \widetilde C_4^{\,V}-C_4=(v_1+o(1))L H_L
                     \qquad(R_0\to\infty).
\]
Indeed the tail with $n\ge2$ is dominated by $2\sum_{n\ge2}n e^{-x(n-1)/A}=o(1)$ relative to $H_x$, and the finitely many $j\ge2$ are exponentially smaller even after the powers of L. Positivity of $H_L$ and $L H_L\to0$ prove
\[
             \widetilde C_4^{\,V_-}<C_4<\widetilde C_4^{\,V_+}
\]
for all sufficiently large $R_0$, with differences as small as desired. In particular the strict numerical window on the fourth-moment sum survives once $R_0$ is sufficiently large.

The first discrepancy in the recovered coefficients is $\widetilde a_L=v_1 L$ instead of $a_L=0$. Consequently these are not the primitive packets of a second curve obeying the same Hecke data. They are formal alternatives to the specified relative measurements. Neither vanishing of a lower completed derivative nor the full modular functional equation is inferred for them. The construction locates a concrete obstruction to recovering a signed packet from its ideals, and §4 explains why this particular sparse ambiguity disappears when one requires the genuine analytic local estimates. It does not bound $s$ or supply a relation of the true signed values to the regulator.
