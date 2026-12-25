module
public import PaperAudit.Growth
public import Mathlib.Tactic.FieldSimp

public section
set_option autoImplicit false
namespace F52
open Filter Topology

/-- The bounded additive error is on the unscaled log of the shell. -/
theorem logRate (U : ℕ → ℝ) (b C : ℝ)
    (err : ∀ᶠ j : ℕ in atTop, (j:ℝ)*b-C ≤ Real.log (U j) ∧ Real.log (U j) ≤ (j:ℝ)*b+C) :
    Tendsto (fun j : ℕ => Real.log (U j) / j) atTop (𝓝 b) := by
  have h : Tendsto (fun j : ℕ => C / (j:ℝ)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
  have left : Tendsto (fun j : ℕ => b - C/(j:ℝ)) atTop (𝓝 b) := by
    simpa using (tendsto_const_nhds (x := b) |>.sub h)
  have right : Tendsto (fun j : ℕ => b + C/(j:ℝ)) atTop (𝓝 b) := by
    simpa using (tendsto_const_nhds (x := b) |>.add h)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' left right ?_ ?_
  · filter_upwards [err, eventually_gt_atTop 0] with j e hj
    have pos : (0:ℝ) < j := by exact_mod_cast hj
    rw [le_div_iff₀ pos, sub_mul, div_mul_cancel₀ _ pos.ne', mul_comm b]
    exact e.1
  · filter_upwards [err, eventually_gt_atTop 0] with j e hj
    have pos : (0:ℝ) < j := by exact_mod_cast hj
    rw [div_le_iff₀ pos, add_mul, div_mul_cancel₀ _ pos.ne', mul_comm b]
    exact e.2

theorem calibrated (W M : ℝ) (hM : 0 < M) :
    (1 - min 2 (W / M)) * Real.log 2 = 0 ↔ W = M := by
  rw [mul_eq_zero, or_iff_left (ne_of_gt (Real.log_pos (by norm_num : (1:ℝ)<2)))]
  constructor
  · intro h
    have e : W/M = 1 := by
      rcases le_total (2:ℝ) (W/M) with l|l
      · rw [min_eq_left l] at h
        norm_num at h
      · rw [min_eq_right l] at h
        linarith
    exact (div_eq_one_iff_eq hM.ne').mp e
  · intro h
    rw [h, div_self hM.ne']
    norm_num

theorem contract (C a h r s : ℝ) (hh : 0 ≤ h)
    (sharp : 1-h = C*(1-a)) (side : 5*h/24 ≤ C*a)
    (hr : r ≤ 1) (hs : 1-s ≤ 5/24*(1-r)) :
    1-h*s ≤ C*(1-a*r) := by
  have x := mul_le_mul_of_nonneg_left hs hh
  have y := mul_le_mul_of_nonneg_right side (sub_nonneg.mpr hr)
  linarith

theorem affine (u v t : ℝ)
    (h : (4+t)*(1-v) ≤ (1+t)*(1-u)) :
    1 ≤ v + (1+t)/3*(v-u) := by linarith

theorem gap (m n : ℕ) (hm : 0 < m) (h : m ∣ n) (lo : m ≤ n) (hi : n < 2*m) :
    n = m := by
  obtain ⟨b,rfl⟩ := h
  have h1 : b < 2 := by
    rw [mul_comm 2] at hi
    exact Nat.lt_of_mul_lt_mul_left hi
  rcases (show b = 0 ∨ b = 1 by omega) with rfl|rfl
  · simp only [mul_zero] at lo; omega
  · exact Nat.mul_one _

theorem ratios (x y c a b : ℝ) (hx : 0 < x)
    (lo : c*x ≤ y) (hi : y ≤ a*x) (bounds : a ≤ b) :
    c ≤ y/x ∧ y/x ≤ b := by
  exact ⟨(le_div_iff₀ hx).2 lo, (div_le_iff₀ hx).2
    (hi.trans (mul_le_mul_of_nonneg_right bounds hx.le))⟩

end F52
