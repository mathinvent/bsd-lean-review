# F40. Review of the prime and power-series tests

## 1. Scope and verdict

The prime gap, noncentral cancellation, radius obstruction and exponential direct variant in general40 check on the stated hypotheses. Two improvements are possible. Both logarithmic losses in (6) and (11) can be removed. There is also an exact extended limit
\[
 \boxed{\lim_{X\to\infty}\frac1{\log\log X}\sum_{p\le X}
              \frac{|T_p-\Lambda/p|}{p}
 =\begin{cases}|C|&\text{finite group and order four},\\
               +\infty&\text{otherwise}.\end{cases}}                 \tag{A}
\]
On the negative drift branch the liminf with denominator $\log X$ is at least 4. This last normalization is not justified by escape of mass for order four and infinite group.

Use F39 Step 9, the F38 marked Mellin and jump inputs, and the original F39 general transfer (4) in its full scope. In particular the raw count needs the eventually exact $s_y$ multiplier, the quantitative sharp twist moment and the bounded geometric shifts. The transfer includes the auxiliary rank-zero theorem and converse specified in F39. An $o(1)$ identity for the observation alone is insufficient. The separate direct variant in §5 of general40 has no twist requirement. No rational rank theorem, base finiteness or zero-line theorem is used below as a standing assumption.

## 2. Prime mean and density

Write $e_j=T_j-\Lambda/j$. Under order four with finite group the estimate $e_j=C+O_E(j^{-1-\eta})$ makes the absolute-value correction summable even over all integers and gives (1). The numerical gap uses the separate window and support inputs. On the positive exponential branch and order four with infinite group, $e_j\to+\infty$. On every infinite-group branch one has entire intervals of exponential growth from F38 Step 9, of fixed positive relative length, hence the stated limsup by the prime number theorem. On the negative drift branch with finite group $e_j=-4\log j+O_E(1)$.

The remaining drift case satisfies $e_i=b-4\log i+d_i+O_E(i^{-1})$ by summing the $O(i^{-2})$ difference error in F39 Step 12 and using Step 9. For any sequence of k with $|e_k|=O(\log k)$, the plateau of F39 Step 11 applies. Its terminal tail is $O(\log k)$ and earlier tails decrease by a factor at least 16 per step. Thus
\[
 e_i=b+L_k-4\log i+o(1)
 \quad(500\log\log k\le i\le k-\sqrt k)                         \tag{B}
\]
uniformly.

If ordinary prime means are bounded along some X, a terminal prime in $[(1-\delta)X,X]$ has bounded $|e_k|$ for each fixed small $\delta>0$. Apply (B) on $[\delta X,(1-2\delta)X]$. The minimizing constant can be projected onto the range of $\log(p/X)$ without increasing cost. The prime number theorem is uniform for the resulting compact Lipschitz family by a finite net. Reflection in the interval midpoint shows that the optimum is its logarithm. Thus the lower limit of the means is at least $4\log2$ as claimed.

For the density bound let k be the last qualifying prime $\le X$. With $|e_k|\le t$ and k unbounded, (B) restricts all qualifying primes in $[\delta k,k-\sqrt k]$ to a single interval of endpoint ratio at most $\exp(t/2+o(1))$. Its length is at most $(1-e^{-t/2}+o(1))k$. On endpoints in $[\delta k,k]$ the prime count equals length divided by $\log k$ up to $o(k/\log k)$ uniformly. The top strip costs at most $\sqrt k+1$ primes and the lower strip contributes relative mass at most $\delta+o(1)$. Dividing by $\pi(X)\ge\pi(k)$ then letting $\delta$ decrease to zero proves the assertion in the scope of (2). Finite order four with trivial group can have density one in the fixed window.

## 3. Reciprocal prime weights

Only the drift case in (A) needs more than the prime reciprocal asymptotic and convergence of $|e_j|$ to a finite or infinite extended limit. Suppose on this branch that $\sum_{p\le X}|e_p|/p$ divided by $\log X$ is bounded on a subsequence. For fixed $0<\delta<1/4$ choose a prime $k\in[X^{1-\delta},X]$ with $|e_k|\ll_\delta\log k$ by partial summation, since the sum of $1/p$ on this band tends to $-\log(1-\delta)>0$. Use (B) on $[k^{\delta^2/2},k/2]$. For the reciprocal prime measure the mass below $k^\delta$ in this interval tends to $\log(2/\delta)$, while the mass above it tends to $\log(1/\delta)$. A minimizing median for the weighted absolute deviations of $\log p$ thus lies at most at $\delta\log k$. Retaining only the contribution above $k^\delta$ at that median gives
\[
 \sum_{p\le X}\frac{|e_p|}p
 \ge4\sum_{k^\delta<p\le k/2}\frac{\log p-\delta\log k}{p}
       -o(1)
 =(4+o(1))(1-\delta-\delta\log(1/\delta))\log k.
\]
The uniform error in (B) costs $o(1)$ on this band. Since $\log k\ge(1-\delta)\log X$, letting $\delta$ decrease to zero gives the promised liminf of 4 and proves (A). On the drift branch with finite group the normalized limit is exactly 4. On order four with infinite group, sparse hypothetical jumps could leave intervals with a large but nearly constant excess. Thus no corresponding $\log X$ rate follows by this argument on that branch.

