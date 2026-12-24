\pdfbookmark[0]{Appendix. Original F48 argument}{prior}
{\small\bfseries\color{sea} ANDREW S. RICE \quad / \quad RESEARCH SUPPLEMENT \quad / \quad 24 DECEMBER 2026}\par
{\LARGE\bfseries A prime test for the full leading term\par}
\medskip
\textbf{Partial result.} For each curve over the rationals we give finite tests indexed by primes. Every failure of full BSD would have a finite witness. No upper bound on the first failing prime is obtained. Full BSD remains open.

\smallskip
\head{I. A conditional height bound with explicit constants}
% pass 1
\step{Setup}
For an integral elliptic curve $E/\Q$ write $r$ for its rank, $\tau$ for rational torsion order, $\Omega$ for the full real period, $C$ for the finite Tamagawa product and $R$ for the regulator in the full abscissa height convention. Let $G=\Sha(E/\Q)$, $A=\sqrt{N_E}/(2\pi)$ and
\[
 F(z)=A^z\Gamma(1+z)L(E,1+z)=\sum c_i z^i,\qquad \Lambda=\Omega C R/\tau^2.
\]
Full BSD means $c_i=0$ below $r$, $G$ finite and $c_r=\Lambda\#G$. Kummer gives $D_n=\#\Sel_n(E)/\#E(\Q)[n]=n^r\#G[n]$.
% pass 2
\step{A ceiling before computing a basis}
For $t=e^u/A$, the Fricke kernel has magnitude at most $2t e^{-t}/(1-e^{-t})^2\le2/t$ by $|a_m|\le2m$. Hence $|c_i|\le(4A/i!)\int_0^\infty u^i e^{-u}\,du=4A$. Choose positive integers $d,U$ with $2^d\ge D_2$ and $U>4A\tau^2/(\Omega C)$. Then $r\le d$. Any identity $c_r=\Lambda j$ with a positive integer $j$ forces $R<U$.
% pass 3
\step{A lower bound on lengths}
Let $h$ be multiplicative abscissa height with $h(O)=1$ and $q$ the canonical quadratic form with $|q-\log h|\le C_0$. Duplication gives an effective $C_0$. Choose an integer $B>e^{C_0+1}$ and $L=2+2(2B+1)B$. If $q(P)<L^{-2}$, the first $L$ positive multiples lie in the height box of size $B$. There are fewer than $L$ points there, so $P$ is torsion.
% pass 4
\step{A finite set of generators under the ceiling}
Set $M=U(dL^2)^d$. For $r>0$, Minkowski's second theorem and the cube inside the unit ball give $\prod\lambda_i^2\le r^r R$ for the successive minima. Thus $R\le U$ implies $\lambda_r^2\le r^r R L^{2r-2}\le M$. Enumerate all points with $h$ at most an integer strictly above $\exp(C_0+d^2 M)$. They generate a subgroup $H$ satisfying
\[
                         R\le U\quad\Longrightarrow\quad H=E(\Q).
\]
Reduce any vector modulo the short independent vectors, leaving length at most $r\sqrt M/2$. All torsion is in the box, including in rank zero.
% pass 5
\step{Determine the subgroup}
Compute the rank $s$ and a free basis of $H$ modulo torsion by simultaneous search for positive Gram determinants and independent integral relations. Saturate the relations in the free presentation. Write $\Lambda_H=\Omega C R_H/\tau^2$.

