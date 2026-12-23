# The first nonzero derivative from finite Selmer groups of other curves

## Statement and scope

Let E/Q have conductor N and root number ε. Use full real periods for minimal differentials and unshifted elliptic L-functions centered at 1. Write Ω_d, C_d, t_d for the full real period, product of Tamagawa numbers and order of rational torsion of the quadratic twist E^d. Put N₀=lcm(8,N). Take integers m tending to infinity, Y=2^m, X=Y^64, and fundamental discriminants d≡1 mod N₀ with sign ε. The twists have sign +. Set

\[
 P_m(t)=[1-256(t-3/4)^2]_+^m,\quad
 \Phi_m(t)=\sqrt{t}P_m(t),\quad Z_m=\sum_d \Phi_m(|d|/X).
\]

All sums over d use only the support [11/16,13/16] for |d|/X. For each prime l≤X² let q_l be its largest power ≤X³. Put

\[
 k_l(d)=\frac{\#\operatorname{Sel}_{q_l}(E^d/\mathbf Q)}
 {\# E^d(\mathbf Q)[q_l]},\qquad
 A_d=\begin{cases}
 0& k_2(d)>X^2,\\
 (\Omega_d C_d/t_d^2)\prod_{l\le X^2}k_l(d)&\text{otherwise}.
 \end{cases}
\]

For p∤2N and u squarefree prime to 2N put

\[
 h_p(d)=(1+1/p)(\chi_d(p)^2+\chi_d(p))-1,\qquad
 h_u(d)=\prod_{p\mid u}h_p(d).
\]

Here h_p is 1+2/p on split primes and −1 otherwise, including ramified primes. The value at u=1 is one. For each fixed integer j≥0 form the sum

\[
 B_{m,j}=\frac1{2 Z_m}\sum_d\Phi_m(|d|/X) A_d
 \sum_{\substack{u\le Y,\ \mu^2(u)=1\\ (u,2N)=1}}
 (1-u/Y)^m(-\log u)^j h_u(d).
 \tag{1}
\]

Use 0⁰=1. There is a holomorphic germ J at zero with J(0)=1 such that, for every A>0,

\[
 B_{m,j}=\left.\partial_z^j\{L(E,1+z)J(z)\}\right|_{z=0}
            +O_{E,j,A}(m^{-A}).
 \tag{2}
\]

For CM curves this follows from the external results below. For arbitrary E the same proof holds with A_d=L(E^d,1). For the finite arithmetic version on a general E it suffices to assume the rank-zero formula including finiteness for all nonvanishing twists here and the implication from zero 2-primary Selmer corank to nonvanishing for those twists. No such general inputs are asserted.

Consequently if r is the analytic order of E, B_{m,j} tends to zero for j<r and B_{m,r} tends to L^(r)(E,1). The factor J affects higher derivatives. In particular one cannot infer the marked fourth derivative without lower vanishings. On the marked r=4 branch B_{m,4} recovers the absolute derivative. There is no assumption on the primary groups, regulator or leading coefficient of E itself. The first moment used in the proof is analytic. The inputs to (1) are arithmetic and elementary real weights.

## 1. Justification of finite substitution

For any CM elliptic curve over Q the implication from zero 2-primary Selmer corank to L(E,1)≠0 is Burungale–Tian, [A rank zero p-converse](https://arxiv.org/pdf/2506.03465), Theorem 1.1 and the paragraph proving it. Apply it to each E^d. If the central value vanishes, the 2-primary Selmer group has positive corank. Kummer and the divisible-plus-finite structure of the primary group imply k₂(d)≥q₂>X². This includes both positive rank and a positive divisible corank in Sha.

Conversely Burungale–Flach, [arXiv:2206.09874](https://arxiv.org/pdf/2206.09874), Corollary 2 and the paragraph after its proof, give rank zero, finite Sha and the exact formula L(E^d,1)=Ω_d C_d #Sha_d/t_d² in the nonvanishing case for CM curves.

Uniformly in this family the torsion orders are bounded. The rational torsion maps under the twisting isomorphism to points of E of degree ≤2 and canonical height zero, a finite set by Northcott. The full period is a fixed positive constant times |d|^(−1/2) for fixed sign. Indeed d is a local square at primes dividing 2N. At odd good primes not dividing d the twist by a unit preserves minimality. At odd good primes dividing d the twisted equation obtained by completing the square has discriminant valuation six, hence is minimal. At 2 the local square identification preserves the Néron differential up to a unit after the twist scale, including when the odd-prime completed-square equation is nonminimal there. More precisely for the twisting isomorphism f:E^d→E the differential d^(−1/2) f*ω_E is rational and locally minimal by these checks, fixing its scale up to sign. The real cycle is fixed for each choice of sign. Split Mellin at the center, conductor N d² and |a_n|≤2n give |L(E^d,1)|≪_E |d|. Therefore #Sha_d≪_E X^(3/2)<X² eventually. At rank zero k_l(d)=#Sha_d[q_l], and every primary exponent present as an integer power is ≤X². Thus the product in (1) equals #Sha_d and the zero test never discards a nonzero central value for large m. This proves the finite substitution uniformly, without an effective threshold.

## 2. First-moment constants and moving weights

Use Radziwiłł–Soundararajan, [arXiv:1403.7067](https://arxiv.org/pdf/1403.7067), Proposition 2 and §10, equations (35)–(36), with v=1, a=1, κ=ε. Their central 1/2 is our 1 and their normalized a(p) is a_p/√p. We use the printed PDF, in particular its factor a(u₁) in (36). Put

\[
 c_m=\frac{\int\Phi_m(t)\,dt}{N_0}
       \prod_{p\nmid 2N}(1-p^{-2}).
\]

Write L₀(w) for the product of the factors of L(E,w) at primes dividing 2N, including 2 even if good. For p∤2N put x=a_p/p, y=1/p, and set

\[
 L_{p,\pm}=1/(1\mp x+y),\quad
 E_p=(L_{p,+}+L_{p,-})/2,\quad O_p=(L_{p,+}-L_{p,-})/2,\quad
 w_p=1/(1+y),\quad H_p=1+w_p(E_p-1).
\]

Let S(w) be the incomplete unitary symmetric-square function away from 2N. Its Euler factors are S_p(w) with parameters α²,1,β² for α+β=a_p/√p, αβ=1. Put

\[
 H=S(1)\prod_{p\nmid2N}H_p/S_p(1).
\]

This definition avoids asserting ordinary Euler convergence at 1. The product converges absolutely because H_p=1+x²−y+O(p⁻²) and S_p(1)=1+x²−y+O(p⁻²).

For monomials χ_d(n), the main term divided by 2X c_m is L₀(1)H, with the factor H_p replaced at p|n by w_p O_p for odd valuation or w_p E_p for even positive valuation. Indeed in the square condition of (35) the p-exponent in the Hecke coefficient must match the parity of v_p(n). Any positive power in their product enforces p∤d, accounting for w_p. For exponent zero in both variables no such factor occurs. This agrees with the printed factors since S_p(1)⁻¹=(1−y)((1+y)²−x²) and the common density contributes 1−y². Thus inserting h_p replaces H_p by

\[
 (1+1/p)w_p(E_p+O_p)-H_p=L_{p,+}-H_p.
\]

Write b_p=L_{p,+}/H_p−1, b_u=∏_{p|u}b_p. The arithmetic substitution and first moment give

\[
 \sum_d \Phi_m(|d|/X) A_d h_u(d)
 =2X c_m L_0(1) H b_u
    +O_E(m^k X^{7/8+1/64}u^{7/4})
 \tag{3}
\]

for some fixed k independent of m,u. The expansion of h_u uses arguments n|u² and the sum of absolute coefficients is at most ∏_{p|u}(3+2/p)≤2u. The power 3/8 of n in Proposition 2 contributes at most u^(3/4).

Here is the moving-weight justification. On the Fréchet space of smooth test functions supported in [5/8,7/8], normalize the error functionals of Proposition 2 by X^(7/8+1/64)n^(3/8), v=1. They are continuous linear functionals for each X,n. For each fixed test function they are bounded uniformly by subtracting the estimates on two admissible weights. One can perturb strictly positive transition values on [5/8,7/8] while keeping the prescribed plateau [1,2]. The uniform boundedness principle gives one upper bound by a constant times the maximum of the first k derivative suprema including order zero. Piecewise Φ_m with m>k+1 follows by approximation in C^k with support inside [5/8,7/8]. These norms are O_k(m^k) by differentiation of the polynomial on its support. Its integral is comparable to m^(−1/2) by a Gaussian upper bound and the interval |t−3/4|≤1/(32√m) for the lower bound. Squarefree counting by Möbius inversion in the fixed progression gives Z_m=X c_m+O_E(m√X). For each square divisor a² with (a,N₀)=1, summation on the resulting progression costs O(1+∫|Φ_m′|)≪m, and the tail in a>√X costs O(√X). The sign does not change the density.

After division by 2Z_m and summation on u≤Y with weight bounded by (1+log Y)^j, the error of (3) is ≪m^{k+j+1}X^(−7/64) Y^(11/4). It decays exponentially for X=Y^64. Replacing Xc_m/Z_m by 1 also has exponentially small cost, since b_p=O(1/√p), hence |b_u| is bounded uniformly on squarefree u. No cancellation in the errors is required.

## 3. Identification at the true central point

For Re z>1/2 define

\[
 D(z)=L_0(1)H\prod_{p\nmid 2N}(1+b_p p^{-z}).
\]

Then D(z)=L(E,1+z)J(z) with

\[
 J(z)=\frac{L_0(1)}{L_0(1+z)}\frac{H C(z)}{S(1+2z)},\qquad
 C(z)=\prod_{p\nmid 2N}
 (1+b_p p^{-z})(1-x p^{-z}+y p^{-2z})S_p(1+2z).
\]

In fact b_p=x+O(p^(−3/2)). The coefficient of p^(−2z) in the first two factors is y−x²+O(p⁻²), canceled by x²−y in the third. The remaining local error is bounded by a constant times

\[
 p^{-3/2-\sigma}+p^{-2-2\sigma}
       +p^{-3/2-3\sigma}+p^{-2-4\sigma},\qquad \sigma=\Re z.
\]

The product is absolutely and locally uniformly convergent for σ>−1/6. At zero C(0)=∏ S_p(1)/H_p, so J(0)=1, using the nonzero finite value of S(1). This proves the normalization exactly, including all primes dividing 2N.

Here are sufficient details for the Mellin shift. Standard Rankin–Selberg theory for the newform against its dual gives R(w)=ζ^(2N)(w) S(w) a simple pole of positive residue at 1, with polynomial growth in bounded strips away from it. Superscript (2N) means omission of primes dividing 2N. Thus S(1) is finite and positive. Equivalently use the Rankin unfolding of ∑ |a_n/√n|²n^(−w) with the incomplete ζ(2w) multiplier and elementary corrections at 2N. In the marked CM case S is also the incomplete product of the quadratic Dirichlet L-function of Q(i) and the unitary Hecke L-function of the square of the CM character, directly by their unramified parameters. We require only fixed-strip polynomial growth and the simple pole. No conjectural zero bound is needed.

Write T=1+|t|. Fix a constant K≥1 for which R,R′,ζ^(2N) are O_E(T^K) on 3/4≤Re w≤4 for |t|≥1. The derivative bound follows from polynomial growth on a slightly larger strip by Cauchy. The log Euler coefficients of R are nonnegative because their trace numerators are |α^a+β^a|². Hence for 1<σ≤2,

\[
 R(\sigma)^3|R(\sigma+it)|^4 |R(\sigma+2it)|\ge1
\]

by 3+4cos x+cos 2x≥0. For 0<δ≤1 we obtain |R(1+δ+it)| ≫_E δ^(3/4) T^(−K/4) when |t|≥1. Choose B>5K and δ=c T^(−B). The derivative bound extends half this lower bound to 1−δ≤Re w≤1+δ if c>0 is small. On 1+δ≤Re w≤2 the original inequality gives this bound directly, and farther to the right use absolute convergence. For any fixed t≠0 the same inequality as δ→0 excludes a zero at 1+it by its order. Compactness and S(1)≠0 handle bounded t. Thus 1/S(w)=ζ^(2N)(w)/R(w) is holomorphic with polynomial growth through this thin region, with removable value at 1. Shrink c to compensate for w=1+2z. D and each fixed derivative are therefore holomorphic and polynomially bounded for −cT^(−B)≤Re z≤1 after another shrinking for Cauchy's estimate.

For W_m(v)=(1−v)_+^m on v≥0 the Mellin transform is

\[
 \widehat W_m(z)=z^{-1}\prod_{a=1}^m a/(a+z).
\]

Mellin inversion on Re z=1 for D^(j)(z) times Y^z times this transform gives the weighted main sum in (1). Shift to Re z=−cT^(−B), crossing only the simple Mellin pole at 0, with residue D^(j)(0). On that graph, for every fixed F and m≥F,

\[
 |\widehat W_m(z)|\ll_{E,F}m T^{-F}.
\]

Use the first F factors for decay and bound the rest by ∏ a/(a−c)≪m after taking c<1/2. The same estimate on high horizontals justifies the shift for large m. Up to T=(log Y)^(1/(2B)) there is the additional bound |Y^z|≤exp(−c√log Y). Beyond this use F arbitrarily large in terms of the desired log-power saving and the fixed polynomial growth. As log Y=m log 2 the integral is O_{E,j,A}(m^(−A)) for every A. Together with (3) this proves (2).

## 4. Marked normalization and obstruction

For the marked family d>0 and Ω_d=Ω/√d. Therefore (1) can be written

\[
 \frac{B_{m,j}}{\Omega}
 =\frac1{2\sqrt X Z_m}
   \sum_{d:k_2(d)\le X^2}P_m(d/X)
      \frac{C_d}{t_d^2}\prod_{l\le X^2}k_l(d)
   \sum_u (1-u/Y)^m (-\log u)^j h_u(d).
\]

The inner weights outside logarithms are rational. Replacing Z_m by its nearest integer costs an exponentially small error in the final comparison, as the sums after true normalization are bounded by (2) and Z_m≫X/√m. Exact rounding of a sum of square roots with rational coefficients is a finite computation by real algebraic arithmetic. Since √X=Y^32, this gives rational linear combinations of products of j logarithms of primes. For analytic rank four the limit at j=4 is L^(4)(E,1)/Ω=96 R W in the full abscissa regulator convention. This recovers W independently of local scalar conventions and without assuming the special-value formula on E. It does not prove equality to #Sha(E).

The cancellation needed in (1) is severe. For u>1 a single h_u can change sign, and |h_u(d)|≥1. On u∈[Y/(4m),Y/(2m)] one has (1−u/Y)^m≥1/2. A positive density of such u are squarefree and prime to 2N by elementary squarefree counting. Hence the absolute mass of the kernel expansion after averaging over d with the same nonnegative A_d is ≫_E (Y/m)(log Y)^j, using (3) at u=1. The signed sum tends to a finite limit. Positivity term by term cannot by itself certify a nontrivial upper bound at this scale. Moreover all data in the transform are attached to other curves. Replacing a separately specified abstract base primary group by its sum with a paired plane at a new prime leaves every input unchanged. This is a logical independence check for the displayed inputs only. It is not a construction of an elliptic curve with altered Sha. A comparison relating the twist sum to the actual base Mordell–Weil lattice and base primary support is still required.

The derivation is on paper. Neither a formal verification nor numerical evaluation of these very large finite sums is asserted. No independent long-run theorem for arbitrary E follows here.
