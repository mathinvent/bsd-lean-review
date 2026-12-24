# F43. Four inert rational primes and a cyclic test at one auxiliary split ideal

## 1. Result and hypotheses

Use \(E:y^2=x^3-7585x\), \(K=\mathbf Q(i)\), \(\mathcal O=\mathbf Z[i]\) and the integral basis of four points from F18. For a prime \(p\ge2347\), take \(\mathfrak p=(\pi)\mid p\), \(k=\mathcal O/\mathfrak p\), \(N=|k|\), \(M=K(E[p])\), and let \(\psi\) be the Gaussian Hecke character. Avoid bad primes, 2, 3, 17 and p in every auxiliary choice. Frobenius is arithmetic. The following earlier inputs are used separately.

* F41, tame41 §§2–6 and 9 gives the determinant formula for arbitrary admissible ideals, the criterion for its common scalar, the first local coefficient test and the joint image of the four Kummer classes. Its arithmetic inputs, including those from F40, are retained.
* F42, tame42 §§1–4 gives the fixed function H, the first-coefficient formula and the geometric trace law. The order and formal group calculation for H use F42, check-units42 §§3–4. We take the same conductor generator and parameter \(t=-x/y\). We do not need the simultaneous auxiliary choice of §5 there.

Instead of requiring rational primes splitting completely in M, take four distinct primes
\[
 \ell_j\equiv3\bmod4,\qquad \ell_j\equiv-1\bmod p,\qquad
 v_p(\ell_j+1)=1.                                                    \tag{1}
\]
Each contributes one row of rational point coordinates. Their rational density is \(1/(2p)\). With a further, separately chosen prime ideal b of K of density asymptotic to \(1/p\) among prime ideals, we obtain a normal basis and an exact fourth-coordinate test for both split and inert p. No prime needs to split completely in M over the rationals. This density assertion concerns individual available primes. It gives no least-prime bound and no assertion about the total work of enumerating all translates.

When p is inert, all four shifts at (1) vanish, even for full point rank. Grouping those four factors by an additive linear form as in F42 therefore produces no cyclic shift. The fifth coordinate repairs this obstruction without a fifth derivative. The resulting fourth coordinate still has to be proved nonzero at full rank.

## 2. A tensor with every line sum zero

Take \(q_j=(\ell_j)\), \(S=\{q_1,\ldots,q_4\}\). Inert good rational primes have trace zero by pairing abscissas x and \(-x\). Squaring the rational Frobenius gives \([-\ell_j]\) over \(\mathbf F_{\ell_j^2}\). Thus \(a_j=\psi(q_j)=-\ell_j\equiv1\bmod p\), and \(q_j\) splits completely in \(M/K\). It is admissible for F40–F42, which require splitting over K for the individual ideals. No requirement on residue degree over \(\mathbf Q\) occurs in the norm, residue and local formulas for such ideals. F41's separate two-prime assertion over the rationals is replaced by §3 below.

Write \(G_j=(\mathcal O/q_j)^\times\) and fix nonzero additive characters \(\lambda_j:G_j\to\mathbf F_p\) in the exponent convention of F42. Each kills the rational scalars since \(p\nmid\ell_j-1\). For primitive \(U_j\in E[q_j]\), define the array over an algebraic closure of k by
\[
 T(i_1,i_2,i_3,i_4)
 =\sum_{\lambda_j(x_j)=i_j\ \forall j}
 H\left(\sum_j[x_j]U_j\right).
\]
No pole occurs, by the disjoint conductor component in F42. The same definition applies to any nonempty sublist of S. Its sum along **every coordinate line** is zero. Indeed for the remaining argument P,
\[
 \sum_{x_j\in G_j}H(P+[x_j]U_j)=H([a_j]P)-H(P)                        \tag{2}
\]
by F42, tame42 (7), since the trace multiplier reduces to 1 and its constant to 0. Replacing every remaining \(x_m\) by \(a_j x_m\) preserves each fiber individually because \(a_j\) is rational. Thus the terms cancel, including for one factor with \(P=O\).