A further exception-set bound is available on the drift branch. For each fixed $0\le\alpha<1$,
\[
                 \sum_{p:\ |e_p|\le(\log p)^\alpha}\frac1p<\infty .
\]
Start at the last qualifying prime $k\le X$. The strip $k-\sqrt k<p\le k$ costs $O(k^{-1/2})$. Select the last qualifying prime j in $[500\log\log k,k-\sqrt k]$, if one exists. By (B) every qualifying p in this interval satisfies $4\log(j/p)\le 2(\log j)^\alpha+o(1)$, so $p\ge j^{1/2}$ for large j. Partition this range into $O(1+(\log j)^\alpha)$ dyadic intervals using the bound for $j/p$. Its total cost is $O((\log j)^{\alpha-1})$ by the prime counting upper bound. Repeat with the largest survivor below $500\log\log k$. Since j exceeds the next terminal prime when present and these terminal primes at least double on the logarithmic scale in reverse order, costs are summable uniformly in X, with the final step and a fixed initial segment absorbed.

## 4. Cancellation, radius and the direct variant

At the origin $z(0)>1/2$ fixes the Euler germ. The omitted zeroth observation changes G by an entire constant. The exponent applied to the term $-2\kappa\log(LB/z^r)/z$ is exactly one on its logarithm. Thus the product (10) agrees with the germ by equality of power series. Its extension has no inverse of L. Noncentral zeros inside the image disk cause no pole, regardless of multiplicity. For finite group, $\mathcal D=2\kappa\log s/z+A_1$, with $A_1$ from a bounded interval, giving the factor $1/s$ at $w=1$. Factoring $z^d$ from the denominator gives the stated $\kappa^{-d}$. The regular term of $G$ is treated below. Positive d entails d successive partial sums and negative d gives a fixed finite difference.

For infinite group, on $|w|<q_*$ the excess transform converges absolutely since $\Re z>1/2$. Let $t=\log Y$ at arbitrarily late jumps. On $[t,2t]$, $2\log s_y\ge2Y$ dominates the cap, $f_0=o(e^{u/2})$, and $\sqrt{\lfloor e^u\rfloor}\sim e^{u/2}$ uniformly. Hence $\mathcal D(w_t)\gg t$ for real $z(w_t)=1/2+1/t$. The prefactors of this exponential in (10) are bounded at $q_*$. Since $q_*-w_t\asymp1/t$, a holomorphic continuation through this point would decay faster than every fixed power along a real sequence and therefore vanish identically. This contradicts $F(0)=1$. A lower bound for L at $q_*$ is unnecessary.

For the direct variant the harmonic correction uses the analytic logarithm of $(1-e^{-z})/z$ with value zero at zero. It exists on the indicated disk because $|\Im z|<\pi/16$ and this quotient is nonzero. The geometric cost $O_E(y^{-1/2})$ is exponential in u. The uniform radius $101/100$ is admissible, since $64-63(101/100)=37/100$. The tail cut at $j^2$ costs an entire correction by evaluating the generating function of the positive weights at a fixed small positive w. The new- and old-prime jump proofs apply at exactly the levels given. The $2^{-j}$ perturbations have radius at least two as a series and thus leave the factor at 1 unchanged. No effective bound on the last jump follows.

## 5. Removing both logarithmic losses

Use $G,H,U,V$ of general40 §3. That section's bounds follow directly on the stated transfer. The coefficient difference of G gains $n^{-1/2}$ since the centered variance of $\mu_n$ is $O(n)$ and its ratio in (8) is exact. The Parseval estimate follows from $[w^n]H=O((n+1)^{-1})$, the bounded range of H and the chain rule. In particular it does not require absolute summability of the coefficients of H. The following sharper argument uses the actual geometry of the raw input.

**Rank at least two.** Put $\beta=r/(r+1)$. The geometric integrand satisfies $g(u)=O_E((1+u)^{-\beta})$. Indeed, for a lattice ball of radius R its count differs from the volume divided by covolume by $O_E(R^{r-1}\rho+R^{(r-1)/2}\rho^{-(r-1)/2})$ after squeezing by balls enlarged and shrunk by $\rho$ convolved with a smooth probability supported in that radius. For the second term, sum the nonzero Fourier transforms bounded by $O_{E,N}(R^{(r-1)/2}|\xi|^{-(r+1)/2}(1+\rho|\xi|)^{-N})$ using the F39 §3 spherical estimate and divergence theorem. Choosing $\rho=R^{-(r-1)/(r+1)}$ proves a relative discrepancy $O_E(R^{-2r/(r+1)})$. Bounded shifts in squared length cost $O(R^{-2})$ in relative volume by the two constant-shift bounds. Apply this with $R=\sqrt u$ and use the logarithms of the normalized counts. The possible omitted origin at rank four costs $O(u^{-2})$.

