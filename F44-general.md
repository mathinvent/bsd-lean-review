# F44. A one-sided interpolation bound for all ranks and a finite set of auxiliary twists

## 1. Results and inputs

For a rational elliptic curve with a full Mordell–Weil basis, Steps 26–30 of F43 require alternating arithmetic signs. We give a single positive quadratic form at each sample size. Its analytic part uses Euler values at real arguments from 8/5 to 5/3. No arithmetic order appears in the matrix. The prescribed arithmetic value appears only in the right-hand vector.

* In the marked case we prove the quadratic bound for every size from 8 through 2542 on the F43 exclusion inputs. More precisely, for each size from 8 through 3013 we classify all positive integer order inputs that pass the bound. We use the F38 real enclosures, without central rank equality. The test beyond 2542 in that range still requires the actual order input.
* For general curves full BSD implies uniformly bounded energy at sufficiently large indices. If full BSD fails, the square root of this energy grows at least geometrically. A single cofinal subsequence growing sufficiently slowly would suffice. In the marked case a substantially weaker bound at just two sizes in each of arbitrarily late pairs would give the correct rank and trivial obstruction group, leaving an absolute real comparison.
* Independently, for a fixed conductor and sign we construct a finite set of auxiliary twists that suffices at every sample size. The proof first separates the curves by character averages. The arithmetic version uses the rank-zero results in §7. This removes the need for auxiliary levels tending to infinity in the recovery step. Computing the base obstruction orders remains separate.

Throughout, the marked data are from F18, F37–F38 and F43. We use the Fricke integral of F42 general42 §2. There is no input from the external rank or general finiteness manuscripts.

## 2. A finite minimum with an exact error formula

Use real power series with square-summable coefficients, with norm squared the sum of the coefficient squares. For distinct \(x_i\in(0,1)\), \(1\le i\le m\), let H be such a series, \(h_j=[w^j]H\), and fix real coefficients \(a_0,\ldots,a_k\). Set
\[
 P(w)=\sum_{j=0}^k a_j w^j,\qquad
 K_{ij}=\frac{1}{1-x_ix_j},\qquad
 v_i=\frac{H(x_i)-P(x_i)}{x_i^{k+1}},\qquad
 \mathcal E_m(a)=\sum_{j=0}^k a_j^2+v^{\mathsf T}K^{-1}v .
\]
The kernel series \(1/(1-x_iw)\) represent evaluation. Their first m coefficients form a nonsingular Vandermonde matrix, so their Gram matrix K is positive definite. For a series matching the prescribed coefficients, write \(P+w^{k+1}g\). The evaluation constraints at the nodes say \(g(x_i)=v_i\). Orthogonal projection onto the kernel span gives the solution of smallest norm, with coefficient vector \(K^{-1}v\) in that span. Thus \(\mathcal E_m(a)\) is exactly the minimum squared norm among all matching series. The test \(\mathcal E_m(a)\le C^2\) is equivalent to positive semidefiniteness of
\[
 \begin{pmatrix}K&v\\v^{\mathsf T}&C^2-\sum a_j^2\end{pmatrix}.
\]

Define the finite Blaschke product
\[
 B_m(w)=\prod_i\frac{x_i-w}{1-x_iw},\qquad b_m=B_m(0)=\prod_i x_i .
\]
Let \(J_k\) take the coefficients of degrees 0 through k, with Euclidean norm. The identity we use is
\[
 \boxed{\left|b_m\sqrt{\mathcal E_m(a)}-
 \left\|J_k\left(\frac{b_m}{B_m}(P-H)\right)\right\|\right|\le b_m\|H\|.} \tag{1}
\]
Only the Taylor expansion at zero is taken in the second term.

To prove (1), multiplication by each factor is an isometry on this space. Indeed with unilateral shift S the operators \(xI-S\) and \(I-xS\) give equal norms on every vector by expansion, and the latter is invertible by a geometric series. The range of \(xI-S\) is closed by the lower bound \(1-x\) and its orthogonal complement consists exactly of multiples of \((1,x,x^2,\ldots)\), by the adjoint recurrence. The range of the factor therefore consists of all series vanishing at x. Inductively the range of \(B_m\) consists of all series vanishing at the m nodes. The correction to H has the form \(B_m g\). Its first k+1 required coefficients determine \(J_k(g)=J_k((P-H)/B_m)\) completely, with the rest free. The shortest correction is obtained by zeroing the remaining coefficients. The triangle inequality in both directions gives (1).

