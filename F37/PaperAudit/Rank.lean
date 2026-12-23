module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

public section
set_option autoImplicit false
namespace F24

/-- A column approximation and a row residual together bound the scalar
defect. The two total variations need not have the same bound. -/
theorem lpDefect : ∀ (b : ℕ) (H : Fin b → Fin b → ℝ)
    (x w : Fin b → ℝ) (t X W L ε : ℝ),
    (∑ j, x j) = 1 → (∑ j, |x j|) ≤ X → (∑ i, |w i|) ≤ W →
    0 ≤ L → 0 ≤ ε →
    (∀ i, |∑ j, H i j * x j| ≤ L) →
    (∀ j, |(∑ i, w i * H i j) - t| ≤ ε) →
    |t| ≤ W * L + X * ε := by
  intro b H x w t X W L ε hx hX hW hL hε hr hc
  have bound : ∀ (v f : Fin b → ℝ) (A B : ℝ),
      (∑ i, |v i|) ≤ A → 0 ≤ B → (∀ i, |f i| ≤ B) →
      |∑ i, v i * f i| ≤ A * B := by
    intro v f A B hv hB hf
    calc
      _ ≤ ∑ i, |v i * f i| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ i, |v i| * B := by
        refine Finset.sum_le_sum fun i _ => ?_
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_left (hf i) (abs_nonneg _)
      _ ≤ A * B := by
        rw [← Finset.sum_mul]
        exact mul_le_mul_of_nonneg_right hv hB
  let y := ∑ i, w i * ∑ j, H i j * x j
  have hy : |y| ≤ W * L := bound w (fun i => ∑ j, H i j * x j) W L hW hL hr
  have he : y - t = ∑ j, x j * ((∑ i, w i * H i j) - t) := by
    simp only [y, mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hx, one_mul]
    congr 1
    simp only [Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => ?_
    ring
  have hd : |y - t| ≤ X * ε := by
    rw [he]
    exact bound x (fun j => (∑ i, w i * H i j) - t) X ε hX hε hc
  have ht := abs_sub y (y - t)
  rw [sub_sub_cancel] at ht
  exact ht.trans (add_le_add hy hd)

/-- A small negative mass cannot erase a slow positive exponential. -/
theorem slowMode : ∀ (b : ℕ) (p m v : Fin b → ℝ) (A η : ℝ),
    (∑ j, p j) - (∑ j, m j) = 1 → (∑ j, m j) ≤ η →
    1 ≤ A → (∀ j, 0 ≤ p j) → (∀ j, 0 ≤ m j) →
    (∀ j, 1 ≤ v j) → (∀ j, v j ≤ A) →
    1 - η * (A - 1) ≤ ∑ j, (p j - m j) * v j := by
  intro b p m v A η hm hη hA hp hn hv hu
  have h₁ : (∑ j, p j) ≤ ∑ j, p j * v j := by
    refine Finset.sum_le_sum fun j _ => ?_
    simpa only [mul_one] using mul_le_mul_of_nonneg_left (hv j) (hp j)
  have h₂ : (∑ j, m j * v j) ≤ (∑ j, m j) * A := by
    rw [Finset.sum_mul]
    exact Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (hu j) (hn j)
  simp only [sub_mul, Finset.sum_sub_distrib]
  linarith only [hm, h₁, h₂, mul_le_mul_of_nonneg_right hη (sub_nonneg.mpr hA)]

end F24
