# F41. Independent review and rigidity from a single wild orbit

## 1. Scope of the review

The analytic estimates, integer lifting, two signed examples and sparse rigidity in local41 check on the inherited F40 symbol grid and newform inputs. There are two qualifications about interpretation.

* A preserved product in §5 means a product over a Galois-stable set of characters. The construction changes individual real signs, and does not preserve all products over arbitrary subsets or all absolute values. The two-sided change to the limiting fourth-moment sum has the asserted signs.
* The 7-adic datum of §3 is an **element** in a specified growing ring. A generator up to units is insufficient. The rigidity refinement below uses ordinary global algebraic integrality of a ratio, a stronger condition than integrality just at 7.

Here is a stronger quantitative statement on that same analytic input. Let \(q=7^r,\ h=7^{r-2}\), and \(\zeta\) be a primitive \(7h\)-th root, assigned to 3. Take a second fixed rational elliptic curve of the same conductor and sign as in local41. Suppose
\[
                U=D'_r(\zeta)/D_r(\zeta)
                          \in\mathbf Z[\zeta].
\]
It suffices that for any fixed \(\delta>0\)
\[
        \frac1{6h}\sum_{\sigma:\mathbf Q(\zeta)\hookrightarrow\mathbf C}
                     |\sigma U|^2=O(q^{1/8-\delta}).             \tag{A}
\]
At every sufficiently large such level U is a positive rational integer. If the principal ideals agree then \(U=1\). This needs only the tame-trivial primitive orbit. No integral multiplier on the entire group or knowledge of the other two tame branches is required. A different sufficient condition replaces (A) by a bound \(O(q^{1/8-\delta})\) on the number of projected support classes in that orbit, with no size bound on coefficients. The same proof on the full group improves the support hypothesis in local41 §4 to \(O(q^{1/8-\delta})\). These conditions have not been derived from the product identities alone.

## 2. Checks on the original estimates

For (1) of local41 each of the two residue progressions has spacing \(q/7\), and for a unit m they are disjoint modulo \(q/7\). Thus below \(q/14\) there is at most one contributing positive index, and beyond it the stated half-open interval count applies. The replacement error at the small index is at most a constant times \(q^{-1/2}\) by the elementary bound \(|a_n|/n\le2\). The remaining direct sum costs \(O(q^{-1/4+3\nu/2})\). The reflected Kloosterman bound is uniform because the linear argument remains a unit even if the inverse argument is not. This gives the claimed uniform estimate. For either form the reflection involution is \(a\mapsto-(Na)^{-1}\). At equal sign and conductor its factor cancels from the ratio of the two primitive transforms. There is no nonvanishing requirement on the second packet for that cancellation.

The primitive wild quotient has order \(7h\). Summing the symbols over the three lifts gives \(A_j\) after multiplication by the grid integer. The monic relation \(\sum_{i=0}^6X^{ih}\) is the full minimal polynomial of \(\zeta\) over both \(\mathbf Q\) and \(\mathbf Q_7\), by Eisenstein after translation by 1. Thus reduction modulo \(7^{l_r}\) recovers each of the \(6h\) power-basis coefficients modulo this same rational integer. The logarithmic bound from the continued fraction argument is valid because a modular integral between Farey neighbors is one of finitely many complex values indexed by cosets of the congruence group. Such edge integrals need not be integers. Integrality of the centered combinations uses the separate grid bound. Centered lifting is unique eventually as \(7^{l_r}/r\to\infty\). Labeling the root by the chosen generator is necessary to match evaluations to the correct characters. Primitive-even moments divided by M and then summed over the tame subgroup give exactly the quotient normalization \(1/(7h)\), including the diagonal factor \(6/7\). The two other rotations have no short index by \(n^2\pm nm+m^2\equiv0\bmod q/7\). The integer rounding and tail recovery therefore check.

The graph argument of local41 at its original cutoff also checks. A cycle of at most t edges yields a positive product between 2 and \(H^t\) reducing to \(\pm1\bmod q/7\). This is impossible at the stated parameters. The recursion constant \(3^t\) follows from summing \(2\sum_{j<i}3^{j-1}\). The error remains absorbable since \((\log3)/20<3/8\). The support condition can be greatly weakened as follows.

## 3. Contrast coordinates on one orbit

