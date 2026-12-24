# F49. A square root in the real cyclotomic field and a bound for each extra layer

## 1. Result and dependencies

Work with the marked curve $E:y^2=x^3-7585x$, its newform of level $N=32\cdot7585^2$, and $K=\mathbf Q(i)$. Use all the hypotheses of F48, anchor48, for the relative order ideal and its even exponents. We also use the existence of nonzero two-prime sectors at two distinct coefficient primes, from the F44 selection and converse (tame44, §§4–7). This last input never prescribes the unknown Selmer dimension. We retain the F44 convention that a nonzero sector has nonzero primitive central product. The automorphic inputs below are additional paper inputs.

Take a prime $p\ge3571$, an even number $m\ge2$ of distinct good inert primes $\ell_j\equiv-1\pmod p$ as in F48, $L=\prod\ell_j$, and the product $\chi$ of the chosen local order-$p$ characters. Write $H_\pm=L(1,\bar\psi\chi^{\pm1})$ for the two CM values, $\Omega_0$ for the marked primitive period, $B=4^{1+b}$ as in F48, $\zeta=\zeta_p$, $\pi=1-\zeta$, $\tau=\pi\bar\pi$, $F=\mathbf Q(\zeta)^+$, and
\[
 Y=\frac{L H_+H_-}{\Omega_0^2 B\tau^4},\qquad
 e_p=\dim_{\mathbf F_p}\mathrm{Sha}(E/\mathbf Q)[p].
\]
Valuations at $\pi$ in the full field and at $\tau$ in $F$ have value one on those elements. On the nonzero branch let $v$ denote F48's primitive product valuation. We prove
\[
 Y=Z^2,\quad Z\in\mathcal O_F,\qquad
 v_\pi(Z)=v_\tau(Y)=v-4\ \ge\ \max(e_p,m-4).
 \tag{1}
\]
The square root of the real order ideal is thus principal. Knowing just its even exponents would not suffice. No sign assertion on the separate conjugates of $Z$ is needed.

For every $0\ne f\in\mathbf Q(\zeta)$ **integral at the prime over p** and satisfying $Y f\bar f\in\mathbf Z[\zeta]$ with the stronger condition $Zf\in\mathbf Z[\zeta]$, the full trace satisfies
\[
 T_f=\operatorname{Tr}_{\mathbf Q(\zeta)/\mathbf Q}(Yf\bar f)
 \ \ge\ \max\{p-1,\ 2p(v-4+v_\pi(f))\}.
 \tag{2}
\]
In particular this holds for all integral filters. The stronger integrality condition for a fractional filter can be checked using $(Y)\,(f)^2\subseteq\mathbf Z[\zeta]$. This last ideal uses $f^2$, not $f\bar f$. On $e_p>0$, equality $T_f=4p$ forces $N_{F/\mathbf Q}(Yf\bar f)=p^2$. The cutoff $4p$ is still sharp in the abstract square class.

## 2. Obtaining a common toric vector

