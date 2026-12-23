# F36. Nonnegative weights remove the finite support bias

## Statement and boundary

Use the marked \(E:y^2=x^3-7585x\), full period \(\Omega\), full abscissa regulator R and \(W=L^{(4)}(E,1)/(96\Omega R)\). For the BSD application assume analytic order four and use the F30 window \(|W-1|<11/(5905\cdot10^{420})\), well inside \((1/2,3/2)\). For each cumulative squarefree product M starting at 1021, let r be any integer with
\[
 r\bmod p=\mathbf1_{\Sha(E/\mathbf Q)[p]=0}\quad(p\mid M).
\]
The argument works for any compatible binary residues. It assumes neither finiteness nor knowledge of the last prime in support. If the residues are computed from the projected tensor of F35 Steps 16–17, retain its separate (T) and local comparison assumptions. F35 Steps 11–15 supply a finite prefix only.

Use \(K=M,\ H=10KM\). Write \(A_M(x)\) for the original F35 successful indices \(0\le d<H\) with \(a\equiv dr\bmod M,\ |a-dx|<M/6\) for some integer a. For p prime to six put \(\chi(p)=1\) if \(p\equiv1\bmod6\), and \(-1\) otherwise. Extend multiplicatively to the integers prime to six. Define
\[
 w_M(d)=\prod_{p\mid(M,d)}(1-\chi(p)),\qquad
 P_M(x)=\frac{\sum_{d\in A_M(x)}w_M(d)}
                   {10K\prod_{p\mid M}(p-\chi(p))}.
\]
These are **nonnegative integer weights independent of the curve, the support and x**. They use exactly the original successful indices. Every index divisible by a selected prime \(1\bmod6\) has weight zero. Each distinct selected divisor \(5\bmod6\) doubles the weight.

Take \(x_M=W\) or any \(x_M\) with \(|x_M-W|=o(M^{-2})\), for example F35 Step 17 with \(A=3\) on its stated inputs. The following alternatives hold for all sufficiently large cumulative M.

1. If \(W=1\) and the support on the tested primes is empty, \(P_M=1\) and every denominator succeeds.
2. If \(W=1\) and a tested primary part is nonzero, \(P_M=1/3\) **exactly**.
3. If \(W\ne1\), irrespective of support,
\[
 |P_M-1/3|\le \frac4{\sqrt M}\prod_{p\mid M}(1-p^{-1/2})^{-1}
             \le 4M^{-99/200}.
 \tag{1}
\]
In this third case the original **unweighted** proportion differs from \(1/3\) by at most \(4/\sqrt M\). The same unweighted conclusion holds for arbitrary \(x_M\to W\ne1\).

Thus a sufficient estimate along any cofinal subsequence, even with the excess tending to zero, is
\[
 \boxed{\quad P_M(x_M)>\frac13+4 M^{-99/200}
        \quad\text{for arbitrarily large }M.\quad}                    \tag{2}
\]
This would imply the original unweighted limsup is one, hence exceeds \(401/1201\). The existence of such a subsequence is also necessary under these choices. The implication is a reduction. The new estimate proved here is the cancellation and upper bound in the false cases, **not** the arithmetic lower bound (2).

## 1. Exact cancellation of the two grid errors

For every \(L\mid M\) let \(U_L(x)\) denote the unweighted success proportion at modulus L and the **same K, r and x**, with indices \(0\le d<10KL\). In particular it is correct to use the reduction of r modulo L. Success is equivalent to
\[
                     \|d(r-x)/L\|_{\mathbf R/\mathbf Z}<1/6.
\]
For every \(q\mid M\), indices in \(A_M\) divisible by q correspond exactly to those counted by \(U_{M/q}\) after division by q. Indeed the numerator a must also be divisible by q. Expanding the denominator weights now gives
\[
 \Pi_M P_M(x)=\sum_{q\mid M}\frac{\mu(q)\chi(q)}q U_{M/q}(x),
 \qquad \Pi_M=\prod_{p\mid M}(1-\chi(p)/p).
 \tag{3}
\]
The same expansion on all indices gives total weight \(H\Pi_M\), verifying the normalization. In particular (3) is a signed identity for a nonnegative weighted count.

At \(x=1\) put \(b_L=L/\gcd(L,r-1)\). Each full period is the grid of denominator \(b_L\), repeated uniformly. Since \((b_L,6)=1\), the number of grid points within the strict arc is \(1+2\lfloor b_L/6\rfloor\). Hence
\[
 U_L(1)-1/3=\frac{2\chi(b_L)}{3b_L}.
 \tag{4}
\]
This includes \(b_L=1\). Set \(B=b_M\), \(C=M/B\). In (3) write \(q=gt\) with \(g\mid B,t\mid C\). Squarefreeness gives \(b_{M/q}=B/g\). Equations (3) and (4) yield
\[
 \Pi_M(P_M(1)-1/3)
  =\frac{2\chi(B)}{3B}
      \left(\sum_{g\mid B}\mu(g)\right)\Pi_C .
\]
Thus \(P_M(1)\) is 1 if \(B=1\), exactly \(1/3\) otherwise. For the binary residues B is the product of the actually supported primes. The calculation itself is valid without binarity.

