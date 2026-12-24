module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.FieldSimp

public section

set_option autoImplicit false
set_option maxHeartbeats 800000
namespace F23

/-- Divisibility represents the inclusion of two finite kernels. The two
relative error bounds already force both outputs to be positive. -/
theorem twoHitRigidity : ∀ (N M : ℕ) (A B ε : ℝ),
    0 < N → 0 < M → N ∣ M → ε < 1 / 10 →
    |A - (N : ℝ)| ≤ ε * N → |B - (M : ℝ)| ≤ ε * M →
    B ≤ (3 / 2) * A → N = M ∧ B - A ≤ 2 * ε * N := by
  intro N M A B ε hN hM hd he hA hB hc
  have hn : (0 : ℝ) < N := by exact_mod_cast hN
  have hm : (0 : ℝ) < M := by exact_mod_cast hM
  have hlt : (M : ℝ) < 2 * (N : ℝ) := by
    linarith only [hn, (abs_le.mp hA).2, (abs_le.mp hB).1, hc,
      mul_lt_mul_of_pos_right he hn, mul_lt_mul_of_pos_right he hm]
  have hlt' : M < 2 * N := by exact_mod_cast hlt
  obtain ⟨k, hk⟩ := hd
  have hk2 : k < 2 := by
    apply lt_of_mul_lt_mul_left _ (Nat.zero_le N)
    rw [← hk, mul_comm N 2]
    exact hlt'
  have hk0 : k ≠ 0 := by
    intro hz
    rw [hk, hz, mul_zero] at hM
    omega
  have hk1 : k = 1 := by omega
  rw [hk1, mul_one] at hk
  rw [hk] at hB ⊢
  exact ⟨rfl, by linarith only [(abs_le.mp hA).1, (abs_le.mp hB).2]⟩

/-- A lower bound larger than the total permitted error excludes two hits. -/
theorem twoHitSlopeExclusion : ∀ (N M : ℕ) (A B ε : ℝ),
    0 < N → 0 < M → N ∣ M → ε < 1 / 10 → B ≤ (3 / 2) * A →
    2 * ε * N < B - A →
    ¬ (|A - (N : ℝ)| ≤ ε * N ∧ |B - (M : ℝ)| ≤ ε * M) := by
  rintro N M A B ε hN hM hd he hc hs ⟨hA, hB⟩
  exact (not_lt.mpr (twoHitRigidity N M A B ε hN hM hd he hA hB hc).2) hs

/-- The same exclusion with a growth bound relative to the first output.
This form does not require knowing the first kernel order to test the slope. -/
theorem twoHitRelativeSlope : ∀ (N M : ℕ) (A B ε δ : ℝ),
    0 < N → 0 < M → N ∣ M → ε < 1 / 10 → B ≤ (3 / 2) * A →
    0 ≤ δ → 2 * ε < δ * (1 - ε) → (1 + δ) * A ≤ B →
    ¬ (|A - (N : ℝ)| ≤ ε * N ∧ |B - (M : ℝ)| ≤ ε * M) := by
  intro N M A B ε δ hN hM hd he hc hδ hgap hs hh
  have hn : (0 : ℝ) < N := by exact_mod_cast hN
  have ha : (1 - ε) * (N : ℝ) ≤ A := by linarith only [(abs_le.mp hh.1).1]
  refine twoHitSlopeExclusion N M A B ε hN hM hd he hc ?_ hh
  linarith only [mul_lt_mul_of_pos_right hgap hn, mul_le_mul_of_nonneg_left ha hδ, hs]

/-- The level powers and the finite torsion factor cancel exactly.
Here sqrtR represents the positive square root of the regulator. The
two height corrections a and b need not coincide. -/
theorem mixedHeightCancellation : ∀ (s : ℕ) (m n t t0 sqrtR Ω C N a b Θm Θmn S : ℝ),
    0 < m → 0 < n → 0 < t0 → 0 < sqrtR → 0 < Ω → 0 < C → 0 < N →
    Θm = t * m ^ s / sqrtR * a → Θmn = t * m ^ s * n ^ s / sqrtR * b →
    S = n ^ s * t0 * N →
    t0 * Θm * Θmn / (Ω * C * m ^ (2 * s) * S) =
      t ^ 2 * a * b / (Ω * C * sqrtR ^ 2 * N) := by
  intro s m n t t0 sqrtR Ω C N a b Θm Θmn S hm hn ht0 hr hΩ hC hN h1 h2 hS
  rw [h1, h2, hS, two_mul s, pow_add]
  field_simp

end F23
