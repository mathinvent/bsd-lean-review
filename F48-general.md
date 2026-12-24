# F48. An average over ordinary descent levels, with an exact order formula

## 1. Construction and theorem

Fix an elliptic curve over the rationals. As in F47 let $r$ be its arithmetic rank, $a$ the order of the completed central Taylor series $F$, $G=\mathrm{Sha}(E/\mathbf Q)$, $S_n=\#G[n]$, and $W=\tau^2[z^a]F/(\Omega C R)$. Write $D_n=\#\operatorname{Sel}_n/\#E(\mathbf Q)[n]$, with $D_1=1$. No basis, rank or total group order enters the following calculations. Only the proof uses them.

Evaluate the two-sample rule of F47 Steps 2–5 at **each ordinary integer** $n\ge2$, with $k_n=\lfloor\log_2 n\rfloor$ and the original tolerances. In particular the two samples $x_n,y_n$ use the same $D_n$. Set
$$
 U_n=\frac{x_n}{1+|x_n|+k_n^2|y_n-x_n|},\qquad
 u_n=\max(U_n,0),\qquad R_n=\frac{1-u_n}{u_n+k_n^{-2}}.
$$
Here $0\le R_n\le k_n^2$. For the interval $N<n\le N+L$, use cutoff $Y=N+L$, or any auxiliary $Y\to\infty$. At each prime $p\le Y$, put
$$
 g=\max\{b:p^b\le Y\},\quad h_p=D_{p^g}/D_{p^{g-1}},\quad
 B_i=D_{p^i}/h_p^i\quad(0\le i\le g),\quad b=\min(v_p(n),g).
$$
With the local dependence on $p,Y$ understood define
$$
 Q_{n,Y}=\prod_{p\le Y}
  \frac{1+\sum_{i=1}^b p^i(B_i-B_{i-1})}{B_b},\qquad
 M(N,L,Y)=\frac1L\sum_{N<n\le N+L}Q_{n,Y}R_n .
$$
The same theorem holds with each summand capped at $k_n^2$. The correction factors are rational and satisfy $1\le Q_{n,Y}\le n$.

**Average theorem.** Independently as $N,L,Y\to\infty$,
$$
 M(N,L,Y)\longrightarrow
 \begin{cases}
  \#G/W,&r=a,\quad 0<W,\quad G\text{ finite},\\
  +\infty,&\text{otherwise}.
 \end{cases}                                                    \tag{1}
$$
The finite case has error $O_E(1/L+(\log N)^{-2})$ once the three parameters are sufficiently large. In particular, full BSD is equivalent to having 1 as a finite subsequential limit. One may take $L=N$, $Y=2N$. Alternatively $L$ may grow arbitrarily slowly and $Y=L$ is sufficient. No divisibility or density requirement on successful windows enters. The theorem does not prove a finite upper bound for the averages.

For rank equality and finiteness alone, take $u_n=|U_n|$ and drop $Q_{n,Y}$. Bounded means on an unbounded sequence of windows with both $N,L\to\infty$ are necessary and sufficient. The proof below uses no alternating-pairing theorem. In particular there is no hypothesis excluding a cyclic divisible primary group. The exact formula (1) uses the correction and the positive part.

## 2. Arithmetic calibration and why it is safe

By Kummer $D_{p^i}=p^{ir}S_{p^i}$. The ratios $S_{p^{i+1}}/S_{p^i}$ are nonincreasing powers of p since multiplication by p embeds $G[p^{i+1}]/G[p^i]$ in $G[p^i]/G[p^{i-1}]$ for $i\ge1$. Indeed $px\in G[p^{i-1}]$ implies $x\in G[p^i]$. Hence $B_0=1$ and the consecutive ratios $B_i/B_{i-1}$ are integers at least one, with no assumption that the final layer has stopped growing. The local numerator lies between $B_b$ and $p^bB_b$ by telescoping. This proves the asserted factor bounds. The local factor is identically one if $g=1$, so constructing the correction involves only primes up to $\sqrt Y$.

If G is finite, only finitely many p have nonzero primary group. For all sufficiently large Y simultaneously at these p, the exponent of that group divides $p^{g-1}$. Thus $h_p=p^r$ and $B_i=S_{p^i}$ for all $i\le g$. This also holds at all other primes without a threshold. In particular $B_b=S_{p^{v_p(n)}}$ even in the case of truncation. The local difference $B_i-B_{i-1}$ counts precisely the elements of order $p^i$. The order of a sum of elements from distinct primary groups is the product of their orders. Consequently, **for all n at once**, with $d_x$ denoting the exact order of x,
$$
 Q_{n,Y}S_n=\sum_{x\in G,\ d_x\mid n}d_x .                           \tag{2}
$$
Hence $Q_{n,Y}$ is then bounded by the exponent of G. The use of finiteness in this paragraph is confined to evaluation on the finite branch.

## 3. Exact value on the finite branch

The point count and analytic estimates in F47 blocks47 §1 require only that n tends to infinity. The factorial restriction there ensured that the kernels exhausted G and is unnecessary for the estimates themselves. They give
$$
 U_n=O_E(k_n^{-2})\quad(r\ne a),\qquad
 U_n=W/(S_n+|W|)+O_E(k_n^{-2})\quad(r=a).                           \tag{3}
$$
With equal ranks, positive W, and G finite the main term is uniformly bounded away from zero. Elementary division yields $R_n=S_n/W+O_E(k_n^{-2})$. The cap on the complete summand is eventually inactive. By counting multiples of each $d_x$ in the window, equation (2) gives
$$
 \left|\sum_{N<n\le N+L} Q_{n,Y}S_n-L\#G\right|
 \le\sum_{x\in G}d_x.
