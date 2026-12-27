module
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public section
set_option autoImplicit false
namespace F58
open Filter Topology Finset

theorem sublinear (r j : ℕ) (h : j ≤ r) :
    0 < (2*r-2*j+1) ∧ 2*r-2*j+1 < 2*r+3 := by omega

theorem stationWindow (a b s t : ℝ) (hs : 0 < s)
    (ha : |a/s - 1| ≤ t) (hb : |b/s - 1| ≤ t) :
    |b - a| ≤ 2*t*s := by
  obtain ⟨ha₁,ha₂⟩ := abs_le.mp ha
  obtain ⟨hb₁,hb₂⟩ := abs_le.mp hb
  have a₁ := (le_div_iff₀ hs).mp (show 1-t ≤ a/s by linarith)
  have b₁ := (le_div_iff₀ hs).mp (show 1-t ≤ b/s by linarith)
  have a₂ := (div_le_iff₀ hs).mp (show a/s ≤ 1+t by linarith)
  have b₂ := (div_le_iff₀ hs).mp (show b/s ≤ 1+t by linarith)
  exact abs_le.mpr ⟨by linarith, by linarith⟩

theorem farDerivative (x s : ℝ) (hs : 0 < s)
    (h : 2*x ≤ s ∨ 2*s ≤ x) : 1/2 ≤ |x/s - 1| := by
  rcases h with h|h
  · have hx := (div_le_iff₀ hs).mpr (show x ≤ (1/2)*s by linarith)
    linarith [neg_le_abs (x/s-1)]
  · have hx := (le_div_iff₀ hs).mpr (show 2*s ≤ x by linarith)
    linarith [le_abs_self (x/s-1)]

theorem jumps (m n : ℕ) (h : m ∣ n) (lt : m < n) : 2*m ≤ n := by
  obtain ⟨a,rfl⟩ := h
  have h2 : 2 ≤ a := by
    by_contra! ha
    have t := Nat.mul_le_mul_left m (show a ≤ 1 by omega)
    omega
  rw [Nat.mul_comm 2]
  exact Nat.mul_le_mul_left _ h2

theorem phaseBias (a : ℕ → ℝ) (target : Prop)
    (yes : target → Tendsto a atTop (𝓝 1))
    (no : ¬ target → Tendsto a atTop (𝓝 0)) :
    target ↔ ∃ c : ℝ, 0 < c ∧ ∀ N, ∃ n ≥ N, c < a n := by
  constructor
  · intro h
    refine ⟨1/2, by norm_num, ?_⟩
    obtain ⟨N,hN⟩ := eventually_atTop.1 ((yes h).eventually
      (lt_mem_nhds (show (1:ℝ)/2 < 1 by norm_num)))
    intro k
    exact ⟨max k N,le_max_left _ _,hN _ (le_max_right _ _)⟩
  · rintro ⟨c,hc,hh⟩
    by_contra h
    obtain ⟨N,hN⟩ := eventually_atTop.1 ((no h).eventually (gt_mem_nhds hc))
    obtain ⟨n,hn,ht⟩ := hh N
    exact (not_lt_of_ge (le_of_lt (hN n hn))) ht

theorem delayRecover (a b c : ℝ) :
    (b-a) + (c-b) = c-a := by ring

end F58