Let \(G_0=G/T\), where T is the order-three subgroup of local41, and let \(\pi_0:G_0\to\bar G_0\) be reduction to the quotient of order h. Write
\[
             B_0(x)=\mathbf1_{x=1}-\tfrac17\mathbf1_{\pi_0 x=1},
 \qquad S_q^0(m)=\sum_{t\in T}S_q(mt).
\]
The same definitions apply to the second curve. Take the character \(\chi_0\) of \(G_0\) with \(\chi_0(3)=\zeta\). Define the exact contrast by
\[
          c_x=\frac1{7h}\operatorname{Tr}_{\mathbf Q(\zeta)/\mathbf Q}
                              (U\chi_0(x)^{-1}).
\]
By Fourier inversion its evaluations at primitive characters are the conjugates of U, and its imprimitive evaluations vanish. Thus its sums on seven-element fibers vanish, and
\[
             S_q^{0\prime}(m)=\sum_{x\in G_0}c_x S_q^0(mx).
\]
Reflection gives \(c_x=c_{x^{-1}}\). Every trace of an integral element of \(\mathbf Z[\zeta]\) is divisible by h, since the trace on powers \(\zeta^a\) is \(7h\,\mathbf1_{7h\mid a}-h\,\mathbf1_{h\mid a}\) by a geometric sum. Therefore
\[
            7c_x\in\mathbf Z,\qquad
 C_1:=\sum_x |c_x|\le7\sum_x|c_x|^2
       =\frac1h\sum_\sigma|\sigma U|^2.                        \tag{B}
\]
In particular (A) gives \(C_1=O(q^{1/8-\delta})\).