\clearpage
\head{II. How a single prime can witness failure}
% pass 6
\step{Choose the proposed order}
Choose rational $u$ with $|u-c_s/\Lambda_H|\le1/4$. Reject if $u<1/2$. Otherwise put $b=\lfloor u+1/2\rfloor$ and reject if $b>M$. Under full BSD, $H=E(\Q)$ by Step 4. The lower bound on the minima gives $R\ge(rL^2)^{-r}$ in positive rank. Thus $\#G\le M$ and rounding recovers it exactly.
% pass 7
\step{Test at each prime}
For every prime $p$ require
\[
                          D_{bp}=(bp)^s b.
\]
Approximate every $c_i$ below $s$ and the entire residual $c_s-\Lambda_H b$ by rationals within $1/p$. Require each approximation to have magnitude at most $1/p$. Under BSD all tests pass. Conversely the analytic tests force each residual to be zero since its magnitude is at most $2/p$ for every prime.
% pass 8
\step{One successful arithmetic test}
Since $s\le r$ and $bp>b$, the equality forces $r=s$. Then $\#G[bp]=b$, so multiplication by $b$ kills this finite kernel. Indeed translation by a member permutes the set. Summing the translated elements gives $b$ times that member equal to zero. Thus $G[bp]=G[b]$.
% pass 9
\step{From all primes to the whole group}
For each prime, $bp\,x=0$ implies $b x=0$. Induction on the prime factors gives $bn\,x=0\Rightarrow b x=0$ for every positive $n$. Since $G$ is torsion it equals $G[b]$ and has order $b$. Further $R\le R_H$ by the index formula and $R_H<U$ by the analytic equality. Step 4 gives $H=E(\Q)$, completing the converse.
% pass 10
\step{Only one prime power is needed}
Equivalently for $e=v_p(b)$ require only
\[
                    \boxed{D_{p^{e+1}}=p^{(e+1)s+e}.}
\]
One success again forces rank $s$. Then $\#G[p^{e+1}]=p^e$ excludes any element of order $p^{e+1}$, hence also all higher powers. This identifies the full primary order at that prime. Any failure of BSD is therefore witnessed by a finite calculation on the stated effective inputs. Proving success for all primes remains open.

