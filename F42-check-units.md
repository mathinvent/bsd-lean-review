# F42. Review of the first local coefficient and two further jets

## 1. Review of tame42

Throughout take \(D=7585\), \(E:y^2=x^3-Dx\), \(\omega=dx/(2y)\), \(\mathcal O=\mathbf Z[i]\), \(K=\mathbf Q(i)\) with arithmetic Frobenius. Fix \(p\ge2143\), \(\mathfrak p=(\pi)\mid p\), \(k=\mathcal O/\mathfrak p\), \(N=\#k\), and the auxiliary prime hypotheses of tame42. The new results below concern the unweighted function and the *nonconstant* terms of the full sum. Neither proves the required nonzero value at O.

* The conductor generator can be taken to be \(f=(1+i)^3D\). The dyadic part is exactly that of \(y^2=x^3-x\), since \(D\equiv1\bmod16\) is a local fourth power. The primary generator condition of F40, check-units40 §2, has exact conductor exponent three, since \(-1\) is trivial modulo \((1+i)^2\) and nontrivial modulo \((1+i)^3\). At both primes above each of \(5,37,41\) the valuation of D is one, so inertia acts by the faithful order-four twist of the good base curve and contributes conductor exponent one. No other primes enter. The extra residue character modulo \(\mathfrak p\) has independent conductor exactly \(\mathfrak p\).
* For \(\xi(z)=(\wp(z),\wp'(z)/2)\), \([i]\) acts by \((x,y)\mapsto(-x,iy)\). The coordinate \(t=-x/y\) has \(dt=\omega\) at O. At \(-Q_{ub}\), the derivative of \(x^2\) against \(\omega\) is \(-4u^3x(Q_b)y(Q_b)\). Thus the residue of \(H\omega\) is \(u/4\) with positive sign. The pole locations are distinct. Their nonzero residues can repeat.
* Using the ray reciprocity and Robert normalization cited in tame42, \(\ker\epsilon\) selects exactly one representative per unit orbit. On these representatives fixing \(E[\pi]\) means that the \(\mathfrak p\) component is 1. Multiplication of the norm and derivative operators uses each element of the resulting fiber once with its weight. Passing to the twelfth power gives residue divisor \(12(17[O]-\sum_{T\in E[g]}[T])\) for the logarithmic differential, so division by 12 is essential. In the unramified extension used to evaluate the constants their combined residue is fixed by the \(Q_0\)-power map, and their product raised to \(Q_0-1\) is 1 modulo \(t^2\) by \(v_t(p)=N-1\). The minus in the first jet is from \(Q_0-1\equiv-1\).
* For removal of \(g=4+i\), the coefficient at a kernel translate is \(-\psi((g))\epsilon(ga)^{-1}/(4g)=-\epsilon(a)^{-1}/4\). With trace \(-8\) at 17 this gives \(17-\psi((g))=21+i\) of norm 442. Commuting the two traces gives \((17-\psi((g)))C_q=(Nq-\psi(q))C_g\). Both constants are integral at \(\mathfrak p\). Thus \(\overline C_q=0\) independently of any derivative or its class. Scaling the conductor point by \(ub\) with \(b\in\ker\epsilon\) changes H by \(u^{-1}\), so the stated uniformizer adjustment is consistent.
* Translation by \((0,0)\) sends x to \(-D/x\). The duplication equation on the two order-five kernels gives \(5z^2-2Dz+D^2=0\) for \(z=x^2\). Its two roots give \(w=D(6\mp8i)/5\), where \(w=z+D^2/z\), and \(-4(z-D^2/z)(26D-15w)=256D^2\) there. The fixed points \(z=\pm D\) cannot be poles, since at \(D\) one has two-torsion and at \(-D\) the double is \((0,0)\). Poles always have nonzero auxiliary components. Branch points of the order-four quotient likewise have nontrivial stabilizer and hence no auxiliary components. This verifies the orbit size eight and the absence of extra factors in the reduced denominator. In (12) the orbit average is \(-4/8=-1/2\), since \(y/x\) transforms by \(u^{-1}\) and changes sign on negation.
* These checks use the classical CM and ray action inputs of tame42. The calculation through its equation (12) is independent of F41's determinant criterion. That criterion is needed separately to interpret the specialization in terms of Selmer support. Taking the positive outcome of that criterion as a hypothesis for the specialization would be circular.

## 2. A recurrence at the marked point

Write \(X=y/x\), use \(A,B,w_j,b_j\) from tame42 §§5–6 and set \(v_j=w_j-2D\). Then
\[
 X^2=x-D/x,\qquad X^4=w-2D,\qquad dX=(x+D/x)\omega.
\]
Since \(z-D^2/z=X^2(x+D/x)\), the differential descends to the X-line. With \(u=1/X=-t\),
\[
 H_S\omega=X^2\sum_j\frac{b_j}{X^4-v_j}\,dX
           =-\sum_{h\ge0}M_h u^{4h}\,du,\qquad
 M_h=\sum_j b_j v_j^h .
\]
In particular \(M_0=c=H_S(O)\). Each \(b_j^4=W_j^4 v_j\), with \(W_j\in\mathbf F_p^\times\). Since \(N\equiv1\bmod4\), this proves
\[
 M_{Nh+(N-1)/4}=M_h^N,\qquad
 M_{(N^a-1)/4}=c\quad(a\ge0).
\]
Here we used \(c\in k\) from tame42. Forcing any coefficient in this last sequence to be nonzero would suffice. A forced coefficient at another index need not suffice.

## 3. Two exact coefficients of the fixed H

Choose \(R=\xi(\Omega_0/f)\) where \(\Omega_0>0\) generates the real periods for \(\omega\). The cubic has roots \(\sqrt D,0,-\sqrt D\), hence the complete elliptic integral and Gauss arithmetic-geometric mean formula give
\[
 \Omega_0=\int_{\sqrt D}^{\infty}\frac{dx}{\sqrt{x^3-Dx}}
          =\frac{\pi}{D^{1/4}\operatorname{AGM}(\sqrt2,1)}.
\]
This is half the full real period. For \(m=5,9\) define \(C_{m-1}=[z^{m-1}]H(\xi(z))\). Then
\[
 \begin{aligned}
 C_4&=(1-i)J_5,\qquad &J_5&=1825854608343056384000000,\\
 C_8&=(-1+i)J_9,\qquad &J_9&=62387415843962045647764281516991184896000000,\\
 &&\gcd(J_5,J_9)&=37704318976000000=2^{20}5^6 37^2 41^2 .
 \end{aligned}                                                     \tag{1}
\]
These are coefficients of the elliptic function H. They do not give the order of the original complex L-function.

In characteristic zero the elliptic function
\[
 \frac14\sum_{a\in(\mathcal O/(f))^\times}
       \epsilon(a)^{-1}\zeta(z+\Omega_0 a/f)
\]
differs from \(H(\xi(z))\) by a constant. Indeed the sum of the weights is zero, cancelling the quasi-periods of Weierstrass zeta, and the residues agree at every simple pole. Expansion gives
\[
 C_{m-1}=(f/\Omega_0)^m S_m,\qquad
 S_m=\sum_{(\mathfrak a,(f))=1}\psi(\mathfrak a)^{-m}.
\]
The series is absolutely convergent. For each unit orbit of Gaussian generators, the factor from changing a generator to \(u\) times itself is \(u^{1-m}=1\). This gives the sum over nonzero integral ideals with canonical generator \(\psi(\mathfrak a)\). Conjugating the ideals shows \(S_m\) is real.

At every finite place the affine coordinates of every \(Q_b\) are integral. Otherwise the point belongs to the formal group, which contains no torsion of order prime to the residue characteristic. Its order has several distinct prime factors, a contradiction on multiplying out the primary part at that characteristic. By \(\wp(z)=z^{-2}+(D/5)z^2+O(z^6)\), formula (1) of tame42 gives
\[
 C_4=-\sum_b x_b y_b,\qquad C_8=-\sum_b x_b y_b(x_b^2-2D/5),
 \qquad (x_b,y_b)=Q_b .
\]
They are in K by Galois invariance and integral since \(5\mid D\). As \(f^5=(1-i)2^7D^5\) and \(f^9=(-1+i)2^{13}D^9\), it follows that
\(J_m=2^{(3m-1)/2}(D/\Omega_0)^m S_m\) is an ordinary rational integer in both cases.

For rapid evaluation put \(R_f=|f|=2^{3/2}D\), \(a=\pi/R_f\), and extend \(\epsilon\) by zero. For \(m=1,5,9\) define
\[
 T_m(t)=\tfrac14\sum_{w\in\mathbf Z[i]}\epsilon(w)w^m
                       e^{-at|w|^2}
       =\sum_{n\ge1} b_{m,n}e^{-ant},\qquad
 b_{m,n}=\sum_{\substack{N\mathfrak a=n\\(\mathfrak a,(f))=1}}\psi(\mathfrak a)^m .
\]
These coefficients are real and \(S_m=\sum_n b_{m,n}/n^m\) for \(m=5,9\). Poisson summation gives
\[
 T_m(t)=\rho_m t^{-m-1}T_m(1/t),\quad
 \rho_m=\frac{\tau}{R_f}\left(\frac{-iR_f}{\bar f}\right)^m,\quad
 \tau=\sum_{v\bmod f}\epsilon(v)e^{2\pi i\operatorname{Re}(v/f)}.
\]
Indeed the Fourier transform with negative exponential and pairing \(\operatorname{Re}(w\bar\xi)\) is
\((-i)^m(R_f/t)^{m+1}\xi^m e^{-\pi R_f|\xi|^2/t}\) for the weighted Gaussian \(w^m e^{-at|w|^2}\), by differentiation. Dual frequencies for the lattice \(f\mathcal O\) are \(\bar b/\bar f\). Their residue sums are \(\overline{\epsilon(b)}\tau\) by change of variable for a unit and by primitivity for a nonunit. For the latter, the additive character factors through a proper divisor of the modulus, and multiplication by an element in the kernel on which \(\epsilon\) is nontrivial leaves that character fixed. The conjugated remaining series is real. The weight-two Fricke sign of E gives \(\rho_1=1\) as in F37–F38, since \(T_1\) is its CM series on the imaginary axis with \(\sqrt{32D^2}=2R_f\). Thus \(\rho_5=-1,\rho_9=1\) by \((R_f/\bar f)^4=-1\).

Splitting \(a^m\int_0^\infty t^{m-1}T_m(t)\,dt/(m-1)!\) at 1 and inverting on the lower half gives
\[
 S_m=\sum_{n\ge1}\frac{b_{m,n}}{n^m}e^{-an}
 \left(\sum_{j=0}^{m-2}\frac{(an)^j}{j!}
                  +(1+\rho_m)\frac{(an)^{m-1}}{(m-1)!}\right).
                                                               \tag{2}
\]
In particular the transformed integral has power zero on \(t\ge1\), fixing the coefficient of the final term.

The accompanying computation cm-jets42.py uses only integer arithmetic. Here are details for replication.

1. Enumerate generators \(u+iv\) with u odd positive and v even nonnegative, counting the conjugate if \(v>0\). For norm prime to \(2D\), the primary generator is \(\alpha=(-1)^{(u+v-1)/2}(u+iv)\). The quartic twist has \(\psi((\alpha))=\overline{(D/\alpha)_4}\alpha\). Indeed the change of coordinates from \(E_0\) multiplies x and y by \(\delta^2,\delta^3\) with \(\delta^4=D\). The Frobenius ratio \(\delta^{Nq-1}\) at a good prime q acts on that change by the inverse CM unit, and one extends multiplicatively. Quartic reciprocity gives \((D/\alpha)_4=(\alpha/D)_4\) since D is primary and \(D^2\equiv1\bmod8\). For \(\ell=5,37,41\) use \(\iota_\ell=2,6,9\) respectively as square roots of \(-1\). The two prime factors above \(\ell\) contribute in this embedding the symbol
\[
             ((u+\iota_\ell v)/(u-\iota_\ell v))^{(\ell-1)/4}
\]
because the opposite embedding conjugates the unit. The primary sign cancels in this quotient. With \(x=\operatorname{Re}\psi((\alpha))\) compute the real powers by \(a_0=1,a_1=x,a_j=2xa_{j-1}-n a_{j-2}\).
2. For \(L=2\,000\,000\), \(|b_{m,n}|\le2n^{(m+1)/2}\) by counting lattice points on the norm circle. The polynomial in (2) is at most \(2^9 e^{an/2}\) by termwise comparison. As \(a>1/7000\), the discarded tail is bounded by \(2048L^{-1}e^{-L/14000}<10^{-60}\), using \(\sum_{n>L}n^{-2}\le1/L\). The last strict inequality follows already from \(e>2.7\).
3. Store endpoints scaled by \(10^{96}\). Use Machin's formula with 100 terms of the alternating arctangent series, ten simultaneous arithmetic and geometric mean iterations, and integer square-root bounds. Use degrees 31 and 30 for lower and upper bounds on \(e^{-a}\), propagate powers by outward rounding, and bound the positive polynomial separately at each endpoint of a. Reverse the endpoints for negative coefficients. After adding the tail interval and multiplying by the positive prefactor, each final interval contains just one integer. The endpoints in cm-jets42.log give (1).

Since \(t=-x/y=z+O(z^5)\) and the change through degree eight has p-integral coefficients (equivalently integrate the regular formal differential through degree eight), the exact reduction order at O is
\[
 h=\operatorname{ord}_O\overline H=
 \begin{cases}
 4 & p\nmid J_5,\\
 8 & p\mid J_5 .
 \end{cases}                                                     \tag{3}
\]
In fact \(J_5=48425609\,\gcd(J_5,J_9)\), and trial division through the square root proves \(48425609\) prime. This is the only exception to order four in the range. In either case the leading coefficient in t is the reduction of \(C_h\). This proves uniform nonvanishing of one of the first two possible nonconstant terms of the *fixed* function at O.

## 4. Orders of lower weights and fourth Frobenius difference

Work over \(\bar k\). For \(J\subseteq S\) let
\[
 H_J^S(P)=\sum_x W_J(x)H(P+U(x))
\]
with \(H_\varnothing^\varnothing=H\). Thus \(H_S^S=H_S\). For an auxiliary ideal q define
\[
 a_q=\psi(q),\quad e_q=v_{\mathfrak p}(a_q-1)\ge1,\quad
 d_q=N^{e_q}-1,\quad \Delta_q G=G\circ[a_q]-G.
\]
We have \([a_q](t)=t+\beta_q t^{1+d_q}+\cdots\) with \(\beta_q\ne0\). Indeed \([\pi]\) has purely inseparable reduction of degree N at \(\mathfrak p\), by the zero differential and degree p at a split prime, or supersingularity at an inert prime as in F41. Factoring \([a_q-1]\) through \(e_q\) copies of \([\pi]\) and an endomorphism with invertible linear term gives the assertion by the formal addition law. Consequently a term \(b t^j\), \(j\ge1\), contributes first at degree at least \(j+d_q\) under \(\Delta_q\), with coefficient \(bj\beta_q\) at that degree. Constants contribute zero.

For \(q\in S\setminus J\) and \(S'=S\setminus\{q\}\), the trace identity (7) of tame42 with generator \(a_q\) and \(\overline C_q=0\) gives
\[
 H_J^S=\Delta_q H_J^{S'}+
  \sum_{I\subsetneq J}\left(\prod_{b\in J\setminus I}-\lambda_b(a_q)\right)
                  H_I^{S'}\circ[a_q].                               \tag{4}
\]
Indeed the trace omits the identity and sends the remaining coordinates to \(a_q x_b\), so substitution subtracts the indicated \(\lambda_b(a_q)\) from each weight. For the empty weight this yields \(H_\varnothing^S=\prod_q\Delta_q H\). If \(m=\#S\le4\), (3) implies
\[
 \operatorname{ord}_O H_\varnothing^S=h+\sum_q d_q,\qquad
 [t^{h+\sum_q d_q}]H_\varnothing^S=
 h(h-1)\cdots(h-m+1)\,\overline C_h\prod_q\beta_q\ne0.           \tag{5}
\]
In fact \(d_q\equiv-1\bmod p\), so none of the successive leading terms is lost.

For every proper J let \(g=\#S-\#J\). Its order at O is at least four plus the sum of the g smallest \(d_q\) in S. This follows by induction from (4). All the functions are invariant under \(\mu_4\) by simultaneous rotation, so the first possible nonconstant degree is four even for a full weight. The first term of (4) gains \(d_q\) beyond that or beyond the bound for gap \(g-1\), and the remaining terms have gap at least g in the smaller set. Composition by \([a_q]\) preserves order. In particular all proper weights vanish through degree \(N+2\).

Now take \(m=4\). Write \(\sigma\) for coefficientwise Nth power, and \(\ell_q=\lambda_q(\psi(\mathfrak p))\) for the additive character of tame42 §3 applied to the Frobenius generator at \(\mathfrak p\). By CM, \(\sigma\) acts on each \(U_q\) by \(\psi(\mathfrak p)\). Since H is defined over k, \(\sigma^j H_S\) is obtained by changing the weight to \(\prod_q(\lambda_q(x_q)-j\ell_q)\). Taking finite differences of this degree-four polynomial yields
\[
 (\sigma-1)^4 H_S=24\left(\prod_q\ell_q\right)H_\varnothing^S,
 \qquad (\sigma-1)^5 H_S=0.                                      \tag{6}
\]
Thus all coefficients through degree \(N+2\) are in k and independent of the primitive auxiliary generators for fixed H. All coefficients lie in \(\mathbf F_{N^p}\) by \(\sigma^p H_S=H_S\). If every \(\ell_q\ne0\), the first coefficient with nonzero fourth Frobenius difference is at
\(L_0=h+\sum_q d_q\), with
\[
 (\sigma-1)^4 [t^{L_0}]H_S=
 24 h(h-1)(h-2)(h-3)\overline C_h\prod_q(\ell_q\beta_q)\ne0.
\]
This coefficient has exact degree p over k. The same assertions about the first nonzero fourth difference hold for \(H_S\omega/dt\) because its extra factor is over k with constant coefficient 1.

## 5. Auxiliary primes realizing the bound

One can impose both \(e_q=1\) and \(\ell_q\ne0\) at all four primes above two rational primes with invertible point matrix. Here is an existence argument using the full point Kummer image from F41, tame41 §6, independently of any minimality of the Selmer group.

Let \(M=K(E[p])\), containing \(\mu_p\), with \([M:K]\) prime to p. Over M adjoin pth roots of the elements \(\psi(\mathfrak v)\) for the distinct \(\mathfrak v\mid p\). These classes are independent modulo pth powers by valuations above the separate primes, since \(e(M/K)\) at each such prime is prime to p. This is a Galois extension over K whose Galois group over M is a direct sum of copies of the cyclotomic character \(\chi\), since the elements are in K. The point Kummer extension over M has image \(E[p]^4\) on the F41 input. As a \(\operatorname{Gal}(M/K)\)-module it has no constituent \(\chi\) and no trivial constituent. Indeed the full CM Cartan acts by the two nontrivial distinct characters after scalar extension, whose product is \(\chi\). Thus the point and radical extensions are disjoint over M by the absence of a common nonzero quotient. Their compositum is in turn disjoint over M from \(K(E[p^2])\), which is abelian over K and gives a trivial conjugation action, since \(\chi\ne1\) and the modules are semisimple.

In the last extension the scalar \(1+p\) is available by the CM Artin formula with a generator congruent to 1 modulo f and to \(1+p\) modulo \(p^2\). Prescribe it together with a nonzero coordinate for every radical and an arbitrary \(2\times4\) block in the point extension. Chebotarev over K gives infinitely many degree-one primes q for the resulting conjugacy class, because the primes of higher residue degree have density zero. Choosing representatives upstairs realizes the specified blocks. The underlying rational primes split completely in M and can be taken distinct and away from all excluded places. The scalar prescription gives \(\psi(q)\equiv1+p\bmod p^2\) and the same for the conjugate q. Hence \(e_q=1\) at both. Nontrivial radical coordinates mean that none of the \(\psi(\mathfrak v)\) is a pth power modulo q. This is exactly nonzero additive character value since the residue multiplicative group is cyclic. Conjugating the test gives \(\ell_q\ne0\) for both q above the rational prime. Two such rational primes can be given blocks stacking to rank four, as changes of representative act by invertible matrices within each block.

For those choices the explicit nonzero moment in §4 is \(M_N\) when \(h=4\), and \(M_{N+1}\) when \(h=8\). In particular, if \(c=0\) then the order of \(H_S\) is still at most \(4N+4\), despite the much larger degree of its pole divisor. This translates into \(\deg B-1-\deg A\le N+1\) by expansion at infinity. The same construction permits a deficient point matrix, including zero blocks. In that case F41 forces \(c=0\) while (5)–(6) still give the nonzero moment. Thus these bounds alone do not prove the marked specialization. The missing assertion is \(M_0\ne0\) for an invertible pair, equivalently nonzero \(M_{(N^a-1)/4}\) for some a. No inference of full BSD or uniform Selmer minimality follows.

The analytic transformations, integer interval calculation, formal group arguments and simultaneous Chebotarev construction in this note are paper and computational checks, distinct from any Lean verification of specific scalar identities.
