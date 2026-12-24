# F40. The real cyclotomic tower at 7 and the absolute fourth derivative

## 1. Results and inputs

Let $E:y^2=x^3-7585x$, $D=7585$, $N=32D^2$, $A=\sqrt N/(2\pi)$, $f=\sum a_ne(nz)$ the normalized weight-two form, $e(x)=\exp(2\pi i x)$ and $\Omega$ the full real period. Use F18 for the curve data and F31 Step 2 for the uniform cusp grid. Write $q=7^r$, $M_r=3\cdot7^{r-1}$, $F_r=\mathbf Q(\zeta_q)^+$ and $K_r$ its subfield of degree $7^{r-1}$. The results are as follows.

* **Every nontrivial even character of 7-power conductor has nonzero central twist.** An integer calculation at 7, 49 and 343 suffices.
* Over $F_r$ and $K_r$ the points and analytic order stay unchanged. The exact exponents of 7 in the orders of the 7-primary obstruction groups begin $0,2,20$ and $0,0,6$, respectively, with an all-level formula below. This uses the CM and descent inputs of F39 records/local39 and requires no finiteness of the full base group.
* Individual primitive central values give an **absolute formula** for the fourth completed derivative divided by $\Omega$. One may discard all conductors except a single growing conductor $7^r$ at each stage. The error is $O_{E,\epsilon}(7^{-r(1/4-\epsilon)})$. This formula uses no BSD theorem. The signed or complex values matter. The relative orders alone give no such inference here.

At order four the formula recovers $96RW$ with the F39 regulator. It does not prove $W=1$ or an algebraic relation for $\xi$.

## 2. Paired symbols and the seeds

Put $I(x)=2\pi\int_0^\infty f(x+it)\,dt$. The integer 3 generates $(\mathbf Z/7^r)^\times$ since it has order 6 modulo 7 and $3^6\not\equiv1\bmod49$, followed by binomial lifting. Define
\[
 u_{r,j}=\frac{I(3^j/q)+I(-3^j/q)}{\Omega},\qquad
 b_{r,j}=u_{r,j}-u_{r,0},\qquad
 D_r(X)=\sum_{j=0}^{M_r-1} b_{r,j}X^j .
\]
By F31 Step 2, $64D^3 b_{r,j}\in\mathbf Z$, with multiplier prime to 7. Its proof applies to every reduced cusp of denominator prime to $2D$. The factor two from the opposite residues is already included. Write $\tau_q(\chi)=\sum_{a\bmod q} \chi(a)e(a/q)$. For any nontrivial primitive even $\chi$ of conductor $q$,
\[
 D_r(\chi(3))=\tau_q(\chi)L(E,\bar\chi,1)/\Omega.             \tag{1}
\]
Indeed the centering term cancels and the paired terms sum over all units exactly once. Additive Fourier expansion with positive height cutoff gives the Gauss sum for each frequency, including zero for nonunit frequencies. Equivalently use Mellin transforms in the half-plane of absolute convergence and continue to the center by cusp decay. At $r=1$ the nontrivial evaluations are only at the two cubic roots of exact order 3. The value $D_1(1)=-36$ is the sum of the **centered** vector, not a formula for the trivial twist. The untwisted sum $\sum_j u_{1,j}$ is $(a_7-2)I(0)/\Omega$ by the Hecke relation.

Use $w_t(r)=\operatorname{ord}_{X=t}(D_r\bmod 7)$ for $t=1,2,4$. The replay gives the following pairs of order and first nonzero Taylor coefficient.

| $q$ | $t=1$ | $t=2$ | $t=4$ |
|---:|---:|---:|---:|
| 7 | $(0,6)$ | $(0,4)$ | $(0,4)$ |
| 49 | $(4,2)$ | $(1,6)$ | $(1,4)$ |
| 343 | $(10,2)$ | $(6,3)$ | $(6,3)$ |

Here $D_1$ has vector $(0,-18,-18)$. The other vectors and integer checks are in `tower.log` and `tower.py`. Section 6 justifies the rounding.

## 3. Propagation and exact valuations