\clearpage
\head{III. Recovering the order from ordinary levels}
% pass 11
\step{Ordinary levels}
Use the two F47 samples at each $n\ge2$ with $k=\lfloor\log_2 n\rfloor$. Put $S_n=\#G[n]$, $a=\operatorname{ord}_0 F$, $W=c_a/\Lambda$ and
\[
 U_n=\frac{x_n}{1+|x_n|+k^2|y_n-x_n|},\quad
 u_n=\max(U_n,0),\quad R_n=\frac{1-u_n}{u_n+k^{-2}}.
\]
The F47 estimates give $U_n=O_E(k^{-2})$ if $r\ne a$, and $U_n=W/(S_n+|W|)+O_E(k^{-2})$ otherwise.
% pass 12
\step{Weight each order}
For $p\le Y$ put $g=\lfloor\log_p Y\rfloor$, $h_p=D_{p^g}/D_{p^{g-1}}$, $B_i=D_{p^i}/h_p^i$ and $j_p=\min(g,v_p(n))$. Define
\[
 Q_{n,Y}=\prod_{p\le Y}\frac{1+\sum_{i=1}^{j_p}p^i(B_i-B_{i-1})}{B_{j_p}}.
\]
The consecutive kernel ratios decrease by multiplication by $p$. Thus $B_i$ increases and $1\le Q_{n,Y}\le n$.
% pass 13
\step{A mean giving the full factor}
When $G$ is finite, for all sufficiently large $Y$,
$Q_{n,Y}S_n=\sum_{x\in G,\ d_x\mid n}d_x$ simultaneously in $n$, with $d_x$ the order. Counting multiples on $N<n\le N+L$ gives
\[
 \frac1L\sum Q_{n,Y}R_n\longrightarrow \#G/W
\]
if $r=a$ and $W>0$, as $N,L,Y\to\infty$ independently. The error is $O_E(L^{-1}+(\log N)^{-2})$.
% pass 14
\step{Divergence and square roots}
In every other case this mean diverges. For infinite $G$ use arbitrarily many distinct prime-power element orders $d$, each contributing at least $d/2$ generators on multiples of $d$. The fixed finite selection is eventually within the truncation budget. With the square-root calibration of the separate note at $n=m^2$ the corresponding limit is $\sqrt{\#G/W}$ or infinity.
% pass 15
\step{A bounded alternative}
Full BSD is also equivalent to arbitrarily late $u_n\ge1/2-\epsilon$ on multiples of every fixed positive integer, and arbitrarily late $u_n\le1/2+\epsilon$ without restriction, for every $\epsilon>0$. Every finite subset of $G$ appears along one such progression.

\clearpage
\head{IV. Persistent inequalities on the marked curve}
% pass 16
\step{Two scales beyond the precision window}
For $y^2=x^3-7585x$ use the F47 factorial index $j\ge537$, $k=\lfloor\log_2(j!)\rfloor$, $S=\#G[j!]$ and $X=\pi H/j!$ with the F47 height scale $H$. Put
\[
 t=X^{-2},\qquad a=c_2/\Lambda,\quad b=c_4/\Lambda,\quad c=c_6/\Lambda.
\]
Here $a,b$ denote coefficients. For $i=0,1,2$,
\[
 Z_i=\frac{(2^iX)^4 F(1/(2^iX))}{\Lambda}
 =4^i a/t+b+4^{-i}ct+O(115t^2).
\]
The possibly unbounded term cancels from $4Z_0-Z_1$. With the original F47 tolerances the resulting bound for $S>1$ is $|U_{j!}|<1/3500$, at every such index.
% pass 17
\step{Three rational samples}
Use the F47 point count at $H,2H,4H$ with doubled truncation parameter $J$ and error at most $k^{-14}/S$. For the three samples $v_i$ one obtains
\[
 |Sv_i-(4^i a/t+b+4^{-i}ct)|\le t/k^2 .
\]
Put $A_0=(4v_0-v_1)/3$, $L_0=2(4v_1-v_2)/3-A_0$,
$P=(v_1-v_0)/3$ and $Q=(v_2-3v_1+2v_0)/6$.
% pass 18
\step{Strict inclusion}
The distances $SA_0-b$, $b-SL_0$, $a-StP$, $StQ-a$ have main terms $5ct/4$, $5ct/8$, $ct^2/4$, $7ct^2/32$. Their respective errors are bounded by $2t/k^2$, $6t/k^2$, $t^2/k^2$, $3t^2/k^2$. Since $c>1.6$ and $t$ decreases by at least $t/k$ at each step, all four distances are positive and decrease strictly.
% pass 19
\step{Failure persists}
Test $P<0<Q$ and $L_0<1<A_0$. As $SA_0<2$, a pass forces $S=1$. Thus earlier kernels are trivial, and the nested intervals force every earlier test from 537 onward to pass. All tests pass exactly when $a=0$, $b=1$ and $G=0$ on these inputs.
% pass 20
\step{Two original observations}
Two F47 Step 29 hits, even consecutive ones, force $|a|\le2t/k^3$ and $|b-1|\le10/k$ at the first. If Step 19 fails at log-factorial $h$, at most one old hit can occur with $k\ge10^{10}h^4$.

\clearpage
\head{V. Order ideals for auxiliary cyclic extensions}
% pass 21
\step{Scope of the auxiliary calculation}
Over $K=\Q(i)$ take the cyclic extension $T/K$ from an even number $m\ge2$ of distinct good inert primes $\ell_j\equiv-1\bmod p$ as in F43--F44. Assume the nonzero branch of the primitive central product. Put $L=\prod\ell_j$, $\Gamma=\Z[\zeta_p]$, $\theta=(1-\zeta_p)(1-\zeta_p^{-1})$, $B=4^{1+b_0}$ with $b_0$ the number of split bad rational divisors of 7585. Let $A_*$ be the trace kernel and $J_*$ the kernel of corestriction on the obstruction groups of $E$.
% pass 22
\step{Two period factors}
In Fourier coordinates over $\Gamma[i]$ write $s$ for inversion of $\zeta_p$ fixing $i$. The Betti and Lie lattices $U,V$ satisfy
\[
          U sU=(\Omega_0^2\theta),\qquad V sV=(\theta L).
\]
At unramified places use adjacent differences on the slot-sum kernel. At ramified places the two character idempotents select complementary powers of a tame uniformizer. Their product gives the base uniformizer up to a unit.
% pass 23
\step{The order ideal}
For $H_\pm=L(1,\bar\psi\chi^{\pm1})$ and $Y=LH_+H_-/(\Omega_0^2 B\theta^4)$ the paired equivariant formula of Burungale and Flach and the inherited norm sequence give
\[
 (Y)=\mathfrak o_\Gamma(\Sha(A_*/K))(\theta)^{m-4}
     =\mathfrak o_\Gamma(J_*) .
\]
Thus $Y$ is totally positive and integral, and $X_*^2=\#J_*$ for $X_*$ its real-field norm.
% pass 24
\step{A corrected trace test}
For nonzero $f\in\Gamma$ put $T_f=\operatorname{Tr}_{\Q(\zeta_p)/\Q}(Y f\bar f)$. Then $T_f\ge p-1$. A nonzero base obstruction forces $T_f\ge4p$ by the F46 lattice bound. With $m\ge6$ that larger bound is automatic.
% pass 25
\step{A wider norm interval}
The even valuations and residue constraints yield the sufficient exclusion test $0<X_*<p^2(p-1)^2$ with $X_*\ne p^2$. The exception cannot be dropped on these abstract constraints.

\clearpage
\head{VI. The finite computation and the next open estimate}
% pass 26
\step{Thirty-two new primes}
Use the separate $q\equiv1\bmod p$ arrays. The four lower moments vanish and $m_4=4(a_q-2)\det H_q\ne0\bmod p$.
\begin{center}\footnotesize
\begin{tabular}{rrrrr@{\qquad\qquad}rrrrr}\toprule
$p$&$q$&$a_q$&$m_4$&$\det H_q$&$p$&$q$&$a_q$&$m_4$&$\det H_q$\\\midrule
$3571$&$42853$&$-4$&$1378$&$3216$&$3697$&$88729$&$330$&$2027$&$737$\\
$3581$&$21487$&$0$&$1970$&$649$&$3701$&$74021$&$-478$&$152$&$1835$\\
$3583$&$21499$&$0$&$3466$&$2254$&$3709$&$66763$&$0$&$210$&$901$\\
$3593$&$7187$&$0$&$52$&$1790$&$3719$&$29753$&$-344$&$507$&$529$\\
$3607$&$57713$&$226$&$1061$&$2952$&$3727$&$89449$&$586$&$2277$&$2383$\\
$3613$&$36131$&$0$&$1899$&$2924$&$3733$&$44797$&$-372$&$508$&$2485$\\
$3617$&$72341$&$-530$&$2593$&$490$&$3739$&$14957$&$-212$&$470$&$1371$\\
$3623$&$7247$&$0$&$2084$&$1551$&$3761$&$7523$&$0$&$40$&$3756$\\
$3631$&$21787$&$0$&$1437$&$1182$&$3767$&$30137$&$-278$&$3101$&$680$\\
$3637$&$14549$&$50$&$1594$&$2092$&$3769$&$15077$&$-188$&$3691$&$3660$\\
$3643$&$21859$&$0$&$3343$&$1859$&$3779$&$7559$&$0$&$1943$&$2119$\\
$3659$&$73181$&$268$&$3535$&$894$&$3793$&$15173$&$34$&$324$&$3677$\\
$3671$&$22027$&$0$&$133$&$1360$&$3797$&$22783$&$0$&$1456$&$3615$\\
$3673$&$22039$&$0$&$906$&$805$&$3803$&$7607$&$0$&$1852$&$1670$\\
$3677$&$22063$&$0$&$2032$&$3423$&$3821$&$7643$&$0$&$1109$&$339$\\
$3691$&$22147$&$0$&$2262$&$640$&$3823$&$38231$&$0$&$1871$&$244$\\
\bottomrule\end{tabular}
\end{center}
% pass 27
\step{Updated support}
On the marked inputs this gives 360 consecutive primes from 1021 to 3823. With the earlier exclusions, $S=1$ through $j=3832$. A nontrivial finite group must have order at least $3833^2=14691889$.
% pass 28
\step{Extending the strict tests}
For $537\le j\le3832$, $4101\le k\le40094$. Both the new nested test and the old band
\[
                1/2-10^{-3}/k^2<U_{j!}<1/2
\]
hold with their respective precisions. The proof uses the marked enclosures and the prime inputs, without enumerating the point sets.
% pass 29
\step{What a coarse bound would give}
Even a liminf below $14690000$ for the Step 13 mean on doubling windows would imply equal ranks and trivial $G$ here, since $14690000\cdot1.0001<3833^2$. For the uncorrected square-root mean at squared levels, a liminf below $1.999$ suffices.
% pass 30
\step{The remaining obligations}
The certified basis gives $s=4$ and the F46 enclosure gives the candidate order one. Prove $D_p=p^4$ for every remaining $p$ and establish $c_2=0$, $c_4=\Lambda$ exactly. In general prove Step 7 for every curve and every prime. The Lean files verify selected implications and calculations. They do not establish these final assertions.
