# F49. Recovering local orders from bounded comparisons

## 1. Results and scope

Fix an elliptic curve over the rationals with F48's conventions. Write
\[
 G=\mathrm{Sha}(E/\mathbf Q),\quad S_n=\#G[n],\quad
 D_n=\#\mathrm{Sel}_n(E)/\#E(\mathbf Q)[n]=n^r S_n,\quad
 W=\tau^2 [z^a] F/(\Omega C R).
\]
Here \(r\) is arithmetic rank, \(a\) is the order at zero of the completed central series, and \(W\ne0\). The proof uses these parameters. The comparison in §§3–5 does not need them as inputs.

* For a proposed order \(b\) with \(v_p(b)=2e\), the F48 cardinality test at depth \(2e+1\) can be replaced by **depth \(e+1\)** using known parity and pairing theorems. This is sharp using kernel cardinalities alone in the paired group model. Actual pairing values permit a further reduction.
* A second construction samples products of prime powers, using at each product just two analytic scales, one descent size and a coprimality test. Every failure costs at least half the comparisons for all sufficiently large cutoffs. This includes one arbitrarily distant defective prime. No prior rank equality or finiteness is required. Different local failures admit an exact limiting count.
* The needed estimate remains open. To establish full BSD by this route one must put the success fraction strictly above one half along an unbounded sequence, or supply another independent argument. No priority claim is made.

## 2. Smaller local depth

Let \(H\subset E(\mathbf Q)\) be any known subgroup of rank \(s\le r\). Require that \(s\) have the parity of \(a\), known from the root number. When using F48's preliminary subgroup, reject the opposite parity. This cannot reject a true full formula because the F48 construction then gives the entire group.

Write \(G_p=G[p^\infty]\). Finiteness of \(G[p]\) and the alternating pairing imply
\[
 G_p\simeq (\mathbf Q_p/\mathbf Z_p)^{d_p}\oplus
             \bigoplus_i(\mathbf Z/p^{u_i}\mathbf Z)^2,\qquad u_i\ge1 .
\]
Indeed, any infinite such group has unbounded orders. The finitely branching tree of compatible elements of exact orders \(p,p^2,\ldots\), with multiplication by p as transition, then contains an infinite path. This gives a divisible summand, split by injectivity of divisible groups. Iterating consumes a dimension of \(G[p]\) each time and ends with finite remainder. The Cassels–Tate pairing is alternating and nondegenerate modulo the divisible part for elliptic curves. Primary components are orthogonal, so this finite remainder has a perfect alternating pairing, including at two. Pair an element of maximal order with an element whose pairing has that order. The resulting plane is nondegenerate, splits orthogonally, and iteration gives the displayed pairs.

Kummer at infinite level gives Selmer corank \(r+d_p\). The p-parity theorem over the rationals gives \(r+d_p\equiv a\pmod2\) for every prime. Thus \(t=(r-s+d_p)/2\) is a nonnegative integer. For each \(j\ge1\),
\[
 \frac{v_p(D_{p^j})-sj}{2}=jt+\sum_i\min(j,u_i).                 \tag{1}
\]
If \(e\) is any nonnegative integer, then for every \(j>e\)
\[
 D_{p^j}=p^{sj+2e}
 \quad\Longleftrightarrow\quad
 r=s,\quad G_p\text{ finite},\quad \#G_p=p^{2e}.                 \tag{2}
\]
No summand on the right of (1) can reach j when their sum is e. This gives \(t=0\), all \(u_i<j\), and \(\sum_i u_i=e\). Conversely these conditions imply the test. An odd proposed valuation cannot be the order valuation of a finite paired primary group.

Consequently in F48 witness48 one may reject nonsquare \(b\), then apply (2) with \(e=v_p(\sqrt b)\), \(j=e+1\), and keep the analytic tests. The proof that the initially enumerated subgroup has index one on success remains F48's argument. This change uses no conjectural parity of the Mordell–Weil rank. When \(b=1\) the depth remains one.

