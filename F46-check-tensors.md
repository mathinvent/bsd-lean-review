# F46. A second point count, the marked case and dependency review

## 1. Eliminating the second observation

Use \(B=512\) and the notation of tensors46. There is a way to exclude the possibility \(r>a\) even pointwise despite a potentially very large \(S_n\). The second sample of the real function in §6 is unnecessary if one uses another rational count over a subset of the same finite box.

Form \(U_n\) like \(T_n\) with scale \(H_n/n\). The cutoff is \(h(P)^n\le 2^{H_nJ_n}\), and the integer in the summand is the largest d with \(d^{H_n}h(P)^n\le 2^{2J_nH_n}\). By the argument of tensors46 §2, now with \(H_n/n\to\infty\),
\[
 U_n^2=\frac{t^2 X_n^r}{R}\{1+O_E((\log n)^{-1})\}.
\]
The weaker error results from the bounded height correction. Define \(V'_n\) to absolute error \((1+b_n)^{-2}\) by the same real sample and the modified multiplier
\[
 V'_n \simeq
 \frac{F(1/X_n)}{\Omega C}
 \max\!\left(\frac{T_n^2}{D_n},\frac{U_n^2}{\sqrt{X_n}}\right).
                                                               \tag{1}
\]
Here and below the displayed maximum is of positive weights **before** multiplying by the possibly signed real value. An upper bound \(T_n^2/D_n+U_n^2\) suffices in the Fourier cutoff of tensors46 §3. The maximum itself is computable with rational error bounds by continuity, even if the entries are close. The same \(O_E(1+\log\log n)\) bound on the number of Fourier coefficients holds.

Let \(d=r-a\). By the expansion of the completed series, the expression before rounding equals
\[
 W X_n^d \max\!\left\{
       \frac{1+O_E((\log n)^{-2})}{S_n},
       \frac{1+O_E((\log n)^{-1})}{\sqrt{X_n}}
                   \right\}.
\]
If \(d\ge1\), its absolute value tends to infinity at least as fast as a positive constant times \(\sqrt{X_n}\). If \(d<0\) it tends to zero. If \(d=0\), the second entry tends to zero. On any subsequence approaching one, the first entry must therefore win eventually. On that subsequence \(W>0\) and \(S_n=W\) eventually by convergence of positive integers to a finite limit. Conversely if \(d=0\) and \(S_n=W>0\), the first entry eventually wins on such n and \(\kappa_n|V'_n-1|\to0\). Thus for any \(n_j\to\infty\) eventually divisible by every fixed integer,
\[
 \boxed{\quad\text{full BSD}\iff
       |\kappa_{n_j}(V'_{n_j}-1)|\le1\ \text{for infinitely many j}.\quad}  \tag{2}
\]
For the last deduction use the torsion argument of tensors46 §5, and then divisibility by the exponent. This criterion has a growing lower bound on the analytic multiplier derived from the rational points themselves. It uses no constant upper bound on an arithmetic order or choice of an algebraic basis. Proving the required hits remains an open question.

## 2. A marked range without unknown height error constants

For \(E:y^2=x^3-7585x\) use the F18 rank-four lattice and period convention and the F38 real inputs in F45 extension §4. Put \(\Lambda=\Omega C R/t^2\). The sign is positive, \(c_0=0\), \(\Lambda>246\), \(|c_2|,|c_4-\Lambda|<10^{-1203}\), \(A<7000\) and \(|c_j|\le 28000\). These \(c_j\) are Taylor coefficients. The derivatives \(C_j\) of general46 are \(j! c_j\).

In this specialization one may take \(P_n=S_n\). Alternatively, with only first-layer exclusions, take
\[
 P_n=\left(\prod_{\substack{p\mid n\\\mathcal S[p]\ne0}}p\right)^2 .  \tag{3}
\]
The latter is the square of the support product, regardless of whether the primary group itself is finite. It is calculable using only the first layers at primes dividing n. On F45's arithmetic inputs its square root is the gcd of Step 10 for the product of untested primes dividing n, with empty product one. One may also use the gcd in anchor46 §1 on its own additional inputs. No new auxiliary pair or analytic value is asserted to have been evaluated in these notes.

Approximate \(X_n^4 F(1/X_n)/(\Lambda P_n)\) by a rational \(V_n^*\) within \(1/[1024(1+b_n)^2]\), and use \(u_n^*=\kappa_n(V_n^*-1)\). This substitutes the known lattice factor directly, so the following explicit estimates need no asymptotic constant from point counting. On the entire finite range
\[
                   1\le b_n\le 10^{340},
 \qquad \boxed{\,\kappa_n |V_n^*-1/P_n|<1/2000\,}.                  \tag{4}
\]
Indeed \(1536 b_n<X_n<4096 b_n\) using \(3<\pi<4\). With \(b=b_n,\ X=X_n\), the total error after multiplying by \(\kappa_n\) is bounded by
\[
 \frac{b^{3/2}}{1024(1+b)^2}
 +\frac{b^{3/2}}{246}
     \left((1+X^2)10^{-1203}+\frac{28000}{X^2-1}\right).
\]
The first term is at most \(3\sqrt3/(16\cdot1024)<1/3000\) by differentiation. The middle contribution is at most
\((1+4096^2)10^{1190-1203}/246<10^{-8}\). The last contribution is at most
\(28000/(246(1536^2-1))<1/20000\). Their sum is below \(1/2000\).

Consequently \(\psi(u_n^*)\ge 999/1000\) if \(P_n=1\). If \(P_n>1\), the inherited exclusions through 3037 give \(n\ge3041\), so \(b_n\ge11\) and \(\kappa_n\ge36\). Therefore
\[
 u_n^*<-36/2+1/2000,\qquad \psi(u_n^*)<-16.
\]
This proves actual positive scores throughout the indicated range for every level with all its prime factors among the excluded primes. The classification for other levels depends on the unresolved arithmetic input. The large finite endpoint is for the bit length b and gives no indication that an unbounded sequence exists.

## 3. A quantitative separation in the marked case

With the squared support product (3), a positive density of hits for \(V_n^*\) already forces the two exact real equalities \(c_2=0,\ c_4=\Lambda\), independently of the negative part of the score. Here is a quantitative proof. If \(c_2<0\), the analytic expression inside the division by \(P_n\) tends to minus infinity, so after division by a positive integer and rounding there are no late hits. If \(c_2>0\), write \(w=c_2/\Lambda>0\). The Taylor estimate yields
\[
              \frac{X_n^4 F(1/X_n)}{\Lambda}
                     = w X_n^2 + O_E(1).
\]
At a hit this forces \(P_n=(w X_n^2+O_E(1))(1+O_E((\log n)^{-3/2}))\). Taking the positive square root and recalling (3),
\[
 \operatorname{dist}\big(512\pi\sqrt w\,\log_2 n,\mathbf Z\big)
                   \ll_E (\log n)^{-1/2}.                         \tag{5}
\]
For \(M\le n<2M\) the argument of the distance runs over an interval of fixed length \(512\pi\sqrt w\). Its derivative on the real interval is at least \(512\pi\sqrt w/(2M\log 2)\). The inverse images of the allowed neighborhoods of integers therefore contain at most \(O_E(1+M/\sqrt{\log M})\) integers altogether. The constant can be extremely large and depends on the unknown w. This is a limiting conclusion. If \(c_2=0\), any unbounded sequence of hits forces the positive integers \(P_n\) to tend to \(c_4/\Lambda\), which by F38 is strictly between \(1/2\) and \(3/2\). Thus \(c_4=\Lambda\). This proves the claim.

If these real equalities hold and a single p has nonzero \(\mathcal S[p]\), then (3) is at least \(p^2\) at all multiples of p. The negative terms on those multiples force the dyadic average to minus infinity by tensors46 §5. Conversely if both real equalities hold and no such p exists, all late scores tend to one. Under the marked real enclosure full BSD itself implies order one, so the signed criterion remains equivalent to full BSD here. The missing arithmetic estimate cannot be deduced from (5), which gives an upper bound on hits under a failure case.

## 4. Adversarial checks

* **Normalization.** An individual point count has a square root of the regulator and one torsion factor. Squaring gives \(t^2/R\). The quotient by rational n-torsion in \(D_n\) removes the finite part of the point quotient exactly. The substitution \(\pi H_n=nX_n\) is responsible for cancellation of \(n^r\). Losing \(\pi\) changes the target at every positive rank.
* **Rank mismatch.** A single raw hit could be caused by \(S_n\) growing on the scale \(X_n^{r-a}\) when \(r>a\). In tensors46 §4 the quotient of two orders lies in a fixed finite set even for infinite \(\mathcal S\). This is why a pair of nearby real scales can distinguish the ranks. The second-count bound in (1) deals with this risk separately.
* **Mere upper density.** With equal ranks and \(W=1\), a hypothetical nontrivial group of order \(p^2\) killed by p gives hits at all sufficiently large n prime to p. This shows why positive raw hit density cannot establish the support assertion. The negative term or eventual divisibility is necessary for the indicated inference.
* **Group structure.** No assertion that every \(S_n\) is a square enters (1) or tensors46. Only the explicitly squared surrogate in (3) is used in (5). Its substitution is specific to the marked case because the real enclosure excludes every candidate order except one.
* **Scope.** The arguments use the standard Kummer, height and analytic inputs listed in F42 general42. For effective descent that note points to [Bruin, Poonen and Stoll](https://math.mit.edu/~poonen/papers/genus3.pdf). The local computations and inherited exclusions have their own hypotheses. None of the estimates here proves the required lower bound on the actual frequency of simultaneous arithmetic and analytic agreement. There is no circular appeal to it in the rank separation proof.