$$
This proves (1) and its error estimate on the finite branch. The identity uses all of G, not just its exponent or the orders at a single prime. It allows arbitrarily many of the individual levels to omit a fixed obstruction prime.

## 4. Forced divergence in every other case

For unequal ranks or $W<0$, (3) gives $u_n=O_E(k_n^{-2})$, so that $R_n\gg_E k_n^2$. Now suppose the ranks agree and $W>0$. Put $e_n=C_E/k_n^2$ with $C_E\ge1$ large enough that $u_n\le W/(S_n+W)+e_n$ eventually. Then for all large n, $2e_n(S_n+W)\le S_n$ since $S_n\ge1$. For any $0\le m\le S_n$ with $e_n m\le W$ one obtains
$$
                        m\le8W R_n.                                     \tag{4}
$$
Indeed $1-u_n\ge S_n/(2(S_n+W))$, and
$m(u_n+e_n)(S_n+W)\le Wm+2e_nm S_n+2e_nmW\le4WS_n$.
Since $Q_{n,Y}\ge1$ and $R_n\le k_n^2$, the capped or uncapped summand dominates $R_n$.

If G is infinite, it contains elements of infinitely many distinct prime-power orders. Otherwise every element would belong to one finite kernel by torsion. Choose t such orders $d$ and one cyclic subgroup for each. Each chosen subgroup contributes $\varphi(d)\ge d/2$ elements of order exactly d. These sets of generators are disjoint, even for nested cyclic groups. Let
$$
 m_n=\sum_{d\mid n,\ d\text{ chosen}}\varphi(d)\le S_n .
$$
For this fixed finite selection $e_n m_n\le W$ eventually. Each d divides at least $L/(2d)$ integers in the interval once $L\ge 2d$. Thus (4) gives $M(N,L,Y)\ge t/(32W)$ eventually. First fixing arbitrarily large t and then taking all windows sufficiently late and long proves divergence. This reasoning also proves the absolute-value variant with $|W|$.

Quantitatively, any collection of such d with $2d\le L$ and $\sum_d\varphi(d)\le W k_N^2/C_E$ gives the same lower bound once (3) applies. One can take all realized prime powers through $\min(L/2,c_E\log N)$ with a sufficiently small fixed positive $c_E$, using $\sum_{d\le z}d\le z^2$ for $z\ge1$. The estimate makes no assumption on gaps in the support.

## 5. A cheaper marked sufficient bound

On the F47 marked inputs $r=4$, $0<c_4/\Lambda<1.0001$, with $\Lambda=4\Omega R$. If (1) has bounded values on any sequence of late and long windows then $a=4$, $G$ finite and $W=c_4/\Lambda$. With the F47 support exclusions and square-order input any nontrivial finite G has order at least $3571^2$. Thus even
$$
                   \liminf_{N\to\infty} M(N,N,2N)<12{,}750{,}000
$$
would force the marked group to vanish, since $12{,}750{,}000\cdot1.0001<3571^2$. The criterion still leaves the exact identity $c_4=\Lambda$. No such unbounded-sequence arithmetic upper estimate has been established here.

## 6. Preloading the power of two

A variant of (1) evaluates at $n=2^b m$ for consecutive $N<m\le N+L$, with $b\to\infty$, omitting the factor at two from $Q_{m,Y}$. Denote its mean by $M_2(N,L,Y,b)$. The sampling and cap use $k_n$. In the finite case $S_n=\#G_2 \cdot \#G_{\mathrm{odd}}[m]$ eventually, where $G_2$ is the two-primary group. Apply (2) to the odd group alone and multiply the resulting mass by $\#G_2$. In the infinite case every chosen order dividing m also divides n. The divergence proof is unchanged. Thus the theorem holds with $b,L,Y\to\infty$, even if $N\ge0$ remains bounded.

For the marked curve take $4096\le b$ and $b+11\le10^{230}$, and any nonempty interval with $1\le m\le3570$. Every prime dividing n is excluded on F47 inputs. Each local factor is exactly one since $D_{p^i}=p^{4i}$ at these primes. The bounds in F47 blocks47 §§3–4 use only $S_n=1$ and $4096\le k_n\le10^{230}$, so the tighter rounding gives
$$
 1/2-10^{-3}k_n^{-2}<U_n<1/2,\qquad
 1.99/k_n^2 < 1-R_n < 2/k_n^2.
$$
Indeed $1-R_n=(2u_n+k_n^{-2}-1)/(u_n+k_n^{-2})$. Its numerator exceeds $0.998/k_n^2$ and its denominator is at most $1/2+k_n^{-2}$. The numerator is less than $1/k_n^2$ and the denominator exceeds $1/2$. Hence with $d=\lfloor\log_2(N+L)\rfloor$ one obtains the finite comparison
$$
               1-2/b^2<M_2(N,L,Y,b)<1-1.99/(b+d)^2.                    \tag{5}
$$
For arbitrary growing $b,L,Y$, satisfying (5) along any subsequence implies the full marked statement by (1). Conversely on that full formula the group is trivial by the F47 coefficient enclosure. The strict F47 band then holds for every sufficiently large ordinary n, by the expansion of F47 extension §3 with $S_n=1$. Thus (5) holds eventually on that branch. The proof on finite intervals does not supply an unbounded sequence of lengths.