The array belongs to the tensor product of the coordinate sum kernels. Equivalently, in
\(\bar k[Y_1,\ldots,Y_4]/(Y_1^p,\ldots,Y_4^p)\) one has
\[
 \mathcal T(Y)=\sum_i T(i)\prod_j(1+Y_j)^{i_j}
     \in (Y_1Y_2Y_3Y_4),\qquad
 [Y_1Y_2Y_3Y_4]\mathcal T=c.                                          \tag{3}
\]
Here c is the specialization of F42, tame42 (4), and exponents are represented by integers from 0 to \(p-1\). Set any one variable equal to zero and use (2), then expand in the monomial basis. This eliminates every polynomial weight omitting a coordinate regardless of its degree. It uses no Selmer dimension or short derivatives. Geometrically \(G_j/\mathbf F_{\ell_j}^\times\) labels the \(\ell_j+1\) lines in \(E[\ell_j]\) over \(\mathbf F_{\ell_j}\). Each weight is constant on the nonzero points of a line. The translates over a line are a cyclic isogeny trace with its identity term removed.

## 3. One rational row per prime

Let \(V_0=E[p]\). For a prime in (1), rational Frobenius g has eigenvalues \(1,-1\) on \(V_0\). Thus \(E(\mathbf F_\ell)/p\) has dimension one over \(\mathbf F_p\). After choosing bases let L have rows given by reduction of the four rational points in these four one-dimensional spaces. In F41 notation,
\[
 D_+(S) D_-(S)=u(S)\det(L)^2,\qquad u(S)\in k^\times.                  \tag{4}
\]
Indeed, represent an unramified rational Kummer class by its Frobenius value v modulo \((g-1)V_0\). Restriction to \(q=(\ell)\) gives \((1+g)v\), twice the plus projection, hence an isomorphism from rational coinvariants onto the plus line. Frobenius exchanges the two CM eigenspaces after scalar extension. A nonzero plus vector therefore has both projections nonzero. For inert p one can also work directly in the single k-line. F41, tame41 §4 identifies the second unramified functional with a nonzero coordinate on the dual projection, using the integral pairing and all multiples of the torsion generator. Consequently each of the two rows at q is a nonzero scalar times the same rational row. The identification of rational coinvariants with the reduction quotient uses good reduction away from p. This proves (4), including cases where a rational row is zero.

Combining (4) with F41, tame41 (8), (11) and F42, tame42 (4) gives
\[
             c\ne0 \quad\Longleftrightarrow\quad
         \det L\ne0\ \text{and}\ \mathrm{Sha}(E/\mathbf Q)[p]=0.         \tag{5}
\]
The first-coefficient comparison has nonzero multiplier of norm 442.

The prime number theorem in progressions gives density \(1/(2p)\) in (1) by removing the congruence modulo \(p^2\). For four independent draws from (1), the limiting probability that L is invertible is \(\prod_{j=1}^4(1-p^{-j})\). Indeed the joint point extension over M has group \(V_0^4\) by F41. Its intersection over M with \(K(E[p^2])\) is trivial, since the latter is abelian over K and \(-1\) in the residual Cartan acts by negation on every quotient of the former. This lets us impose the extra cyclotomic restriction modulo \(p^2\) independently. For each fixed permitted Frobenius in the division field the four point values vary through all of \(V_0^4\) equally often on the coset. Passing to coinvariants gives a uniform row. Rank events are invariant under changing Frobenius representatives, which act by rescaling rows in the chosen coordinates. Chebotarev and the negligible collision probability give the assertion. Full-rank choices exist independently of (5).

## 4. A split ideal carrying a nonzero shift

Write \(h=\operatorname{ord}_O H\), so \(h=4\) except at \(p=48425609\), where \(h=8\), on the F42 inputs. Choose a degree-one prime ideal b above a rational prime \(r\equiv1\bmod p\), put \(a_b=\psi(b)\), and impose
\[
  \alpha=a_b\bmod\mathfrak p,\qquad
  \alpha^{h+1}\ne1,\qquad
  e_b=\lambda_b(\psi(\mathfrak p))\ne0.                               \tag{6}
\]
Here \(\lambda_b:G_b=(\mathcal O/b)^\times\to\mathbf F_p\) is any nonzero additive character. This b is **not** included in the Kolyvagin derivative, and (6) prevents its splitting completely in \(M/K\).

