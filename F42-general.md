# F42. Localization of the possible exceptional zeros and finite tests for the exact formula

## 1. Results and scope

On the inherited marked inputs the completed function has **exactly four zeros with multiplicity** inside the disc of radius \(1/\sqrt{200}\) about the center. All four lie inside the much smaller disc of radius \(1.5\cdot10^{-603}\). There is a double zero at the center at least. Either all four coincide there or the two remaining zeros form a simple, symmetric pair on just one of the axes. The pair is not excluded here.

For every elliptic curve over the rationals, a different argument reduces the strong BSD assertion to the conjunction of a finite rank and basis check, a finite list of real identities, and first-layer Selmer checks at the primes above a computable bound. The finite checks incorporate all the effects of arbitrary finite or infinite groups at the smaller primes. The resulting procedure can exhibit a finite witness for **every failure** of strong BSD, including a group smaller than the one suggested by a numerical formula. It needs no prior rank, basis, finiteness or analytic order. It need not terminate when the conjecture holds. It is a method of reducing the comparison to one fixed finite arithmetic value and the large-prime condition, not a proof of either remaining comparison. Section 6 records a smaller version for the marked curve.

No result below imports the December rank-equality or finiteness claims. For comparison, the [19 December rank manuscript](https://github.com/openai/math/blob/main/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/README.md) would already supply the marked order on the F18 rank input if imported. Its general conclusion does not determine the leading coefficient. No peer-review or formal-replay conclusion about that manuscript is needed here.

## 2. Uniform analytic bounds and the marked zero discs

For a rational elliptic curve of conductor \(N\) and sign \(\epsilon\), write
\[
 A=\sqrt N/(2\pi),\qquad F(z)=A^z\Gamma(1+z)L(E,1+z),\qquad c_j=[z^j]F(z).
\]
Thus \(c_j=F^{(j)}(0)/j!\). By modularity and the Fricke equation, with \(x=e^u/A\),
\[
 c_j=\frac{1+\epsilon(-1)^j}{j!}
        \int_0^\infty u^j\,x\sum_{n\ge1} a_n e^{-nx}\,du,
 \qquad \boxed{|c_j|\le 4A\quad(j\ge0)}.                    \tag{1}
\]
Indeed the Euler bounds give \(|a_n|\le d(n)\sqrt n\le 2n\), and
\[
 \sum_{n\ge1} n e^{-nx}=(2\sinh(x/2))^{-2}\le x^{-2}.
\]
Thus the integrand before the \(u^j\) weight is bounded in absolute value by \(2 A e^{-u}\). This also proves (1) by integration. Truncation of the Euler coefficients after n, using \(e^{-kx}\le e^{-n/(2A)}e^{-kx/2}\) for \(k>n\), costs at most \(16A e^{-n/(2A)}\) simultaneously for every j. This is linear input in the desired number of accuracy bits for fixed E. It uses the Fricke formula directly, unlike the F41 Euler-logarithm recurrence. For fixed n and j the remaining integrals are computable by elementary quadrature on compact intervals, with a tail given by (1)'s exponential majorant times the polynomial weight. Positive lower and upper period bounds are computable by the substitutions of the F41 general review §5. Neither step assumes an order of vanishing.

For the marked curve \(E:y^2=x^3-7585x\) use the F18 sign and conductor, the F11 exact central vanishing as used in F18 Step 10, and the F38 Steps 16–18 real enclosures. In particular
\[
 A<7000,\quad c_0=0,\quad |c_2|<5\cdot 10^{-1204},
 \qquad c_4>(5905-10^{-1203})/24>246 .
\]
The powers of ten in these bounds use derivatives divided by the appropriate factorials. Set \(w=z^2\) and write \(F(z)=z^2 G(w)\). For \(|w|\le 1/200\) evenness and (1) give
\[
 G(w)=c_2+c_4 w +w^2 H(w),\qquad
           |H(w)|\le 28000/(1-1/200)<28200 .
\]
For each of \(a=1/200,\  (9/4)10^{-1206}\) one has
\[
 5\cdot 10^{-1204}+28200a^2<246 a.
\]
On \(|w|=a\) apply Rouché to \(c_4 w\). There is exactly one root counted with multiplicity inside either circle. The same root \(\alpha\) lies inside both and is simple and real by conjugation. Since \(c_4+\alpha H(\alpha)>0\),
\[
              \alpha=-\frac{c_2}{c_4+\alpha H(\alpha)} .
\]
Thus \(c_2<0\) gives two simple real displaced zeros of F. A positive \(c_2\) gives two simple imaginary displaced zeros. A zero \(c_2\) gives a fourth-order central zero. These alternatives are exhaustive, and the claimed gap in radius follows by square roots. The completion factors are nonzero and holomorphic throughout this disc. In particular the critical-line assertion alone would not exclude the positive-\(c_2\) alternative.

There is an absolutely convergent expression for the signed displacement which uses no division by \(c_2\). With \(a=1/200\), let \(V(w)=(G(w)-c_4w)/(c_4w)\). On \(|w|=a\), the displayed bounds give \(|V|<3/5\). Integrating \(wG'(w)/G(w)\), the residue theorem and integration by parts give
\[
 \alpha=-\sum_{k\ge1}\frac{(-1)^{k+1}}k\,[w^{-1}] V(w)^k .
                                                               \tag{2}
\]
Indeed \(G'/G=1/w+(\log(1+V))'\) in a neighborhood of the circle, with the logarithm defined by its convergent series. The discarded tail after K is bounded by \(a(3/5)^{K+1}/((K+1)(1-3/5))\). In each term only coefficients of V from exponent \(-1\) through \(k-2\) occur. The displacement is not determined to be zero by the smallness of any finite truncation.

## 3. A uniform effective bound on the possible arithmetic side

In this and the next two sections return to an arbitrary fixed rational elliptic curve. Write \(t=\#E(\mathbf Q)_{\rm tors}\), C for the finite Tamagawa product, \(\Omega\) for the full period and \(R\) for the regulator with the canonical abscissa height \(q=2\widehat h\) and half-polarization. Set
\[
   a_j^*=\frac{t^2 c_j}{\Omega C},\qquad
   d=\dim_{\mathbf F_2}\mathrm{Sel}_2(E/\mathbf Q)
                       -\dim_{\mathbf F_2}E(\mathbf Q)[2].
\]
The rank r satisfies \(r\le d\) by Kummer. Choose a rational \(U>1+4At^2/(\Omega C)\), so \(|a_j^*|< U-1\) for all j.

There is an effective rational \(\delta>0\) such that every nontorsion point has \(q(P)\ge\delta\). For clarity, a computable bound \(|h(2P)-4h(P)|\le C_0\) for the logarithmic naïve abscissa height follows from the homogeneous integral duplication forms. Upper bounds follow from their coefficients. Homogeneous Bézout identities for the two dehomogenizations give a fixed common-divisor bound at primitive coordinates and a positive computable lower bound on the maximum norm on the real unit square boundary. Telescoping gives \(|h-q|\le C_0/3\) uniformly. Enumerate points of \(h(P)\le 1+C_0/3\), enlarging to a computable integer multiplicative cutoff. Torsion is decidable by the rational torsion bound or good reduction at two distinct primes. For each other point compute q by doubling with error \((C_0/3)4^{-n}\) until the lower endpoint is positive. A rational lower bound for this finite list and 1 suffices. This proof uses positivity of the height on the free quotient.

Put
\[
 \gamma=\min(1,\delta(3/4)^d),\qquad
 \eta=\gamma^d,\qquad H=(1+d/4)U/\eta .
\]
Every independent tuple has Gram determinant at least \(\eta\), including the empty tuple with determinant one. Moreover
\[
           R\le U\quad\Longrightarrow\quad
      \text{there is a basis with all }q(P_i)\le H.              \tag{3}
\]
For either claim, in the lattice in question take a shortest vector of length l, primitive by minimality. Project the lattice orthogonally off it. A nonzero projected vector lifts after integral adjustment to a vector of squared length at most its own squared length plus \(l^2/4\), so the new minimum squared is at least \(3l^2/4\). The projection is a lattice because the shortest vector extends to an integral basis. Iterating gives an orthogonalized basis with each squared length at least \(\gamma\). Their product is the Gram determinant. If the product is at most U, each squared length is at most \(U/\eta\). Lifting the basis vectors with nearest-integer adjustments in reverse order of the earlier orthogonal directions adds at most \(d U/(4\eta)\) to each squared length. This proves (3). Apply the lower-bound argument to the lattice generated by a tuple for the first claim. These arguments include rank zero.

Choose an integer \(B>U/\eta\) and put \(b=\lfloor\sqrt B\rfloor\). The exact BSD equality plus finiteness would imply
\[
                R\,\#\Sha=a_r^*<U-1,\qquad \#\Sha < B.           \tag{4}
\]
This size estimate is a necessary condition under the conjecture. It is not used to bound the actual order unconditionally. Under finiteness the perfect alternating pairing on the Tate–Shafarevich group of an elliptic curve implies a square order. Thus (4) would exclude support at every prime \(p>b\).

## 4. One first-layer Selmer group fixes the rank or refutes the proposed formula

Choose any single prime \(q_0>b\), and put
\[
 j=\dim_{\mathbf F_{q_0}}\mathrm{Sel}_{q_0}
       -\dim_{\mathbf F_{q_0}}E(\mathbf Q)[q_0].
\]
If \(j>d\), report failure. Otherwise form the following finite search, denoted by T.

Enumerate the finite list of rational points of naïve height up to an integral multiplicative cutoff above \(\exp(H+C_0/3)\). Among j-tuples check both requirements.

1. The tuple is independent modulo \(q_0\) and modulo every prime \(p\le b\) **in the free quotient**. At a prime l test all nonzero vectors of coefficients modulo l. For each such combination, subtract every rational torsion point in turn and test whether the difference lies in \([l]E(\mathbf Q)\) by taking the finite algebraic fiber of \([l]\) and checking for a rational point. Reject if any such test gives divisibility.
2. Compute its regulator with a rational upper enclosure of excess less than \(1/2\). Require this upper endpoint to be at most U. The precision is fixed so no comparison of equal computable reals is required.

A success unconditionally certifies the actual rank \(r=j\) and the full basis. Indeed the Selmer dimension bounds r above by j. Independence modulo \(q_0\) gives rank at least j. The index I in the free lattice satisfies \(I^2\eta\le I^2 R\le U\), so \(I<\sqrt B\), but no prime at most b divides I by the other independence tests. Hence \(I=1\). In the opposite direction if full BSD holds, the absence of \(q_0\)-torsion in \(\Sha\) from (4) gives \(j=r\), and (3) gives a tuple passing both tests. Its true regulator is below \(U-1\), leaving the required margin. Therefore a negative search is a finite refutation of the formula. This is a conditional implication, not a report of an observed refutation. The argument neither presupposes a basis nor needs a solution of rank equality to certify the result of a successful search.

An alternative finite calculation uses any independent j-tuple P. Write \(I\) for the index of its span in the saturated lattice and \(R_{\rm sat}\) for the latter's Gram determinant in a basis. Let \(A_m\) be the image of the span in the free quotient modulo m and \(d_m=m^j/\#A_m\). Smith normal form gives \(d_m=\prod_{i=1}^j\gcd(e_i,m)\), where the invariant factors \(e_i\) have product I. Kummer gives the exact identity
\[
 \boxed{\frac{\mathrm{Reg}(P)\,\#\mathrm{Sel}_m}
                   {m^j\#E(\mathbf Q)[m]\,d_m^2}
  = R_{\rm sat}(I/d_m)^2 m^{r-j}\#\Sha[m].}                     \tag{5}
\]
The right side is at least \(\eta m\) at every subrank. Thus for \(m>B\) a left side below U certifies full rank even when the tuple index is unknown. At full rank for \(I\mid m\) the value is exactly \(R\#\Sha[m]\). This gives a way to remove the saturation index with finite divisibility data.

## 5. Replacing the varying Selmer query and reducing the universal assertion to finite witnesses of failure

If T succeeds, keep the certified rank j and regulator R. For each \(p\le b\) take the smallest k with \(p^k>B\). Compute
\[
 s_p'=\frac{\#\mathrm{Sel}_{p^k}}{p^{kj}\#E(\mathbf Q)[p^k]},
                  \qquad S=\prod_{p\le b}s_p'.
\]
Reject if \(S\ge B\). In these computations \(p^k\le pB\le B^{3/2}\). Every finite-level order used here is available in principle by ordinary effective descent. To specify that input, see [Bruin, Poonen and Stoll, *Generalized explicit descent and its application to curves of genus 3*, introduction](https://math.mit.edu/~poonen/papers/genus3.pdf). Equivalently one can work with the finite étale module of m-torsion and enumerate cocycles unramified outside \(mN\) and infinity. Indeed a cocycle together with the torsion action factors through the finite affine group of the module, giving a degree bound for the corresponding Galois extension. The extension for such an unramified cocycle is unramified outside the indicated set. An effective discriminant bound follows from the local different upper bound \(e-1+e v_p(e)\) in a totally ramified extension of degree e over the unramified part, obtained using the Eisenstein derivative. Hermite–Minkowski enumeration and finite group cohomology then give all candidates. At a good prime outside that set the local condition is the unramified subgroup by reduction, finite-field Kummer theory and Lang's theorem. At the remaining finite or real places, local triviality of the image is solvability of the coboundary condition on the elliptic curve over the finite splitting extension, expressible over the completion and decidable by the usual local-field decision procedures. This gives no feasible running-time bound.

If \(S<B\), it is unconditionally the order of the sum of **all** the primary groups at \(p\le b\). Indeed \(s_p'=\#\Sha[p^k]\) by Kummer, and any element of order at least \(p^k\) in the p-primary subgroup would already contribute a cyclic subgroup of cardinality \(p^k>B\) to that count. Thus arguments about alternating pairing or finiteness of the whole group are unnecessary in this direction.

After these initial finite tests the exact criterion for strong BSD is the following pair of assertions.
\[
 \begin{array}{ll}
 \mathrm{(A)} & a_i^*=0\ (0\le i<j),\qquad a_j^*= R S,\\
 \mathrm{(P)} & \dim_{\mathbf F_p}\mathrm{Sel}_p
                 =j+\dim_{\mathbf F_p}E(\mathbf Q)[p]
                         \quad\text{for every prime }p>b .
 \end{array}                                                     \tag{6}
\]
For necessity use (4), the finite-group square order, and the normalization of the first nonzero coefficient. For sufficiency, (P) excludes any remaining primary support by Kummer and torsion of the group, giving finiteness with exact order S. Since \(RS>0\), (A) gives analytic order j and the correct first nonzero coefficient. Again the analytic completion has value one as a multiplier at the center. This proves the equivalence including equivalence with the F41 limit-one assertion on its hypotheses.

The threshold for (P) and the fixed arithmetic comparison in (A) are determined in finite time. No support bound is inferred from (A). The alternative of a higher-prime obstruction would falsify (P) even with (A) true. Conversely full rank and the right group order alone do not imply (A). The only infinite arithmetic input after the initial tests consists of **first-layer** dimension equalities. When only single-prime orders may be consulted, the oracle for a growing factorial level in F41 is no longer needed to test the conjecture.

More explicitly, at stage n check (P) for primes at most n, and enclose every residual in (A) by a rational interval of width at most \(2^{-n}\). Reject if any interval excludes zero or any finite check fails. Every rejection is sound. If the formula is false, the initial finite tests fail, a specific prime violates (P), or a specific residual in (A) is nonzero and eventually resolved. Hence the failure set is recursively enumerable, including when the analytic order is smaller than the rank and also when the arithmetic group is smaller than a proposed analytic integer. Quantifying over integral Weierstrass models and stages gives a universal predicate with decidable finite instances. This is not a decision procedure for truth.

One can also construct a converging sequence with a rate on all that remains after (P). For example put
\[
 H_n=\mathbf1_{\text{(P) through } n}
      \bigg(1+\sum_{i<j}|a_i^*|+|a_j^*-RS|\bigg)^{-1}.
\]
Use zero on a failed initial search. When (P) is false the sequence is eventually zero. Otherwise its finite input is fixed, and replacing the sum by a nonnegative approximation with absolute error at most \(2^{-n}\) changes the score by at most \(2^{-n}\). Thus deciding that its limit is one requires no growing higher-power Selmer data. It would still require both (A) and (P).

## 6. Marked constants and a separate weaker sufficient arithmetic estimate

When a full basis and regulator are independently known, one can use \(R\) directly in (4). The marked inputs give
\[
 \frac{4A t^2}{\Omega C R}
       =\frac{96A}{D_4}< \frac{96\cdot7000}{5905}<114.
\]
Even **without** the comparison of the fourth derivative to \(D_4\), full BSD would force a square order below 114 and no prime support above 10. With the earlier small-prime exclusions this means triviality. In this direction there is no proof of the bound for the actual group. The F38 window is far stronger on the analytic coefficient once its order is known.

Conversely an upper bound
\[
 \#\mathrm{Sel}_p
          \le \frac{96A}{D_4}\,p^4\#E(\mathbf Q)[p]
                   \quad (p\ge 2143)                              \tag{7}
\]
would give the marked support exclusion by the simple fact that the quotient by \(p^4\#E(\mathbf Q)[p]\) is a power of p. There is an alternative **averaged** formulation if one uses the running union of support. Let \(n(p)=\#\Sha[p]\), \(H=96A/D_4\) and \(S(X)=\prod_{2143\le p\le X}n(p)\). The estimate \(\liminf_{X\to\infty}X^{-1}\int_1^X S(u)\,du\le H\) would force \(n(p)=1\) throughout by persistence. In fact this estimate is equivalent to empty support in the indicated range, since \(H>1\) here. Neither (7) nor the averaged estimate has been established. They cannot be inferred by applying the estimate for a Taylor coefficient to a Selmer number.

For this curve, with the earlier exclusions, the separate conditions (A) and (P) in (6) reduce to
\[
       c_2=0,\qquad 24 c_4=D_4,\qquad
       \mathrm{Sel}_p\text{ of dimension four at every }p\ge2143.
\]
The disc result addresses the first, the signed fourth moment addresses the second and F41's first-order unit test addresses the third. No condition here is used to prove either of the others.

## 7. Formal targets and review boundary

The two Rouché inequalities are rational, as are the bound \(28000/(1-1/200)<28200\) and the marked estimate \(96\cdot7000/5905<114\). The projection step uses \(a+b\ge l^2\), \(b\le l^2/4\), giving \(a\ge 3l^2/4\). The minimum rank argument uses \(I^2\eta\le U,\ U<\eta B\), forcing \(I^2<B\), and \(p^k>B>S\), excluding \(p^k\mid s_p'\) for \(0<s_p'\le S\). The arithmetic, geometry, analytic continuation, Rouché argument and effectiveness discussion are paper deductions. They require additional formalization beyond any scalar checks.

The normalization of the Gram determinant uses full canonical abscissa height throughout. Regulator upper bounds use a strict spare unit to make the finite decision possible. Perfect alternating pairing is used only under the conjectural finite-order hypothesis in the forward implication limiting primes by \(\sqrt B\). In the reverse implication finiteness is proved directly from the successful finite and first-layer tests. No success of the real identities is inferred from their reported numerical precision.