**Sharpness in the group model.** The groups \(A_u=(\mathbf Z/p^u)^2\) at \(u=e,e+1\) are indistinguishable by cardinalities at every depth through \(e\ge1\). Their standard alternating forms are determinants divided by \(p^u\) modulo one. For \(h\le u\), restriction to \(A_u[p^h]\) in its natural basis multiplies the determinant by \(p^{u-2h}\). If \(2h\le e\), the two restrictions are both identically zero on isomorphic groups. Even their lower-level subgroups, transition maps and all cross-pairings agree. Taking zero free rank and torsion-free rational part supplies the same abstract example directly on Selmer groups, with zero rational kernel. Thus paired data through depth \(\lfloor e/2\rfloor\) alone do not suffice. At depth \(h=\lfloor e/2\rfloor+1\) the product of the size of the kernel and the size of its restricted radical gives \(S_{p^{2h}}\). On each plane this follows from the displayed form and on each divisible summand both factors equal \(p^h\). After lifting to Selmer, both factors acquire the same rational kernel, so divide each by \(\#E(\mathbf Q)[p^h]\) to obtain \(D_{p^{2h}}\) from their product. Apply (2). This observation requires actual pairing data. The sharpness examples are abstract groups, not realizations by elliptic curves.

## 3. Uniform normalization over all levels

Let integers \(k\ge2,n\ge1\) be independent. Use the F47 blocks47 two-scale rule with
\[
 H=n k^4,\qquad J=8\lceil\log_2(k+1)\rceil,\qquad B=H,2H .
\]
Here H is a height scale, unrelated to the subgroup above. At B use \(X_B=\pi B/n\) and
\[
 T_B=2^{-2J}\sum_{h(P)\le 2^{BJ}}\lfloor2^{2J}h(P)^{-1/B}\rfloor,
 \qquad \left|V_B-\frac{T_B^2F(1/X_B)}{\Omega C D_n}\right|\le(k+1)^{-4}.
\]
The height is multiplicative naïve abscissa height with \(h(O)=1\). Denote \(x=V_H,y=V_{2H}\) and set
\[
 U(n,k)=x/(1+|x|+k^2|y-x|).
\]
All comparisons can be performed with rational approximations. Uniformly over **all** positive n,
\[
 U(n,k)=
 \begin{cases}
  W/(S_n+|W|)+O_E(k^{-2})&r=a,\\
  O_E(k^{-2})&r\ne a .
 \end{cases}                                                       \tag{3}
\]
Indeed the Gaussian height comparison from F47 general47 gives
\(T_B^2=\tau^2(\pi B)^r R^{-1}(1+O_E(k^{-4}))\). Its errors are the bounded height difference \(O_E(B^{-1})\), dual lattice tail \(O_E(\exp(-c_E B))\), omitted terms bounded by \(2^{-J/2}\) times the sum at twice the scale, and relative rounding \(2^{-J}\). Each bound is uniform because \(B\ge k^4\). With \(X_H=\pi k^4\), Taylor expansion and Kummer give
\[
 x=z(1+O_E(k^{-4}))+O(k^{-4}),\qquad
 y=2^{r-a}z(1+O_E(k^{-4}))+O(k^{-4}),\qquad
 z=W X_H^{r-a}/S_n .
\]
For unequal ranks the multiplier differs from one by at least one half. Thus \(|x|\ll_E |y-x|+k^{-4}\), even when z is unbounded. For equal ranks z is bounded, so \(k^2|y-x|=O_E(k^{-2})\). This proves (3). The analytic arguments \(1/X_B\) are the same at every level, including one. A separate error constant that grows with n would not justify the next step.

## 4. A fixed gap in success frequency

For a cutoff \(Y\ge2\) give every prime \(p\le Y\) a depth \(g_p\) by either prescription.

1. The basic version takes \(g_p=\lfloor\log_p Y\rfloor\). It needs neither parity nor pairing.
2. For an adaptive version use the sample at one. Set \(b_k\) to the nearest integer to \(U(1,k)/(1-U(1,k))\), breaking ties upwards and clipping into \([1,k]\). Set \(g_p=1+\lfloor v_p(b_k)/2\rfloor\). This version uses §2.

Choose a family of subsets A of the primes through Y in which every prime occurs in exactly half the rows, allowing repetitions. Put \(n_A=\prod_{p\in A}p^{g_p}\), with empty product one. A row passes if for some integer \(1\le h\le k\)
\[
 \left|U(n_A,k)-\frac{h}{h+1}\right|\le\frac1k,\qquad
 \gcd(h,n_A)=1 .                                                    \tag{4}
\]
Write \(P(Y,k)\) for the fraction passing. Then independently as both parameters tend to infinity,
\[
 \boxed{\quad \text{full BSD for E}\quad\Longleftrightarrow\quad
       \limsup_{Y,k\to\infty}P(Y,k)>1/2 .\quad}                      \tag{5}
\]
On success every row eventually passes. An exact description on the failure branches proves the converse.

For unequal ranks or negative W, every row eventually fails by (3). For equal ranks and \(W>0\), (3) implies that a passing row has \(S_{n_A}\le 3W\) eventually, since otherwise its principal value is below \(1/4\). These are finitely many possible positive integers. For each such integer S, \(W/(S+W)<1\), and the sequence \(h/(h+1)\) accumulates only at one. Therefore all its values different from \(W/(S+W)\) are separated from that number by a fixed positive gap, uniform over this finite set of S. For sufficiently large k, a pass forces \(W=h S_{n_A}\) exactly. Conversely when \(W=h S_{n_A}\) with positive h integral and coprime to \(n_A\), eventually \(h\le W\le k\) and the error in (3) is below \(1/k\). In particular nonintegral W gives no passing rows eventually. This reasoning does not assume finiteness of G.

Suppose now \(W=b\) is a positive integer and \(r=a\). Define
\[
 \mathcal D=\{p:\ G_p\text{ is infinite or }\#G_p\ne p^{v_p(b)}\}.
\]
By unique factorization and coprimality a row passes eventually precisely when
\(\#G[p^{g_p}]=p^{v_p(b)}\) for every included prime. Indeed \(S_{n_A}\) is the product of exactly these kernel sizes. The quotient \(h=b/S_{n_A}\) must contain no factor in A. For the basic depths, once \(Y\ge b^2\) each \(g_p\ge v_p(b)+1\) for \(p\le Y\), since \(p^{v_p(b)+1}\le b^2\) for divisors of b. The F48 kernel argument therefore recovers each full local order. For adaptive depths (3) at one gives \(b_k=b\) eventually. Apply (1)–(2) with \(s=r=a\), including impossibility for odd valuation. Thus in both versions, **uniformly over all rows**,
\[
       \text{a row passes}\quad\Longleftrightarrow\quad
       A\cap\mathcal D=\varnothing                                  \tag{6}
\]
for all sufficiently large Y and k. A single fixed defective prime eventually eliminates half the rows. If there is none, torsion and primary decomposition give finite G of order b, completing the proof. The boundary is sharp in the abstract model by taking \(W=1\) and one nonzero paired primary group at a single prime. Without coprimality, \(W=p^2\) and trivial G would always pass in the limit.

For the marked curve with F48's inputs, passing rows at unbounded precision force the equal-rank branch if such rows persist, and the enclosure then permits only the integer one. On this branch the adaptive depths eventually equal one, so every level is squarefree. One missing prime at any distance costs half the rows once it is covered. No lower bound on the actual cofinal pass frequency is established.

## 5. Exact counts with small families of rows

Using all subsets in §4 gives \(P(Y,k)=2^{-\#\{p\le Y:p\in\mathcal D\}}\) eventually on the positive integral branch. Its limit distinguishes every finite number of defective primes, with zero for infinitely many. The same limit can be achieved with arbitrarily slowly growing numbers of rows.

Choose \(1\le m\le\pi(Y)\) tending to infinity as slowly as desired. Use m pairs of bins. Put each of the first m primes in the first bin of its own pair. Assign every remaining prime to a bin of least current load, with weights \(g_p\log p\). Use all \(2^m\) rows selecting one bin of every pair. Every prime occurs in half the rows. Every fixed finite set of primes eventually occupies distinct pairs, so (6) gives limit \(2^{-\#\mathcal D}\) for finite \(\mathcal D\). For infinite \(\mathcal D\), choosing any t fixed defective primes gives an eventual upper bound \(2^{-t}\), hence zero. An infinite group concentrated at just one defective prime can therefore give limit one half, which is why the strict threshold matters.

Write \(M=\prod_{p\le Y}p^{g_p}\) and \(w=\max g_p\log p\). The loads initially differ by at most w, and assignment to a least-loaded bin preserves that bound. Every row therefore has
\[
       |\log n_A-\tfrac12\log M|\le mw/2 .
\]
The mean logarithmic level is exactly \(\frac12\log M\), the least possible for designs requiring each of these full prime-power blocks in at least half the rows. This measures level sizes only. No runtime improvement for Selmer computation is implied, and local sizes can be reused. In the basic version \(M=\operatorname{lcm}(1,\ldots,Y)\), \(w\le\log Y\), and one can take \(m\log Y=o(Y)\) to obtain \(n_A=M^{1/2+o(1)}\) uniformly. Indeed \(\binom{2v}{v}\) divides M for \(v=\lfloor Y/2\rfloor\) by the factorial valuation formula, giving \(M\ge 4^v/(2v+1)\).

## Sources and checks

The theorem uses the analytic, height and Kummer inputs of F47 general47 and blocks47, and the preliminary subgroup argument of F48 witness48 only for the first version of the local reduction. The additional mathematical inputs for reduced depths are [Dokchitser and Dokchitser, Annals 172 (2010)](https://annals.math.princeton.edu/2010/172-1/p11) for p-parity over the rationals and [Poonen and Stoll, Annals 150 (1999)](https://arxiv.org/abs/math/9911267) for the Cassels–Tate properties. The finite model checks in checks/universal49.py exercise group identities, the equality boundary and the incidence design. They are not elliptic-curve data or a proof of the needed frequency bound.