To verify availability, put \(d_0=p-1\) for split p and \(p+1\) for inert p. The full CM Cartan over K has surjective cyclotomic determinant. In its determinant-one subgroup the first projection is cyclic of order \(d_0\), injective there. This is the projection of \(\mathbf F_p^\times\times\mathbf F_p^\times\) with product one, or the subgroup of norm one in \(k^\times\), respectively. There are \(d_0-\gcd(d_0,h+1)\) choices with the required power inequality. Over \(K(\mu_p)\) the extension obtained by adjoining a pth root of \(\psi(\mathfrak p)\) has degree p by the valuation at \(\mathfrak p\) after prime-to-p extension. It is disjoint over \(K(\mu_p)\) from M, of relative order prime to p. A nonzero radical component says precisely that the indicated element is not a pth power modulo b. For rational norm \(r\equiv1\bmod p\) this means \(e_b\ne0\). These choices are conjugation invariant as sets over K. Chebotarev gives density among prime ideals of K
\[
 \frac{1}{p-1}
 \left(1-\frac{\gcd(d_0,h+1)}{d_0}\right)\left(1-\frac1p\right)>0.      \tag{7}
\]
Prime ideals of residue degree two have density zero in this count. No independence between two conjugate b is needed.

For \(U_b\) primitive b-torsion the geometric trace law, proved by comparing residues in F42 before requiring splitting, gives
\[
 \sum_{x_b\in G_b}H(P+[x_b]U_b)
       =\alpha H([a_b]P)-H(P)+C_b.                                   \tag{8}
\]
The constant is integral before reduction by disjoint torsion orders. In particular \(C_b\) is the reduced sum at O. We retain this constant throughout the geometric proof.

## 5. A polynomial with only two possible coefficients on the short-length inputs

Let \(\mathcal L(f)\) sum H evaluated at the translates for \(S\cup\{b\}\), weighted by a polynomial in the additive characters \(X_j=\lambda_j(x_j)\), \(Z=\lambda_b(x_b)\). Write \(d_j=\lambda_b(a_j)\). If \(X_j\) is omitted from f, (2) and substitution at the other factors remove \(q_j\), changing f to
\[
              f(X,Z-d_j)-f(X,Z).                                    \tag{9}
\]
Only Z changes because \(a_j=-\ell_j\) is rational. The remaining distribution after this operation includes b. For a monomial missing m of the four inert coordinates and containing \(Z^u\), iterating (9) kills it if \(u<m\). In particular every monomial of total degree below four is killed. In degree four the only possibilities for survival are \(u=m\) and each of the other \(4-m\) inert exponents equal to one. The m differences replace \(Z^m\) by \((-1)^m m!\prod_{j\ {\rm missing}}d_j\).

For the remaining nonempty sublist T, sum the b coordinate by (8). The constant in (8) contributes zero because the product of the linear weights sums to zero. In the first term substitute \(x_j\mapsto a_b^{-1}x_j\) at all j in T. Every proper weight vanishes by (2). Hence the remaining sum is \((\alpha-1)c_T\), where \(c_T\) is the corresponding full product value for T. When T is empty the remaining sum is instead \(C_b\). In particular
\[
 P(x)=\frac1{24}\mathcal L\!\left(\left(Z+x\sum_jX_j\right)^4\right)
\]
is a polynomial over k with
\[
 \begin{split}
 P(x)&= C_b\prod_j d_j+
  (\alpha-1)\sum_{\varnothing\ne T\subseteq S}
     (-1)^{4-|T|}x^{|T|} c_T\prod_{j\notin T}d_j,\\
 [x^4]P&=(\alpha-1)c.                                                \tag{10}
 \end{split}
\]
All \(c_T\) are fixed by coefficient Frobenius since its translation of weights leaves the full sum unchanged by (2). This uses only geometric distribution. If one further invokes F42, extension §1, the short derivatives give \(c_T=0\) for \(1\le|T|\le3\). Then
\[
                      P(x)=P(0)+(\alpha-1)c\,x^4.                    \tag{11}
\]
The lower-degree terms in (10) are not discarded in the proof of the five-slope construction below.

## 6. The cyclic lift and a nonzero normalizer

