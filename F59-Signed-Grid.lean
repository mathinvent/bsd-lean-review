module
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public section
set_option autoImplicit false
namespace F59
open Filter Topology Finset

theorem gridLower (q y : ℝ) (hq : 1 < q) (hy : 1 ≤ y) :
    2*(q^2+1)/(q+1)^2 ≤ max (2*y*(q-y)/(q-1)) (2*y*(y-1)/(q*(q-1))) := by
  have hp : 0 < q := by linarith
  have hm : 0 < q-1 := by linarith
  have hs : 0 < (q+1)^2 := by positivity
  have h₁ : q+1 ≤ y*(q+1) := by
    simpa only [one_mul] using mul_le_mul_of_nonneg_right hy (show 0 ≤ q+1 by linarith)
  rcases le_total (y*(q+1)) (q^2+1) with h|h
  · refine le_trans ?_ (le_max_left _ _)
    apply (div_le_div_iff₀ hs hm).mpr
    have ha : 0 ≤ y*(q+1)+1-q := by linarith
    linarith only [mul_nonneg (sub_nonneg.mpr h) ha]
  · refine le_trans ?_ (le_max_right _ _)
    apply (div_le_div_iff₀ hs (mul_pos hp hm)).mpr
    have hb : 0 ≤ y*(q+1)+q^2-q := by linarith [sq_nonneg q]
    linarith only [mul_nonneg (sub_nonneg.mpr h) hb]

theorem gridAttain (q : ℝ) (hq : 1 < q) :
    ∃ y : ℝ, y = (q^2+1)/(q+1) ∧ 1 ≤ y ∧ y ≤ q ∧
      2*y*(q-y)/(q-1) = 2*(q^2+1)/(q+1)^2 ∧
      2*y*(y-1)/(q*(q-1)) = 2*(q^2+1)/(q+1)^2 := by
  have hp : 0 < q := by linarith
  have hm : 0 < q-1 := by linarith
  have hd : 0 < q+1 := by linarith
  have hs : 0 < (q+1)^2 := by positivity
  let y := (q^2+1)/(q+1)
  have he : y*(q+1) = q^2+1 := div_mul_cancel₀ _ hd.ne'
  refine ⟨y, rfl, (le_div_iff₀ hd).mpr ?_, (div_le_iff₀ hd).mpr ?_, ?_, ?_⟩
  · linarith [mul_pos hp hm]
  · linarith
  · apply (div_eq_div_iff hm.ne' hs.ne').mpr
    have hz : (y*(q+1)-(q^2+1))*(y*(q+1)+1-q) = 0 := by rw [he, sub_self, zero_mul]
    linarith only [hz]
  · apply (div_eq_div_iff (mul_pos hp hm).ne' hs.ne').mpr
    have hz : (y*(q+1)-(q^2+1))*(y*(q+1)+q^2-q) = 0 := by rw [he, sub_self, zero_mul]
    linarith only [hz]

theorem gridSubstitution (q u : ℝ) (hq : 1 < q) (hu : u = (q-1)/(q+1)) :
    0 < u ∧ u < 1 ∧
    4*q*(q^2+1)/((q+1)^2*(q^2-1)) = (1-u^4)/(2*u) := by
  have hp : 0 < q := by linarith
  have hd : 0 < q+1 := by linarith
  have hm : 0 < q-1 := by linarith
  have hu₀ : 0 < u := by rw [hu]; exact div_pos hm hd
  have hh : 0 < q^2-1 := by linarith [mul_pos hm hd]
  have he : u*(q+1) = q-1 := (eq_div_iff hd.ne').mp hu
  refine ⟨hu₀, ?_, ?_⟩
  · rw [hu]
    exact (div_lt_iff₀ hd).mpr (by linarith)
  · have hs : 0 < (q+1)^2*(q^2-1) := mul_pos (by positivity) hh
    have ht : 0 < 2*u := by positivity
    apply (div_eq_div_iff hs.ne' ht.ne').mpr
    have hfour : (1-u^4)*(q+1)^4 = 8*q*(q^2+1) := by
      rw [sub_mul, one_mul, ← mul_pow, he]
      ring
    have hsq : q^2-1 = u*(q+1)^2 := by
      rw [pow_two (q+1), ← mul_assoc, he]
      ring
    calc
      4*q*(q^2+1)*(2*u) = (8*q*(q^2+1))*u := by ring
      _ = ((1-u^4)*(q+1)^4)*u := by rw [hfour]
      _ = (1-u^4)*((q+1)^2*(q^2-1)) := by rw [hsq]; ring

theorem gridNoLateJumps (q d : ℝ) (hq : 1 < q)
    (hd : d < 4*q*(q^2+1)/((q+1)^2*(q^2-1)))
    (D : ℕ → ℝ) (J : ℕ → ℝ → Prop)
    (hlim : Tendsto D atTop (𝓝 (d*(q^2-1)/(2*q))))
    (hjump : ∀ j y, J j y → 1 ≤ y ∧
       2*y*(q-y)/(q-1) ≤ D j ∧ 2*y*(y-1)/(q*(q-1)) ≤ D (j+1)) :
    ∃ N : ℕ, ∀ j ≥ N, ∀ y, ¬ J j y := by
  have hp : 0 < q := by linarith
  have hm : 0 < q^2-1 := by
    linarith [mul_pos (show 0 < q-1 by linarith) (show 0 < q+1 by linarith)]
  have hs : 0 < (q+1)^2 := by positivity
  have ht : d*(q^2-1)/(2*q) < 2*(q^2+1)/(q+1)^2 := by
    apply (div_lt_div_iff₀ (show 0 < 2*q by positivity) hs).mpr
    linarith only [(lt_div_iff₀ (mul_pos hs hm)).mp hd]
  obtain ⟨N,hN⟩ := eventually_atTop.mp (hlim.eventually (gt_mem_nhds ht))
  refine ⟨N, ?_⟩
  intro j hj y hy
  obtain ⟨h₁,hF,hT⟩ := hjump j y hy
  have hj' : N ≤ j+1 := by omega
  exact (not_lt_of_ge (gridLower q y hq h₁))
    (max_lt (lt_of_le_of_lt hF (hN j hj)) (lt_of_le_of_lt hT (hN (j+1) hj')))

end F59