For \(H=\lfloor\sqrt q/10\rfloor\) sum local41 (1) over T. The contrasts add to \(B_0\) because the three tame elements remain distinct after projection to the smaller modulus. Uniformly in \(g\in G_0\) one obtains, with \(\rho=\Omega/\Omega'>0\),
\[
 \sum_{n\le H}^{*}\frac{a_n}{n}c_{[n]g}
  =\rho\sum_{n\le H}^{*}\frac{a'_n}{n} B_0([n]g)
           +O_{E,E',\epsilon}\big((1+C_1)q^{-1/4+\epsilon}\big).    \tag{C}
\]
Indeed this compares the expansions for \(\Omega S_q^{0\prime}(g^{-1})\), and on the left the fiber constants sum to zero. A star omits multiples of seven.

## 4. Truncated Dirichlet inversion

Let \(b_n\) be the Dirichlet inverse of \(a_n\), and \(Y=\lfloor q^{1/4}/4\rfloor\). The inverse local polynomial at a good prime l has coefficients \(1,-a_l,l\) and at a bad prime it has degree at most one. The Euler bounds therefore give \(|b_n|\le d(n)\sqrt n\). Replace g in (C) by \([u]g\), multiply by \(b_u/u\), and sum over \(u\le Y\) prime to 7. The error is
\[
        O_{E,E',\epsilon}\big((1+C_1)q^{-1/8+\epsilon}\big)
\]
after reducing the initial epsilon. Write
\[
  A_d=\sum_{\substack{un=d\\u\le Y,\ n\le H}} b_u a_n,\qquad
  A'_d=\sum_{\substack{un=d\\u\le Y,\ n\le H}} b_u a'_n .
\]
For \(d\le Y\) one has \(A_d=\mathbf1_{d=1}\). For all d, \(|A_d|+|A'_d|\ll_\nu d^{1/2+\nu}\) by the divisor bound. In particular for \(Y<d\le HY\), the coefficients divided by d cost \(O_\epsilon(q^{-1/8+\epsilon})\).

The number of indices up to \(HY<q/14\) in any one projected class of \(\bar G_0\) is bounded by six. Indeed the congruence modulo \(q/7\) permits six possible residues differing by sixth roots of unity. Consequently the tails on the two sides cost \(O_\epsilon((1+C_1)q^{-1/8+\epsilon})\) together. We get
\[
          c_g=\rho\sum_{d\le Y}^{*}\frac{A'_d}{d}B_0([d]g)
                 +O_{E,E',\epsilon}((1+C_1)q^{-1/8+\epsilon}).
                                                               \tag{D}
\]
The main term here is uniformly bounded. In fact at most one index \(d\le Y\) contributes, since two distinct positive ones \(d,d'\) would satisfy either \(d\equiv\pm d'\bmod q/7\) or \(d^2\pm dd'+d'^2\equiv0\bmod q/7\), impossible by size.

Under (A) the error in (D) is \(o(1)\) by (B). Alternatively, with t projected support classes, \(C_1\le7t\|c\|_\infty\). If \(t=O(q^{1/8-\delta})\), take \(\epsilon<\delta\) and absorb the maximum-norm contribution in (D). This gives \(\|c\|_\infty=O(1)\) and again an \(o(1)\) error.

Whenever \(c_g\ne0\), granularity forces \(\pi_0(g^{-1})=\pi_0([d])\) for some \(d\le Y\). Applying the same argument at the inverse yields \(d'\le Y\) with \(dd'\) a sixth root of unity modulo \(q/7\). The positive integer \(u=dd'\le\sqrt q/16\) can be only 1. Indeed \(u^2\pm u+1\) is positive and less than \(q/7\) for large q, and \(-1\bmod q/7\) is too large. Thus all contrast support lies over the identity. For g in its fiber, (D) gives
\[
               c_g=\rho(\mathbf1_{g=1}-1/7)+o(1).
\]
The six nonidentity coefficients coincide eventually. The difference from the identity coefficient is a positive rational number and equals every primitive evaluation by summing a nontrivial character on that fiber. It is a rational algebraic integer, therefore a positive integer, equal to 1 if a unit. This proves the claimed result. Along infinitely many such levels this integer is eventually \(\rho\), and taking fixed m in the wild moments gives equality of coefficients away from 7. The Euler-factor reflection argument in local41 §4 then recovers the factor at 7 too.

For the full-group version of local41 §4 work on G itself, use its given integral multiplier contrast and B, and apply (C)–(D) before summing over T. The projected congruences now permit only the two signs. All estimates and the rigidity conclusion follow with the same larger support threshold.


## 5. What the signed alternatives preserve

I checked \(V_-\) and \(V_+\) by expanding \(\Phi_{10}(X)\) and \(\Phi_{70}(X)\). The latter equals \(\Phi_{10}(X^7)/\Phi_{10}(X)\). Both are reciprocal after centering, have constant term 1 and value 1 at 1, and the indicated coefficients at exponents \(\pm1\) are respectively \(-1,+1\). For each root of order dividing \(3\cdot7^j\) the identity for \(V_-\) is a quotient of two units \(1+\xi^5\) and \(1+\xi\) times a root of unity, treating \(\xi=1\) by evaluation. The two units are conjugate and the phase has norm 1 in the full cyclotomic field. For \(V_+\) take the corresponding quotient at \(\xi^7\) and \(\xi\), with the usual field-degree factor on norms. This verifies every product over a full character orbit, including the primitive products used in F40, as well as all fractional principal ideals. Since each multiplier is real it preserves the reflection identity with its given factor. Multiplying the uncentered vectors commutes with reduction and the inflation sum by transitivity in the group rings. Centering then fixes the new constant by imposing zero identity coefficient. The shape of the recurrence is preserved. Individual centered projection constants need not equal the old ones.

There is a simple explicit sign check. At \(r=R_0+1\), the element L has order 7 in G by \(2^3=8\) and binomial lifting. Choose a primitive character with \(\chi(L)=\xi=e^{2\pi i/7}\). Then
\[
       V_-(\xi)=\frac{\cos(5\pi/7)}{\cos(\pi/7)}<0,\qquad
       V_+(\xi)=1/V_-(\xi)<0 .
\]
So individual real signs after removing the reflection phase do change. Even a single conjugate pair product can change by the square of the multiplier. This does not contradict the full-orbit product statements.

In the limiting coefficient formula, when \(L\) is fixed and \(m\le q^{1/4-\delta}\), all products \(L^j m,\ L^j n\) for \(n\le\sqrt q\) and bounded j are eventually too small for nontrivial congruence aliases modulo \(q/7\). The positive shifts therefore contribute zero by the missing Euler factor at 2. The inverse shifts contribute \(L^j a_{m/L^j}\), with the same exponential tail recovery as in local41, for this fixed L. The order of limits matters. For the leading change in the fourth sum the contribution at \(j=1,n=1\) is \(v_1L H_L\). The remaining terms at \(j=1\) cost \(O(e^{-L/A})\) relative to it, by the exponential comparison in local41. For \(j\ge2\) one can bound \(H_{L^j}/H_L\) directly by \(e^{-(L^j-L)/A}\) in the defining integral, overcoming every fixed power of L. The opposite strict inequalities therefore hold as stated.

There is a limitation to this specific ambiguity construction. If a **fixed** symmetric Laurent polynomial V with integral coefficients and constant coefficient one preserved each sign at all sufficiently high levels with the same L, the numbers \(V(\chi(L))\) would be positive at a dense subset of the unit circle. Indeed the orders of \([L]\) grow as \(7^{r-R_0}\) and primitive characters produce all primitive roots at those orders. Continuity gives \(V\ge0\) everywhere. Its mean is one. Each nonconstant Fourier coefficient has modulus strictly less than one by the triangle inequality, since V is positive on a nonempty arc and the nonconstant phase varies there. Integrality forces every such coefficient to vanish. Thus this class of multipliers cannot simultaneously preserve all individual signs and change the limiting sum. This conclusion assumes a fixed polynomial and the constant coefficient normalization. It does not apply to arbitrary varying units or give the missing estimate (A).

The recovery and stronger rigidity statements concern normalized modular data. They give neither a real regulator identity nor exclusion of a base support prime.
