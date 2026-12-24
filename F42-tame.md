# F42. A fixed rational function for the first local coefficient

## 1. Scope

Use the notation and arithmetic Frobenius convention of F40, tame40 §§2–4 and F41, tame41 §§1 and 9. Put
\[
 D=7585,\quad E:y^2=x^3-Dx,\quad K=\mathbf Q(i),\quad
 \mathcal O=\mathbf Z[i],\quad g=4+i.
\]
For \(p\ge2143\) fix \(\mathfrak p=(\pi)\mid p\), \(k=\mathcal O/\mathfrak p\), \(N=|k|\), and \(F=K(E[\pi])\). Let S be a **nonempty** set of auxiliary prime ideals as in F40 at precision one, each split completely in \(F(\mu_p)\), away from the bad primes, 6, 17 and p. The main application is the four ideals above the two rational primes in F41 Step 9. Write \(r=\prod_{q\in S}q\).

Here is an exact calculation of the F41 local test. It removes the dependence of the rational function on p, the auxiliary primes and the smoothing ideal. It also proves uniform nonvanishing of a rational function with nonzero residues at pairwise distinct poles. **Its value at the origin remains a separate problem.** We reduce that problem to divisibility by one fixed quadratic polynomial. No assumption on the Selmer dimension, order of the L-function, finiteness or leading formula is used in the calculation.

## 2. The fixed function and its poles