This formula is stable under
\[
                         60KM|x-1|\le 1 .                         \tag{5}
\]
Each unperturbed fraction at modulus M is at distance at least \(1/(6M)\) from both endpoints of the arc, by \((6,M)=1\). The phase displacement at any nonzero d is strictly less than \(10K|x-1|\), and zero at d zero. This proves assertions 1 and 2. The weights are determined up to overall scale among products of local divisibility weights that give this cancellation at each single prime. Indeed at p with the nonzero classes weighted by one and the zero class by c, requiring \(1/3\) gives \((1+2\lfloor p/6\rfloor-1+c)/(p-1+c)=1/3\), hence \(c=1-\chi(p)\).

## 2. A finite inverse estimate using the binary residues

Let \(1\le L\mid M\), \(K\ge M\), \(1/2<x<3/2\). The following statement does not use a limiting distribution:
\[
 \boxed{\quad
 |U_L(x)-1/3|>4/\sqrt L\quad\Longrightarrow\quad
 b_L\le\sqrt L/2,\qquad b_L |x-1|<\sqrt L/(10K).
 \quad}                                                         \tag{6}
\]
The second conclusion uses \(L\mid r(r-1)\), the essential arithmetic property of the support projection.

Put \(N=10KL,\ Q=\lfloor N/\sqrt L\rfloor,\ \alpha=(r-x)/L\). Among the \(Q+1\) fractional parts of \(j\alpha\), \(0\le j\le Q\), some circular gap has length at most \(1/(Q+1)\). Taking differences and reducing the resulting fraction gives coprime integers \(c,q\) with \(1\le q\le Q\), \(|q\alpha-c|\le1/(Q+1)\). In each block of q consecutive indices the phases differ from a translated q-grid by less than \(1/(Q+1)\), using the exact phase at the start of that block. Enlarging or shrinking the arc accordingly changes its length by \(2/(Q+1)\). Counting grid points between real endpoints costs at most one point. The remaining incomplete block contributes at most \(q/N\) to the discrepancy. Thus
\[
 |U_L(x)-1/3|\le 1/q+2/(Q+1)+q/N .
\]
If \(q>\sqrt L/2\), this is below \(4/\sqrt L\) since \(Q+1>10K\sqrt L\). Otherwise put \(a=qr-cL\). Then
\[
 |a-qx|<\sqrt L/(10K),\qquad L\mid a(a-q).
\]
As \(K\ge L\), the first error is at most \(1/10\), so \(a>0\). Also \(a<0.85\sqrt L,\ |a-q|<0.35\sqrt L\). Consequently \(|a(a-q)|<L\) and divisibility forces \(a=q\). We get \(c/q=(r-1)/L\) exactly, so that \(q=b_L\) by reducedness. This proves (6).

In particular, if \(|x-1|\ge\sqrt M/(10K)\), then
\[
                  |U_L(x)-1/3|\le4/\sqrt L
                  \qquad\text{simultaneously for every }L\mid M.
\]
Substitution in (3) gives the first bound in (1), using
\[
 \Pi_M^{-1}\prod_{p\mid M}(1+p^{-1/2})
       \le\prod_{p\mid M}(1-p^{-1/2})^{-1}.
\]
For \(p\ge1021\), each factor is at most \(31/30\) and \(31^{200}<1021\cdot30^{200}\). This proves the second bound in (1). When \(x_M\to W\ne1\), the finite premise is eventually satisfied. This proves assertion 3, including its unweighted form. The sharper product is \(M^{o(1)}\) since its factors tend to one as p grows.

## 3. Two variants and quantitative limits

**No approximation rate.** Given any \(x_M\to W\), use \(K=M\) when \(|x_M-1|\le 1/(60M^2)\), and \(K=M^4\) otherwise. For sufficiently large M the first branch satisfies (5) and the second satisfies the premise after (6). If (2) holds infinitely often it must occur on the first branch with every index successful and \(r=1\bmod M\). Hence \(W=1\) and no support occurs. Necessity in this variant would require the first branch infinitely often. Merely assuming convergence with no speed does not imply this when \(W=1\).

**Separating the coefficient problem.** For \(K=M\) and arbitrary \(x_M\to W\), a discrepancy of **either sign** above \(4/\sqrt M\) for the original count infinitely often forces \(W=1\), by (6). Conversely at the faster observation rate, \(W=1\) with any fixed finite support gives the fixed nonzero signed bias (4) eventually. In particular if one imports base finiteness separately, this two-sided test characterizes the absolute real identity alone. It need not imply absence of support. The nonnegative weights are what distinguish the two tasks.

