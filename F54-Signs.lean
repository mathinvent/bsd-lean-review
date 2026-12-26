module
public import PaperAudit.Arithmetic
public section
set_option autoImplicit false
namespace F54
open Filter Topology

theorem zeroOfBoundedRise (B V : ℕ → ℝ) (u L : ℝ)
    (recV : ∀ n, V n = (1-u)*B (n+1)-B n)
    (limB : Tendsto B atTop (𝓝 L)) (posL : 0 < L)
    (limV : Tendsto V atTop (𝓝 0)) : u = 0 := by
  have next : Tendsto (fun n => B (n+1)) atTop (𝓝 L) :=
    limB.comp (tendsto_add_atTop_nat 1)
  have h : Tendsto V atTop (𝓝 ((1-u)*L-L)) := by
    rw [show V = fun n => (1-u)*B (n+1)-B n from funext recV]
    exact (tendsto_const_nhds.mul next).sub limB
  have eq := tendsto_nhds_unique h limV
  exact (mul_eq_zero.mp (show u*L=0 by linarith)).resolve_right posL.ne'

theorem riseWhenZero (x y u v : ℝ) (hz : u = 0)
    (hv : 0 < v) (he : v = (1-u)*y-x) : x < y := by subst u; linarith

theorem ratioDecreases (x y z : ℝ) (hy : 0 < y) (hz : 0 < z)
    (h : x*z < y^2) : 1-y/z < 1-x/y := by
  apply sub_lt_sub_left
  apply (div_lt_div_iff₀ hy hz).mpr
  rw [← pow_two]
  exact h

theorem minorIdentity (x y z a : ℝ) :
    y*(a*y-x) - x*(a*z-y) = a*(y^2-x*z) := by ring

theorem testCost (q m h : ℕ) (hq : 1 < q) (hm : m < q) :
    m*q^h < q^(h+1) := by
  rw [pow_succ, mul_comm m]
  exact Nat.mul_lt_mul_of_pos_left hm (by positivity)

theorem signs (x d : ℝ) (hx : -1 ≤ x) (hy : x ≤ 1) (hd : 1 < d) :
    -2/(d-1) ≤ (x-1)/(d-1) ∧ (x-1)/(d-1) ≤ 0 ∧
    0 ≤ (x+1)/(d+1) ∧ (x+1)/(d+1) ≤ 2/(d+1) := by
  refine ⟨div_le_div_of_nonneg_right (by linarith) (by linarith),
    div_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith),
    div_nonneg (by linarith) (by linarith),
    div_le_div_of_nonneg_right (by linarith) (by linarith)⟩

theorem margins :
    (914.75/246.06:ℝ)^2 - 3037.48/246.09 < 1.478 ∧
    (1:ℝ)/2.15 > 0.465 ∧ (1:ℝ)/2.13 < 0.47 := by norm_num

end F54
