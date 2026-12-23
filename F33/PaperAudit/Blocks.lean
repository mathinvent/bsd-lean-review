module
public import PaperAudit.Rotation
public import Mathlib.Tactic.LinearCombination
public section
set_option autoImplicit false
namespace F26

theorem triangleSum : ∀ (m n : ℕ) (w : Fin n → ℝ) (f : Fin m → Fin n → ℝ)
    (B V : ℝ), 0 ≤ B → (∑ k, |w k|) ≤ V →
    (∀ k, |∑ j, f j k| ≤ B) →
    |∑ j, ∑ k, w k * f j k| ≤ V*B := by
  intro m n w f B V hb hv h
  rw [Finset.sum_comm]
  simp_rw [← Finset.mul_sum]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  apply le_trans _ (mul_le_mul_of_nonneg_right hv hb)
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro i _
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_left (h i) (abs_nonneg _)

theorem intervalBound : ∀ (m n : ℕ) (w : Fin n → ℝ) (f : Fin m → Fin n → ℝ)
    (S g : Fin m → ℝ) (B V C : ℝ), 0 ≤ B → (∑ k, |w k|) ≤ V →
    (∀ k, |∑ j, f j k| ≤ B) → |∑ j, g j| ≤ C →
    (∀ j, S j = g j + ∑ k, w k * f j k) → |∑ j, S j| ≤ C + V*B := by
  intro m n w f S g B V C hb hv h hg hs
  simp_rw [hs, Finset.sum_add_distrib]
  exact (abs_add_le _ _).trans (add_le_add hg (triangleSum m n w f B V hb hv h))

theorem errorStep : ∀ (t y z u e b : ℝ), b*u=1 → z-y=(u+e)*t →
    t = b*(z-y)-b*e*t := by
  intro t y z u e b h k
  rw [k]
  linear_combination -t * h

theorem noisyBlock : ∀ (n : ℕ) (x y b e : ℕ → ℝ) (B V D : ℝ), 0 ≤ B →
    (∀ k ≤ n, |y k| ≤ 1) → (∀ k ≤ n, |b k| ≤ B) →
    (∀ k < n, |x k + x (k+1)| ≤ 2) →
    (∀ k < n, x k + x (k+1) = b k*(y (k+1)-y k)-b k*e k*(x k+x (k+1))) →
    (∑ k ∈ Finset.range n, |b k - b (k+1)|) ≤ V →
    (∑ k ∈ Finset.range n, |e k|) ≤ D →
    |∑ k ∈ Finset.range n, (x k+x (k+1))| ≤ 2*B+V+2*B*D := by
  intro n x y b e B V D hb hy hB hx h hV hD
  let r := fun k => b k * e k * (x k+x (k+1))
  have eq : (∑ k ∈ Finset.range n, (x k+x (k+1))) =
      (∑ k ∈ Finset.range n, b k*(y (k+1)-y k)) - ∑ k ∈ Finset.range n, r k := by
    rw [← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl (fun i hi => h i (Finset.mem_range.mp hi))
  have bd : |∑ k ∈ Finset.range n, r k| ≤ 2*B*D := by
    apply (Finset.abs_sum_le_sum_abs _ _).trans
    apply le_trans _ (mul_le_mul_of_nonneg_left hD (by positivity : 0 ≤ 2*B))
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i hi
    have il := Finset.mem_range.mp hi
    dsimp [r]
    rw [abs_mul,abs_mul,show 2*B*|e i|=B*|e i| * 2 by ring]
    exact mul_le_mul (mul_le_mul_of_nonneg_right (hB i il.le) (abs_nonneg _)) (hx i il)
      (abs_nonneg _) (by positivity)
  rw [eq]
  apply (abs_sub _ _).trans
  apply add_le_add _ bd
  let g := fun k => b k * (y (k+1)-y k)
  let z : ℕ → ℝ := Nat.rec 0 (fun k a => g k - a)
  have zz (k : ℕ) : z k + z (k+1) = b k * (y (k+1)-y k) := by
    change z k + (b k * (y (k+1)-y k) - z k) = _
    ring
  simp_rw [← zz]
  exact (F25.transportBound n z y b B (fun k _ => zz k) hy (hB n le_rfl)
    (hB 0 (Nat.zero_le n))).trans (by linarith)

end F26
