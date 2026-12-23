module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Tactic.Ring

public section

set_option autoImplicit false
set_option maxHeartbeats 800000
namespace F23

/-- Below the strict determinant threshold the integral pair is a multiple
of the primitive direction. Its multiplier approximates the real parameter. -/
theorem gaussianDeterminant : ∀ (a b k l u v : ℤ) (x : ℝ),
    u * a + v * b = 1 →
    1 ≤ (a : ℝ) ^ 2 + (b : ℝ) ^ 2 →
    (((a : ℝ) * x - k) ^ 2 + ((b : ℝ) * x - l) ^ 2) *
      ((a : ℝ) ^ 2 + (b : ℝ) ^ 2) < 1 →
    ∃ t : ℤ, k = a * t ∧ l = b * t ∧
      (x - t) ^ 2 ≤ ((a : ℝ) * x - k) ^ 2 + ((b : ℝ) * x - l) ^ 2 := by
  intro a b k l u v x huv hnorm herr
  have hreal : ((a : ℝ) * l - (b : ℝ) * k) ^ 2 < 1 := by
    calc
      _ ≤ ((a : ℝ) * l - (b : ℝ) * k) ^ 2 +
          ((a : ℝ) * ((a : ℝ) * x - k) + (b : ℝ) * ((b : ℝ) * x - l)) ^ 2 :=
        le_add_of_nonneg_right (sq_nonneg _)
      _ = (((a : ℝ) * x - k) ^ 2 + ((b : ℝ) * x - l) ^ 2) *
          ((a : ℝ) ^ 2 + (b : ℝ) ^ 2) := by ring
      _ < 1 := herr
  have hint : (a * l - b * k) ^ 2 < (1 : ℤ) := by exact_mod_cast hreal
  have hd : a * l - b * k = 0 := by
    by_contra hne
    have hp : 0 < (a * l - b * k) ^ 2 := sq_pos_of_ne_zero hne
    omega
  let t := u * k + v * l
  have hk : k = a * t := by
    calc
      k = (u * a + v * b) * k := by rw [huv, one_mul]
      _ = a * t - v * (a * l - b * k) := by dsimp [t]; ring
      _ = a * t := by rw [hd, mul_zero, sub_zero]
  have hl : l = b * t := by
    calc
      l = (u * a + v * b) * l := by rw [huv, one_mul]
      _ = b * t + u * (a * l - b * k) := by dsimp [t]; ring
      _ = b * t := by rw [hd, mul_zero, add_zero]
  refine ⟨t, hk, hl, ?_⟩
  calc
    _ = (x - t) ^ 2 * 1 := (mul_one _).symm
    _ ≤ (x - t) ^ 2 * ((a : ℝ) ^ 2 + (b : ℝ) ^ 2) :=
      mul_le_mul_of_nonneg_left hnorm (sq_nonneg _)
    _ = _ := by
      rw [hk, hl, Int.cast_mul, Int.cast_mul]
      ring

end F23