Write \(e_j=\lambda_j(\psi(\mathfrak p))\). When p is inert, \(\psi(\mathfrak p)=-p\) and all \(e_j=0\). For a slope x in the prime field put
\[
 A(x)=e_b+x\sum_j e_j,\qquad
 R_i(x;P)=\sum_{Z+x\sum_jX_j=i}
        H\left(P+[x_b]U_b+\sum_j[x_j]U_j\right).
\]
Let \(\sigma\) act by Nth power on coefficients, \(\delta=\sigma-1\). CM reciprocity gives \(\sigma R_i(x;P)=R_{i+A(x)}(x;P)\). At every slope with \(A(x)\ne0\), these functions have coefficients over \(k'=\mathbf F_{N^p}\), and for \(r_x=R_0(x;O)\)
\[
 \delta^{p-5}r_x=A(x)^{-4}P(x),\qquad \delta^{p-4}r_x=0.               \tag{12}
\]
Indeed the binomial coefficient of \(\sigma^j\) in \((\sigma-1)^{p-5}\) is \(\binom{j+4}4\) modulo p for \(0\le j<p\), with the last four entries zero. A summand with label i thus has coefficient \(\binom{i/A(x)+4}4\), whose lower powers vanish on summation by §5. The result lies in k. This proves (12).

For every good slope put \(u_x=[t^{L_0}]R_0(x;P)\) in the formal parameter at O, where \(L_0=h+4(N-1)\). Then
\[
 \operatorname{Tr}_{k'/k}(u_x)
 =(\alpha^{h+1}-1)\,h(h-1)(h-2)(h-3)\,[t^h]H\prod_j\beta_j\ne0,        \tag{13}
\]
where \([a_j]t=t+\beta_jt^N+\cdots\) with \(\beta_j\ne0\) by (1) and F42, check-units42 §4. To prove this, the trace of the whole fiber is the unweighted sum over all translates. Sum first in b by (8). The constant vanishes because \(\prod_j |G_j|\) is divisible by p. Multiplication by \(a_b\) permutes every remaining unweighted coordinate. Hence the sum is
\[
 \alpha H_\varnothing^S([a_b]P)-H_\varnothing^S(P).
\]
The unweighted four-coordinate sum has first exponent \(L_0\) by F42, check-units42 (5), using \(v_{\mathfrak p}(a_j-1)=1\). Multiplication by \(a_b\) on the formal parameter has linear term \(\alpha t\). Thus the new leading coefficient is multiplied by \(\alpha^{L_0+1}-1=\alpha^{h+1}-1\), proving (13). Every earlier coefficient has trace zero. The nonzero trace implies each \(u_x\) generates a normal basis by \(\delta^{p-1}=\operatorname{Tr}\) and nilpotence, as in F42. In particular we may fix \(u=u_0\), independently of the slopes used for extraction.

## 7. Extraction without the constant or short derivatives

There is at most one bad slope by (6). Choose either \(a=0\) or \(a=5\) so that \(a,\ldots,a+4\) are good. Set
\[
 r_*=\sum_{j=0}^4(-1)^j\binom4j A(a+j)^4 r_{a+j}\in k'.
\]
By (10), (12) and fourth finite differences,
\[
 \delta^{p-5} r_*=24(\alpha-1)c,\qquad \delta^{p-4} r_*=0.             \tag{14}
\]
Alternatively, on the short-derivative inputs pick \(x=1\) or 2 with \(A(x)\ne0\). Replacing \(r_*\) by
\[
                 24x^{-4}(A(x)^4r_x-e_b^4 r_0)
\]
gives (14) by (11). Both formulas explicitly cancel the b contribution. A separate proof that \(C_b=0\) allows dropping the \(r_0\) term in this second expression for the purpose of (14), requiring just one slope and no assumption on \(d_j\).

In the basis generated by u, write \(r_*=D(\delta)u\), \(\deg D<p\). Equations (13)–(14) and F42's fourth-coordinate lemma give
\[
 X^4\mid D,\qquad
 [X^4]D=\frac{24(\alpha-1)c}{\operatorname{Tr}(u)}.                   \tag{15}
\]
Thus on all stated inputs, at full L the order in the difference basis is exactly four if and only if \(\mathrm{Sha}[p]=0\). Both the normalizer and the availability of full L have been proved independently of this last assertion. A deficient L forces the same fourth coordinate to vanish by (5) while (13) still holds. Thus no argument based solely on the nonzero trace or density of auxiliary choices proves the required assertion. The point ranks must still be connected to noncancellation by an argument independent of the unknown scalar of F41.

The finite ingredients for formal checking include the fourth finite difference on quartics, reduction to the leading term by five slopes, the two-slope difference in (11), the factor \(\alpha^{L_0+1}=\alpha^{h+1}\) given \(\alpha^{N-1}=1\), and the nilpotent implication in (15). The CM, descent, Kummer-image and density arguments remain paper arguments.
