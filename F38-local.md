# F38. Replacing the large primes using the actual logarithm

## Result and limit

F37 Steps 14–15 rule out a uniform comparison in the **original** degree-four representatives. Here is a way around that particular obstruction. The ten reduced numerators at $n=\#E(\mathbf F_q)$ can all be replaced by **positive integers factored entirely below $q$**, with identical residues modulo $q$, for which the new log-height error is smaller than any fixed power of $1/q$. This improves the original $O(q^{-2})$ height error and removes all large primes simultaneously. The logarithmic mass away from 2 in each replacement is $O((\log q)^4)$, against total mass of order $q^2$. The replacements admit a common integral scaling with the analytic side. No deformation of the real logarithm is used.

The same construction permits arbitrary unit residues, even with identical powers of 2. This is a limitation on using small prime support, positivity, common integral scaling or highly accurate real approximation as grounds for an arithmetic transfer. It gives no cofinal strict excess by itself. In particular I have no proof of $W=1$, of the missing support exclusions or of the Step 28 limit.

## 1. An exact archimedean correction from the addition law

Use $D=7585$, $x(X)=a_X/b_X$ reduced for $X\in2E(\mathbf Q)$, with $a_O=1,b_O=0$, and $h$ the full canonical abscissa height. By F18 Steps 4–5, $a_X>0$, $(a_X,2D)=1$ and $b_X$ is even. Write $u(X)=\sqrt D/x(X)$ on the connected real component, extended by zero at the origin. Thus $0\le u\le1$. One has the following equality of **integers**:
$$
a_{X+Y}a_{X-Y}=(a_X a_Y+D b_X b_Y)^2.                         \tag{1}
$$
Indeed the unordered pair of abscissas, represented by the binary quadratic with those projective roots, has coefficient triple (using the unsigned middle coefficient)
$$
\big((a_Xa_Y+Db_Xb_Y)^2,\quad
2(a_Xb_Y+a_Yb_X)(a_Xa_Y-Db_Xb_Y),\quad
(a_Xb_Y-a_Yb_X)^2\big).
$$
This follows by adding and multiplying the chord formulas, with equality at coincident arguments by duplication or continuity. The triple is primitive. At primes dividing $2D$ the first coordinate is a unit. At every other prime, vanishing of the third and first would force equal finite abscissas $x=y$ with $x^2=-D$, making the middle coordinate proportional to $-8Dx\ne0$. The product of the two individual primitive linear forms is primitive by reduction modulo each prime. The positive sign of the first coordinate proves (1).