## 3. General curves and a single growth condition

Let \(F(z)=A^z\Gamma(1+z)L(E,1+z)\), \(A=\sqrt{N_E}/(2\pi)\), and \(c_j=[z^j]F(z)\). Let \(r\) be the algebraic rank, \(R\) the full regulator, \(t\) the rational torsion order, \(\Omega\) the full real period and \(C_{\rm fin}\) the product of the finite Tamagawa factors. Put \(\Lambda=\Omega C_{\rm fin}R/t^2\). A functional equation sign different from \((-1)^r\) already precludes the requested equality. Otherwise take \(\delta=r\bmod 2\), \(k=(r-\delta)/2\), and
\[
 H(w)=\frac{F(\sqrt w)}{(\sqrt w)^\delta},\qquad
 P_m(w)=\Lambda S_m w^k,\qquad S_m=\#\mathrm{Sha}(E/\mathbf Q)[m!].
\]
Use the corresponding \(\mathcal E_m\). The orders \(S_m\) are determined by finite Kummer data on the stated basis input. H is entire by parity. The F43 nodes are
\[
 x_i=\frac{81(m-1)+19(i-1)}{225(m-1)},\qquad 1\le i\le m,\quad m\ge2 .
\]
Pairing reflected indices and applying the arithmetic and geometric mean inequalities gives
\[
 (2/5)^m\le b_m\le(181/450)^m .                                  \tag{2}
\]
For the lower bound the product of two reflected nodes is minimized at the two endpoints, whose product is \(4/25\). The central singleton, when present, is at least \(2/5\).

For an explicit bound, F42 gives \(\sup_j|c_j|\le4A\). In the Fricke integral write \(h(u)=x\sum_{n\ge1}a_n e^{-nx}\), \(x=e^u/A\). The Euler bound \(|a_n|\le2n\) gives
\[
 \sum_j |c_j|\le 2\int_0^\infty |h(u)|e^{2u}\,du
 \le 4A^2\sum_{n\ge1} n\int_0^\infty x^2e^{-nx}\,dx
 <16A^2.
\]
Thus \(\|H\|^2\le64A^3\).

If full BSD holds, \(S_m\) eventually stabilizes to the true order and H itself is a feasible series, so \(\mathcal E_m\le64A^3\) eventually. If full BSD fails and some \(h_j\ne0\) below k, use the first such j. The coefficient of that degree in the correction in (1) equals \(-h_j\) since \(b_m/B_m\) has constant term one. If every lower coefficient vanishes, the correction vector has norm exactly \(|\Lambda S_m-c_r|\). This is bounded away from zero eventually in the failure case. Indeed the positive integers \(S_m\) either diverge or stabilize, and in the latter case the torsion group is finite because the factorial subgroups are nested and exhaust it. Equality of the stabilized leading term with \(c_r\) would then prove full BSD, since the completion factor equals one at the center. Thus for some fixed \(\eta>0\) every sufficiently large m in the failure case satisfies
\[
 \sqrt{\mathcal E_m}\ge\eta/b_m-\|H\| .
\]
In particular a sufficient and necessary condition is
\[
                    \liminf_{m\to\infty} b_m\sqrt{\mathcal E_m}=0 .     \tag{3}
\]
It suffices that \(\liminf \mathcal E_m^{1/(2m)}<450/181\). The original two alternating comparisons are replaced by a single one-sided inequality allowing exponential growth along just one subsequence. We have not proved this growth bound for all curves.

## 4. The marked finite theorem

