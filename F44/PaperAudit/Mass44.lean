module
public import PaperAudit.Minimum43
public import PaperAudit.Pencil43
public section
open Filter Topology
set_option autoImplicit false
set_option exponentiation.threshold 6500
set_option maxHeartbeats 5000000
namespace F44

theorem exactFailure : ∀ x : ℝ, 0 ≤ x → x < 1 →
    1 - (1-x^4)*(1-x^3)*(1-x^2) ≤ x^2/(1-x) := by
  intro x a b
  have a1 : 0 ≤ x^2 := by positivity
  have a2 : 0 ≤ x^3 := by positivity
  have a3 : 0 ≤ x^4 := by positivity
  have t : (1-x^3)*(1-x^2) ≤ 1 := by
    have h : x^2 ≤ 1 := by nlinarith
    nlinarith [mul_le_mul_of_nonneg_left h a2]
  calc
    _ ≤ x^2+x^3+x^4 := by
      nlinarith [mul_le_mul_of_nonneg_left t a3,mul_nonneg a1 a2]
    _ ≤ _ := by
      rw [le_div_iff₀ (by linarith : 0 < 1-x)]
      nlinarith [show 0 ≤ x^5 by positivity]

theorem telescopeLoss : ∀ x : ℝ, 1 < x →
    (1/x)^2/(1-1/x) = 1/(x-1)-1/x := by
  intro x h
  have h1 : x ≠ 0 := by linarith
  have h2 : x-1 ≠ 0 := by linarith
  have h3 : 1-1/x ≠ 0 := by
    apply sub_ne_zero.mpr
    intro e
    have k := (eq_div_iff h1).mp e
    linarith
  field_simp
  ring

theorem massBudget : (99963:ℚ)/100000 < 1-1/2712 ∧ 998/1000 < (1:ℚ)-5/2712 ∧ 20*91001*(181:ℚ)^20 < 450^20 := by
  norm_num

theorem productLoss : ∀ (I : Type) (S : Finset I) (a : I → ℝ),
    (∀ i, 0 ≤ a i) → (∀ i, a i ≤ 1) →
    1 - ∏ i ∈ S, a i ≤ ∑ i ∈ S, (1-a i) := by
  intro I S a z u
  classical
  have ub : ∀ T : Finset I, ∏ j ∈ T, a j ≤ 1 := by
    intro T
    induction T using Finset.induction_on with
    | empty => simp
    | @insert i t hi ih =>
      rw [Finset.prod_insert hi]
      exact (mul_le_mul_of_nonneg_left ih (z i)).trans (by simpa using u i)
  induction S using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih =>
    rw [Finset.prod_insert hi,Finset.sum_insert hi]
    have p : ∏ j ∈ s, a j ≤ 1 := ub s
    nlinarith [mul_nonneg (sub_nonneg.mpr (u i)) (sub_nonneg.mpr p)]

theorem finiteMinimum : ∀ (s u v : ℕ), s ≤ u → s ≤ v →
    (min u v=s ↔ u=s ∨ v=s) := by
  intros
  omega

end F44