Use [Cai, Shu and Tian, Explicit Gross–Zagier and Waldspurger formulae](https://msp.org/ant/2014/8-10/ant-v8-n10-p05-p.pdf), Definition 1.7, Theorem 1.10, Lemmas 3.1 and 3.4, and Propositions 3.7–3.8. We use the classical Jacquet–Langlands correspondence and multiplicity one, including strong multiplicity one on the general linear group. Here are the local and rationality details needed for the application.

Each $\chi$ is a ring class character of conductor $L$. Its local characters are trivial on rational scalars and each is nontrivial modulo its auxiliary prime. At 2 the unramified character is trivial, since the square of $1+i$ is $2i$ and its order is odd. At a nonzero central product the global Rankin sign is positive. The quaternion algebra selected by the local signs is definite by weight two and trivial infinite character. It is split at split places of $K$ and at all unramified principal series places, including the auxiliary primes. Thus its only possible finite ramification is at 2, which must occur by parity. We can use the Hamilton algebra with generators $i,j$ satisfying $i^2=j^2=-1$, $ji=-ij$. The same algebra works for every nonzero sector.

Choose the following admissible orders. At 2 use the order containing $\mathcal O_{K,2}$ in Lemma 3.4, with the prescribed discriminant and the additional $K_2^\times$ invariance of the vector in Definition 1.7. At split bad odd primes use an Eichler order of level the local part of $N$ containing the diagonal integers. At good places take maximal orders as follows. At an auxiliary place identify the algebra with $\operatorname{End}_{\mathbf Q_\ell}(K_\ell)$ with $K_\ell$ acting by multiplication, and take endomorphisms of the lattice $\mathbf Z_\ell+\ell\mathcal O_{K,\ell}$. Its multiplier ring in $K_\ell$ is exactly that lattice. At all remaining good places use maximal orders containing the maximal torus order, standard at almost all places. These choices have conductor $L$ on the torus and discriminant $N$ in the quaternion algebra. There is no overlap of $L$ and $N$.

Let $f_1$ be a primitive integral vector on the fixed definite double coset set with auxiliary conductor one, imposing the same conditions at 2 and at the split bad places. For clarity, this line exists by translating a test vector from any one nonzero sector back to the maximal lattices at the auxiliary primes. Its rationality follows by imposing the integral double coset Hecke matrices at good primes with the rational newform eigenvalues $a_q$, and the local invariant conditions. The latter are equalities of function values, including invariance under $K_2^\times$ at 2. By multiplicity one these Hecke equations select the indicated representation. The one-dimensional automorphic characters cannot intervene, since the good inert eigenvalues are zero. The local conditions then leave a line by the cited test-vector theorem. A family of rational linear equations in a finite-dimensional space has the same kernel as some finite subfamily, so clearing denominators gives the asserted vector.

For an admissible conductor $L$ translate $f_1$ to $f_L$ by the local changes of lattices just described. The order unit groups are conjugate, the double coset sets correspond, and the stabilizer sizes and hence the weighted squared norm of the vector are unchanged. All character powers $\chi^a$, $a\ne0\bmod p$, use the same vector. Denote
\[
 P_\chi=\sum_{t\in\operatorname{Pic}(\mathbf Z+L\mathcal O_K)}
           f_L(t)\chi(t)\in\mathbf Z[\zeta].
\]
In the weight-two coprime-conductor formula, Theorem 1.10, $u=1$ since $L>1$ and the rational class group is trivial. The denominator $\sqrt{|D_K|L^2}$ is $2L$, and the common ramified prime set is $\{2\}$. The character at 2 is fixed, so any removed factor there is constant. The archimedean normalization is fixed as well. The base-change central value factors as $H_+H_-$ by the CM decomposition and conjugation of ideals. Consequently
\[
        L H_+H_-/\Omega_0^2=\kappa P_\chi\overline{P_\chi}
        \tag{3}
\]
with the **same** positive real scalar $\kappa$ for all the nonzero sectors under discussion. It is unnecessary to evaluate its numerical value. If a zero sector is considered too, the same expression holds with zero on both sides. Indeed its local signs have not changed, since the only possible nonsplit finite place is 2 and that local pair is fixed.

## 3. Eliminating both the scalar square class and the phase

The left side of (3) equals $B\tau^4Y$, an element of $F$ by F48. The right side divided by $\kappa$ is a nonzero element of $F$ on the nonzero branch. Thus $\kappa$ lies in the real cyclotomic field at each of two distinct coefficient primes having such branches. Their intersection is $\mathbf Q$ by the degree formula for the cyclotomic field of the product. Hence $\kappa\in\mathbf Q_{>0}$.

For each choice of order there is an element $a$ of the finite torus ideles such that $w=aj$ normalizes the order at every finite place. Indeed conjugation by $j$ gives an admissible order with the same conductor, so local torus conjugacy applies by coprimality of $N$ and $L$. At 2 this also preserves the requirement of invariance under $K_2^\times$. Take $a=1$ locally almost everywhere. Since $w^2=-a\bar a$ is central, right translation by $w$ on this line is a sign $\epsilon$. Left invariance by rational $j$ gives
\[
   \epsilon f_L(t)= f_L(taj)= f_L(\bar t\bar a),
   \qquad \overline{P_\chi}=\epsilon\chi(a)P_\chi .
\]
Here the class of $\bar t$ is the inverse of the class of $t$ since rational ideles die in the ring class quotient. Choose $\xi\in\mu_p$ with $\xi^2=\chi(a)$. Then $Q=\xi P_\chi$ has $\bar Q=\epsilon Q$, so (3) gives
\[
                   B\tau^4Y=\epsilon\kappa Q^2.               \tag{4}
\]
At every rational prime $r\ne p$ take a valuation in the full cyclotomic field above $r$. The left side has even valuation by the F48 square ideal, the square $B$, and the fourth power. The right side has parity $v_r(\kappa)\bmod2$ by absence of ramification above $r$. Varying between the two coefficient primes covers **every** rational prime, so $\kappa=\delta^2$ for $\delta\in\mathbf Q_{>0}$.

Now $v_\pi(Q)$ is even by (4), since $v_\pi(Y)=2v_\tau(Y)$ is divisible by four, $v_\pi(B)=0$ and $v_\pi(\kappa)$ is divisible by four. At a prime of odd residue characteristic the leading residue of the conjugate of an element of order $d$ is $(-1)^d$ times the original leading residue, using $\bar\pi/\pi=-\zeta^{-1}$. Thus $\epsilon=+1$ whenever $Q\ne0$. We obtain
\[
            Z=\frac{\delta\,\xi P_\chi}{2^{1+b}\tau^2}\in F .
\]
Its square is integral by F48, so it is integral. The valuation and its lower bounds in (1) follow from F48. The result also gives $Z=0$ on the zero branch, to which the trace inequalities for nonzero elements do not apply.

## 4. An integer multiset bound

For any nonzero $W\in\mathbf Z[\zeta]$ put $d=v_\pi(W)$. We show
\[
            \operatorname{Tr}(W\bar W)\ge 2pd .                 \tag{5}
\]
The geometric mean of the positive conjugates also gives the lower bound $p-1$. First assume $1\le d<p-1$. Write $W=\sum_{j=0}^{p-1}a_j\zeta^j$. Adding a constant to all entries lets us make their sum zero, since it is divisible by $p$. Then
\[
 \operatorname{Tr}(W\bar W)=p\sum_j a_j^2,\qquad
 n=\sum_{a_j>0}a_j=\sum_{a_j<0}(-a_j).
\]
Expanding in $\pi$ through degree $d-1$, each coefficient $\sum a_j\binom jk$ is zero modulo $p$ for $0\le k<d$. Otherwise the first nonzero residue would give the exact valuation, because $v_\pi(p)=p-1$. The positive and negative multisets of indices, of disjoint support and cardinality $n$, therefore have identical power sums modulo $p$ up to degree $d-1$. If $n<d$, Newton's identities through degree $n<p$ give identical monic polynomials with these roots over $\mathbf F_p$, impossible since $W\ne0$ and the supports are disjoint. Thus $\sum a_j^2\ge2n\ge2d$.

For $d\ge p-1$ write $d=k(p-1)+r$ with $k\ge1$, $0\le r<p-1$. Then $W/p^k$ is integral by total ramification. Its geometric mean bound alone gives $\operatorname{Tr}(W\bar W)\ge p^{2k}(p-1)>2pd$, using $p\ge5$ and $p^{2k-1}\ge 2(k+1)$. This proves (5). Taking $W=Zf$ proves (2). After dropping obvious factors this gives an upper bound on the unknown $e_p$ from any one nonzero sector and admissible filter.

Suppose $e_p>0$ and $T_f=4p$. By evenness $d\ge2$, hence $d=2$, $n=2$, and all nonzero coefficients are signs. The two positive indices and the two negative indices have the same sum modulo $p$. Subtract half that sum from each index. The resulting sets are $\{a,-a\}$ and $\{b,-b\}$, with $a,b$ nonzero and $a\ne\pm b$. Thus up to a power of $\zeta$,
\[
 W=\zeta^a+\zeta^{-a}-\zeta^b-\zeta^{-b}
   =\zeta^{-a}(1-\zeta^{a+b})(1-\zeta^{a-b}).
\]
Both nonconstant factors have full norm $p$. Therefore $N_{F/\mathbf Q}(W\bar W)=p^2$. In particular for an integral filter, $0<T_f\le4p$ with $N_{F/\mathbf Q}(Y)\ne p^2$ excludes $e_p>0$, since otherwise $N(Y)$ is divisible by $p^2$ and divides $p^2$. The value $4p$ is attained by the displayed abstract squares. No existence in a marked sector is asserted.

## 5. Removing the scalar at all remaining coefficient primes

An additional theorem eliminates the potential denominator exceptions in this comparison. Use [Burungale, He, Kobayashi and Ota, Hecke L-values, definite Shimura sets and mod l non-vanishing, version 3](https://arxiv.org/pdf/2408.13932), §1.1.1, Theorem 1.11, Definition 3.4, §3.2.3 and (3.6)–(3.7). Use their self-dual character $\lambda$ of infinity type $(1,0)$ attached to $E$, switching between the two conjugate CM characters if needed. This switch interchanges the paired factors. Their valuation prime is our coefficient prime $p$. The conductor of the CM character is supported over $2,5,37,41$, with **no inert prime** among them. Thus their sum $\mu_p(\lambda)$ in (1.2) is empty. The marked differential has good, nonvanishing reduction at every $p\ge3571$, and its period lattice is $\Omega_0\mathbf Z[i]$. It is admissible for their $\Omega_K$.

The vector $f_1$ is a permissible primitive choice in the period $\Omega_\lambda$ of that theorem. It has the indicated $K_2^\times$ invariance, is a newvector at the split bad places and spherical at the good places. It is primitive at every prime since its integer values have gcd one. Conjugate choices of level produce the same norm by the stabilizer argument. More explicitly, the quaternionic norm in (3.6) is the sum of the squared values divided by the stabilizers, as in the Cai–Shu–Tian height. The numerator of $\Omega_\lambda$ is $8\pi_{\rm circ}^2$ times the classical Petersson norm of the normalized newform, where $\pi_{\rm circ}$ denotes the real circle constant. These are the same two norms as in Theorem 1.10 of Cai–Shu–Tian, as also compared in the proof of (3.7). In (3) the remaining scalar relative to $\Omega_\lambda/\Omega_0^2$ is $2^{-\#\Sigma_D}/\sqrt{|D_K|}=1/4$ with $u=1$. The local CM factors at 2 are one since the CM character is ramified there and $\chi_2$ is trivial. Thus, in particular, the other factors are $p$-units. Theorem 1.11 yields
\[
 2v_p(\delta)=v_p(\kappa)=v_p(\Omega_\lambda/\Omega_0^2)
   =2\mu_p(\lambda)=0\qquad(p\ge3571).
\]
Only their period comparison is used. Their results on individual central values in an anticyclotomic tower are not a nonvanishing result for the mixed residue below.

## 6. An integer tensor with four coordinates

This supplies a second use of the square root. For $m=4$ every such coefficient prime now admits a mixed residue over the **rational** integers, evaluated on a set of size $\prod_j(\ell_j+1)/2$ rather than a product of full residue unit groups. The required vector is a function on one fixed finite quaternionic set. The formula does not require the numerical value of $\delta$. Computing the vector is a separate task.

Put $G_j=(\mathcal O_K/\ell_j)^\times/\mathbf F_{\ell_j}^\times$. Since $K$ has class number one, the map from the product $\prod G_j$ onto the ring class group has kernel the diagonal image of $\mu_4/\{\pm1\}$ of size two, by the ring class exact sequence or reduction of principal generators. Fix local label maps $\lambda_j:G_j\to\mathbf F_p$ for the character $\chi$. Write $A(x)=f_L(t_x)$ at the class of $x$ according to this identification. Each coordinate sum of $A$, holding all the other coordinates fixed, is zero. Indeed after returning from $f_L$ to $f_1$, varying one $x_j$ runs over the neighbors of the maximal lattice at $\ell_j$. Its translated lattice $\mathbf Z_{\ell_j}+\ell_j\mathcal O_{K,\ell_j}$ has index $\ell_j$ and reduces to the rational line. Multiplication by residue units runs through all projective lines once modulo rational scalars. The corresponding operator is the unnormalized good Hecke operator, with eigenvalue $a_{\ell_j}=0$ by inertness. This argument counts repeated double coset images with their multiplicities.

As $2P_\chi=\sum_x A(x)\prod_j\zeta^{\lambda_j(x_j)}$, zero coordinate sums let us replace each exponential by that exponential minus one. Taking the first coefficient in each coordinate gives
\[
  2P_\chi/\pi^4\equiv
  \sum_{x\in\prod G_j} A(x)\prod_{j=1}^4 \lambda_j(x_j)
    \pmod{\pi}.
\]
Here exponents are arbitrary integral representatives, and $(-1)^4=1$. The valuation in (1) is zero exactly when this finite field sum is nonzero. With the four rational point rows independent, F44, local44 §§1–4, identifies that condition with $e_p=0$ including the zero-product branch. Without the external period comparison in §5 one would instead have to test the exact valuation $v_\pi(P_\chi)=4-(p-1)v_p(\delta)$ at possible exceptional primes.

**Scope.** The argument adds an elementwise square and a depth-dependent trace bound, conditional on its mathematical inputs. It uses neither a full leading identity for the marked curve nor a bound on its unknown support. The tensor computes a target residue from the fixed eigenvector. A proof of its uniform nonvanishing, a successful uniform trace estimate, and the base curve's analytic leading term all remain open. The finite controls in arith49.py test the multiset argument and tensor algebra on small examples only. They do not construct the marked eigenvector or verify the CM and automorphic inputs.

## 7. Finite control and correction

The check enumerates all 165,342 ordered pairs of disjoint equal-sized multisets with the caps recorded in the script. There are 662 instances on the $4p$ boundary with $d\ge2$. An initial counting check omitted the factor two for interchanging the two signs. The corrected count for each prime is $2p\binom{(p-1)/2}{2}$, since each common center permits an ordered choice of two distinct nonzero opposite pairs. The script also checks the degree-four expansion on 81 synthetic slopes each at two primes. These last tests are algebra controls only. They provide no further prime exclusions.

## 8. An integer calculation at two auxiliary primes

Let $d>1$ be squarefree with prime factors at least 3571. Choose the common pair $\ell,q$ from F46, anchor46 §5. Thus the point rows are independent and the alternating entry at $\ell$ on the strict point plane is nonzero for each $p\mid d$. For surjections $G_\ell,G_q\to\mathbf Z/d$ take integer lifts $i,j$ of their values and put $M_{ab}=\sum_{x,y}f_{\ell q}(t_{x,y})i^a j^b$. The sum uses $(\ell+1)(q+1)/2$ ring class values each counted twice. Then
\[
 \gcd(d,M_{31}+M_{13},M_{22})=\prod_{p\mid d,\ e_p>0}p .
\]
Indeed at $p\mid d$ use $\chi=\zeta^{ui+wj}$ for nonzero $u,w$ modulo $p$. By (1) and §5 the valuation of $P_\chi$ at $\pi$ is $v\ge4$, allowing infinity. Binomial expansion gives vanishing of lower moments modulo $p$, as in §4, and pure moments vanish by the coordinate sums. Hence
\[
 48P_\chi/\pi^4\equiv uw(4M_{31}u^2+6M_{22}uw+4M_{13}w^2)\pmod\pi.
\]
An obstruction kills all residues. Without one the strict point plane is the entire strict space, and by F44 tame44 §5 the residue is nonzero exactly when the linear combination of the two alternating entries is nonzero. At least one of $(1,\pm1)$ works. Taking the sum and difference of the two quadratic values proves the gcd formula.

If $d^2\mid\ell+1$ as in F45 check-anchor45 §1, the same right side equals $\gcd(d,M_{31})$. Lift the first label at $p$ to $I$ modulo $p^2$ by cyclicity. For $z$ primitive of order $p^2$ put $\rho=z-1$ and $\chi=z^{I+pj}$. Formula (3) applies unchanged since the conductor stays $\ell q$ and the order is odd. Multiplying over all primitive powers and taking valuations gives $v_\rho(P_\chi)=v$ of F44 local44, since $L,\kappa$ are $p$-units and $p$ is totally ramified. In the expansion of $2P_\chi$ use the coordinate sums to replace the weight by $(z^I-1)(z^{pj}-1)$. Divide by $\rho^{p+1}$ and reduce through degree two. The second factor divided by $\rho^p$ is $j$ modulo $\rho^3$ since $v_\rho(p)=p(p-1)$. The first divided by $\rho$ has coefficients $i,\binom i2,\binom i3$ modulo $p$. Since $v\ge p+3+e_p$ the first two terms vanish, giving $2P_\chi/\rho^{p+3}\equiv M_{31}/6\pmod\rho$. When $e_p=0$ the first lift uses only the top-order entry, nonzero on the strict plane by construction. F44 local44 §§3–4 and tame44 §5 then give $v=p+3$. Otherwise the coefficient vanishes. This proves the last formula, without a uniform lower bound on its nonzero residues.
