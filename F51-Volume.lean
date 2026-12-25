module
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

public section
set_option autoImplicit false
namespace F51
open Filter Topology

/-- Bounds a genuine finite sum by the mass of any one fibre. -/
theorem fibre (s t : Finset ℕ) (ht : t ⊆ s) (w : ℕ → ℝ)
    (b : ℝ) (hn : ∀ i ∈ s, 0 ≤ w i) (hb : ∀ i ∈ t, b ≤ w i) :
    (t.card : ℝ) * b ≤ ∑ i ∈ s, w i := by
  calc
    _ = ∑ _i ∈ t, b := by simp
    _ ≤ ∑ i ∈ t, w i := Finset.sum_le_sum hb
    _ ≤ ∑ i ∈ s, w i := Finset.sum_le_sum_of_subset_of_nonneg ht (fun i hi _ => hn i hi)

/-- A dyadic block mapped into any finite number of fibres. -/
theorem blockUpper (j : ℕ) (s : Finset ℕ) (hs : s.card = 2^j)
    (w : ℕ → ℝ) (b : ℝ) (hb : ∀ i ∈ s, w i ≤ b) :
    (∑ i ∈ s, w i) ≤ (2:ℝ)^j * b := by
  calc
    _ ≤ ∑ _i ∈ s, b := Finset.sum_le_sum hb
    _ = _ := by simp [hs]

theorem multipleCount (N q : ℕ) (hq : 0 < q) :
    N / q ≤ (2*N) / q - N / q := by
  have h : q*(N/q+N/q) ≤ 2*N := by
    rw [mul_add]
    have := Nat.mul_div_le N q
    omega
  rw [mul_comm] at h
  have := (Nat.le_div_iff_mul_le hq).2 h
  omega

/-- A rate sandwich, with no arithmetic or convergence postulate added. -/
theorem rate (z b err : ℕ → ℝ) (c : ℝ)
    (he : Tendsto err atTop (𝓝 0)) (hb : Tendsto b atTop (𝓝 c))
    (h : ∀ᶠ j in atTop, b j - err j ≤ z j ∧ z j ≤ b j + err j) :
    Tendsto z atTop (𝓝 c) := by
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' _ _ (h.mono fun _ v => v.1)
    (h.mono fun _ v => v.2)
  · simpa using hb.sub he
  · simpa using hb.add he

theorem positiveRate (j : ℕ) (hj : 0 < j) (z c : ℝ)
    (hz : 0 < z) (h : Real.exp ((j:ℝ)*c) ≤ z) :
    c ≤ Real.log z / j := by
  apply (le_div_iff₀ (by exact_mod_cast hj : (0:ℝ) < j)).2
  rw [mul_comm]
  exact (Real.exp_le_exp.mp (by rw [Real.exp_log hz]; exact h))

theorem marked (t x u v : ℝ) :
    (v + u*(x+t)^2/2) - (v + u*(x-t)^2/2) = 2*u*x*t := by ring

end F51