For $r\ge3$ and $a$ a unit modulo $7^{r-1}$,
\[
 \sum_{b=0}^{6} I((a+7^{r-1}b)/7^r)
 =a_7 I(a/7^{r-1})-I(a/7^{r-2}).
\]
This follows from $a_{7n}=a_7 a_n-7a_{n/7}$ with $a_{n/7}=0$ if $7\nmid n$, first with cutoff then by a limit. Here $a_7=0$ by cancellation under negation. Pair the two signs. Reduction of $D_r$ modulo $X^{M_{r-1}}-1$ therefore gives
\[
 -\left(\sum_{i=0}^6 X^{iM_{r-2}}\right)D_{r-2}
 + c_r\sum_{j=0}^{M_{r-1}-1}X^j,\qquad
 c_r=-u_{r-2,0}-7u_{r,0}.
\]
The constant $c_r=\sum_{i=0}^6 b_{r,iM_{r-1}}$ is 7-integral by the grid. Modulo 7 the multiplier of $-D_{r-2}$ is $(X^{M_{r-2}}-1)^6$, of order $6\cdot7^{r-3}$ at each $t$. The vector of constants has order $7^{r-2}-1$ at 1 and $7^{r-2}$ at 2 and 4. The discarded multiple of $X^{M_{r-1}}-1$ has order at least $7^{r-2}$. Hence for $r\ge4$
\[
 \boxed{w_t(r)=6\cdot7^{r-3}+w_t(r-2),\qquad
                  w_t(r)<6\cdot7^{r-2}.}                       \tag{2}
\]
Indeed the seeds obey the strict bound at 2,3. The propagated order is at most $6\cdot7^{r-3}+6\cdot7^{r-4}-1=48\cdot7^{r-4}-1<7^{r-2}-1$. The argument would not determine the trivial branch at $r=3$ from $r=1$, explaining the last seed.

For $r\ge2$ write a primitive character value on 3 as $\omega\zeta$ with $\omega^3=1$ and $\zeta$ of order $7^{r-1}$. In a 7-adic embedding $\omega\in\mathbf Z_7$ reduces to $t\in\{1,2,4\}$. Put $e_r=6\cdot7^{r-2}$. Then $v_7(\zeta-1)=1/e_r$ by the Eisenstein polynomial $\Phi_{7^{r-1}}(1+X)$. Expand $D_r$ about $\omega$. Lower coefficients through degree $w_t(r)-1$ have valuation at least one, the next is a unit and higher terms have strictly greater valuation than $w_t(r)/e_r$. Thus
\[
 v_7(D_r(\omega\zeta))=w_t(r)/e_r .
\]
In particular none vanishes. At $r=1$ both nontrivial values equal 18. This proves nonvanishing via (1). Each fixed $\omega$ contributes total valuation $w_t(r)$ over its $e_r$ primitive choices.

## 4. Exact growth of the primary groups

Use the F39 local note §§3–4, with the following checks for wild ramification. Write $F=F_r$ or $K_r$, $m=[F:\mathbf Q]$, $Y_F=\Sha(E/F)$, $J_F=\ker(\operatorname{cor}:Y_F\to Y_{\mathbf Q})$. Set
\[
 P_F=\prod_{\chi\in\widehat{\operatorname{Gal}(F/\mathbf Q)},\ \chi\ne1}
 D_{k(\chi)}(\chi(3)),\qquad 7^{k(\chi)}=\operatorname{cond}\chi .
\]
Use the **primitive** conductor for each factor. Conjugate pairs of Gauss sums contribute $7^{k(\chi)}$ since all characters are even. The conductor-discriminant identity gives
\[
 P_F=\sqrt{|\operatorname{disc}F|}\,
      L(A_F/\mathbf Q,1)/\Omega^{m-1},\qquad
 A_F=\ker(\operatorname{Res}_{F/\mathbf Q}E\longrightarrow E).
\]
No power $q^{(m-1)/2}$ is substituted for the discriminant here. The conductor-discriminant identity also follows by comparing completed zeta factors for $F$ and the primitive Dirichlet factors. All archimedean factors agree by total reality and the functional equations force the ratio of conductors to be one.

