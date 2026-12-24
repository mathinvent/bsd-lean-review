module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.FieldSimp

public section

set_option autoImplicit false
set_option maxHeartbeats 1200000
namespace F23

/-- A finite Hankel mode vanishes after the coefficient vector is applied. -/
theorem hankelCancel : ∀ (b n i : ℕ) (a : Fin b → ℂ) (z : ℂ),
    (∑ j, a j * z ^ j.val) = 0 →
    (∑ j, a j * z ^ (n + i + j.val)) = 0 := by
  intro b n i a z ha
  calc
    _ = z ^ (n + i) * (∑ j, a j * z ^ j.val) := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [pow_add, mul_left_comm]
    _ = 0 := by rw [ha, mul_zero]

/-- A symmetric real quadratic form has no imaginary part. -/
theorem realQuadratic : ∀ (b : ℕ) (B : Fin b → Fin b → ℝ) (y : Fin b → ℂ),
    (∀ i j, B i j = B j i) →
    (∑ i, star (y i) * ∑ j, (B i j : ℂ) * y j).im = 0 := by
  intro b B y hB
  let z := ∑ i, star (y i) * ∑ j, (B i j : ℂ) * y j
  have hz : star z = z := by
    unfold z
    rw [star_sum]
    simp only [Finset.mul_sum, Complex.star_def, map_sum, map_mul, Complex.conj_ofReal, starRingEnd_self_apply]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [hB j i]
    ring
  have hh := congrArg Complex.im hz
  rw [Complex.star_def, Complex.conj_im] at hh
  change z.im = 0
  linarith

/-- Energy identity for a constant right hand side. -/
theorem resolventEnergy : ∀ (b : ℕ) (B : Fin b → Fin b → ℝ) (y : Fin b → ℂ)
    (δ : ℝ) (q : ℂ), (∀ i j, B i j = B j i) →
    (∀ i, (∑ j, (B i j : ℂ) * y j) + Complex.I * δ * y i = q) →
    δ * (∑ i, ‖y i‖ ^ 2) = (star (∑ i, y i) * q).im := by
  intro b B y δ q hB hy
  have hh : star (∑ i, y i) * q =
      (∑ i, star (y i) * ∑ j, (B i j : ℂ) * y j) +
      (∑ i, star (y i) * (Complex.I * δ * y i)) := by
    rw [star_sum, Finset.sum_mul, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← mul_add, hy i]
  rw [hh, Complex.add_im, realQuadratic b B y hB, zero_add, Complex.im_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp only [Complex.sq_norm, Complex.normSq_apply, Complex.star_def,
    Complex.mul_im, Complex.mul_re, Complex.conj_re, Complex.conj_im,
    Complex.I_re, Complex.I_im, Complex.ofReal_re, Complex.ofReal_im]
  ring

/-- The witness row controls the response by Cauchy–Schwarz. -/
theorem witnessEnergy : ∀ (b : ℕ) (B : Fin b → Fin b → ℝ) (a y : Fin b → ℂ)
    (δ : ℝ) (q : ℂ), (∑ i, a i) = 1 →
    (∀ i, (∑ j, (B i j : ℂ) * y j) + Complex.I * δ * y i = q) →
    ‖q‖ ^ 2 ≤ (∑ j, ‖(∑ i, a i * (B i j : ℂ)) + Complex.I * δ * a j‖ ^ 2) *
      (∑ i, ‖y i‖ ^ 2) := by
  intro b B a y δ q ha hy
  let w := fun j => (∑ i, a i * (B i j : ℂ)) + Complex.I * δ * a j
  have hq : (∑ j, w j * y j) = q := by
    calc
      _ = ∑ i, a i * ((∑ j, (B i j : ℂ) * y j) + Complex.I * δ * y i) := by
        simp only [w, add_mul, mul_add, Finset.sum_add_distrib, Finset.mul_sum,
          Finset.sum_mul, mul_assoc]
        rw [Finset.sum_comm]
        congr 1
        refine Finset.sum_congr rfl fun i _ => ?_
        ring
      _ = q := by simp only [hy, ← Finset.sum_mul, ha, one_mul]
  have hu : ‖q‖ ≤ ∑ i, ‖w i‖ * ‖y i‖ := by
    rw [← hq]
    simpa only [norm_mul] using norm_sum_le Finset.univ (fun i => w i * y i)
  exact (pow_le_pow_left₀ (norm_nonneg _) hu 2).trans
    (Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun i => ‖w i‖) (fun i => ‖y i‖))

/-- Direct signed extraction. The hypotheses include the linear solve with
matrix B + t eeᵀ + iδI. No bound on the entries or on its inverse is used. -/
theorem signedResolvent : ∀ (b : ℕ) (B : Fin b → Fin b → ℝ) (a y : Fin b → ℂ)
    (δ t : ℝ), 0 < δ → (∀ i j, B i j = B j i) → (∑ i, a i) = 1 →
    (∀ i, (∑ j, (B i j : ℂ) * y j) + Complex.I * δ * y i + t * (∑ j, y j) = 1) →
    (∑ i, y i) ≠ 0 ∧ δ * ‖(∑ i, y i)⁻¹ - (t : ℂ)‖ ≤
      ∑ j, ‖(∑ i, a i * (B i j : ℂ)) + Complex.I * δ * a j‖ ^ 2 := by
  intro b B a y δ t hd hB ha hy
  let z := ∑ i, y i
  let q := 1 - (t : ℂ) * z
  let W := ∑ j, ‖(∑ i, a i * (B i j : ℂ)) + Complex.I * δ * a j‖ ^ 2
  have hw : 0 ≤ W := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hsolve : ∀ i, (∑ j, (B i j : ℂ) * y j) + Complex.I * δ * y i = q :=
    fun i => eq_sub_of_add_eq (hy i)
  have he : δ * (∑ i, ‖y i‖ ^ 2) ≤ ‖z‖ * ‖q‖ := by
    rw [resolventEnergy b B y δ q hB hsolve]
    exact (le_abs_self _).trans ((Complex.abs_im_le_norm _).trans
      (by rw [norm_mul, norm_star]))
  have hc : δ * ‖q‖ ≤ W * ‖z‖ := by
    by_cases h : q = 0
    · rw [h, norm_zero, mul_zero]
      exact mul_nonneg hw (norm_nonneg _)
    apply le_of_mul_le_mul_right _ (norm_pos_iff.mpr h)
    calc
      _ = δ * ‖q‖ ^ 2 := by ring
      _ ≤ δ * (W * (∑ i, ‖y i‖ ^ 2)) := mul_le_mul_of_nonneg_left
        (witnessEnergy b B a y δ q ha hsolve) hd.le
      _ = W * (δ * (∑ i, ‖y i‖ ^ 2)) := by ring
      _ ≤ W * (‖z‖ * ‖q‖) := mul_le_mul_of_nonneg_left he hw
      _ = _ := by ring
  have hz : z ≠ 0 := by
    intro hz
    have hq : q = 1 := by simp [q, hz]
    rw [hq, hz, norm_one, norm_zero, mul_zero, mul_one] at hc
    exact hd.not_ge hc
  refine ⟨hz, ?_⟩
  change δ * ‖z⁻¹ - (t : ℂ)‖ ≤ W
  have hdiv : z⁻¹ - (t : ℂ) = q / z := by
    apply (eq_div_iff hz).2
    rw [sub_mul, inv_mul_cancel₀ hz]
  rw [hdiv, norm_div, ← mul_div_assoc]
  exact (div_le_iff₀ (norm_pos_iff.mpr hz)).2 hc

end F23
