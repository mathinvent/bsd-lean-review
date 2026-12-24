module
public import PaperAudit.Scale
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public section
set_option autoImplicit false
namespace F24

theorem blockExchange : ∀ (m b : ℕ) (f : Fin m → Fin b → ℝ)
    (d : Fin b → ℝ),
    (∀ j, (∑ i, f i j) = d j) →
    (∑ i, ∑ j, f i j) = ∑ j, d j := by
  intro m b f d h
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun j _ => h j

theorem tailBudget : ∀ (d : ℕ) (x : Fin d → ℝ) (C a : ℝ),
    0 ≤ C → 0 ≤ a → a ≤ 1/2 →
    (∀ i, |x i| ≤ C * a ^ (i.val+1)) →
    |∑ i, x i| ≤ 2*C*a := by
  intro d x C a hC ha hlim hx
  have geo : ∀ n : ℕ, (∑ i : Fin n, C * a ^ (i.val+1)) ≤ 2*C*a := by
    intro n
    induction n with
    | zero => simpa using mul_nonneg (mul_nonneg (by norm_num : (0:ℝ) ≤ 2) hC) ha
    | succ n ih =>
      rw [Fin.sum_univ_succ]
      have hstep : ∀ i : Fin n, C * a ^ (i.succ.val + 1) = (C * a ^ (i.val+1)) * a := by
        intro i
        rw [Fin.val_succ,pow_succ a (i.val+1),mul_assoc]
      simp only [hstep, Fin.val_zero, zero_add, pow_one, ← Finset.sum_mul]
      nlinarith only [mul_le_mul_of_nonneg_right ih ha,
        mul_le_mul_of_nonneg_left hlim (mul_nonneg hC ha)]
  exact (Finset.abs_sum_le_sum_abs _ _).trans
    ((Finset.sum_le_sum (fun i _ => hx i)).trans (geo d))

end F24
