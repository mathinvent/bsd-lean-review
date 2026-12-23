module
public import PaperAudit
public section
open Filter Topology
set_option autoImplicit false
example : (
Nat.Prime 420653536825601 ∧
 Nat.Prime 13 ∧
 (1+15170*13*0)^2+(15170*13*104)^2 = (420653536825601:ℕ) ∧
 ((1+15170*13*0+15170*13*104*20509840):ℕ) % 420653536825601 = 0 ∧
 ((5:ℕ)^2+1) % 13 = 0 ∧
 (0+104:ℕ) % 2 = 0 ∧
 ((20509840:ℕ)^2+1) % 420653536825601 = 0 ∧
 (420653536825601-1:ℕ) % 13^4 = 0 ∧
 (81723817600501:ℕ)^13 % 420653536825601 = 1 ∧
 (81723817600501:ℕ) % 420653536825601 ≠ 1
) := @F23.certificate13
#print axioms F23.certificate13
example : (
Nat.Prime 1922059585690001 ∧
 Nat.Prime 17 ∧
 (1+15170*17*0)^2+(15170*17*170)^2 = (1922059585690001:ℕ) ∧
 ((1+15170*17*0+15170*17*170*43841300):ℕ) % 1922059585690001 = 0 ∧
 ((4:ℕ)^2+1) % 17 = 0 ∧
 (0+170:ℕ) % 2 = 0 ∧
 ((43841300:ℕ)^2+1) % 1922059585690001 = 0 ∧
 (1922059585690001-1:ℕ) % 17^4 = 0 ∧
 (1920968772256491:ℕ)^17 % 1922059585690001 = 1 ∧
 (1920968772256491:ℕ) % 1922059585690001 ≠ 1
) := @F23.certificate17
#print axioms F23.certificate17
example : (
Nat.Prime 23438274987009601 ∧
 Nat.Prime 29 ∧
 (1+15170*29*0)^2+(15170*29*348)^2 = (23438274987009601:ℕ) ∧
 ((1+15170*29*0+15170*29*348*153095640):ℕ) % 23438274987009601 = 0 ∧
 ((12:ℕ)^2+1) % 29 = 0 ∧
 (0+348:ℕ) % 2 = 0 ∧
 ((153095640:ℕ)^2+1) % 23438274987009601 = 0 ∧
 (23438274987009601-1:ℕ) % 29^4 = 0 ∧
 (19605519456467180:ℕ)^29 % 23438274987009601 = 1 ∧
 (19605519456467180:ℕ) % 23438274987009601 ≠ 1
) := @F23.certificate29
#print axioms F23.certificate29
example : (
Nat.Prime 1260185856401 ∧
 Nat.Prime 37 ∧
 1+(1122580:ℕ)^2 = 1260185856401 ∧
 (1122580:ℕ) % 30340 = 0 ∧
 ((1122580:ℕ)^2+1) % 1260185856401 = 0 ∧
 (1260185856401-1:ℕ) % 37^4 = 0 ∧
 (1207061014260:ℕ)^37 % 1260185856401 = 1 ∧
 (1207061014260:ℕ) % 1260185856401 ≠ 1 ∧
 (527032273226:ℕ)^37 % 1260185856401 = 1 ∧
 (527032273226:ℕ) % 1260185856401 ≠ 1
) := @F23.certificate37
#print axioms F23.certificate37
example : (
Nat.Prime 13926480512401 ∧
 Nat.Prime 41 ∧
 1+(3731820:ℕ)^2 = 13926480512401 ∧
 (3731820:ℕ) % 30340 = 0 ∧
 ((3731820:ℕ)^2+1) % 13926480512401 = 0 ∧
 (13926480512401-1:ℕ) % 41^4 = 0 ∧
 (1576716120138:ℕ)^41 % 13926480512401 = 1 ∧
 (1576716120138:ℕ) % 13926480512401 ≠ 1 ∧
 (12689379422928:ℕ)^41 % 13926480512401 = 1 ∧
 (12689379422928:ℕ) % 13926480512401 ≠ 1
) := @F23.certificate41
#print axioms F23.certificate41
example : (
Nat.Prime 23012890001 ∧
 Nat.Prime 5 ∧
 1+(151700:ℕ)^2 = 23012890001 ∧
 (151700:ℕ) % 6068 = 0 ∧
 ((151700:ℕ)^2+1) % 23012890001 = 0 ∧
 (23012890001-1:ℕ) % 5^4 = 0 ∧
 (13016648120:ℕ)^5 % 23012890001 = 1 ∧
 (13016648120:ℕ) % 23012890001 ≠ 1 ∧
 (11194630722:ℕ)^5 % 23012890001 = 1 ∧
 (11194630722:ℕ) % 23012890001 ≠ 1
) := @F23.certificate5
#print axioms F23.certificate5
example : (
Nat.Prime 29053243408014401 ∧
 Nat.Prime 53 ∧
 (1+15170*53*0)^2+(15170*53*212)^2 = (29053243408014401:ℕ) ∧
 ((1+15170*53*0+15170*53*212*170450120):ℕ) % 29053243408014401 = 0 ∧
 ((23:ℕ)^2+1) % 53 = 0 ∧
 (0+212:ℕ) % 2 = 0 ∧
 ((170450120:ℕ)^2+1) % 29053243408014401 = 0 ∧
 (29053243408014401-1:ℕ) % 53^4 = 0 ∧
 (7851048127817956:ℕ)^53 % 29053243408014401 = 1 ∧
 (7851048127817956:ℕ) % 29053243408014401 ≠ 1
) := @F23.certificate53
#print axioms F23.certificate53
example : (
Nat.Prime 50981250542478401 ∧
 Nat.Prime 61 ∧
 (1+15170*61*0)^2+(15170*61*244)^2 = (50981250542478401:ℕ) ∧
 ((1+15170*61*0+15170*61*244*225790280):ℕ) % 50981250542478401 = 0 ∧
 ((11:ℕ)^2+1) % 61 = 0 ∧
 (0+244:ℕ) % 2 = 0 ∧
 ((225790280:ℕ)^2+1) % 50981250542478401 = 0 ∧
 (50981250542478401-1:ℕ) % 61^4 = 0 ∧
 (49488316005485096:ℕ)^61 % 50981250542478401 = 1 ∧
 (49488316005485096:ℕ) % 50981250542478401 ≠ 1
) := @F23.certificate61
#print axioms F23.certificate61
example : (
Nat.Prime 5356766222528951281 ∧
 Nat.Prime 73 ∧
 (1+15170*73*2044)^2+(15170*73*436)^2 = (5356766222528951281:ℕ) ∧
 ((1+15170*73*2044+15170*73*436*4275584060268984782):ℕ) % 5356766222528951281 = 0 ∧
 ((27:ℕ)^2+1) % 73 = 0 ∧
 (2044+436:ℕ) % 2 = 0 ∧
 ((4275584060268984782:ℕ)^2+1) % 5356766222528951281 = 0 ∧
 (5356766222528951281-1:ℕ) % 73^4 = 0 ∧
 (485809083242018836:ℕ)^73 % 5356766222528951281 = 1 ∧
 (485809083242018836:ℕ) % 5356766222528951281 ≠ 1
) := @F23.certificate73
#print axioms F23.certificate73
example : (
Nat.Prime 231020846477838401 ∧
 Nat.Prime 89 ∧
 (1+15170*89*0)^2+(15170*89*356)^2 = (231020846477838401:ℕ) ∧
 ((1+15170*89*0+15170*89*356*480646280):ℕ) % 231020846477838401 = 0 ∧
 ((34:ℕ)^2+1) % 89 = 0 ∧
 (0+356:ℕ) % 2 = 0 ∧
 ((480646280:ℕ)^2+1) % 231020846477838401 = 0 ∧
 (231020846477838401-1:ℕ) % 89^4 = 0 ∧
 (166671429649016001:ℕ)^89 % 231020846477838401 = 1 ∧
 (166671429649016001:ℕ) % 231020846477838401 ≠ 1
) := @F23.certificate89
#print axioms F23.certificate89
example : (
Nat.Prime 35938229639822067601 ∧
 Nat.Prime 97 ∧
 (1+15170*97*0)^2+(15170*97*4074)^2 = (35938229639822067601:ℕ) ∧
 ((1+15170*97*0+15170*97*4074*5994850260):ℕ) % 35938229639822067601 = 0 ∧
 ((22:ℕ)^2+1) % 97 = 0 ∧
 (0+4074:ℕ) % 2 = 0 ∧
 ((5994850260:ℕ)^2+1) % 35938229639822067601 = 0 ∧
 (35938229639822067601-1:ℕ) % 97^4 = 0 ∧
 (21233492956300605683:ℕ)^97 % 35938229639822067601 = 1 ∧
 (21233492956300605683:ℕ) % 35938229639822067601 ≠ 1
) := @F23.certificate97
#print axioms F23.certificate97
example : (
∀ (s d l v : ℕ),
    3+s ≤ d → d ≤ l → l ≤ v → v < 4 →
    s = 0 ∧ d = 3 ∧ l = 3 ∧ v = 3
) := @F23.classBound
#print axioms F23.classBound
example : (
∀ (a b k l u v : ℤ) (x : ℝ),
    u * a + v * b = 1 →
    1 ≤ (a : ℝ) ^ 2 + (b : ℝ) ^ 2 →
    (((a : ℝ) * x - k) ^ 2 + ((b : ℝ) * x - l) ^ 2) *
      ((a : ℝ) ^ 2 + (b : ℝ) ^ 2) < 1 →
    ∃ t : ℤ, k = a * t ∧ l = b * t ∧
      (x - t) ^ 2 ≤ ((a : ℝ) * x - k) ^ 2 + ((b : ℝ) * x - l) ^ 2
) := @F23.gaussianDeterminant
#print axioms F23.gaussianDeterminant
example : (
∀ (b n i : ℕ) (a : Fin b → ℂ) (z : ℂ),
    (∑ j, a j * z ^ j.val) = 0 →
    (∑ j, a j * z ^ (n + i + j.val)) = 0
) := @F23.hankelCancel
#print axioms F23.hankelCancel
example : (
∀ (s : ℕ) (m n t t0 sqrtR Ω C N a b Θm Θmn S : ℝ),
    0 < m → 0 < n → 0 < t0 → 0 < sqrtR → 0 < Ω → 0 < C → 0 < N →
    Θm = t * m ^ s / sqrtR * a → Θmn = t * m ^ s * n ^ s / sqrtR * b →
    S = n ^ s * t0 * N →
    t0 * Θm * Θmn / (Ω * C * m ^ (2 * s) * S) =
      t ^ 2 * a * b / (Ω * C * sqrtR ^ 2 * N)
) := @F23.mixedHeightCancellation
#print axioms F23.mixedHeightCancellation
example : (
∀ (b : ℕ) (B : Fin b → Fin b → ℝ) (y : Fin b → ℂ),
    (∀ i j, B i j = B j i) →
    (∑ i, star (y i) * ∑ j, (B i j : ℂ) * y j).im = 0
) := @F23.realQuadratic
#print axioms F23.realQuadratic
example : (
∀ (b : ℕ) (B : Fin b → Fin b → ℝ) (y : Fin b → ℂ)
    (δ : ℝ) (q : ℂ), (∀ i j, B i j = B j i) →
    (∀ i, (∑ j, (B i j : ℂ) * y j) + Complex.I * δ * y i = q) →
    δ * (∑ i, ‖y i‖ ^ 2) = (star (∑ i, y i) * q).im
) := @F23.resolventEnergy
#print axioms F23.resolventEnergy
example : (
∀ (b : ℕ) (B : Fin b → Fin b → ℝ) (a y : Fin b → ℂ)
    (δ t : ℝ), 0 < δ → (∀ i j, B i j = B j i) → (∑ i, a i) = 1 →
    (∀ i, (∑ j, (B i j : ℂ) * y j) + Complex.I * δ * y i + t * (∑ j, y j) = 1) →
    (∑ i, y i) ≠ 0 ∧ δ * ‖(∑ i, y i)⁻¹ - (t : ℂ)‖ ≤
      ∑ j, ‖(∑ i, a i * (B i j : ℂ)) + Complex.I * δ * a j‖ ^ 2
) := @F23.signedResolvent
#print axioms F23.signedResolvent
example : (
∀ (N M : ℕ) (p A B ε : ℝ),
    0 < N → 0 < M → (M:ℝ) ≥ p*N → 2 ≤ p →
    ε < 1/10 → |A-(N:ℝ)| ≤ ε*N → |B-(M:ℝ)| ≤ ε*M →
    p*A ≤ 2*B
) := @F23.sparseGrowth
#print axioms F23.sparseGrowth
example : (
∀ (s : ℕ) (m t u r Ω C N a Θ S : ℝ),
    m ≠ 0 → r ≠ 0 → Ω ≠ 0 → C ≠ 0 → N ≠ 0 → u ≠ 0 →
    Θ = t * m^s / r * a → S = (m^2)^s * u * N →
    u * Θ^2 / (Ω * C * S) = t^2 * a^2 / (Ω * C * r^2 * N)
) := @F23.squareHeight
#print axioms F23.squareHeight
example : (
∀ (N : ℕ → ℕ) (a : ℕ),
    Monotone N → (∀ j : ℕ, ∃ k ≥ j, N k = a) →
    ∃ m : ℕ, ∀ l ≥ m, N l = a
) := @F23.stableTail
#print axioms F23.stableTail
example : (
∀ (N M : ℕ) (A B ε δ : ℝ),
    0 < N → 0 < M → N ∣ M → ε < 1 / 10 → B ≤ (3 / 2) * A →
    0 ≤ δ → 2 * ε < δ * (1 - ε) → (1 + δ) * A ≤ B →
    ¬ (|A - (N : ℝ)| ≤ ε * N ∧ |B - (M : ℝ)| ≤ ε * M)
) := @F23.twoHitRelativeSlope
#print axioms F23.twoHitRelativeSlope
example : (
∀ (N M : ℕ) (A B ε : ℝ),
    0 < N → 0 < M → N ∣ M → ε < 1 / 10 →
    |A - (N : ℝ)| ≤ ε * N → |B - (M : ℝ)| ≤ ε * M →
    B ≤ (3 / 2) * A → N = M ∧ B - A ≤ 2 * ε * N
) := @F23.twoHitRigidity
#print axioms F23.twoHitRigidity
example : (
∀ (N M : ℕ) (A B ε : ℝ),
    0 < N → 0 < M → N ∣ M → ε < 1 / 10 → B ≤ (3 / 2) * A →
    2 * ε * N < B - A →
    ¬ (|A - (N : ℝ)| ≤ ε * N ∧ |B - (M : ℝ)| ≤ ε * M)
) := @F23.twoHitSlopeExclusion
#print axioms F23.twoHitSlopeExclusion
example : (
∀ (b : ℕ) (B : Fin b → Fin b → ℝ) (a y : Fin b → ℂ)
    (δ : ℝ) (q : ℂ), (∑ i, a i) = 1 →
    (∀ i, (∑ j, (B i j : ℂ) * y j) + Complex.I * δ * y i = q) →
    ‖q‖ ^ 2 ≤ (∑ j, ‖(∑ i, a i * (B i j : ℂ)) + Complex.I * δ * a j‖ ^ 2) *
      (∑ i, ‖y i‖ ^ 2)
) := @F23.witnessEnergy
#print axioms F23.witnessEnergy
example : (
∀ (m b : ℕ) (I : Fin m → Fin b → ℝ) (t : Fin b → ℝ),
 (∀ j, (∑ i, I i j) = t j) → (∑ i, ∑ j, I i j) = ∑ j, t j
) := @F24.blockExchange
#print axioms F24.blockExchange
example : (
Nat.Prime 16188378596205696401 ∧
 Nat.Prime 101 ∧
 (1+15170*101*0)^2+(15170*101*2626)^2 = (16188378596205696401:ℕ) ∧
 ((1+15170*101*0+15170*101*2626*4023478420):ℕ) % 16188378596205696401 = 0 ∧
 ((10:ℕ)^2+1) % 101 = 0 ∧
 (0+2626:ℕ) % 2 = 0 ∧
 ((4023478420:ℕ)^2+1) % 16188378596205696401 = 0 ∧
 (16188378596205696401-1:ℕ) % 101^4 = 0 ∧
 (15119644547686714589:ℕ)^101 % 16188378596205696401 = 1 ∧
 (15119644547686714589:ℕ) % 16188378596205696401 ≠ 1
) := @F24.certificate101
#print axioms F24.certificate101
example : (
∀ s h v : ℕ, (∃ a : ℕ, s = 2*a) → 4+s ≤ h → h ≤ v → v ≤ 5 → s = 0
) := @F24.evenBound
#print axioms F24.evenBound
example : (
∀ s h d : ℕ, (∃ a : ℕ, s = 2*a) → d ≤ 1 → h+d = 4+s →
    s = 2*((h-3)/2) ∧ (s = 0 ↔ h ≤ 4)
) := @F24.generatorCriterion
#print axioms F24.generatorCriterion
example : (
∀ (s : ℕ) (m n t v N R a b : ℝ),
 m ≠ 0 → n ≠ 0 → t ≠ 0 → v ≠ 0 → R ≠ 0 → a ≠ 0 → N ≠ 0 →
 v * (t * (m*n)^s / R * b) / ((v * n^s * N) * (t * m^s / R * a)) = b / (N*a)
) := @F24.localRatio
#print axioms F24.localRatio
example : (
∀ (n : ℕ) (Y : Fin n → Fin n → ℝ) (v u : Fin n → ℝ) (a X W R δ : ℝ),
 (∑ i, v i) = 1 → (∑ i, |v i|) ≤ X → (∑ j, |u j|) ≤ W →
 0 ≤ R → 0 ≤ δ →
 (∀ j, |∑ i, Y j i * v i| ≤ R) →
 (∀ i, |(∑ j, u j * Y j i) - a| ≤ δ) → |a| ≤ W * R + X * δ
) := @F24.lpDefect
#print axioms F24.lpDefect
example : (
∀ (u G D A h e R : ℝ) (k : ℕ),
 A * G = h + u^(k+1)*R →
 u*G*(u*D + e*A) - u^2*G*D - e*h*u = e*u^(k+2)*R
) := @F24.markedJetRemainder
#print axioms F24.markedJetRemainder
example : (
∀ t : ℝ, 0 < t → t < 1/2 → -1+t < -t ∧ -t < 0 ∧ 0 < t*(1-t) ∧
 ∀ u : ℝ, u*(u+t)*(u+(1-t)) = u^2*(1+u)+t*(1-t)*u
) := @F24.markedTwoRootModel
#print axioms F24.markedTwoRootModel
example : (
∀ (s r : ℕ) (K b : ℝ) (D B w : ℕ → ℝ),
 Filter.Tendsto B Filter.atTop (nhds b) →
 Filter.Tendsto w Filter.atTop (nhds 0) →
 Filter.Eventually (fun j => 0 ≤ B j ∧ 0 ≤ w j) Filter.atTop →
 (s = r → Filter.Tendsto D Filter.atTop (nhds K)) →
 (s < r → Filter.Tendsto D Filter.atTop (nhds 0)) →
 (r < s → Filter.Tendsto (fun j => |D j| * w j) Filter.atTop Filter.atTop) →
 ((∃ a : ℕ → ℕ, Filter.Tendsto a Filter.atTop Filter.atTop ∧
   Filter.Tendsto (fun j => D (a j) * (B (a j) + w (a j))) Filter.atTop (nhds 1)) ↔
     s = r ∧ K*b=1)
) := @F24.oneSample
#print axioms F24.oneSample
example : (
∀ D B w : ℝ, 0 ≤ B → B ≤ 2 → 0 ≤ w → w ≤ 1 →
  |D| * w ≤ |D * (B + w)| ∧ |D * (B + w)| ≤ 3 * |D|
) := @F24.protectedBounds
#print axioms F24.protectedBounds
example : (
∀ (b : ℕ) (p m x : Fin b → ℝ) (A η : ℝ),
 (∑ i, p i) - (∑ i, m i) = 1 → (∑ i, m i) ≤ η →
 1 ≤ A → (∀ i, 0 ≤ p i) → (∀ i, 0 ≤ m i) →
 (∀ i, 1 ≤ x i) → (∀ i, x i ≤ A) →
 1 - η * (A - 1) ≤ ∑ i, (p i - m i) * x i
) := @F24.slowMode
#print axioms F24.slowMode
example : (
∀ (n : ℕ) (v : Fin n → ℝ) (B q : ℝ), 0 ≤ B → 0 ≤ q → q ≤ 1/2 →
 (∀ j, |v j| ≤ B * q^(j.val+1)) → |∑ j, v j| ≤ 2*B*q
) := @F24.tailBudget
#print axioms F24.tailBudget
example : (
∀ {G M : Type} [Zero M] (f : G → M) (σ : G → G) (g : M → M),
 (∀ x, f (σ x) = g (f x)) → (∀ x, σ x = x) → (∀ y, g y = y → y = 0) → ∀ x, f x = 0
) := @F24.zeroLocal
#print axioms F24.zeroLocal
example : (
∀ (x : ℕ → ℝ) (n : ℕ), (∀ j ≤ n, |x j - 1| ≤ 1/2) →
    (n:ℝ) ≤ ∑ j ∈ Finset.range n, (x j + x (j+1))
) := @F25.blockLower
#print axioms F25.blockLower
example : (
∀ (P : Prop) (S : ℕ → ℝ),
    (P → ∀ᶠ n : ℕ in Filter.atTop, (n:ℝ) ≤ S n) →
    (¬ P → ∃ B : ℝ, ∀ᶠ n : ℕ in Filter.atTop, S n ≤ B) →
    (P ↔ ∀ B : ℝ, ∃ᶠ n : ℕ in Filter.atTop, B < S n)
) := @F25.boundedAlternative
#print axioms F25.boundedAlternative
example : (
∀ (b h k : ℕ) (W : ℝ), 0 < b → b ≤ 102 → 0 < h →
    (h = 1 ∨ 103 ≤ h) → 0 < W → |W-1| < 1/103 →
    (b:ℝ)*W = (k:ℝ)*h → h = 1 ∧ W = 1
) := @F25.halfInteger
#print axioms F25.halfInteger
example : (
∀ (z : ℝ), 6*z = -4*z → z = 0
) := @F25.heckeAt13
#print axioms F25.heckeAt13
example : (
∀ (x : ℝ),
    (x-2)*(x-1)*x^2 + x*(x-1)*(2*x-1) = x*(x+1)*(x-1)^2 ∧
    (x-2)*(x-1)*x^4 + x*(x-1)*(2*x-1) = x*(x+1)*(x-1)^4
) := @F25.jetBasis
#print axioms F25.jetBasis
example : (
∀ (d c f : ℝ), 5905 < d →
    |c| < 1465 / 10^174 → |f-d| < 1465 / 10^174 →
    |12*c/d| < 3 / 10^174 ∧ |f/d - 1| < 1 / (4*10^174)
) := @F25.jetWindow
#print axioms F25.jetWindow
example : (
∀ (b a l : ℕ), b+l=4+a → l ≤ 1 → a%2=0 →
    a = 2*((b-3)/2) ∧ (b≤4 ↔ a=0) ∧ b≥3
) := @F25.layerFormula
#print axioms F25.layerFormula
example : (
∀ (n d e q u H : ℕ), d<n → e≤n → 2*e≤q →
    d≤u+(e+d-n) → u≤d → H=3*n+q+u → (e=0 → q=0) →
    (H≤3*n+d+1 ↔ q=0)
) := @F25.localDefect
#print axioms F25.localDefect
example : (
∀ (x y a b u : ℝ), a-x = -u*(y+b) → b-y = u*(x+a) →
    a^2 + b^2 = x^2 + y^2
) := @F25.normStep
#print axioms F25.normStep
example : (
∀ (m : ℕ) (N : ℕ → ℝ),
    (∀ i : ℕ, (i:ℝ)+1 ≤ N i) →
    (m:ℝ)*((m:ℝ)+1) ≤ 2 * ∑ i ∈ Finset.range m, N i
) := @F25.oddCost
#print axioms F25.oddCost
example : (
∀ (x L : ℝ), |x| < 3 / 10^174 → L^2 ≤ 2*|x| → L < 245 / 10^89
) := @F25.phaseCutoff
#print axioms F25.phaseCutoff
example : (
∀ (y H : ℝ), 0 < y → y < 2 → 2 ≤ H →
    0 < y/H ∧ y/H < 1
) := @F25.phaseGap
#print axioms F25.phaseGap
example : (
∀ (u x : ℕ → ℝ) (n : ℕ), x 0 = 1 →
    (∀ j < n, |x (j+1)-x j| ≤ 2*|u j|) →
    |x n - 1| ≤ 2 * ∑ i ∈ Finset.range n, |u i|
) := @F25.prefixDrift
#print axioms F25.prefixDrift
example : (
∀ (r b : ℕ) (v H : ℝ), (b < r → |v| ≤ H) → H < v → r ≤ b
) := @F25.rankTest
#print axioms F25.rankTest
example : (
∀ (P : Prop) (x y u : ℕ → ℕ → ℝ),
    (∀ m, x m 0 = 1) → (∀ m j, |y m j| ≤ 1) →
    (∀ m j, x m (j+1) - x m j = -(u m j)*(y m j + y m (j+1))) →
    (∀ m j, y m (j+1) - y m j = u m j*(x m j + x m (j+1))) →
    (P → ∀ᶠ m : ℕ in Filter.atTop, ∀ k ≤ m, (∑ j ∈ Finset.range k, |u m j|) ≤ 1/4) →
    (¬P → ∃ C : ℝ, ∀ᶠ m : ℕ in Filter.atTop, (∀ j ≤ m, u m j ≠ 0 ∧ |(u m j)⁻¹| ≤ C) ∧
      (∑ j ∈ Finset.range m, |(u m j)⁻¹ - (u m (j+1))⁻¹|) ≤ C) →
    (P ↔ ∀ B : ℝ, ∃ᶠ m : ℕ in Filter.atTop, B < ∑ j ∈ Finset.range m, (x m j + x m (j+1)))
) := @F25.rotationCriterion
#print axioms F25.rotationCriterion
example : (
∀ (u : ℝ), 3 / 10^174 ≤ u → u ≤ 1 / 10000 →
    1465 / (2 * 10^174) + 300000 * u^2 / (1-u) < 246*u
) := @F25.roucheBudget
#print axioms F25.roucheBudget
example : (
∀ (v : ℝ),
    |v - 1174430621620943123913696552808291117097381445186159449881053498555 / (8 * 10^70)| ≤ 1 / 10^12 →
    300000 / 64^6 < v
) := @F25.sampleNonzero
#print axioms F25.sampleNonzero
example : (
∀ (H n q u : ℕ), H=3*n+q+u → H < 5*n → q < 2*n
) := @F25.singleLevel
#print axioms F25.singleLevel
example : (
∀ (x y a b u : ℝ), a-x = -u*(y+b) → |y| ≤ 1 → |b| ≤ 1 →
    |a-x| ≤ 2*|u|
) := @F25.slowStep
#print axioms F25.slowStep
example : (
∀ (n : ℕ) (x y v : ℕ → ℝ) (B : ℝ),
    (∀ j < n, x j + x (j+1) = v j * (y (j+1)-y j)) →
    (∀ j ≤ n, |y j| ≤ 1) → |v n| ≤ B → |v 0| ≤ B →
    |∑ j ∈ Finset.range n, (x j + x (j+1))| ≤
      2*B + ∑ j ∈ Finset.range n, |v j - v (j+1)|
) := @F25.transportBound
#print axioms F25.transportBound
example : (
∀ (n : ℕ) (x y v : ℕ → ℝ),
    (∀ j < n, x j + x (j+1) = v j * (y (j+1)-y j)) →
    (∑ j ∈ Finset.range n, (x j + x (j+1))) =
      v n*y n - v 0*y 0 + ∑ j ∈ Finset.range n, (v j-v (j+1))*y (j+1)
) := @F25.transportIdentity
#print axioms F25.transportIdentity
example : (
∀ (p a S : ℝ), 0 < p → 0 < a →
    (p*a)^2 + a^2 ≤ S → 1 + 1/p^2 ≤ S/(p*a)^2
) := @F25.twoSpikes
#print axioms F25.twoSpikes
example : (
∀ (a x : ℝ), 1<a → (∀ n : ℕ, |a^n*x| < 1) → x=0
) := @F26.boundedPowers
#print axioms F26.boundedPowers
example : (
∀ (a b c : ℤ) (u v w : ℝ),
    w=6*v-8*u → |u-a| < 1/15 → |v-b| < 1/15 → |w-c| < 1/15 →
    c=6*b-8*a
) := @F26.carryFree
#print axioms F26.carryFree
example : (
∀ (M T U : ℝ), 0<T → 0 ≤ U → U^3=M →
    U ≤ T + M/T^2
) := @F26.criticalScale
#print axioms F26.criticalScale
example : (
(2^579*(2*(4*10^174)+1) < (4*10^174:ℕ)^2 ∧
    (4*10^174:ℕ)^2 < 2^580*(2*(4*10^174)+1)) ∧
    (2^1390*(2*10^419+1) < (10^419:ℕ)^2 ∧
    (10^419:ℕ)^2 < 2^1391*(2*10^419+1))
) := @F26.dyadicBudgets
#print axioms F26.dyadicBudgets
example : (
∀ (x y : ℝ) (z : ℕ → ℤ),
    |x| < 1/100 → |y-1| < 1/100 →
    (∀ i, |4^i*x+2^i*y-z i| < 1/15) →
    x=0 ∧ y=1 ∧ (∀ n, z n=2^n)
) := @F26.dyadicRecovery
#print axioms F26.dyadicRecovery
example : (
∀ (t y z u e b : ℝ), b*u=1 → z-y=(u+e)*t →
    t = b*(z-y)-b*e*t
) := @F26.errorStep
#print axioms F26.errorStep
example : (
∀ (a b : ℤ) (x y : ℝ),
    |x| < 1/100 → |y-1| < 1/100 → |x+y-a| < 1/15 → |4*x+2*y-b| < 1/15 →
    a=1 ∧ b=2
) := @F26.initialPair
#print axioms F26.initialPair
example : (
∀ (m n : ℕ) (w : Fin n → ℝ) (f : Fin m → Fin n → ℝ)
    (S g : Fin m → ℝ) (B V C : ℝ), 0 ≤ B → (∑ k, |w k|) ≤ V →
    (∀ k, |∑ j, f j k| ≤ B) → |∑ j, g j| ≤ C →
    (∀ j, S j = g j + ∑ k, w k * f j k) → |∑ j, S j| ≤ C + V*B
) := @F26.intervalBound
#print axioms F26.intervalBound
example : (
∀ (t B : ℝ) (f : ℕ → ℝ), B < t → (∀ᶠ n : ℕ in Filter.atTop, f n ≤ B) →
    ¬ (∃ᶠ n : ℕ in Filter.atTop, t < f n)
) := @F26.lateCrossing
#print axioms F26.lateCrossing
example : (
∀ (x y : ℝ) (z : ℕ → ℤ) (n : ℕ),
    |x| < 1/100 → |y-1| < 1/100 →
    (∀ i ≤ n+1, |4^i*x+2^i*y-z i| < 1/15) →
    z n=2^n ∧ z (n+1)=2^(n+1)
) := @F26.lockPair
#print axioms F26.lockPair
example : (
∀ (n : ℕ) (x y b e : ℕ → ℝ) (B V D : ℝ), 0 ≤ B →
    (∀ k ≤ n, |y k| ≤ 1) → (∀ k ≤ n, |b k| ≤ B) →
    (∀ k < n, |x k + x (k+1)| ≤ 2) →
    (∀ k < n, x k + x (k+1) = b k*(y (k+1)-y k)-b k*e k*(x k+x (k+1))) →
    (∑ k ∈ Finset.range n, |b k - b (k+1)|) ≤ V →
    (∑ k ∈ Finset.range n, |e k|) ≤ D →
    |∑ k ∈ Finset.range n, (x k+x (k+1))| ≤ 2*B+V+2*B*D
) := @F26.noisyBlock
#print axioms F26.noisyBlock
example : (
∀ (n m : ℕ), n*2=32 → m*16^2=2^8 → n=16 ∧ m=1
) := @F26.normIndex
#print axioms F26.normIndex
example : (
(2*998214283060608398146756605430322266206611300630645588256871969665150449093056745444335538613878527901157585548836727689040570531556324167960048771911658258854357198115525330082799265433005794648845619292891106284295759034885152426528578811758618994235959560948939851657674438761466787861209965389425552777153452980393242877436543727931903846261447032287914471183511839036327676178574502734563919605290866051777501403088375067250116751012787042753822558092482049255697703799*10^430 < (2:ℕ)^3072*160^3) ∧
    (let c := (2:ℕ)*1798833598516476581494388315032024868329621283251309062835751054244864760241072018806504250356870445485455917323185627600461219331134263621437788520012982898461124294655712042573940631814637441535423114009762069648486249916598628839461390794382816507401916305653621758439915890457395013001965957497136407439591742765390307723742084027480622647863318894539908036265287338871961050934605393767262364067109643970242940876964059322633773860314582619053261572638049880050294141814894664401615268587253735318198676308211116243797618790749558299030331255095559717388450717861785920991957871639044190795173233734674291325646698881662864017719655305327447917927714376752843971700725127532741816838221443720954952355474347326432104532736765880066566490300344108148356213511162202168018008293808350268079567934767257564611121978831673146578577879162658925183782772248804725890155072606425815939475859907730218100342510431786036878368247279843710240707*10^432
     let d := (2:ℕ)^3072*160^5
     let p := 5905740953038767111252903185329907657493511792239677530105970282750161791155307361586897563023413600840354208676376261583518298089359150626377923761159581241750880520376226206840429995339777595312581522326555658935714874545730042433648226246622582987457655767600176124329542655354194147584936632529626961393782723214486105213494180019824813220016380304554199250803187106932855029565445524288445533951128551275433607297381667556635486871
     c < (p+100)*d ∧ p*d < c+100*d)
) := @F26.numericWindow
#print axioms F26.numericWindow
example : (
∀ (x y : ℝ) (supp : ℕ → Prop), |x| < 1/100 → |y-1| < 1/100 →
    (∀ p, supp p → Nat.Prime p ∧ p ≠ 2) →
    ((∃ z : ℕ → ℤ, (∀ n, |4^n*x+2^n*y-z n| < 1/15) ∧
       (∀ p, supp p → ∃ n, (p:ℤ) ∣ z n)) ↔
    (x=0 ∧ y=1 ∧ ∀ p, ¬supp p))
) := @F26.pairedCriterion
#print axioms F26.pairedCriterion
example : (
(10:ℕ)^208 < 10609^52 ∧
    2*(10:ℕ)^418 < (142*10^207)^2 ∧
    15*((4:ℕ)^690*10+2^690)<10^419
) := @F26.phaseCounts
#print axioms F26.phaseCounts
example : (
∀ (N X Y : ℝ), 102 ≤ N → (93/100)*N ≤ X → |Y| ≤ 52*(55/100)+1 →
    60 < X+Y
) := @F26.phaseFloor
#print axioms F26.phaseFloor
example : (
∀ (A B D : ℝ), 5905 < D → |A| < 1/10^416 → |B-D| < 1/10^416 →
    |12*A/D| < 1/10^418 ∧ |B/D-1| < 1/10^419
) := @F26.phaseWindow
#print axioms F26.phaseWindow
example : (
∀ (L Ω R C : ℝ),
    4*L^2 / ((Ω^2/4)*(2^8*R^2/16^2)*C^2) = (4*L/(Ω*R*C))^2
) := @F26.relativePeriod
#print axioms F26.relativePeriod
example : (
(List.map (fun u : ℕ => u^2%5) [3,2,4,4,3,2,3] = [4,4,1,1,4,4,4]) ∧
    (List.map (fun u : ℕ => u^2%5) [2,4,2,3,4,3,2] = [4,1,4,4,1,4,4]) ∧
    (5 * 37 * 41 : ℕ) = 7585 ∧ 7585%16=1
) := @F26.residueTests
#print axioms F26.residueTests
example : (
((List.range 128).filter (fun x =>
    let bit := fun i => (x / 2^i) % 2
    (bit 0+bit 1+bit 4+bit 5+bit 6)%2 == 0 &&
    (bit 0+bit 2+bit 3+bit 5+bit 6)%2 == 0)).length = 32
) := @F26.rowCount
#print axioms F26.rowCount
example : (
∀ (x y : ℝ) (z : ℕ → ℤ) (n : ℕ),
    |x| < 1/100 → |y-1| < 1/100 →
    (∀ i ≤ n+1, |4^i*x+2^i*y-z i| < 1/15) →
    |4^n*x| < 1/10 ∧ |2^n*(y-1)| < 1/6
) := @F26.separateModes
#print axioms F26.separateModes
example : (
∀ (W : ℝ) (g u : ℕ),
    0 < W → W < 11/10 → 0 < g → W^6=(u:ℝ)*g^2 → g=1 ∧ W=1
) := @F26.sixthSupport
#print axioms F26.sixthSupport
example : (
∀ (W e : ℝ) (b : ℕ) (u : ℤ), 0 < W → 0 ≤ e →
    |W-1| < e → (b:ℝ)*(2*e+e^2)<1 → 0 < b → (b:ℝ)*W^2=u → W=1
) := @F26.squareRound
#print axioms F26.squareRound
example : (
∀ (p n : ℕ) (u : ℤ), Nat.Prime p → p ≠ 2 → u=2^n → ¬ (p:ℤ) ∣ u
) := @F26.supportExclusion
#print axioms F26.supportExclusion
example : (
∀ z : ℤ, -(1:ℝ) < (z:ℝ) → (z:ℝ) < 1 → z=0
) := @F26.tinyInt
#print axioms F26.tinyInt
example : (
∀ (m n : ℕ) (w : Fin n → ℝ) (f : Fin m → Fin n → ℝ)
    (B V : ℝ), 0 ≤ B → (∑ k, |w k|) ≤ V →
    (∀ k, |∑ j, f j k| ≤ B) →
    |∑ j, ∑ k, w k * f j k| ≤ V*B
) := @F26.triangleSum
#print axioms F26.triangleSum