Consequently $U_n=O_E((n+1)^{-\beta})$ and $H_n=O_E((n+1)^{-\beta-1/2})$ by the same ratio and concentration proof. Here subscripts refer to coefficients. The latter majorant is summable and convolution with itself costs at most a fixed multiple. Thus $v_n=O_E((n+1)^{-\beta-1/2})$ by the entire series of $\Phi$. In $UV=(e^H-1)/(1-w)$ the half with $k\le n/2$ in $\sum v_kU_{n-k}$ costs $O_E(n^{-\beta})$. The other half costs $O_E(n^{1/2-2\beta})$. This proves the improved bound $O_E(n^{-\beta})$ in place of (9).

At marked rank four the extra information $U_n=-\Lambda/(2n)+O_E(n^{-1-\eta})$ holds with $0<\eta\le1/4$. The estimate for V just proved is $v_n=O_E((n+1)^{-13/10})$, and $V(1)=1$. On $k\le n/2$ replacing $1/(n-k)$ by $1/n$ costs $O_E(n^{-13/10})$ by the truncated first moment. The complementary range costs $O_E(n^{-13/10}\log n)$, absorbed by $O_E(n^{-1-\eta})$. Analytic multiplication by J gives
\[
 \boxed{P_n=\frac Ws\left(1-\frac{\Lambda}{2n}\right)+O_E(n^{-1-\eta}).}
\]

**Rank one.** Define $\psi(x)=1/2-\{x\}$. With $\lambda=R$ for points and $\lambda=1$ for vectors, each normalized log count at large u has the form
\[
 \frac{\sqrt\lambda}{\sqrt u}\psi(\sqrt{u/\lambda})
   +O_E(u^{-1})
   +O_E(u^{-1/2})\mathbf1_{\{\exists k\ge0:\ |u-\lambda k^2|\le C_E\}} .
\]
In fact the unshifted count, after dividing away the torsion multiplicity, is $2\lfloor\sqrt{u/\lambda}\rfloor+1$. All height shifts are bounded and at most a bounded number of terms change at each large u. Taking the logarithm gives the formula. The two errors have Laplace integrals bounded by $O_E(1+\log(1/\sigma))$ for $\sigma=\Re z$ small and positive, by summing $k^{-1}e^{-c_E\sigma k^2}$ on the exceptional intervals.

Substitution $x=\sqrt{u/\lambda}$ reduces the main Laplace integral to a constant times $\int_0^\infty\psi(x)e^{-\lambda z x^2}\,dx$. On $\sigma\ge c|z|^2$, near zero this is $O_{E,c}(|z|^{-1/2})$. To see this, take Fejér sums of the sine series with coefficients $1/(\pi k)$, $k\ge1$. They are uniformly bounded and converge almost everywhere. Of the two half-line integrals at frequencies $\pm k$ one has phase derivative of absolute value at least $2\pi k$ and monotone in absolute value. Integration by parts against the decreasing Gaussian amplitude bounds this one by $O(1/k)$. The other equals the full Gaussian transform minus the first by reflection. The full transform has magnitude
\[
  \sqrt{\frac{\pi}{\lambda |z|}}
       \exp\!\left(-\frac{\pi^2 k^2\sigma}{\lambda|z|^2}\right).
\]
The two bounds sum against $1/k$ uniformly on this region with cost $O_{E,c}(|z|^{-1/2})$, proving the claim.

On the unit disk near 1, $\Re z\gg |1-w|^2$ and $|z|\asymp |1-w|$. These estimates persist with altered constants on a disk about w of radius $c_0|1-w|^2$ for sufficiently small $c_0>0$, by boundedness of the derivative of z. The Laplace representation therefore gives $H=O_E(|1-w|^{1/2})$ throughout these small disks. Hence
\[
       Y=(e^H-1-H)/(1-w)=O_E(1),\qquad Y'=O_E(|1-w|^{-2})
\]
by Cauchy's bound, also away from 1 by regularity. Extract its nth coefficient at radius $1-1/n$ for $n\ge2$. The arc $|\theta|\le n^{-1/2}$ costs $O_E(n^{-1/2})$ directly. Integration by parts against $e^{-in\theta}$ on the rest costs $O_E(n^{-1}(1+\int_{n^{-1/2}}^\pi \theta^{-2}\,d\theta))=O_E(n^{-1/2})$. Since $U_n=O_E(n^{-1/2})$, (9) holds with no logarithm at rank one.

At rank zero the geometric term is eventually zero. Combining all ranks and the same partial sums or finite differences as in general40 proves (6) without either logarithmic factor. These rates still permit any fixed positive offset $W/s$ in the finite marked case consistent with the separate numerical and arithmetic inputs. They give no absolute normalization.
