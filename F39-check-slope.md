# F39. Audit of the marked slope and short tests

## Scope

The proposed mean shift, numerical slope and single statistic check on the F38 and general-note hypotheses. They require neither base finiteness nor a global zero-line assumption. I give two further consequences. First, unless full marked BSD holds, the original slope window $132<nT_n<133$ occurs at most $\log^* X+O_E(1)$ times through $X$. Second, the marked geometric remainder can be bounded by $O_E(1/(n\log n))$, with a further gain under differencing. These estimates do not establish recurrence of the observations or the absolute coefficient.

I use the original $T_n$, $a_n$, $d_n$ and density $\mu_n$ of F38 and the general note. In particular $d_n$ integrates the **positive excess** over the whole half-line. The passage from the original raw counts to the geometric correction uses §2 of that note, including the sharp cutoff estimate. The elementary expansions of the Euler errors have the correct signs. For instance the extra squares transform as $(U(s)-U(2s))/s$ with $U(s)=\tfrac12\log s+\text{regular}$, giving the constant $-\tfrac12\log 2$. An unquantified pointwise equivalence for the twist moment alone would not suffice.

## 1. Exact Haar mean

Write $D=7585$, $v=\sqrt D/x$ on the connected real component, with $v(O)=0$, and use its Haar probability. Define
$$
Z=\tfrac12\operatorname{Beta}(1/4,1/2),\quad
L=\mathbf E\log(1+v^2),\quad J=\mathbf E(-\log v-\tfrac12\log D)_+ .
$$
The projection of the global compact closure onto the real group is surjective, since it contains a nontorsion double and the torsion point $(0,0)$ exchanges the components. Doubling on that closure projects to Haar probability on the identity circle. The invariant differential gives $v$ density $1/(Z\sqrt v\sqrt{1-v^2})$, hence $v^2$ has beta parameters $1/4,1/2$. Log singularities below are integrable. Differentiating the beta integral and using digamma reflection and duplication gives
$$
\mathbf E[-\log v]=\tfrac12(\psi(3/4)-\psi(1/4))=\pi/2,\qquad
\mathbf E\log(1-v^2)=\psi(1/2)-\psi(3/4)=\log2-\pi/2 .
$$
See [DLMF §5.12](https://dlmf.nist.gov/5.12) and [§5.5](https://dlmf.nist.gov/5.5). Now $v(2P)=4v(P)(1-v(P)^2)/(1+v(P)^2)^2$. Equating the two mean logarithms by Haar invariance gives
$$
2L=\log4+\mathbf E\log(1-v^2),\qquad L=\tfrac32\log2-\pi/4.
$$
By the F38 duplication correction $e(X)=\tfrac12\sum_{j\ge0}4^{-j}\log(1+v(2^jX)^2)$, uniform convergence and doubling give $\mathbf E e(2P)=2L/3$.

The factor $\epsilon$ in F18 is 2 exactly when the reduced numerator and denominator of $x$ are odd. For the minimal equation modulo 2 this is precisely reduction to the singular point $(1,0)$, since odd integral $x$ forces even $y$, nonintegral $x$ reduces to the origin and the other finite point $(0,0)$ is nonsingular. Thus $\epsilon=1$ on the inverse image of $E_0(\mathbf Q_2)$, an index-two subgroup of the closure by $c_2=2$ and the singular reduction of $P_1$. That point therefore generates the quotient by the nonsingular subgroup. The expected $\log\epsilon$ is $\tfrac12\log2$. The F18 absolute squareclasses give the mean $\tfrac12\log D$ of $\log d$ as in the general note. No independence of these finite factors or real coordinates is required.

Translation by $(0,0)$ pairs the two abscissas $\sqrt D/v,-\sqrt D v$. Averaging the archimedean first term of §4 over this pair gives $\tfrac12\log(1+v^2)+\tfrac12\min(-\log v,\tfrac12\log D)$. Consequently
$$
\bar d_x=\tfrac12 L+\tfrac\pi4-\tfrac12 J-\tfrac14\log2-\tfrac14\log D+\tfrac16 L
=\boxed{\tfrac34\log2+\tfrac\pi{12}-\tfrac14\log D-\tfrac12 J}.
$$
The coefficient is $\Lambda=2r\kappa(\gamma-\bar d_x)=63(\gamma-\bar d_x)$, since $r=4$ and $\kappa=63/8$. Termwise positive integration through $v=D^{-1/2}$ gives
$$
J=\frac4{Z D^{1/4}}\sum_{k\ge0}\frac{\binom{2k}k}{(4D)^k(4k+1)^2}
=\frac8{\Omega\sqrt D}\sum_{k\ge0}\frac{\binom{2k}k}{(4D)^k(4k+1)^2}.
$$
Here $Z=\Omega D^{1/4}/2$ by the real period integral. The tail of the series from $k=b$ is at most $D^{-b}/((4b+1)^2(1-1/D))$. Independent 75-digit floating arithmetic gives $J\simeq0.16346697274701768914971$, $\bar d_x\simeq-1.53355568610005858168228$, $\Lambda\simeq132.97859511310026086419395$. These decimals are checks, with rigorous rounding left to the separate interval calculation.

## 2. A plateau estimate with two ranges of indices

Write $D(u)=(f-f_0)_+$. Eventually
$$
D(u)=\min(2\log s_y,\sqrt y-f_0),\qquad \sqrt y-f_0\ge\tfrac12\sqrt y,
\quad y=\lfloor e^u\rfloor .
$$
Use F38's input that every late jump at $Y$ satisfies $\log s_Y\ge Y$. If $d_k=O_E(k)$, mass above $u_*=k/(2\kappa)$ tends to one and monotonicity of $s_y$ implies $\log s_{\lfloor e^{u_*}\rfloor}=O_E(k)$. Indeed $d_k$ bounds from above that mass times the minimum of the two lower bounds at $u_*$. The cap lower bound there grows exponentially. This rules out jumps for $k^4\le Y\le e^{u_*}$. If $d_k=O_E(\log k)$, replace $k$ by $\log k$ in that order bound and replace $k^4$ by $(\log k)^4$ in the jump exclusion.

There is no jump for $u_*<\log Y\le128k$ in either case. Such a jump forces $D(u)\gg e^{u/2}$ on $[\log Y,\log Y+1]$. For $v=u/(8k)$ there, the log of $e^{u/2}\mu_k(u)$ divided by $k$ is
$$
(1+v)\log(1+v)-v\log v+\log(63/64)-(\log64-4)v+O(\log k/k).
$$
The uniform Stirling expansion applies for $1/126\le v\le16+1/(8k)$. The main term is concave and at $1/126,16$ is respectively above $0.029,1.24$. Therefore $d_k$ would be exponentially large.

On the resulting plateau, $D(u)$ is a constant $L_k$, since even at its lower endpoint the cap dominates the order bound. For $i$ in the indicated ranges we have
$$
d_i=L_k+R_i+O_E(e^{-c i}),\qquad
R_i=\int_{128k}^\infty D(u)\mu_i(u)\,du,\qquad R_{i+1}\ge16R_i .
\tag{1}
$$

* For $d_k=O_E(k)$ use $4\log k\le u\le128k$ and $k-1\le i\le k+1$.
* For $d_k=O_E(\log k)$ use $4\log\log k\le u\le128k$ and $500\log\log k\le i\le k$.

For either, the upper omitted integral of the constant is exponentially small by $\mu_i(u)\le\kappa 2^i e^{-z(1/2)u}$, where $z(1/2)>0.4$. Below the plateau, $D(u)=O_E(1+L_k)$ by monotonicity and the bounded initial convention. There $\mu_i(u)\le\kappa(1.01)^{-i} e^{u/8}$ by positivity of the generating coefficients and $z(1.01)>-1/8$. In the second case this costs $O_E((1.01)^{-i}(\log k)^{3/2})$, exponentially small for $i\ge500\log\log k$. Also $\int\mu_i=1+O(e^{-c i})$, and multiplication by $L_k$ preserves exponential smallness in the second range if desired by using the explicit contour radius 1.01 for $\kappa/z(w)-1/(1-w)$. Finally the ratio $\mu_{i+1}/\mu_i=(63/64)(i+u/8)/(i+1)$ on $u>128k$ exceeds 16 for all displayed successive pairs when $k$ is large. This proves (1), including the index **after** $k$ in the first range.

## 3. Single signed diagnostic

Define $D_n^*=T_{n+2}-3T_{n+1}+2T_n$ and
$$
H_n=T_{n+1}^2+nD_n^*.
$$
By the general note, write $T_i=a_i+d_i+G_i$ with $G_i=\Lambda/i+o(1/i)$. If $g(0)<0$ then $a_i$ grows exponentially to positive infinity, so $H_n\ge T_{n+1}(T_{n+1}-3n)$ eventually and tends to positive infinity. Otherwise the marked analytic coefficient has
$$
a_i=O_E(1+\log i),\qquad a_{i+1}-a_i=2(r_0-4)/(i+1)+O_E(i^{-2}).
$$
The first-difference estimate uses analyticity beyond the closed disk after factoring the central zero and the indicated logarithmic singularity, as in §5 of the general note. Then
$$
nD_n^*=2(4-r_0)+n(d_{n+2}-3d_{n+1}+2d_n)+o(1).
$$
For $d_{n+1}\ge5n$, $T_{n+1}\ge5n-O_E(\log n)$ and the two nonnegative end coefficients of $d$ allow the crude lower bound $T_{n+1}^2-3nd_{n+1}-O_E(1)$. This grows at least quadratically, uniformly since the lower quadratic is increasing for $d_{n+1}\ge5n$. Otherwise apply (1) at $k=n+1$. The constant cancels and the remaining excess combination is at least $13R_{n+1}+2R_n+O_E(e^{-cn})$. Thus:

* On order two, $\liminf H_n\ge4$ without a finiteness assumption. If the group is finite, $T_{n+1}\to-\infty$ for $g(0)>0$, giving $H_n\to+\infty$ as well.
* On order four and infinite $\Sha$, escape of mass gives $d_i\to\infty$, hence $H_n\to+\infty$.
* On order four and finite $\Sha$, write $C=2\log(\#\Sha/W)$. Then $H_n\to C^2$ by $T_i=C+\Lambda/i+o(1/i)$.

This proves the requested trichotomy. In particular $\liminf H_n=0$ is equivalent to full marked BSD under these inputs. The middle square is essential to this proof when no upper bound on the excess is available.

Averaging gives a further coefficient without any extra precision assumptions. In the last case,
$$
\sum_{n=N}^{2N-1}(H_n-C^2)\longrightarrow(2C+1)\Lambda\log 2.
$$
The square term contributes $2C\Lambda\log2$. For the linear term, $n((n+2)^{-1}-3(n+1)^{-1}+2/n)=1/n+O(n^{-2})$. For a residual $r_n=o(1/n)$ the sum of $n(r_{n+2}-3r_{n+1}+2r_n)$ is $o(1)$, since the interior coefficients on $r_n$ equal 1 and there are only four boundary terms with coefficients $O(N)$. Thus boundedness above of the uncentered block sum along one subsequence would already force full marked BSD.

## 4. Sparse original observations

Call $h$ a hit if $132<hT_h<133$. On the stated inputs either full marked BSD holds and every sufficiently large integer is a hit, or
$$
\boxed{\#\{h\le X:h\text{ is a hit}\}\le\log^* X+O_E(1),}
\tag{2}
$$
where $\log^* X$ counts iterated natural logarithms until the value is at most one. The statement concerns the original observations and imposes no simultaneous first-difference condition.

Only $r_0=2$, $g(0)>0$ needs proof, since the other cases are resolved by the limits of $T_i$ and the positive slope between 132 and 133 at $C=0$. At a large hit $k$, $d_k=O_E(\log k)$. Use the second range of (1). Suppose there are three hits $i<j<k$ all in that range. At a hit $h$ therein,
$$
R_h=-L_k-a_h+(b_h-\Lambda)/h+o_E(1/h),\qquad 132<b_h<133.
$$
Let $A_{ij}=\sum_{r=i+1}^j1/r$. Then $a_i-a_j=4A_{ij}+O_E(A_{ij}/i)$. The errors below are uniform as the lower endpoint tends to infinity. From $132<\Lambda<133$ we get
$$
R_j-R_i\ge(4-o(1))A_{ij}-(\Lambda-132+o(1))/j-(133-\Lambda+o(1))/i.
$$
Since $1/i-1/j\le A_{ij}/i$, this is at least $(4-o(1))A_{ij}-(1+o(1))/j>2/j$. On the other hand
$$
R_k-R_j\le(5(k-j)+2)/j.
$$
But (1) gives $R_k-R_j\ge(16^{k-j}-1)R_j>2(16^{k-j}-1)/j$, impossible since $16^d\ge1+15d$ for every positive integer $d$.

Order the hits $h_1<h_2<\dots$. The preceding conclusion forces $h_r<500\log\log h_{r+2}$ for large hits. Writing $x_r=h_r/1000$ gives $x_{r+2}>\exp(\exp(2x_r))/1000>\exp(\exp x_r)$ eventually. Thus $\log^* x_{r+2}\ge\log^* x_r+2$, proving (2) by iterating on the two parities separately. This does not prove that enough hits exist.

## 5. Quantitative refinement of the marked geometric term

The error $o(1/i)$ in the marked correction can be strengthened using elementary height growth. In the notation above,
$$
G_i=\frac{\Lambda}{i}+O_E\left(\frac{1}{i\log i}\right),\qquad
G_{i+1}-G_i=O_E\left(\frac{1}{i^{3/2}\log i}\right).           \tag{3}
$$
This uses the full sharp-cutoff and averaged arithmetic estimates in the general note §2. Here are details of the geometric improvement. Write $R=\sqrt i$ only in this argument, $a=1/\kappa$. Apply the annulus estimates of §3 of that note to the weight $\phi_i=\chi(u/i)\mu_i(u)$. For the difference $\mu_{i+1}-\mu_i$, use the **same** smooth cutoff and multiply by
$$
(63/64)(i+u/8)/(i+1)-1=\frac{(63/64)(u-ai)/8-1}{i+1}.
$$
This provides an extra $R^{-1}$ in every scaled derivative bound, using one further power of radial decay. The cost of the common cutoff remains exponentially small.

In dimension four the ordinary unshifted ball error is $O_E(R^{12/5})$. Indeed convolve with a bump of radius $\epsilon=R^{-3/5}$, so the boundary volume is $O(R^3\epsilon)$ and the nonzero dual contribution is $O_E(R^{3/2}\epsilon^{-3/2})$ by the ball Fourier bound summed with rapid frequency cutoff. A bounded shift in squared radius changes the bounding radii by $O(R^{-1})$, which fits this sandwich. Thus linearization of the logs costs $O_E(R^{-16/5})$ after integration against the absolute weight. The unshifted smooth discrepancy remains $O_E(R^{-5/2})$ and first-order Taylor error for the shift $O_E(R^{-3})$ by the general note. Each gains $R^{-1}$ on differencing.

It remains to quantify equidistribution for the nonconstant shift. The finite terms $\log\epsilon$, $\log d$ are functions on fixed finite quotients, so nonconstant characters there have fixed nonzero frequencies after removing the torsion average, or cancel on the torsion sum. For the archimedean term, split $E(\mathbf R)$ into its identity circle and the rational order-two component representative. Average over rational torsion. The resulting function on the circle has Fourier coefficients $O_E((1+|k|)^{-2})$. Indeed the first term in §4 of the general note is piecewise smooth with finite derivative jumps at the crossings of $|x|=1$ and smooth at infinity in a local parameter. The other real term $e(2P)$ is smooth by F38 local note (2), using the smooth circle coordinate function $v$ on the identity component and differentiating its integral. Two integrations by parts on the smooth arcs prove the bound.

Let $\alpha$ be the normalized angle of the identity-component projection of $P_1$ after splitting off torsion. It is irrational. An elementary uniform separation is
$$
\|k\alpha\|\gg_E e^{-C_E k^2}\qquad(k\ne0).
$$
Indeed $x$ has a pole of order two at the origin, while the logarithmic abscissa height of the corresponding multiple is at most $k^2 h(P_1)+O_E(1)$. No lower bound for linear forms in elliptic logarithms is needed.

For $W(u)=\phi_i(u)u^{-2}$, Fourier transformation of $W(|x|^2)$ on the height lattice satisfies, by the spherical derivative estimates of the general note,
$$
|\widehat{W(|\cdot|^2)}(\xi)|\ll_{E,N}
R^{-2}(1+R|\xi|)^{-3/2}(1+|\xi|)^{-N}.
$$
For $|\xi|\le1$ use the undifferentiated annulus integral and the spherical decay. For larger $|\xi|$ integrate the spatial derivative $N$ times. The bound is uniform over translated dual lattices. A real Fourier character of index $k$ shifts this lattice by the vector of its four frequencies in basis coordinates. If its distance from zero is at least $R^{-1/2}$, summing the bound costs $O_E(R^{-2-3/4})$, uniformly. For the other indices $k\ne0$ one has $\|k\alpha\|\ll_E R^{-1/2}$. Any two such indices, including comparison with zero, differ by at least $c_E\sqrt{\log R}$ by the separation bound. Consequently the sum of their absolute Fourier coefficients is $O_E(1/\log R)$ by summing reciprocal squares with this spacing. Each translated sum costs at most $O_E(R^{-2})$, giving error $O_E(R^{-2}/\log R)$ in total. The difference weight gives the same estimate times $R^{-1}$.

Finally the trivial character contributes the two mean shifts times the common integral $\int\phi_i(u)/u\,du=\kappa/i+O_E(i^{-2})$. This follows by Taylor expansion around $ai$ using mass $1+O(e^{-ci})$, mean $ai+O(1)$, variance $O_E(i)$ and exponential concentration. Its difference is $O_E(i^{-2})$. Combining the estimates proves (3).

In particular the alternate nonnegative statistic
$$
K_n=|T_{n+1}|+\big(nD_n^*\big)^2
$$
has liminf at least 16 on order two. Indeed any bounded subsequence has $d_{n+1}=O_E(\log n)$, so §3 gives $nD_n^*\ge4-o(1)$ there. On order four and infinite $\Sha$ it diverges. On order four and finite $\Sha$ it is
$$
K_n=|C+\Lambda/n|+O_E(1/(n\log n)).
$$
This follows by (3), since $nD_n^*=O_E(1/(\sqrt n\log n))$ then. Hence full marked BSD gives $nK_n\to\Lambda$ and conversely boundedness of $nK_n$ along a subsequence suffices.
