module
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public section
set_option autoImplicit false
namespace F57
open Filter Topology

theorem residual (x y : ℝ) :
    1+x^4*y^2-2*y^3 = (y^3-1)^2+(x^4-y^4)*y^2 := by ring

theorem passBounds (x y e : ℝ) (he : e ≤ 1/2)
    (h : 1+x^4*y^2 ≤ 2*y^3+e) : 0 < y ∧ x^4 < 2*y := by
  have hs : 0 ≤ x^4*y^2 := by positivity
  have hy : 0 < y := by
    by_contra! b
    have t := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg y) b
    nlinarith
  refine ⟨hy, ?_⟩
  by_contra! hg
  nlinarith [mul_le_mul_of_nonneg_right hg (sq_nonneg y)]

theorem diagonal (x y : ℝ) (ord : y^4 ≤ x^4)
    (h : 1+x^4*y^2 ≤ 2*y^3) : y = 1 ∧ x^4 = 1 := by
  have h₁ := mul_le_mul_of_nonneg_right ord (sq_nonneg y)
  have h₂ : (y^3-1)^2 ≤ 0 := by nlinarith
  have h₃ : y^3-1 = 0 := by nlinarith [sq_nonneg (y^3-1)]
  have h₄ : 0 < y^2+y+1 := by nlinarith [sq_nonneg (y+1/2)]
  have h₅ : (y-1)*(y^2+y+1) = 0 := by nlinarith
  have hy : y = 1 := by
    rcases mul_eq_zero.mp h₅ with h₆|h₆
    · linarith
    · linarith
  subst y
  exact ⟨rfl, by nlinarith⟩

theorem rigidity (x y : ℝ)
    (h : 1+x^4*y^2 ≤ 2*y^3) (k : 1+y^4*x^2 ≤ 2*x^3) :
    x = 1 ∧ y = 1 := by
  rcases le_total (x^4) (y^4) with le|ge
  · obtain ⟨hx,hy⟩ := diagonal y x le k
    exact ⟨hx, (diagonal x y (by rw [hy,hx];norm_num) h).1⟩
  · obtain ⟨hy,hx⟩ := diagonal x y ge h
    exact ⟨(diagonal y x (by rw [hx,hy];norm_num) k).1,hy⟩

theorem oneSide (u v e : ℕ → ℝ) (x y : ℝ)
    (hu : Tendsto u atTop (𝓝 x)) (hv : Tendsto v atTop (𝓝 y))
    (he : Tendsto e atTop (𝓝 0))
    (hit : ∀ N, ∃ n ≥ N, 1+(u n)^4*(v n)^2 ≤ 2*(v n)^3+e n) :
    1+x^4*y^2 ≤ 2*y^3 := by
  have ht : Tendsto (fun n => 1+(u n)^4*(v n)^2-2*(v n)^3-e n)
      atTop (𝓝 (1+x^4*y^2-2*y^3-0)) :=
    ((tendsto_const_nhds.add ((hu.pow 4).mul (hv.pow 2))).sub
      (tendsto_const_nhds.mul (hv.pow 3))).sub he
  by_contra! hf
  obtain ⟨N,hN⟩ := eventually_atTop.1 (ht.eventually (lt_mem_nhds (show
    0 < 1+x^4*y^2-2*y^3-0 by linarith)))
  obtain ⟨n,hn,htest⟩ := hit N
  have heq : 0 < 1+(u n)^4*(v n)^2-2*(v n)^3-e n := hN n hn
  linarith

theorem pairLimit (u v e : ℕ → ℝ) (x y : ℝ)
    (hu : Tendsto u atTop (𝓝 x)) (hv : Tendsto v atTop (𝓝 y))
    (he : Tendsto e atTop (𝓝 0))
    (a : ∀ N, ∃ n ≥ N, 1+(u n)^4*(v n)^2 ≤ 2*(v n)^3+e n)
    (b : ∀ N, ∃ n ≥ N, 1+(v n)^4*(u n)^2 ≤ 2*(u n)^3+e n) :
    x = 1 ∧ y = 1 := by
  exact rigidity x y (oneSide u v e x y hu hv he a) (oneSide v u e y x hv hu he b)

end F57
