module
public import PaperAudit.Terms
public import PaperAudit.Limit
public import Mathlib.Tactic.NormNum
public section
set_option autoImplicit false
open Filter Topology
namespace F25

theorem sampleNonzero : ∀ (v : ℝ),
    |v - 1174430621620943123913696552808291117097381445186159449881053498555 / (8 * 10^70)| ≤ 1 / 10^12 →
    300000 / 64^6 < v := by
  intro v hv
  linarith [(abs_le.mp hv).1]

theorem rankTest : ∀ (r b : ℕ) (v H : ℝ), (b < r → |v| ≤ H) → H < v → r ≤ b := by
  intro r b v H h hv
  apply le_of_not_gt
  intro hr
  exact (not_lt.mpr ((le_abs_self v).trans (h hr))) hv

theorem jetWindow : ∀ (d c f : ℝ), 5905 < d →
    |c| < 1465 / 10^174 → |f-d| < 1465 / 10^174 →
    |12*c/d| < 3 / 10^174 ∧ |f/d - 1| < 1 / (4*10^174) := by
  intro d c f hd hc hf
  have h : 0 < d := by linarith
  rw [show f/d - 1 = (f-d)/d by field_simp, abs_div, abs_div, abs_of_pos h,
    div_lt_iff₀ h, div_lt_iff₀ h, abs_mul, abs_of_pos (by norm_num : (0:ℝ)<12)]
  constructor <;> linarith

theorem roucheBudget : ∀ (u : ℝ), 3 / 10^174 ≤ u → u ≤ 1 / 10000 →
    1465 / (2 * 10^174) + 300000 * u^2 / (1-u) < 246*u := by
  intro u h ha
  have hp : 0 < 1-u := by linarith
  rw [← lt_sub_iff_add_lt', div_lt_iff₀ hp]
  have hn : 0 ≤ u := by linarith
  by_cases hsmall : u ≤ 1/1000000
  · linarith [show u^2 ≤ u/1000000 by nlinarith]
  · linarith [show u^2 ≤ u/10000 by nlinarith]

theorem jetBasis : ∀ (x : ℝ),
    (x-2)*(x-1)*x^2 + x*(x-1)*(2*x-1) = x*(x+1)*(x-1)^2 ∧
    (x-2)*(x-1)*x^4 + x*(x-1)*(2*x-1) = x*(x+1)*(x-1)^4 := by
  intro x
  constructor <;> ring

theorem heckeAt13 : ∀ (z : ℝ), 6*z = -4*z → z = 0 := by
  intro z h
  linarith

end F25