The cyclic order $m$ is odd, the field is real and totally ramified at 7 and $E$ has good reduction there. Each exact-order-$d$ component of the trace kernel for $d\mid m$, $d>1$, is the twist by $\mathbf Z[\zeta_d]$ as in F39. Over $\mathbf Q(i)$ its endomorphisms are the full ring $\mathbf Z[i,\zeta_d]$ and $[i]$ identifies it with its quadratic twist. Its central value over $\mathbf Q(i)$ is the square of its nonzero rational-field value by (1)–(2). The CM theorem [Burungale–Flach, Theorem 1.2 and Corollary 7](https://arxiv.org/pdf/2206.09874#page=7) and isogeny invariance as in F39 thus give the full rank-zero theorem for $A_F$. These applications involve only nontrivial characters.

It follows that no rank is gained. Prime-to-7 torsion descends by total ramification and good reduction. A 7-torsion point upstairs would give two independent points over $F(i)$ by applying $[i]$ and using opposite conjugation signs, forcing $\mu_7\subset F(i)$ by the Weil pairing. This contradicts uniqueness of the quadratic subfield $\mathbf Q(i)$. Conjugate differences of points therefore lie in the rational group of order two and vanish because the Galois group is odd. Thus $E(F)=E(\mathbf Q)$, the analytic order is unchanged and $A_F(\mathbf Q)=A_F^\vee(\mathbf Q)=0$. The dual identification uses the cyclic difference map. Restriction on $Y_{\mathbf Q}$ is injective by inflation-restriction.

In the notation of F39, let $I_v$ be the local norm indices. The trace exact sequence and [Milne, Arithmetic Duality Theorems I.6.26](https://jmilne.org/math/Books/ADTnot.pdf#page=100) give surjectivity of corestriction and
\[
 \#J_F\,m^4=\#\Sha(A_F/\mathbf Q)\prod_v I_v .
\]
In detail, the degree-two obstruction to lifting a locally trivial class vanishes by injectivity of localization for $A_F$. Local corrections lift by surjectivity in degree one for $A_F$. The kernel count then uses the kernel and cokernel of the map from the global norm quotient of order $m^4$ into the sum of local norm quotients. In particular there is **no** assertion $I_7=1$. Disintegration of the invariant-form volumes gives
$\tau(A_F)=\tau(\operatorname{Res}_{F/\mathbf Q}E)\prod I_v/\tau(E)$.
Here $\tau(\operatorname{Res}E)=\Omega^m c_F/\sqrt{|\operatorname{disc}F|}$ by [Milne, Proposition 2(b)](https://jmilne.org/math/articles/1972a.pdf) as in F39. The finite component product quotient $c_F/c_{\mathbf Q}$ is a power of two by odd unramified extension at the four bad places. The auxiliary rank-zero formula therefore yields
\[
 \#J_F=\frac{P_F}{m^4(c_F/c_{\mathbf Q})}=\frac{W_F^*}{W_{\mathbf Q}^*}.
\]
The last ratio uses summed heights and the F39 normalized first nonzero coefficient. For $K_2$ the valuation at 7 is $w_1(2)-4=0$. Since any base class killed by 7 injects into $J_{K_2}$, the base has trivial 7-primary part. Hence all upstairs 7-primary classes are in $J_F$, without assuming base finiteness. We obtain the exact formulas
\[
 \boxed{\begin{aligned}
 \log_7\#Y_{F_r}[7^\infty]&=\sum_{k=2}^r\big(w_1(k)+w_2(k)+w_4(k)-4\big),\\
 \log_7\#Y_{K_r}[7^\infty]&=\sum_{k=2}^r\big(w_1(k)-4\big).
 \end{aligned}}
\]
Indeed the degree-$7^{r-1}$ subfield uses exactly $\omega=1$ and the two initial cubic evaluations are 7-units. The empty sums are zero.

## 5. Absolute recovery by primitive central values

For $r\ge2$ and $7\nmid m$ put
\[
 S_q(m)=\frac1{M_r}\sum_{\chi\bmod q\ {\rm primitive,\ even}}
                  \chi(m)L(E,\bar\chi,1)/\Omega .
\]
The denominator counts **all** even characters. For the primitive ones $\tau_q(\chi)^{-1}=\overline{\tau_q(\chi)}/q$. For any imprimitive character modulo $q$ its Gauss sum at modulus $q$ vanishes by summing the seven lifts, including for the trivial character since $r\ge2$. Consequently (1) and full even-character orthogonality give
\[
 S_q(m)=\frac1q\sum_{j=0}^{M_r-1}2b_{r,j}\cos(2\pi m3^j/q)
       =\frac1{q\Omega}\sum_{a\bmod q}^{*}2\cos(2\pi ma/q)I(a/q).
                                                               \tag{3}
\]
Indeed the two residues in the Gauss inversion are $a=\pm m3^j$. The constant subtracted from the symbols cancels because the Ramanujan sum for $m$ a unit is zero.

We claim uniformly for $1\le m\le q/14$ with $7\nmid m$,
\[
 S_q(m)=\frac67\frac{a_m}{m\Omega}+O_{E,\epsilon}(q^{-1/4+\epsilon}).
                                                               \tag{4}
\]
For a unit $a$ let $b\equiv-(Na)^{-1}\bmod q$. The Fricke transformation from F39 local §5, now split at height $t>0$, gives
\[
 I(a/q)=\sum_{n\ge1}\frac{a_n}n
 \left(e(na/q)e^{-2\pi nt}
       + e(nb/q)e^{-2\pi n/(Nq^2t)}\right).
\]
The plus sign uses root number $+1$. Both sums converge absolutely. Take $t=q^{-3/2}$. Inserting the first sum in (3) gives the multiplier
\[
 \sum_{\pm}\left(\mathbf1_{q\mid n\pm m}
                   -\tfrac17\mathbf1_{q/7\mid n\pm m}\right).
\]
At $n=m$ only the difference for $n-m$ contributes, giving $6/7$. Replacing its exponential by one costs $O_E(q^{-1/2})$ by $|a_m|\le2m$. Other positive indices are of shape $kq/7\pm m$, $k\ge1$, at least $kq/14$. By the Euler roots and the divisor bound $|a_n|\ll_\delta n^{1/2+\delta}$. The total absolute contribution is
\[
 \ll_{E,\delta} q^{-1/2+\delta}\sum_{k\ge1}
                  k^{-1/2+\delta}e^{-c k/\sqrt q}
 \ll_{E,\delta} q^{-1/4+3\delta/2}.
\]

For the reflected part the inner sums are
$\sum_{a\bmod q}^* e((ua+v/a)/q)$, $u=\pm m$ a unit and $v=-nN^{-1}$. They are bounded by $2\sqrt{7q}$. Indeed put $h=\lfloor r/2\rfloor$, write $a=x+7^{r-h}y$ and sum over $y\bmod7^h$. The inverse expands to first order modulo $q$. This forces $ux^2\equiv v\bmod7^h$, which has either no unit solutions or two by simple lifting. There are at most $2\cdot7^{r-2h}$ possible $x\bmod7^{r-h}$, each costing $7^h$. Thus the reflected part is
\[
 \ll_{E,\delta} q^{-1/2}\sum_{n\ge1}n^{-1/2+\delta} e^{-c_E n/\sqrt q}
 \ll_{E,\delta}q^{-1/4+\delta/2}.
\]
Taking $\delta$ sufficiently small proves (4).

Set $C_4=(d/dz)^4[A^z\Gamma(1+z)L(E,1+z)]_{z=0}$ and
\[
 H_n=\frac2A\int_1^\infty(\log v)^4 e^{-nv/A}\,dv,\qquad
 K_m=\sum_{i\ge0}(-7)^iH_{49^i m}.
\]
Splitting the completed Mellin integral at $v=1$ gives $C_4=\sum_n a_n H_n$. Since $a_7=0$ one has $a_{7^{2i}m}=(-7)^i a_m$ and $a_{7^{2i+1}m}=0$ for $7\nmid m$. Both regroupings converge absolutely by exponential decay. We obtain
\[
 \boxed{\frac{C_4}{\Omega}=
 B_r+O_{E,\epsilon}(7^{-r(1/4-\epsilon)}),\qquad
 B_r=\frac76\sum_{\substack{1\le m\le 7^r/14\\7\nmid m}}mK_m S_{7^r}(m).}       \tag{5}
\]
Indeed $\sum_m m|K_m|<\infty$ and the omitted tail of the target series is exponentially small in $7^r$. In particular
$C_4/\Omega=B_2+\sum_{r\ge2}(B_{r+1}-B_r)$ with **absolute convergence of the grouped differences** by (5). This is no claim of absolute summability of the individual character terms across levels. The series for an individual central value at the critical point was never interchanged without a cutoff or analytic continuation.

At analytic order four $W=C_4/(96\Omega R)$, so (5) supplies an absolute formula using only primitive rank-zero complex central values divided by the fixed period, the known conductor and the regulator. In contrast, replacing each family by its product in §4 loses the signed linear data in (3). On finite base data each relative ratio preserves $\sqrt{W_F^*/\#Y_F}$ exactly. All such multiplicative identities, even at infinitely many levels, remain valid after common positive scaling of their leading coefficients. This observation concerns the identities alone. The absolute formula (5) is not invariant under that scaling with the individual twists held fixed.

## 6. Verification of the seeds

Run the companion Python program with assertions enabled and compare the complete output with the log. The computation specializes F39's integer method, with **all** frequencies modulo $q$ retained, including the nonunits. Under the F38 precision review §1 coefficient formula, the residue sums used here are
\[
 U_k=\sum_{\substack{n\le R_0^2\\ n\equiv k\bmod q}}
       \frac{a_n}n e^{-n/(Aq)},\qquad R_0=\lfloor\sqrt{80\cdot7000q}\rfloor+1.
\]
With $c=-\log_3(N)\bmod M_r$ in the unit quotient, the raw symbol numerator is approximated by
\[
 \sum_{k\bmod q}U_k\left(2\cos(2\pi k3^j/q)
                            +2\cos(2\pi k3^{c-j}/q)\right).
\]
This follows from the split formula in §5 at $t=1/(q\sqrt N)$ since the opposite residues have already been paired. The reflection sign agrees with the matrix
$\left(\begin{smallmatrix}aN&(-1-aNb)/q\\qN&-Nb\end{smallmatrix}\right)\in\Gamma_0(N)W_N$
and the Fricke eigenvalue $-1$.

Here are conservative error bounds for all three levels. Write $B=2^{200}$, $M=64D^3$. By $A<7000$ and $|a_n|\le2n$ the discarded tail costs at most $2Aq e^{-80}$ per exponential sum. Multiplication by 8 for reflection, signs and centering and by $M/\Omega<6\cdot10^{13}$ gives less than $10^{-12}$ in grid units.

* The constants use the same integer Machin, square-root and AGM iteration as F39 local §5. Machin's two 80-term sums have error below $2000/B$ by the alternating bounds and $5^{161}>B$. The error in the initial square root is below $1/B$. With Lipschitz bound two per AGM step on the input interval and final grid separation below 10, the twelve steps bound the resulting period error by $10^6/B$, including the fourth root and division. The period formula is $\Omega=2\pi/(D^{1/4}\operatorname{AGM}(\sqrt2,1))$. The two periods exceed $1/2$.
* The exponent input $1/(Aq)$ has error below $3/B$ and magnitude below $10^{-4}$. The degree-31 alternating Taylor evaluation with flooring gives the first exponential within $100/B$. The odd-ratio recurrence to index $j$ charges $j^2$ initial errors and $j^2-1$ floors since all factors lie in $[0,1]$. Thus each stored weight has error below $3\cdot10^{10}/B$ as $R_0^2<2\cdot10^8$.
* The Gaussian enumeration of F38 precision §1 uses fewer than $2\cdot10^8$ pairs, each with absolute multiplier at most two after division by the norm. The sum of the absolute errors of the $U_k$ is below $3\cdot10^{19}/B$ and the absolute mass below $5\cdot10^8$. Each cosine argument has error below $2001/B$. The Taylor recurrence through degree 198 has error below $10^6/B$, since $4^{200}B<200!$ and each floor contributes to later terms with total multiplier at most $\cosh(4)<28$.
* The dot products, centering and nearest-integer comparisons are exact in the stored integers. The total fixed-point error after period division and scaling by $M$ is below $10^{39}/B$. The program checks that each scaled approximation lies within $10^{-6}$ of the supplied grid integer. Since each exact value lies on the grid, these checks determine all coefficients. The reported Taylor pairs use $\sum_{k\ge j} b_{r,k}\binom{k}{j}t^{k-j}\bmod 7$.

## 7. Scope of the absolute result

The data in (5) are more informative than the sizes of the finite groups in §4. Neither the products of Gauss-normalized values nor the valuations specify the individual complex numbers used there. Even exact access to the centered rational symbol vectors still leaves the archimedean kernels $K_m$ and the comparison with the full regulator. Exponential decay in the level $r$ by itself supplies no height bound on the limit. The remaining identity at order four and finite $s$ would be $\lim B_r=96Rs$. No unproved evaluation of this limit was used. In particular this note does not obtain the irreducible polynomial required by F39 Step 25.