The estimate (6) is a necessary small-denominator consequence of a discrepancy. It is not a converse for any supplied q. In fact when \(W=1\) and (5) holds, a single fixed exceptional prime \(p\equiv1\bmod6\) biases the ordinary count upwards by \(2/(3p)\), so reducing the **unweighted** sufficient excess to a vanishing positive number would be invalid. The weighting gives zero bias for that example regardless of p.

## 4. Checks and formalization targets

I checked (3)–(4) by direct enumeration at \(x=1\) on all 36 binary residue assignments for the seven moduli \(5,7,35,385,5005,1193,1201\) with the singleton moduli 5 and 7 included separately. Each enumeration used one full period. In particular at 1193 and 1201 with residue zero the unweighted fractions are \(397/1193,401/1201\) and the weighted fractions both equal \(1/3\). I checked \(31^{200}<1021\cdot30^{200}\) by integer arithmetic. These are checks of the counting identities, not new primary exclusions.

Small formalization targets are the local prime grid count \(3(1+2\lfloor b/6\rfloor)=b+2\chi(b)\), the identity \(L\mid(qr-cL)(qr-cL-q)\) given \(L\mid r(r-1)\), the implication \(L\mid a(a-q),\ a>0,\ |a(a-q)|<L\Rightarrow a=q\), and the power comparison for 31 and 30. A further target is the abstract dichotomy from (5), (6) and (3) with these numerical bounds supplied. No Lean run was made for this note.

The proof uses the existing F30 interval and F35 local support and approximation inputs only in its specialization to the curve. The counting and inverse estimates above are elementary. I have no proof that this curve forces (2), nor an independent proof of its absolute leading coefficient.

## 5. A second test retaining ordinary unweighted counts

This variant uses no weights on d. It allows \(K|x_M-W|\to0\), with \(K\ge M\). Let
\[
 \rho(u)=u(1+\sin 2\pi u)\quad (0\le u\le1),\qquad
 Z=\int_0^1\rho(u)\,du=\tfrac12-\tfrac1{2\pi}.
\]
Extend \(\rho\) by zero. Put
\[
 J_M=Z^{-1}\int_0^1\rho(u)\,U_M(x_M+u/(10K))\,du .
\]
All observations still tend to W. Each finite integral is a finite sum of integrals over intervals since the inequalities for each d are linear in u. Then
\[
 J_M\longrightarrow
 \begin{cases}
  1/3+\sqrt3/(4\pi^2 Z),&W=1\text{ and no support},\\
  1/3,&\text{otherwise}.
 \end{cases}                                                     \tag{7}
\]
Thus even a strictly positive limiting excess above \(1/3\) in this averaged ordinary count suffices. The positive alternative exceeds \(401/1201\). Equation (7) does not prove that alternative occurs.

For \(W\ne1\), (6) is uniform in these shifts for large M. For \(W=1\), write \(B=b_M\), \(H=10KM\), \((r-1)/M=a/B\) reduced, and \(\eta=10K(x_M-1)\to0\). Put \(f(y)=\mathbf1_{\|y\|<1/6}-1/3\) and \(F(t)=\int_0^t f(y)\,dy\), a continuous periodic function of mean zero by oddness. For \(v=u+\eta\) in \([-2,2]\), split d modulo B. In each class \(d=k+Bt\), its normalized position \(d/H\) samples one point in every interval of the equal partition of \([0,1]\) of mesh \(B/H\). The function \(z\mapsto f(ak/B-vz)\) has bounded variation uniformly in k and v, since it crosses at most two full periods. Therefore
\[
 U_M(x_M+u/(10K))-1/3
   =D_B(v)+O(B/H),\qquad
 D_B(v)=B^{-1}\sum_{k=0}^{B-1}\int_0^1 f(k/B-vz)\,dz .
\]
The permutation of k uses reducedness. Since \(B/H\le1/(10K)\), this error disappears. Translation of the compactly supported bounded-variation weight costs \(O(|\eta|)\) uniformly since \(|D_B|\le1\). For almost every y,
\[
 B^{-1}\sum_{k=0}^{B-1} f(k/B-y)=\chi(B) f(By)/B .
\]
Indeed the two jumps modulo \(1/B\) are at \(\pm1/(6B)\). Their orientations are preserved for \(B\equiv1\bmod6\) and reversed for \(B\equiv-1\bmod6\). Both means are zero. Thus \(D_B(u)=\chi(B)F(Bu)/(B^2 u)\) for \(u>0\). The constant part of \(1+\sin 2\pi u\) gives zero after integration against \(F(Bu)\). The sine part also gives zero for every integer \(B>1\), by splitting into B equal intervals and summing the B-th roots of unity. At \(B=1\), integration by parts gives
\[
 \int_0^1\sin(2\pi u)F(u)\,du
   =\frac1{2\pi}\int_0^1\cos(2\pi u)f(u)\,du
   =\frac{\sqrt3}{4\pi^2}.
\]
Cumulative coverage makes \(B>1\) permanent after the first exception, proving (7). No support bound is used.
