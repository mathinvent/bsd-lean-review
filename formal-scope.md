# Expected types and axiom report

Manuscript SHA-256 4039dd2799a7e400ee9020cb328e51d2adeae9a0a6e44d7f8f221d6a2ed7083f. Aggregate input inventory SHA-256 806fea1e9ebd5d6de69e75d0c9a989d90cd32b86648f042b387af4e79d45a3f6.

Lean 4.37.1. The mathlib revision and transitive pins are in [lake-manifest.json](lake-manifest.json). The exact statements were recorded separately as type files in the downloadable project and compared to the declarations by Lean. The source-to-paper mapping remains a human audit. Read [claims.md](claims.md) for partial and unformalized steps. No unproved placeholder or additional project axiom was accepted.

The joint module imports Extension, Gauss, Mixed, Primes and Resolvent. Extension imports Mixed. The remaining modules depend on pinned library modules. The project was built in a clean project tree with a shared dependency cache. The files Bad.lean and Good.lean are separate compiled calculators.

| Export | Source | Expected proposition | Axioms reported |
|---|---|---|---|
| certificate13 | [Primes](Primes.lean) | [Accepted](#f23certificate13) | propext, Classical.choice, Quot.sound |
| certificate17 | [Primes](Primes.lean) | [Accepted](#f23certificate17) | propext, Classical.choice, Quot.sound |
| certificate29 | [Primes](Primes.lean) | [Accepted](#f23certificate29) | propext, Classical.choice, Quot.sound |
| certificate37 | [Primes](Primes.lean) | [Accepted](#f23certificate37) | propext, Classical.choice, Quot.sound |
| certificate41 | [Primes](Primes.lean) | [Accepted](#f23certificate41) | propext, Classical.choice, Quot.sound |
| certificate5 | [Primes](Primes.lean) | [Accepted](#f23certificate5) | propext, Classical.choice, Quot.sound |
| certificate53 | [Primes](Primes.lean) | [Accepted](#f23certificate53) | propext, Classical.choice, Quot.sound |
| certificate61 | [Primes](Primes.lean) | [Accepted](#f23certificate61) | propext, Classical.choice, Quot.sound |
| certificate73 | [Primes](Primes.lean) | [Accepted](#f23certificate73) | propext, Classical.choice, Quot.sound |
| certificate89 | [Primes](Primes.lean) | [Accepted](#f23certificate89) | propext, Classical.choice, Quot.sound |
| certificate97 | [Primes](Primes.lean) | [Accepted](#f23certificate97) | propext, Classical.choice, Quot.sound |
| classBound | [Extension](Extension.lean) | [Accepted](#f23classbound) | propext, Classical.choice, Quot.sound |
| gaussianDeterminant | [Gauss](Gauss.lean) | [Accepted](#f23gaussiandeterminant) | propext, Classical.choice, Quot.sound |
| hankelCancel | [Resolvent](Resolvent.lean) | [Accepted](#f23hankelcancel) | propext, Classical.choice, Quot.sound |
| mixedHeightCancellation | [Mixed](Mixed.lean) | [Accepted](#f23mixedheightcancellation) | propext, Classical.choice, Quot.sound |
| realQuadratic | [Resolvent](Resolvent.lean) | [Accepted](#f23realquadratic) | propext, Classical.choice, Quot.sound |
| resolventEnergy | [Resolvent](Resolvent.lean) | [Accepted](#f23resolventenergy) | propext, Classical.choice, Quot.sound |
| signedResolvent | [Resolvent](Resolvent.lean) | [Accepted](#f23signedresolvent) | propext, Classical.choice, Quot.sound |
| sparseGrowth | [Extension](Extension.lean) | [Accepted](#f23sparsegrowth) | propext, Classical.choice, Quot.sound |
| squareHeight | [Extension](Extension.lean) | [Accepted](#f23squareheight) | propext, Classical.choice, Quot.sound |
| stableTail | [Extension](Extension.lean) | [Accepted](#f23stabletail) | None |
| twoHitRelativeSlope | [Mixed](Mixed.lean) | [Accepted](#f23twohitrelativeslope) | propext, Classical.choice, Quot.sound |
| twoHitRigidity | [Mixed](Mixed.lean) | [Accepted](#f23twohitrigidity) | propext, Classical.choice, Quot.sound |
| twoHitSlopeExclusion | [Mixed](Mixed.lean) | [Accepted](#f23twohitslopeexclusion) | propext, Classical.choice, Quot.sound |
| witnessEnergy | [Resolvent](Resolvent.lean) | [Accepted](#f23witnessenergy) | propext, Classical.choice, Quot.sound |

## Exact statements checked

### F23.certificate13

```lean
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
```

### F23.certificate17

```lean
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
```

### F23.certificate29

```lean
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
```

### F23.certificate37

```lean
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
```

### F23.certificate41

```lean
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
```

### F23.certificate5

```lean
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
```

### F23.certificate53

```lean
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
```

### F23.certificate61

```lean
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
```

### F23.certificate73

```lean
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
```

### F23.certificate89

```lean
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
```

### F23.certificate97

```lean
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
```

### F23.classBound

```lean
∀ (s d l v : ℕ),
    3+s ≤ d → d ≤ l → l ≤ v → v < 4 →
    s = 0 ∧ d = 3 ∧ l = 3 ∧ v = 3
```

### F23.gaussianDeterminant

```lean
∀ (a b k l u v : ℤ) (x : ℝ),
    u * a + v * b = 1 →
    1 ≤ (a : ℝ) ^ 2 + (b : ℝ) ^ 2 →
    (((a : ℝ) * x - k) ^ 2 + ((b : ℝ) * x - l) ^ 2) *
      ((a : ℝ) ^ 2 + (b : ℝ) ^ 2) < 1 →
    ∃ t : ℤ, k = a * t ∧ l = b * t ∧
      (x - t) ^ 2 ≤ ((a : ℝ) * x - k) ^ 2 + ((b : ℝ) * x - l) ^ 2
```

### F23.hankelCancel

```lean
∀ (b n i : ℕ) (a : Fin b → ℂ) (z : ℂ),
    (∑ j, a j * z ^ j.val) = 0 →
    (∑ j, a j * z ^ (n + i + j.val)) = 0
```

### F23.mixedHeightCancellation

```lean
∀ (s : ℕ) (m n t t0 sqrtR Ω C N a b Θm Θmn S : ℝ),
    0 < m → 0 < n → 0 < t0 → 0 < sqrtR → 0 < Ω → 0 < C → 0 < N →
    Θm = t * m ^ s / sqrtR * a → Θmn = t * m ^ s * n ^ s / sqrtR * b →
    S = n ^ s * t0 * N →
    t0 * Θm * Θmn / (Ω * C * m ^ (2 * s) * S) =
      t ^ 2 * a * b / (Ω * C * sqrtR ^ 2 * N)
```

### F23.realQuadratic

```lean
∀ (b : ℕ) (B : Fin b → Fin b → ℝ) (y : Fin b → ℂ),
    (∀ i j, B i j = B j i) →
    (∑ i, star (y i) * ∑ j, (B i j : ℂ) * y j).im = 0
```

### F23.resolventEnergy

```lean
∀ (b : ℕ) (B : Fin b → Fin b → ℝ) (y : Fin b → ℂ)
    (δ : ℝ) (q : ℂ), (∀ i j, B i j = B j i) →
    (∀ i, (∑ j, (B i j : ℂ) * y j) + Complex.I * δ * y i = q) →
    δ * (∑ i, ‖y i‖ ^ 2) = (star (∑ i, y i) * q).im
```

### F23.signedResolvent

```lean
∀ (b : ℕ) (B : Fin b → Fin b → ℝ) (a y : Fin b → ℂ)
    (δ t : ℝ), 0 < δ → (∀ i j, B i j = B j i) → (∑ i, a i) = 1 →
    (∀ i, (∑ j, (B i j : ℂ) * y j) + Complex.I * δ * y i + t * (∑ j, y j) = 1) →
    (∑ i, y i) ≠ 0 ∧ δ * ‖(∑ i, y i)⁻¹ - (t : ℂ)‖ ≤
      ∑ j, ‖(∑ i, a i * (B i j : ℂ)) + Complex.I * δ * a j‖ ^ 2
```

### F23.sparseGrowth

```lean
∀ (N M : ℕ) (p A B ε : ℝ),
    0 < N → 0 < M → (M:ℝ) ≥ p*N → 2 ≤ p →
    ε < 1/10 → |A-(N:ℝ)| ≤ ε*N → |B-(M:ℝ)| ≤ ε*M →
    p*A ≤ 2*B
```

### F23.squareHeight

```lean
∀ (s : ℕ) (m t u r Ω C N a Θ S : ℝ),
    m ≠ 0 → r ≠ 0 → Ω ≠ 0 → C ≠ 0 → N ≠ 0 → u ≠ 0 →
    Θ = t * m^s / r * a → S = (m^2)^s * u * N →
    u * Θ^2 / (Ω * C * S) = t^2 * a^2 / (Ω * C * r^2 * N)
```

### F23.stableTail

```lean
∀ (N : ℕ → ℕ) (a : ℕ),
    Monotone N → (∀ j : ℕ, ∃ k ≥ j, N k = a) →
    ∃ m : ℕ, ∀ l ≥ m, N l = a
```

### F23.twoHitRelativeSlope

```lean
∀ (N M : ℕ) (A B ε δ : ℝ),
    0 < N → 0 < M → N ∣ M → ε < 1 / 10 → B ≤ (3 / 2) * A →
    0 ≤ δ → 2 * ε < δ * (1 - ε) → (1 + δ) * A ≤ B →
    ¬ (|A - (N : ℝ)| ≤ ε * N ∧ |B - (M : ℝ)| ≤ ε * M)
```

### F23.twoHitRigidity

```lean
∀ (N M : ℕ) (A B ε : ℝ),
    0 < N → 0 < M → N ∣ M → ε < 1 / 10 →
    |A - (N : ℝ)| ≤ ε * N → |B - (M : ℝ)| ≤ ε * M →
    B ≤ (3 / 2) * A → N = M ∧ B - A ≤ 2 * ε * N
```

### F23.twoHitSlopeExclusion

```lean
∀ (N M : ℕ) (A B ε : ℝ),
    0 < N → 0 < M → N ∣ M → ε < 1 / 10 → B ≤ (3 / 2) * A →
    2 * ε * N < B - A →
    ¬ (|A - (N : ℝ)| ≤ ε * N ∧ |B - (M : ℝ)| ≤ ε * M)
```

### F23.witnessEnergy

```lean
∀ (b : ℕ) (B : Fin b → Fin b → ℝ) (a y : Fin b → ℂ)
    (δ : ℝ) (q : ℂ), (∑ i, a i) = 1 →
    (∀ i, (∑ j, (B i j : ℂ) * y j) + Complex.I * δ * y i = q) →
    ‖q‖ ^ 2 ≤ (∑ j, ‖(∑ i, a i * (B i j : ℂ)) + Complex.I * δ * a j‖ ^ 2) *
      (∑ i, ‖y i‖ ^ 2)
```
