module
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring

public section
set_option autoImplicit false
namespace F53
open Filter Topology

/-- A single unbounded sample sequence, including repeated indices. -/
theorem firstIff (R Y : ℕ → ℝ) (M W : ℝ)
    (r : Tendsto R atTop (𝓝 M)) (y : Tendsto Y atTop (𝓝 W))
    (cap : ∀ᶠ j : ℕ in atTop, R j ≤ M)
    (rate : ∀ᶠ j : ℕ in atTop, W - 1/(j:ℝ) ≤ Y j)
    (s : ℕ → ℕ) (hs : Tendsto s atTop atTop) :
    (∀ᶠ i : ℕ in atTop, R (s i) - 1/(s i:ℝ) ≤ Y (s i)) ↔ M ≤ W := by
  constructor
  · intro h
    have t : Tendsto (fun j : ℕ => (1:ℝ)/(j:ℝ)) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
    have d : Tendsto (fun j : ℕ => R j - 1/(j:ℝ)) atTop (𝓝 M) := by
      simpa using r.sub t
    exact le_of_tendsto_of_tendsto (d.comp hs) (y.comp hs) h
  · intro h
    filter_upwards [hs.eventually cap, hs.eventually rate] with i hi hi'
    change R (s i) ≤ M at hi
    change W - 1/(s i:ℝ) ≤ Y (s i) at hi'
    linarith

/-- Existence of arbitrarily late successes is a weaker hypothesis than eventual success. -/
theorem unboundedLower (R Y : ℕ → ℝ) (M W : ℝ)
    (r : Tendsto R atTop (𝓝 M)) (y : Tendsto Y atTop (𝓝 W))
    (good : ∀ k : ℕ, ∃ j ≥ k, R j - 1/(j:ℝ) ≤ Y j) : M ≤ W := by
  choose s hs h using good
  have tend : Tendsto s atTop atTop := tendsto_atTop_mono hs tendsto_id
  have t : Tendsto (fun j : ℕ => (1:ℝ)/(j:ℝ)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
  have d : Tendsto (fun j : ℕ => R j - 1/(j:ℝ)) atTop (𝓝 M) := by
    simpa using r.sub t
  exact le_of_tendsto_of_tendsto (d.comp tend) (y.comp tend)
    (Eventually.of_forall h)

theorem dyadicBase : 100*(10^9:ℕ)*36^4 < 246*2^50 := by decide
theorem dyadicStep (j : ℝ) (hj : 50 ≤ j) :
    (j+1) * (1+7/10*(j+1))^4 < 2*j*(1+7/10*j)^4 := by
  have hp : 0 < j := by linarith
  have hb : 0 < 1+7/10*j := by linarith
  have a : j+1 ≤ 51/50*j := by linarith
  have b : 1+7/10*(j+1) ≤ 51/50*(1+7/10*j) := by linarith
  have c := mul_le_mul a (pow_le_pow_left₀ (by positivity) b 4)
    (by positivity) (by positivity)
  have e := mul_pos hp (pow_pos hb 4)
  linarith only [c,e]

theorem budget (R Y η : ℝ) (small : η < 1/4) (h : 1-η ≤ Y ∧ Y ≤ 1+η)
    (gap : R = 1 ∨ 3/2 ≤ R) : R-η ≤ Y ↔ R = 1 := by
  rcases gap with eq|big
  · rw [eq]
    exact iff_of_true h.1 rfl
  · constructor <;> intro H <;> linarith [h.2]

theorem lowerGap (Q R : ℝ) (h : 2 ≤ Q) (b : Q ≤ (1+1/4)*R) :
    3/2 ≤ R := by linarith

theorem upperBudget (R Y η : ℝ) (r : 1 ≤ R) (h : Y ≤ 1+η)
    (a : ℝ) (ha : 0 ≤ a) : Y ≤ (1+a)*R + η := by
  nlinarith

theorem decreasing (j W X Y : ℝ) (hj : 1 ≤ j)
    (x : W-1/(4*j^2) ≤ X) (y : Y ≤ W+1/(4*(j+1)^2)) :
    Y+1/(j+1) < X+1/j := by
  have h : 0 < j := by linarith
  have b : 1/(4*(j+1)^2) + 1/(j+1) < 1/j - 1/(4*j^2) := by
    field_simp
    nlinarith
  linarith
end F53