Now take \(E:y^2=x^3-7585x\), \(A<7000\), \(c_0=0\), and use the shorter series
\[
 G(w)=F(\sqrt w)/w,\quad P(w)=\Lambda S w,\quad
 \Lambda=4\Omega R,\quad S\in\mathbf Z_{\ge1}.
\]
Here H in §2 is G and \(k=1\). Write \(U_m(S)=b_m\sqrt{\mathcal E_m(S)}\), \(D_m=\sum_i(1/x_i-x_i)\). Since \(B_m'(0)=-b_m D_m\), (1) gives
\[
 \left|U_m(S)-\sqrt{c_2^2+(c_4-\Lambda S+D_m c_2)^2}\right|
 \le 91000 b_m.                                                    \tag{4}
\]
To verify the constant, on \(0\le u\le10\) one has \(e^u |h(u)|\le2A\) by the hyperbolic sine bound in F42. On the tail, \(x\ge e^{10}/A>3\), so \(|h(u)|\le 2xe^{-x}/(1-e^{-x})^2<3xe^{-x}\). Therefore
\[
 \int_{10}^\infty e^u|h(u)|du \le 3A\int_3^\infty xe^{-x}dx=12Ae^{-3}< A.
\]
It follows that \(\sum |c_j|<42A\), so \(\|G\|^2<4\cdot42\cdot7000^2<91000^2\). We also have \(0<D_m<3m\).

**Finite theorem.** On the marked enclosures from F38 Steps 16–18,
\[
 \boxed{8\le m\le3013,\ S\ge1\text{ integral}
      \quad\Longrightarrow\quad
      (\mathcal E_m(S)\le10^{10}\ \Longleftrightarrow\ S=1).}       \tag{5}
\]
Indeed \(|c_2|, |c_4-\Lambda|<10^{-1203}\) and \(\Lambda>5905/24>246\), taking account of factorials. For \(S=1\), the shorter correction in (1) has norm bounded above by
\[
    (2+3m)10^{-1203}(5/2)^m<1.
\]
The last inequality follows from \(9041\cdot5^{3013}<2^{3013}10^{1203}\). Hence \(\sqrt{\mathcal E_m(1)}<91001\). For \(S\ge2\) the absolute value of the second entry in (4) exceeds 245 throughout this range. A pass would force that entry to have absolute value at most \(191000 b_m\), whereas
\[
              200000\,(181/450)^8<244.
\]
This proves (5). In particular, with \(S_m=\prod_{p\le m}\#\mathrm{Sha}(E/\mathbf Q)[p]\), the bound holds for all \(8\le m\le2542\) on the F43 exclusions. For \(2543\le m\le3013\), (5) classifies the possible input but supplies no missing prime exclusion. The finite proof used no 3013-dimensional numerical matrix inversion and no exact central order.

## 5. A fixed absolute tolerance and a control using two sizes

Retain the first-layer orders \(S_m\) and let \(n=\lfloor3m/2\rfloor\). Under the same marked data, a cofinal set of pairs with
\[
                    U_m(S_m)\le245,\qquad U_n(S_n)\le245          \tag{6}
\]
would imply \(c_2=0\) and triviality of the entire obstruction group. In fact \(D_m/m\) converges by Riemann sums to a strictly positive constant d. If \(c_2\ne0\), (4) and the pair bounds imply
\[
 S_m/m\longrightarrow dc_2/\Lambda,\qquad
 S_n/n\longrightarrow dc_2/\Lambda
\]
along the pairs. A negative limit is impossible. A positive one gives \(S_n/S_m\to3/2\), impossible because each ratio is an integer. Thus \(c_2=0\). Now \(S_m\ge2\) would imply \(|c_4-\Lambda S_m|>245\) with a fixed positive margin by the real enclosures. Since \(b_m\to0\), (4) and (6) exclude this on all large successful pairs. Monotonicity forces \(S_m=1\) everywhere. Every nonzero torsion class would give a nonzero class of some prime order, so the group vanishes. Conversely, under these two conclusions (4) gives \(U_m(S_m)\to |c_4-\Lambda|<10^{-1203}\), so (6) holds eventually. A fixed tolerance cannot prove this last limit equals zero.

The sharper single-subsequence condition (3) also works here with the first-layer orders and the shortened G. In that case (4) directly forces \(c_2=0\) and the limit of \(\Lambda S_m\) along the subsequence equals \(c_4\). Thus \(S_m=1\) for all m and \(c_4=\Lambda\). This condition, or an independent way to establish the same exact comparison, remains open.

## 6. Rational error control

For the equispaced nodes above, perturb each sample and the single prescribed coefficient by at most \(128^{-m}\). The square root of the energy changes by at most
\[
                128^{-m}\left(1+2\cdot3^{k+1}103^{m-1}\right).     \tag{7}
\]
To see this, the changed residual data have maximum absolute value at most \(2\cdot3^{k+1}128^{-m}\). A Lagrange polynomial through those values has coefficient 2-norm at most its coefficient 1-norm, bounded by the maximum perturbation times
\[
 \sum_i\prod_{j\ne i}\frac{1+x_j}{|x_i-x_j|}
 \le\frac{(2(1+4/9)(m-1)/(19/225))^{m-1}}{(m-1)!}
 <103^{m-1}.
\]
The factorial bound uses \(e<3\). Attach the changed low coefficient and this shifted polynomial to a minimizer and reverse the roles. This proves (7), which tends to zero at every fixed rank. In the marked shortened case it is less than one for every \(m\ge2\). The margins in (5) absorb this error in either direction, using \(191001<200000\) in the reverse direction. Thus the classified pass or failure is unchanged even when rational sample and prescribed-coefficient enclosures are used at this precision. The matrix K itself is rational. The Fricke truncations of F42 and the full regulator inputs allow arbitrary such enclosures at each fixed m. Exact stabilization of the arithmetic inequalities does not follow from their computability.

## 7. A fixed finite set of auxiliary twists

### 7.1. Separation at one scale

Fix a list of h rational elliptic curves \(E_i\) of conductor N and sign \(\epsilon\), one per distinct newform. A full such list is finite by modularity and finite dimensionality. One may use a sublist containing the curve under study. Set \(N_0=\operatorname{lcm}(8,N)\) and take squarefree \(d\equiv1\bmod N_0\) of sign \(\epsilon\) with \(X/2\le |d|\le5X/2\). Then \(\chi_d(-N)=\epsilon\), so the twists all have sign plus. Denote the column of central values by \(l_d=(L(E_i\otimes\chi_d,1))_i\). Fix any \(\gamma>0\).

**Claim.** At every sufficiently large X, some h of these columns form a matrix T with
\[
        \max_{i,j}|T_{ij}|\le X^\gamma,\qquad \|T^{-1}\|\ll 1.    \tag{8}
\]
The constants may depend on the list and \(\gamma\). This bounds the inverse, without asserting a uniform condition number.

For each i and \(j\ne i\), choose distinct good primes \(\ell_{ij}\nmid N_0\) with \(a_i(\ell_{ij})\ne a_j(\ell_{ij})\), by strong multiplicity one. Use the smooth weight \(\Phi\) in F43 local43 §1 and set
\[
 W_i(d)=\prod_{j\ne i}
   \left(\chi_d(\ell_{ij})-\frac{a_j(\ell_{ij})}{\ell_{ij}+1}
                                  \chi_d(\ell_{ij})^2\right).
\]
The matrix Z with entries \(X^{-1}\sum_d (l_d)_k\Phi(|d|/X)W_i(d)\) in row k and column i converges to the diagonal matrix given by
\[
 B_k\prod_{j\ne i}\beta_{k,\ell_{ij}}\,
        \frac{a_k(\ell_{ij})-a_j(\ell_{ij})}{\ell_{ij}+1},
 \qquad
 \beta_{k,\ell}=\frac{\ell^2(\ell+1)}
 {\ell^2(\ell+1)+(\ell+1)^2-a_k(\ell)^2}.                        \tag{9}
\]
Here \(B_k\ne0\) is the main constant without a character insertion. This uses [Radziwiłł–Soundararajan, Proposition 2 and §10](https://arxiv.org/pdf/1403.7067#page=7), with \(\kappa=\epsilon,\ a=v=1\). The unmodified product is nonzero, including the fixed bad factors and the symmetric-square value. As in F43 local43 §4 the ratio of odd to even parts of \(1/(1-a_k(\ell)x+\ell x^2)\) at \(x=1/\ell\) is \(a_k(\ell)/(\ell+1)\). With the squarefree density, a square insertion contributes \(\beta_{k,\ell}\) and a single one contributes this times the ratio. Multiplication over distinct primes gives (9). For \(k\ne i\) the factor \(j=k\) vanishes, while no diagonal factor vanishes.

Delete every d for which \(\|l_d\|_\infty>X^\gamma\). The remaining matrix \(Z'\) has the same limit. Indeed
\(\sum_d\|l_d\|^2\ll_\nu X^{1+\nu}\) for each \(\nu>0\), by the quadratic large-sieve proof of F43 local43 §3 using [Heath-Brown's inequality in Soundararajan–Young, Theorem 2.4](https://arxiv.org/pdf/0907.4747#page=4). The Fricke split uses the factor \(e^{-n/(A|d|)}\) and the conductor \(Nd^2\). For odd N split \(n=2^a ht^2\), \(a=0,1\), h odd squarefree. Since \(d\equiv1\bmod 8\), \(\chi_d(2)=1\) and \(\chi_d(h)=(h/|d|)\) also for negative d by reciprocity. At fixed t the coefficient square sum up to \(X\log^2 X\) is \(O_\nu(X^\nu/t^2)\) by the divisor bound. Partial summation, the dyadic maximal inequality of F43 and the sieve over odd squarefree h and \(|d|\) yield norm \(O_\nu(X^{1/2+\nu}/t)\). Summation over t gives the stated bound upon relabeling \(\nu\). Consequently \(\sum_{\rm deleted}\|l_d\|\ll_\nu X^{1+\nu-\gamma}=o(X)\) for \(\nu<\gamma\). The weights are uniformly bounded.

Choose T of maximum absolute determinant among retained columns. It is invertible because \(Z'\) is eventually invertible. For every retained column l, each component of \(T^{-1}l\) has absolute value at most one by Cramer's rule and maximality. Thus \(T^{-1}Z'\) is bounded. As \(Z'^{-1}\) is bounded, this proves (8).

### 7.2. Finite Selmer orders and recovery despite inaccurate columns

For a fixed target E belonging to one of the listed isogeny classes, denote its quadratic twist by \(E_d\), with real Néron period \(\Omega_d\), Tamagawa product \(C_d\) and torsion order \(t_d\). Use two low-rank inputs for these twists. At a nonzero central value assume rank zero, finiteness and the exact leading formula. At a zero central value assume positive \(p^\infty\)-Selmer corank for every p. For CM twists these follow from [Burungale–Flach, Corollary 8](https://arxiv.org/pdf/2206.09874#page=7) with isogeny invariance and [Burungale–Tian](https://annals.math.princeton.edu/2026/203-1/p01). For the non-CM arithmetic extension these remain stated inputs. One possible source is analytic rank-zero finiteness together with the corank-zero part of the [October 2026 low-corank manuscript](https://github.com/openai/math/tree/main/preprints/Exact-Birch-Swinnerton-Dyer-Formula-from-Low-Selmer-Corank-October-7-2026), which is not reverified here.

Set \(b=\lceil X^{1/4+\gamma}\rceil,\ M=\operatorname{lcm}(1,\ldots,b)\) and
\[
 Z_d^*=\frac{\#\mathrm{Sel}_M(E_d/\mathbf Q)}{\#E_d(\mathbf Q)[M]},
 \qquad Y_d=\frac{\Omega_d C_d}{t_d^2}Z_d^*\mathbf1_{Z_d^*<b^2}.
\]
On every retained column \(Y_d=L(E_d,1)\) eventually. For a zero central value positive Selmer corank at each prime gives \(Z_d^*\ge M>b^2\) by F43 local43 §2. For a nonzero value the Kummer quotient counts the subgroup killed by M. The exponent squared divides the order by the alternating perfect pairing. A group of order below \(b^2\) is therefore captured entirely. The torsion \(t_d\) is bounded since it maps to torsion on E over quadratic extensions, of bounded height and degree. Also \(\Omega_d\gg_E |d|^{-1/2}\). At primes of \(2N\) the twist is locally a square. At other primes the unit twists preserve good reduction and twisting at an odd good prime dividing d gives discriminant valuation six, hence a minimal equation. Thus the global rational differential scaling besides \(1/\sqrt{|d|}\) is a unit at every finite place. The real integration cycle depends only on the sign. Since \(C_d\ge1\), a retained nonzero value gives order \(O_E(X^{1/2+\gamma})<b^2\) for large X.

Let \(\mathbf f(w)\) be the column of analytic samples H from §3 for the reference list. For T as in (8) one has the exact recovery
\[
 H_E(w)=(Y_{d_1},\ldots,Y_{d_h})T^{-1}\mathbf f(w).
\]
For the marked shortening divide both sides by w. The analytic reference list includes the target newform. This is an identification result, without an assertion that computing the already specified Euler series becomes faster.

The target's index can even be recovered without selecting good columns. For any vector u, (9) and the bounded weights imply
\(\sum_{\rm retained}|u^{\mathsf T}l_d|\gg X\|u\|\) from the lower bound for \(\|u^{\mathsf T}Z'\|\). On deleted columns the corresponding sum is \(o(X)\|u\|\). Hence the target coordinate vector is the unique minimizer of
\[
                     \sum_d |Y_d-z^{\mathsf T}l_d|,\qquad z\in\mathbf R^h.
\]
The increase on retained columns for any nonzero perturbation u dominates the maximum decrease on all others by the reverse triangle inequality. Even arbitrary errors on deleted entries are allowed. The same conclusion holds for any fixed linear combination observed exactly on the retained columns. For a target from the finite list one can simply compare the h objective values.

A single sufficiently large X suffices for every sample size m in §§2–6. No effective first X or fixed universal auxiliary level is supplied. The base arithmetic orders are independent inputs and their growth is still unresolved.