Let $e(X)=h(X)-\log a_X$. This extends continuously to the connected real circle. In fact F18 gives, by iterating the numerator duplication with no common factor,
$$
e(X)=\tfrac12\sum_{k\ge0}4^{-k}\log(1+u(2^kX)^2).
$$
Uniform convergence suffices. From (1) and the parallelogram identity,
$$
\tfrac12(e(X+Y)+e(X-Y))=e(X)+e(Y)-\log(1+u(X)u(Y)).
$$
For fixed rational double $X$ this extends to every real $Y$ on the circle by continuity and density of multiples of any nontorsion rational double. Integrate in normalized Haar measure. The two translated integrals cancel the integral of $e(Y)$, giving
$$
\boxed{h(X)=\log a_X+
\frac{\int_0^\pi \log(1+u(X)\sin^2 t)(1+\sin^2 t)^{-1/2}\,dt}
{\int_0^\pi (1+\sin^2 t)^{-1/2}\,dt}.}                         \tag{2}
$$
Indeed the invariant measure is proportional to $|dx/(2y)|$, which becomes a constant times $du/(\sqrt u\sqrt{1-u^2})$ on each branch. Set $u=\sin^2 t$. The group and invariant differential facts used here are standard, see [Silverman, *The Arithmetic of Elliptic Curves*, 2nd ed.](https://www.math.brown.edu/johsilve/AECHome.html), Chapters III, VI, VIII. The exact numerator and height conventions are F18 Steps 4–5.

Both integrals can be replaced by equal-weight values at $t=\pi j/q$, $0\le j<q$, with uniform error $O(e^{-q/2})$ in the quotient. On $|\Im t|\le1/4$, $\Re\sin^2t\ge-\sinh^2(1/4)$, so all indicated principal branches are analytic and uniformly bounded. Shifting Fourier integrals to the two edges bounds the coefficients at frequency $2k$ by $O(e^{-|k|/2})$. Only multiples of $q$ survive averaging, and the denominator average is at least $1/\sqrt2$. For each of the ten points $P$ in F33 Step 16 take $X=nP$ and call the resulting right side $T_P$. Then
$$
T_P=n^2h(P)+O(e^{-q/2}).
$$
This estimate is independent of any Selmer or rank comparison.

**Direct rational version without fitting the target height.** Put $s_j=\sin^2(\pi j/q)$, $w_j=(1+s_j)^{-1/2}$ and choose $v_j=2^{-q}\lfloor2^q s_j/\sqrt D\rfloor$. Define
$$
C_j=a_X+D b_X v_j.
$$
These are positive rationals computable using real algebraic numbers alone. Every $C_j$ reduces to $a_X$ at the good odd prime $q$ when $X=nP$, since $q\mid b_X$. Choose nonnegative integers $m_j$ totaling $2^q$ and differing from $2^q w_j/\sum w_i$ by at most one, by flooring and distributing the deficit. Then
$$
\frac1{2^q}\sum_j m_j [C_j]
$$
is an explicit rational combination whose residue-character value is exactly $[a_X]$ at every odd characteristic under consideration. Its real value differs from $T_P$ by $O_E(q 2^{-q})$, since $Db_X/a_X\le\sqrt D$ and after removing the common $\log a_X$ every individual log increment lies between zero and $\log 2$. This gives the exponential precision directly at the rational arguments, with no height or regulator supplied as input. Section 2 can also be applied to each $C_j$ individually with $T=\log C_j$, $b=C_j\bmod q$, before averaging, to obtain the small-prime support bound.

As a check, exact rational chord addition verified (1) on the 441 ordered pairs from the ten doubled F33 inputs, their doubles and the origin. In a separate floating-point check the 128-point quotient in (2) and the 24-term duplication correction differed by at most $1.3\cdot10^{-15}$ there. This numerical check is not a proof.

## 2. Positive integers with prescribed residue and real logarithm

Here $q$ tends to infinity through odd primes. Write $J=\lfloor\log\log q\rfloor$, $L=\log q$. There is an explicit odd integer $V_q$ with all prime factors below $q$ and $\log V_q=O(L^4)$, independent of the target and residue. For every real $T\asymp q^2$ positive and **every** nonzero $b\bmod q$, there exists a positive integer $B$ with
$$
B\equiv b\pmod q,\qquad
\max_{\ell\mid B,\ \ell\text{ prime}}\ell<q,\qquad
|\log B-T|\le q^{-J/2},
$$
$$
v_2(B)=\left\lfloor\frac{T-\log V_q}{\log2}\right\rfloor,
\qquad
\log(B/2^{v_2(B)})=O(L^4).                                      \tag{3}
$$
The implicit constants in the precision and tail estimates are independent of $b$. The floor can be lowered by any integer between 0 and $L$ by increasing the reserve constant below. This avoids needing exact equality tests on a real target.

### Small logarithms of congruent fractions

For $1\le r\le J$ and positive $t\equiv q\pmod4$ take $d_i=t(1+4i)$ for $0\le i\le r$. Use only $t\le q/(100r^2)$, so $5d_i<q$ for all these indices. Put
$$
U_{r,t}=\prod_{i=0}^r
\left(\frac{(q+5d_i)/2}{(q+d_i)/2}\right)^{(-1)^{r-i}\binom ri}.
$$
All displayed integers are odd, positive and strictly below $q$. Each ratio reduces to 5 modulo $q$, so $U_{r,t}\equiv1\pmod q$.

Put $h_{r,t}=|\log U_{r,t}|$. This is the absolute $r$th forward difference, with starting point $t$ and step $4t$, of $f(x)=\log(q+5x)-\log(q+x)$. Its $r$th derivative has constant sign and magnitude
$$
(r-1)!\left((5/(q+5x))^r-(1/(q+x))^r\right).
$$
Throughout $t\le x\le(1+4r)t$ we have $5x/q\le1/(4r)$. Integrating the derivative on the $r$-cube of side $4t$ gives
$$
\tfrac12 (r-1)!(20t/q)^r\le h_{r,t}\le(r-1)!(20t/q)^r.          \tag{4}
$$
For the lower constant use $(1+1/(4r))^{-r}-5^{-r}\ge e^{-1/4}-1/5>1/2$.

For each $r$, start at the least allowed $t\ge 8r$, then repeatedly take $t+4\lceil t/(8r)\rceil$ while staying within the upper bound. Consecutive ratios are in $[1+1/(2r),1+1/r]$, the last $t$ exceeds $q/(200r^2)$, and there are $O(rL)$ choices. Orient the fractions by inversion to have positive logarithm. The resulting list of positive logarithms, when sorted in descending order, starts at least at $1/20$, has consecutive ratios at most $2e$, and ends at most at $q^{-J/2}$ for large $q$. Indeed within each row both directions of each neighboring ratio are bounded by $2e$ by (4). The smallest-end sample for $r$ has log at most $(r-1)!(240r/q)^r$. For $r<J$ this is less than the largest-end sample in row $r+1$, which is at least $r!/(2(10(r+1)^2)^{r+1})$. The analogous comparison with the two rows interchanged also holds, uniformly since $J\log J=o(L)$. Thus their ranges overlap, and sorting the union cannot create any larger gap.

### Reserve and adjustment

Write these oriented fractions as $A_i/B_i$ directly from the product, with no need for reduction. Both logarithms are $O(2^rL)$ in row $r$. Put
$$
V_q=\prod_i(A_i B_i)^{\lceil200 L\rceil}.
$$
Its log is $O(L^3 J 2^J)=O(L^4)$, because $2^J\le L^{\log 2}$. The reserve permits any signed powers of these fractions up to $\lceil200 L\rceil$ while preserving integrality and oddness.

Every nonzero residue is a product of three odd positive integers below $q$, for $q$ large. Let $O$ denote their set of residues, of size $(q-1)/2$. It contains 1 and is not a subgroup, since 3 times an odd integer strictly between $q/3$ and $2q/3$ has even reduced representative. Hence $|O^2|>|O|$ and $O^2$ intersects every translate of $O^{-1}$.

Take the exponent $k$ in (3). Choose a product $c$ of three such odd integers representing $b2^{-k} V_q^{-1}$ modulo $q$. The log of $2^k V_q c$ differs from $T$ by at most $5L$, even with the allowed decrease of $k$. Adjust the discrepancy by nearest integer multiples of the ordered logarithms. The first coefficient has magnitude at most $100 L+1$, each later one at most $e+1$ by the preceding half-step error and the ratio bound. The final discrepancy is at most half the smallest step. Multiplying $2^k V_q c$ by the corresponding powers proves (3). All adjustment factors are 1 modulo $q$. The odd part costs at most twice the reserve log plus $3L$.

The argument also permits a different fixed precision tradeoff by taking $J=\lfloor c_0\log q\rfloor$ for fixed $0<c_0<2/\log 2$. To justify the overlap estimate directly in this case, divide the small-end upper bound by the next large-end lower bound. Its log is $-rL+O((r+1)\log(r+1))$, negative uniformly in these rows. The last small-end log is at most $q^{-J/2}$. The odd-part mass is $O(L^4 q^{c_0\log 2})=o(q^2)$. Thus one can achieve $\exp(-c(\log q)^2)$ accuracy for every fixed $c<1/\log2$ while retaining concentration at 2.

## 3. Applying the construction to both quantities

For a good odd $q$, $n=\#E(\mathbf F_q)$ is even and $q\nmid a_{nP}$ since $nP$ reduces to the origin. Use (3) with $T=T_P$ from (2) and $b=a_{nP}\bmod q$. Call the result $B_P$. In the F33 half-polarized determinant replace $[a_{nP}]/n^2$ by $[B_P]/n^2$. At **every** additive residue character at $q$ of characteristic prime to $2n$ all ten evaluations remain exact. At the real logarithm the determinant has value
$$
R+O_E(n^{-2} q^{-J/2}).
$$
The estimate is immediate by telescoping the determinant with its bounded normalized entries. In particular this is a replacement at the level of the ten integer inputs, not a fit to a desired determinant value.

One can also use the additive logarithm of **one integer per side**. Write
$$
\mathfrak a=\frac{[z^4]F(z)}{4\Omega}
=\frac{1}{12\Omega}\int_0^\infty t^3 H(t)\,dt
$$
in F37 Steps 16–18. This is positive and equals $RW$ on analytic order four. For a finite approximation truncate $H$ to indices $j\le q$ and integrate through $\log q$. The error is $O_E(e^{-c q})$ for some $c>0$, since $|a_j|/j\le2$, the geometric denominator is bounded below by $1-e^{-1/A}$ and the tail beyond $\log q$ decays as $e^{-e^t/A}$. Call the result $\mathfrak a_q$. Let $R_q$ be the determinant of the ten $T_P/n^2$ above, so $R_q-R=O_E(n^{-2}e^{-q/2})$. None of these computations sets either quantity equal to the other.

For a squarefree $M\mid q-1$ as in F34, choose a nonzero additive logarithm $\lambda_p:\mathbf F_q^\times\to\mathbf F_p$ for each $p\mid M$. The joint map is onto by cyclicity and CRT. Thus there are units $b_N,b_R$ realizing at all $p$ any desired pair of finite values, including the actual corrected modular-symbol moment and the nonzero determinant of F34 Step 20, respectively. The finite computation uses no real derivative. With $T=n^2\mathfrak a_q,n^2R_q$ and these respective residues use (3) to obtain $B_N,B_R$. Then
$$
\frac{\log B_N}{\log B_R}=\frac{\mathfrak a}{R}
    +O_E(n^{-2}q^{-J/2}),\qquad
\frac{\lambda_p(B_N)}{\lambda_p(B_R)}
     =\frac{\lambda_p(b_N)}{\lambda_p(b_R)} .
$$
The finite ratios are the prescribed raw ratios regardless of their interpretation. Identifying their zeros with support via F33–34 needs that arithmetic input. Alternatively prescribe the binary support indicators themselves and denominator one if the actual Selmer data are given, bypassing that interpretation. In the latter case the support data are inputs, not conclusions.

## 4. Exactly what this bypasses

In the primewise norm of F37 Step 15, each $[B_P]/n^2$ differs from $h(P)[2]/\log 2$ by $O_E((\log q)^4/q^2)$. Indeed the weighted mass off 2 has this bound, and actual evaluation gives the bound for the remaining coefficient. Therefore the new determinant differs in this norm from $R[2]^4/(\log 2)^4$ by the same order. The same concentration holds for the two degree-one representatives in §3. There is no longer a large-prime deformation vanishing on the determinant and fixing everything below $q$. This does not contradict F37, whose statement concerns the original integer representatives.

The reserve permits replacing **every** finite residue by an arbitrary other one with unchanged $v_2$, the same real accuracy, and the same bound on the odd part. Thus the concentration and precision proved here are compatible with a zero numerator residue at any chosen prime as well as with a unit there. They also work for a perturbed archimedean target. A positive comparison would still have to exploit the actual origin of the modular-symbol and Kummer residues and relate them to the real target. In particular no claim that a ratio of real logarithms is a rational lift is justified by (3). Applying the F37 excess test to these data leaves its original scalar and support requirements.

Concrete formal targets include primitivity of the three addition coefficients away from $2D$, the binomial residue cancellation, the half-size subset product lemma, and the nearest-integer reserve inequality. No formal verification is claimed here.