Use the Hecke character \(\psi\) of E over K with \(\psi((a))=\epsilon(a)a\) on principal ideals prime to the conductor \(\mathfrak f=(f)\). Thus \(\epsilon:(\mathcal O/\mathfrak f)^\times\to\mu_4\) is primitive and \(\epsilon(u)=u^{-1}\) on units u. Write
\[
 B_0=\ker\epsilon,\qquad Q_b=[b]R\quad(b\in B_0)
\]
for a fixed primitive conductor point R. We can choose the complex period lattice \(\Omega_0\mathcal O\) for \(dx/(2y)\) and \(R=\xi(\Omega_0/f)\), with \(\xi(z)=(\wp(z),\wp'(z)/2)\). This lattice generator need not be the full real period of BSD. Use [Rubin, §§5, 7, in particular Corollaries 5.16, 5.20 and Theorems 7.4, 7.13](https://swc-math.github.io/notes/files/99RubinCM.pdf#page=20). By the conductor calculation in the F40 units review §2 and the quartic twist at 5, \(1+i\) and both primes above 5 divide \(\mathfrak f\). For 5 one can see this separately at each prime by the total ramification of the fourth root of D over the good base curve \(y^2=x^3-x\). The conductor of F is exactly \(\mathfrak f\mathfrak p\). Indeed the Artin character on \(E[\pi]\) is \(\epsilon(a)a\bmod\mathfrak p\). The two factors have coprime conductors, the first retains its conductor since reduction is injective on \(\mu_4\), and the second is the nontrivial full residue character.

Define a function on E by
\[
 H(P)=-\sum_{b\in B_0}
          \frac{x(Q_b)y(Q_b)}{x(P)^2-x(Q_b)^2},\qquad H(O)=0 .          \tag{1}
\]
It belongs to \(K(x^2)\). Indeed \(B_0\) represents the unit orbits exactly once, and Frobenius acts on primitive conductor torsion by the multipliers \(\epsilon(a)a\bmod \mathfrak f\) in \(B_0\). These permute the summands. For \(a\in(\mathcal O/\mathfrak f)^\times\) let \(Q_a=[a]R\). The only poles are \(-Q_a\), all simple, with residues for \(H\,dx/(2y)\)
\[
                     \epsilon(a)^{-1}/4.                               \tag{2}
\]
Indeed write \(a=u b\), \(u\in\mu_4\), \(b\in B_0\), then \(x(Q_a)=u^2 x(Q_b)\), \(y(Q_a)=u y(Q_b)\), and the derivative of \(x^2\) with respect to the invariant differential is \(4xy\). Neither coordinate vanishes on primitive conductor points. All these assertions about the poles persist in characteristic p by good reduction and injectivity on torsion of order prime to p. In particular (1) does not vanish identically at any coefficient prime.

One additional nonvanishing statement holds over characteristic zero. With \(z\) the uniformizing parameter at O,
\[
 H(\xi(z))=c_4 z^4+O(z^8),\qquad
 c_4=-\sum_{b\in B_0}x(Q_b)y(Q_b)
     =(f/\Omega_0)^5\sum_{(\mathfrak a,\mathfrak f)=1}\psi(\mathfrak a)^{-5}\ne0.
                                                                    \tag{3}
\]
The sum runs over nonzero integral ideals. To check it, \(-xy=-\wp'''/24=\sum_{\omega\in\Omega_0\mathcal O}(z+\omega)^{-5}\). Summing the lattice series at the \(Q_b\) amounts to summing over nonzero Gaussian integers prime to \(\mathfrak f\) with \(\epsilon=1\). Exactly one generator per ideal satisfies that normalization, namely its Hecke value. The Euler product converges absolutely with nonzero factors since \(|\psi(\mathfrak a)|=\sqrt{N\mathfrak a}\). This is a weight-five value, **not** the fourth derivative of the original L-function. It need not remain nonzero modulo every p.

## 3. The first jet and the ray representatives

For each \(q\in S\) choose the same generator \(\tau_q\) as in F40 of the degree-p cyclic field \(K(q)/K\). Write \(\lambda_q:(\mathcal O/q)^\times\to\mathbf F_p\) for the quotient map under arithmetic Artin, with exponent measured in that generator. This symbol in this note is a character on residue classes. For \(x=(x_q)\in G=\prod_{q\in S}(\mathcal O/q)^\times\) let
\[
 W_J(x)=\prod_{q\in J}\lambda_q(x_q),\quad J\subseteq S,\qquad
 U(x)=\sum_{q\in S}[x_q]U_q,
\]
where each \(U_q\) is primitive q-torsion. The value for the empty product is one. All the \(\lambda_q\) kill \(\mu_4\).

We first take R, \(V\in E[\pi]\) and the \(U_q\) to be the CRT components of the primitive \(\mathfrak f\mathfrak p r\)-torsion point used in the Robert value, after scaling its lattice to that of E. The extension to other primitive choices is given in §4. Put \(t=-x(V)/y(V)\) and \(Q_0\) equal to the residue size at the chosen completion of \(F(S)\) as in F41. For a unit v there, set \(j(v)=(v^{Q_0-1}-1)/t\bmod t\). Under the chosen normalization I obtain
\[
 \boxed{\quad
 j(\alpha_r^{D_S})=-(21+i)\sum_{x\in G} W_S(x)\,H(U(x))\quad}            \tag{4}
\]
in the residue field, extending it if necessary. Values on the right are reduced at a prime above \(\mathfrak p\). The scalar has norm 442, so does not affect nonvanishing. A change of the uniformizer by a local unit rescales the left side by the inverse residue of that unit. The right side with fixed H and any independent primitive choices tests the same zero condition.

Here are the details. For the standard Robert normalization use its twelfth power, the theta function of ideal \((g)\), as explained in [Bley and Hofer, §2.1](https://www.math.lmu.de/~bley/ImagSolRank2.pdf#page=4) and [Rubin, §7.1 and Lemma 7.10](https://swc-math.github.io/notes/files/99RubinCM.pdf#page=32). Equivalently use the product formula for the twelfth power. In the coordinate normalization here it is
\[
 \Theta_g(P)=g^{-12}\Delta^{16}
       \prod_{T\in E[g]\setminus\{O\}}(x(P)-x(T))^{-6}.
\]
Its divisor is \(12(17[O]-\sum_{T\in E[g]}[T])\), and \(\Theta_g\) is invariant under \(\mu_4\). Put \(\Gamma_g=(1/12)d\log\Theta_g/(dx/(2y))\), so \(\Gamma_g([u]P)=u^{-1}\Gamma_g(P)\). All units and differentiations here can be handled after the twelfth power since \(p\nmid12\).

The ray class group at \(\mathfrak f\mathfrak p r\) is the product of the three types of residue groups modulo simultaneous units. Each class has exactly one representative with component \(b\in B_0\) at \(\mathfrak f\), since \(\epsilon\) restricted to the units is inverted identity. In such representatives the classes fixing F have component 1 at \(\mathfrak p\), and their remaining components are the arbitrary \(x\in G\). Their restrictions to the added cyclic fields have exponents \(\lambda_q(x_q)\). By the ray action on theta values (Rubin, Theorem 7.4), the base norm followed by the derivatives therefore gives, after the twelfth power, the product of
\[
                   \Theta_g(V+Q_b+U(x))
\]
over b and x, with exponents lifting \(W_S(x)\) modulo p. There is **no multiplicity factor** from adjoining the full ray field. The norm sums each member of the kernel once, and the derivative assigns its exponent to the corresponding full coset.

More generally, for \(J\subset S\) including the empty subset, use the derivative only at J and the full group norm operator on the degree-p factors in \(S\setminus J\), giving exponents \(W_J\) on precisely the same b and x. Denote the resulting unit by \(v_J\), with \(v_S=\alpha_r^{D_S}\). At the chosen prime the field generated by the prime-to-p torsion in the formula is unramified, \(v_t(p)=N-1\ge2\), and all the values \(\Theta_g(Q_b+U(x))\) are units. The last assertion follows by the displayed product and the disjoint orders. The formal expansion at V multiplies each such constant by
\[
                 1+12 t\,\Gamma_g(Q_b+U(x))\pmod{t^2}.
\]
In the combined product of constants the residue lies in the field of size \(Q_0\), since it equals the reduction of \(v_J^{12}\). Raising that product to \(Q_0-1\) gives 1 modulo \(t^2\) because the constants are unramified. It would be incorrect to require this of each separate factor. As \(Q_0-1=-1\) in the residue field, division by 12 now gives
\[
              j(v_J)=-\sum_x W_J(x)\sum_{b\in B_0}\Gamma_g(Q_b+U(x)).
                                                                    \tag{5}
\]

## 4. Removing the smoothing and auxiliary choices

In (5), replacing \(x\) by \(u^{-1}x\) for each \(u\in\mu_4\) and averaging allows us to replace the inner sum by
\[
 M(P)=\tfrac14\sum_{a\in(\mathcal O/\mathfrak f)^\times}
                  \epsilon(a)^{-1}\Gamma_g(P+Q_a),\qquad P=U(x).
\]
Indeed \(\Gamma_g(Q_b+[u^{-1}]P)=u\Gamma_g(Q_{ub}+P)\), and \(\epsilon(ub)^{-1}=u\). This averaging is needed because the individual b-sum need not be invariant under rotations of P.

On the curve, over characteristic zero,
\[
                 M(P)=17H(P)-\psi((g))H([g]P)+M(O).                \tag{6}
\]
To verify it compare principal parts using (2). The zeros at the identity in the theta divisor supply 17 times the residue in (2) before subtracting the kernel. At \([g]P=-Q_{ga}\) the second term contributes residue \(-\psi((g))\epsilon(ga)^{-1}/(4g)=-\epsilon(a)^{-1}/4\), accounting exactly for all translates of the kernel. All poles are simple and the remaining constant is determined at O. These identities reduce at the required good primes and \(M(O)\) is integral there. The point count in F40 gives \(\operatorname{Tr}\psi((g))=-8\), so among the associates of \(4+i\) the value is \(-4-i\). Consequently \(17-\psi((g))=21+i\). The constant in (6) has zero contribution to every weighted sum modulo p. For nonempty J each nontrivial homomorphism here from the multiplicative residue group to \(\mathbf F_p\) sums to zero because p is odd. For empty J use \(p\mid |G|\).

Here is a direct geometric proof of the vanishing of the lower weights, avoiding the need to assume any global derivative vanishes. If \(q=(a)\) is any of the auxiliary prime ideals, then for some constant \(C_q\)
\[
              \sum_{T\in E[q]}H(P+T)=\psi(q)H([a]P)+C_q.           \tag{7}
\]
At \([a]P=-Q_{ab}\), the residue on the left is \(\epsilon(b)^{-1}/4\), equal to \(\psi(q)\epsilon(ab)^{-1}/(4a)\). Thus the difference is constant by (2). Evaluating at O gives the p-integrality of this constant. The same identity and integrality hold for the ideal \((g)\) with constant \(C_g\).

The two translations summed over the q-kernel and g-kernel commute. Applying (7) in the two orders, using that multiplication by one generator permutes the other's kernel, gives
\[
       (17-\psi((g)))C_q=(Nq-\psi(q))C_g .
\]
The left multiplier is a unit at p and the right multiplier vanishes modulo \(\mathfrak p\) by simultaneous splitting in the division and cyclotomic fields. Therefore **every auxiliary constant is zero after reduction**, including when no other weights are present. This argument is independent of the value of \(L(E,1)\).

For clarity put \(A_J^S=\sum_{x\in G}W_J(x)H(U(x))\), including \(A_{\varnothing}^{\varnothing}=H(O)=0\). If \(J\subsetneq S\), take \(q=(a)\in S\setminus J\), \(S'=S\setminus\{q\}\). Sum first in the q-coordinate using (7), omitting the identity point. Since \(\psi(q)\equiv1\), the result is the weighted sum of \(H([a]P)-H(P)\) on \(S'\). Replace each remaining coordinate in the first term by \(a^{-1}x_b\), expanding the weights as products of \(\lambda_b(x_b)-\lambda_b(a)\). Thus
\[
 A_J^S=\sum_{I\subsetneq J}\left(\prod_{b\in J\setminus I} -\lambda_b(a)\right)A_I^{S'} .
\]
All the subsets I here are proper in \(S'\), and when J is empty the sum is empty. This proves \(A_J^S=0\) for every proper J by induction on \(|S|\). Finally apply the same translation to the full weight in (6) with multiplier g. All lower weights vanish, leaving
\[
                       -j(v_S)=(17-\psi((g)))A_S^S,
\]
as claimed in (4). In particular one can scale each \(U_q\) independently by any nonzero residue class. The induced translation of the linear weights only contributes lower sums.

Finally R may be fixed once for every S and p. If the CRT component used in (5) is \(R'=[u b]R\) with \(u\in\mu_4\), \(b\in B_0\), (1) changes by the multiplier \(u^{-1}\). Formula (4) with this fixed R therefore includes that known factor \(u^{-1}\) on the right if \(R'\ne R\). Equivalently choose the uniformizer \(u^{-1}t\) to obtain (4) exactly. In particular the zero test is independent of all these choices. The full scalar \(A_S^S\) belongs to k. Frobenius over k permutes each auxiliary torsion generator through a scalar unit, and the translation argument just proved shows that \(A_S^S\) is unchanged.

## 5. Uniform nonvanishing as a function, and the exceptional specialization

On the reduction of E define the rational function
\[
              H_S(P)=\sum_{x\in G}W_S(x) H(P+U(x)),\qquad
              c=H_S(O).
\]
Its coefficients may be in an extension of k. The support of its polar divisor is **exactly**
\[
  -Q_a-U(x)\quad
     (a\in(\mathcal O/\mathfrak f)^\times,\ W_S(x)\ne0).
\]
Indeed all points are distinct by the direct decomposition of the torsion and the corresponding residues are \(\epsilon(a)^{-1}W_S(x)/4\ne0\). In particular the function is uniformly nonzero, without any assumption on the point matrix, and the degree of its polar divisor is
\[
          n=\#(\mathcal O/\mathfrak f)^\times
                        \prod_{q\in S}(Nq-1)(1-1/p).
\]
Since scaling x by a unit in \(\mu_4\) preserves every weight, \(H_S(P)=h_S(z)\) with \(z=x(P)^2\).

For any prime ideal \(\mathfrak l\mid\mathfrak f\), the function \(\sum_{T\in E[\mathfrak l]}H(P+T)\) is constant. In (2) possible residues combine over the fibers of reduction from the units modulo \(\mathfrak f\) to those modulo \(\mathfrak f/\mathfrak l\). Every fiber sum is zero since the character is primitive and so is nontrivial on the kernel. This is first an identity in characteristic zero and then an identity in characteristic p, with an integral constant obtained at O since the conductor has several prime factors. Thus
\[
                \sum_{T\in E[\mathfrak l]} H_S(P+T)=0.               \tag{8}
\]
In particular translation by \((0,0)\) gives \(h_S(D^2/z)=-h_S(z)\). At either of the primes \((2\pm i)\) above 5, all four nonzero kernel points form one unit orbit. At each such point \([2]P=[\mp i]P\) so
\[
 x([2]P)=\frac{(x(P)^2+D)^2}{4x(P)(x(P)^2-D)}=-x(P).
\]
Consequently their two values of z are distinct and satisfy \(5z^2-2Dz+D^2=0\), that is \(z_\pm=D(1\pm2i)/5\). Equation (8) yields
\[
              c=h_S(\infty)=-4 h_S(z_+)=-4h_S(z_-).                 \tag{9}
\]
All these evaluations are regular since every pole has a nonzero auxiliary component.

Write \(w=z+D^2/z\). The anti-involution above yields the unique reduced presentation
\[
             h_S(z)=(z-D^2/z)\frac{A(w)}{B(w)}
\]
with monic B. Indeed dividing by the displayed anti-invariant factor leaves an invariant function, hence a rational function of w. Neither \(z=D\) nor \(z=-D\) is a pole. These values are fixed by the involution, so the quotient is regular there since the numerator vanishes and the dividing factor has simple zeros. At infinity regularity gives \(\deg A<\deg B\) and \([w^{\deg B-1}]A=c\). The maps from the pole points to z and then w are unramified there and of degrees four and two, respectively, so B is squarefree of degree \(n/8\).

Set \(q_0(w)=5w^2-12Dw+20D^2\). Its two roots \(w_\pm=D(6\mp8i)/5\) are the images of \(z_\pm\) and are not roots of B. Since
\[
     -4(z_\pm-D^2/z_\pm)(26D-15w_\pm)=256D^2,
\]
equation (9) is the fixed congruence
\[
      256D^2 A(w)\equiv c(26D-15w) B(w)\pmod{q_0(w)}.
\]
In particular
\[
     \boxed{j(\alpha_r^{D_S})\ne0
             \quad\Longleftrightarrow\quad q_0(w)\nmid A(w).}         \tag{10}
\]
An equivalent obstruction is that the degree of A drops by at least one from its maximum. The fixed quadratic is separable for all coefficient primes here. The equivalence requires only the displayed finite field calculations and not the F41 determinant comparison.

Uniform nonvanishing **as a function** does not imply the required specialization or nondivisibility. For instance a low-rank point matrix forces a zero specialization by F41 while all the poles above remain. Thus a proof of nonvanishing at a full-rank pair must use arithmetic information beyond these disjoint poles. Equation (10) places the missing calculation entirely in prime-to-p torsion and a polynomial of fixed degree for the test, although A and B still grow with the auxiliary product. No bound on their leading residue has been deduced from the point determinant.

## 6. A sum of nonzero residues and a determinant

Put \(d_B=n/8\) and write the distinct roots of B as \(w_j\). At one pole \(P_j=-Q_{a_j}-U(x^{(j)})\) above \(w_j\), define \(r(P)=y(P)/x(P)\). Write \(b_j=A(w_j)/B'(w_j)\). Then
\[
 b_j=\epsilon(a_j)^{-1}W_S(x^{(j)}) r(P_j),
 \qquad b_j^4=W_S(x^{(j)})^4(w_j-2D)\ne0 .                       \tag{11}
\]
Indeed \(dw/(dx/(2y))=4(z-D^2/z)y/x\) and the residue of \(H_S\,dx/(2y)\) there is \(\epsilon(a_j)^{-1}W_S(x^{(j)})/4\). The second formula follows from \(r^2=x-D/x\). This also yields a polynomial check
\[
 B\ \mid\ A^{4(p-1)}-(w-2D)^{p-1}(B')^{4(p-1)}
\]
since each nonzero weight is in the prime field.

Taking partial fractions and summing over all eight poles per value of w gives
\[
  c=\sum_{j=1}^{d_B} b_j
    =-\frac12 \sum_{b\in B_0}\sum_{x\in G}W_S(x)
                      \frac{y(Q_b+U(x))}{x(Q_b+U(x))}.              \tag{12}
\]
In this formula \(x(\cdot)\) is the abscissa, distinct from the tuple variable x. For the second equality, summing (11) over all poles first gives a factor \(1/8\). The minus sign arises from the negative point. For \(a=u b\), simultaneously replacing x by \(u x\) yields four equal sums since \(r([u]P)=u^{-1}r(P)\) and \(\epsilon(ub)^{-1}=u\). Terms of zero weight can be added back without singularities since the conductor component precludes two-torsion.

For \(m_h=\sum_j b_j w_j^h\) one has the uniform determinant identity
\[
 \det (m_{v+w})_{0\le v,w<d_B}
      =\prod_j b_j\prod_{j<l}(w_j-w_l)^2\ne0.
\]
Indeed the matrix is a Vandermonde matrix times the diagonal matrix of the residues times the transpose of the Vandermonde matrix. This proves nondegeneracy of the entire moment pairing. It does not imply \(m_0\ne0\). For Step 9 it is precisely the sum (12), or equivalently the first coefficient in (10), that still requires a noncancellation argument at an invertible pair.

## 7. Scope of elementary verification

Relevant finite calculations include \(21^2+1=442\), the commuting-trace rearrangement, the coefficient of a product of four translated linear weights when all proper sums vanish, the two quadratic polynomials in §5, \(r^4=w-2D\) and the first small Hankel minors. These do not verify ray reciprocity, the transfer from Robert units, the polar-divisor proof, or the missing arithmetic specialization. This note is a paper argument.
