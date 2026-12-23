# F35. Independent review and stronger growth in the multiquadratic tower

## 1. Review of the relative order

I find the relative equality (3) in general.md valid with the named inputs. In particular its use of isogeny invariance does not presume finiteness of the whole base group. I obtain a strengthening below for the same marked curve. The tower can be chosen to have **unbounded 2-primary exponents**, with all restriction maps injective, each old 2-primary class divisible by two at the next level, and exact dimensions of the groups killed by two. None of these assertions determines the absolute leading coefficient.

Here are the normalization and source checks.

* [Smith, Theorem 1.1 and (1.2)](https://arxiv.org/pdf/2503.17619) concerns all integer twists of every rational elliptic curve. The exceptional set for corank at least two has density zero. At a fixed stage the previous twists form a finite list. The prescribed positive-density set of positive squarefree integers therefore suffices, even after imposing finitely many exact divisibilities \(\ell\Vert d_j\) away from the excluded primes. The sign stays positive and parity applies. This argument gives no uniform bound on the size of the next twist.
* [Burungale–Tian, Theorem 1.1 and its proof](https://arxiv.org/pdf/2506.03465) includes the descent to \(\mathbf Q\) and allows 2 at bad reduction. [Burungale–Flach, Corollary 2 and the sentence following its proof](https://arxiv.org/pdf/2206.09874) includes CM elliptic curves over \(\mathbf Q\) with nonzero central value. Thus no general high-rank theorem enters the marked tower. The separate sign-negative application in §5 of general.md does require the [October low-corank theorem, Theorem 1.1](https://mathcommunity.github.io/oai-math-revised/papers/Exact-Birch-Swinnerton-Dyer-Formula-from-Low-Selmer-Corank-October-7-2026/exact-bsd-low-selmer-corank.pdf).
* Direct residue counts give \(4,8,18\) points at \(3,7,13\). Old primes are split, and inertia at each new prime detects the coordinate involution. Since the two-element torsion group reduces injectively there, a point differs from its conjugate by zero. In particular there is no lattice index in the regulator. The full period scales by \(1/\sqrt{d_S}\) for the positive twist and the regulator on relative heights by \(m^4\) over the field. I get \(B_0=4\Omega R\), \(B_j=16^m\Omega^m m^4 R/(4\sqrt{\Delta_j})\). Hence \(B_0\prod_{S\ne\varnothing}(4\Omega G_S/\sqrt{d_S})/B_j=4^{1-m}m^{-4}\prod G_S\). This checks the direction and the powers of two in (2).
* The character-table isogeny has transpose composite \([m]\), so the prime-to-two restrictions split off the base group even when it is infinite. At two the base group vanishes by F18 Step 2. The new 2-primary group is finite by the reverse isogeny and finite m-torsion. For the valuation calculation use the isogeny and Weil restriction facts **in the proof** of [Dokchitser–Dokchitser, Theorem 2.3](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n1-p11-p.pdf), since the theorem itself is phrased for permutation relations. They give exactly equality of the 2-valuations of the arithmetic factors with only the 2-primary orders included. This proves (3) without any odd-primary finiteness at the base. The single-character order \(G_S A_S/64\), the power \(2^{4(m-1-j)}\) in (4), and the stated binomial lower bound all check.

## 2. A stronger choice of tower

Retain all requirements of general.md. Put \(F=K_{j-1}\), \(L=K_j\), \(h=[F:\mathbf Q]=2^{j-1}\), and \(V=E[2]\). Denote the finite group \(\Sha(E/K_i)[2^\infty]\) by \(B_i'\), and put \(b_i=\dim_{\mathbf F_2} B_i'[2]\). Let \(U\) be the set of primes v of F above rational primes dividing \(d_j\). These are exactly the ramified places of \(L/F\), all of odd good reduction. Define
\[
 D_U=\sum_{v\in U}\dim_{\mathbf F_2}E(F_v)[2].
\]

One may prescribe arbitrary nonnegative integers \(t_j\) and choose the successive parameters so that, for every \(j\ge1\),
\[
 \boxed{\quad b_j=D_U-6\ \ge 2h t_j-6,\qquad
 \mathrm{res}\colon\Sha(E/F)\hookrightarrow\Sha(E/L),\qquad
 \mathrm{res}\,B'_{j-1}\subseteq 2B'_j.\quad}                 \tag{A}
\]
In particular \(t_j=4\) at every stage suffices for \(b_1\ge2\) and unbounded \(b_j\). Additional arbitrarily large \(t_j\) are permitted. The construction is existential.

### 2.1 Detecting the preceding Selmer group

Force the localization
\[
 S=\operatorname{Sel}_2(E/F)\longrightarrow
             \bigoplus_{v\in U}E(F_v)/2E(F_v)
\]
to be injective. This can be done using finitely many rational primes split in \(F(E[2])\). Indeed \(F(E[2])=F(\sqrt{7585})\) is quadratic over F, since \(E(F)[2]\) has order two. The nontrivial element of its group interchanges the two nonrational points of order two, which form a basis of V. Thus \(H^1(\operatorname{Gal}(F(V)/F),V)=0\), since the norm kernel equals the augmentation image. Every nonzero class of S restricts to a nonzero homomorphism on \(G_{F(V)}\).

For each such class choose an element of \(G_{F(V)}\) where it is nonzero. Use a finite Galois extension of \(\mathbf Q\) containing \(F(V)\) and the normal closures of the finite cocycle extensions over F. Chebotarev supplies infinitely many good rational primes with that Frobenius conjugacy class. They split in \(F(V)\), which is Galois over \(\mathbf Q\). Selecting a prime upstairs with the chosen representative gives a place of F where the localization is nonzero, because V is trivial there and the class evaluates nontrivially on Frobenius. Avoid the old ramification and the prescribed split primes. Take a finite collection detecting every class, and enlarge it to have at least \(t_j\) primes. Require each to divide \(d_j\) exactly once by congruences modulo their squares. The CRT and the squarefree sieve give positive density, so this is compatible with the same Smith argument. Each forced prime contributes \(2h\) to \(D_U\).

The injectivity can alternatively be checked along a dovetailed search of twists by computing the finite preceding 2-Selmer group and the specified localizations. An effective Chebotarev bound is unnecessary.

### 2.2 Restriction on the full obstruction group

Let \(\sigma\) generate \(\operatorname{Gal}(L/F)\). By equality of the point groups its action on \(E(L)\) is trivial. The kernel on \(H^1(F,E)\) is \(H^1(\langle\sigma\rangle,E(L))=E(F)[2]\). Its only possible nonzero element sends \(\sigma\) to \(T=(0,0)\). At any v in U the extension is totally ramified and T has nonzero reduction. A local coboundary \(\sigma P-P\), \(P\in E(L_w)\), has zero reduction. Thus that nonzero kernel class is not locally trivial. This proves full injectivity, even at the successive stages where old 2-primary groups need not vanish.

### 2.3 Descent and exact dimension

Write \(S^U\) for the Selmer group over F with no local conditions at U. By Poitou–Tate with the self-dual Kummer conditions, the image of \(S^U/S\) in the sum of local singular quotients is the orthogonal complement of the localization of S. See [Mazur–Rubin, §3, proof of Lemma 3.2](https://link.springer.com/content/pdf/10.1007/s00222-010-0252-0.pdf) or [Milne, Arithmetic Duality Theorems, I.4.10](https://jmilne.org/math/Books/ADTnot.pdf). At odd good places the Kummer subgroup is the unramified subgroup and has dimension \(\dim E(F_v)[2]\), by reduction and invertibility of two on the formal group. Hence
\[
 \dim S^U=\dim S+D_U-\dim \operatorname{loc}_U S=D_U.
\]

Restriction carries \(S^U\) into \(\operatorname{Sel}_2(E/L)\). At a ramified place V is unramified and restriction to inertia is a homomorphism factoring through tame inertia modulo two. The totally ramified quadratic extension kills that restriction. All other local conditions are preserved by restriction. The kernel has dimension one by inflation–restriction. Indeed \(V(L)=\langle T\rangle\), and the class of the quadratic character times T lies in \(S^U\), since all bad, dyadic and real places split and elsewhere away from U it is unramified.

For surjectivity, corestriction of every class of \(\operatorname{Sel}_2(E/L)\) lies in S by compatibility with the Kummer maps. At each v in U it is zero locally, since a norm of a point reduces to twice its reduction and the formal group is uniquely 2-divisible. Injectivity in §2.1 makes corestriction zero globally. The identity \(\mathrm{res}\,\mathrm{cor}=1+\sigma\) in characteristic two makes every class invariant. Its obstruction to descent lies in
\[
 H^2(\langle\sigma\rangle,V(L))=V(L).
\]
This obstruction vanishes. At a ramified place its restriction maps into \(H^2(\langle\sigma\rangle,V(L_w))=V(L_w)\) by the injection \(V(L)\hookrightarrow V(L_w)\), because the totally ramified group acts trivially on the unramified torsion. The local class is unramified, hence descends from the unramified class over \(F_v\) by equality of the residue fields. Naturality of inflation–restriction now forces the global obstruction to be zero. A descended class belongs to \(S^U\): the old bad, dyadic and real places split, and away from U at every good odd unramified place inertia is unchanged. Consequently
\[
 \operatorname{Sel}_2(E/L)\simeq S^U/\langle\chi_{L/F} T\rangle,\qquad
 \dim\operatorname{Sel}_2(E/L)=D_U-1 .
\]
Subtract the five dimensions of \(E(L)/2E(L)\) to obtain \(b_j=D_U-6\).

Without the additional choices of ramification, the same descent of invariant classes proves
\[
 \dim\operatorname{Sel}_2(E/L)^{\langle\sigma\rangle}
   =D_U-1+\dim\ker(\operatorname{loc}_U:S\to\textstyle\bigoplus_{v\in U}E(F_v)/2).
\]
In particular **every** tower constructed in general.md satisfies \(b_j\ge D_U-6\ge 2^{j-1}\omega(d_j)-6\), where \(\omega\) denotes the number of distinct prime factors. For the last inequality the residue degree in F is 1 or 2. Degree one gives at least one dimension at each of h places. Degree two makes 7585 a square in the residue field and gives two dimensions at each of \(h/2\) places. This proves unbounded 2-rank even without the extra Chebotarev choices.

### 2.4 Divisibility and growth of exponents

Under §2.1 corestriction on \(B'_j[2]\) is zero, by the surjection to it from the 2-Selmer group and the norm calculation above. Restriction and corestriction are adjoint for Cassels–Tate, see [Fisher, The Cassels–Tate Pairing and the Platonic Solids, Proposition 2.16](https://www.dpmms.cam.ac.uk/~taf1000/papers/ctp.pdf). The finite 2-primary groups have perfect pairings because the radical of Cassels–Tate is divisible and these primary groups are finite. Hence
\[
 \mathrm{res}\, B'_{j-1}\subseteq (B'_j[2])^\perp=2 B'_j .
\]
This proves (A). In addition,
\[
 v_2(T_j/T_{j-1})\ge b_j,\qquad
 \dim_{\mathbf F_2}\bigl((2^{j-i}B'_j)[2]\bigr)\ge b_i
 \quad(1\le i\le j).
\]
The first follows from the index of \(2B'_j\). The second follows by iterating the inclusions and injectivity. Thus if \(b_1\ge2\), at least two cyclic factors at level j have order at least \(2^j\). The lower bounds can also be summed, giving \(v_2(T_j)\ge\sum_{i=1}^j b_i\).

Finally \(\varinjlim_j B'_j\) under restriction is a countable divisible 2-primary torsion group with infinite 2-rank. Equivalently it is a countable direct sum of copies of \(\mathbf Q_2/\mathbf Z_2\), by the classification of divisible groups. It embeds in \(H^1(\bigcup_j K_j,E)\) because a torsor acquiring a point over the union already acquires one at a finite level. Every such class is locally trivial at every completion of the union. This is a statement about the image of the direct limit. No assertion about equality with all locally trivial classes over an infinite field is needed.

## 3. The extra condition has density one at each fixed stage

In fact each nonzero c in the preceding Selmer group has a positive-density Chebotarev set of rational detecting primes in §2.1. Its sum of reciprocal primes diverges by partial summation. The integers avoiding this set have density zero, by first imposing avoidance of an arbitrary finite subset and taking the product of \(1-1/\ell\). Since S is finite, almost every admissible squarefree \(d_j\) therefore detects every nonzero class. Smith's exceptional sets also have density zero. The equalities and divisibility in (A) hold with relative density one at each **fixed** preceding field.

An explicit normal order follows. With F fixed, let \(\omega_0(d)\) count prime divisors split completely in \(F(V)\). By the residue-degree computation,
\[
 D_U=h\big(\omega(d_j)+\omega_0(d_j)\big),\qquad
 \frac{b_j}{\log\log d_j}\ \longrightarrow\ h+\frac12
\]
in relative density among the admissible integers. Indeed the splitting density is \(1/(2h)\). For any prime set of natural prime density \(\rho>0\), the count of prime divisors up to \(X^{1/4}\) of an integer chosen uniformly up to X has mean \((\rho+o(1))\log\log X\) by partial summation and variance \(O(\log\log X)\). To see the variance, each distinct pair has covariance \(O(1/X)\) by counting multiples, and there are at most \(X^{1/2}\) pairs. At most four larger prime factors can occur. Chebyshev's inequality gives the assertion since \(d\ge\sqrt X\) outside a density-zero subset, and conditioning on a fixed positive-density set preserves exceptional sets of density zero. No uniform claim as j grows is needed.

## 4. Limits

The new growth and divisibility are at the prime two over larger fields. The base 2-primary group is already zero, and all these fields keep the same base rational character. Neither the exact relative order nor the unbounded exponents provide a lift of the normalized real base coefficient. The arguments here have not been formalized.
