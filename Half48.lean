module
public import PaperAudit.General48
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace F48

theorem half48Weights : ∀ (D : ℕ → ℝ) (h p : ℝ) (g b : ℕ), D 0 = 1 →
    0 < h → 1 ≤ p → b ≤ g →
    (∀ a, a < g → h*D a ≤ D (a+1)) →
    let B := fun i : ℕ => Real.sqrt (D i / h^i)
    B b ≤ 1 + ∑ i ∈ Finset.range b, p^(i+1)*(B (i+1) - B i) ∧
    1 + ∑ i ∈ Finset.range b, p^(i+1)*(B (i+1) - B i) ≤ p^b*B b := by
  intro D h p g b h0 hh hp hb hs
  apply meanWeights (fun i => Real.sqrt (D i / h^i)) p b (by simp [h0]) hp
  intro i hi
  exact Real.sqrt_le_sqrt (meanCalibrate D h g hh hs i (lt_of_lt_of_le hi hb))

theorem half48Leak : ∀ (R W m : ℝ), 0 ≤ R → 0 < W → m^2 ≤ 8*W*R →
    m ≤ Real.sqrt (8*W) * Real.sqrt R := by
  intro R W m hR hW hm
  rw [← Real.sqrt_mul (by positivity : (0:ℝ) ≤ 8*W)]
  exact (le_abs_self m).trans (by rw [← Real.sqrt_sq_eq_abs];exact Real.sqrt_le_sqrt hm)

theorem half48Bound : ∀ (u e w s m : ℝ), 0 ≤ u → u ≤ 1 → 0 < e → 0 < w → 0 < s →
    m^2 ≤ s → u ≤ w/(s+w)+e → 2*e*(s+w) ≤ s →
    e*m^2 ≤ w → m ≤ Real.sqrt (8*w)* Real.sqrt ((1-u)/(u+e)) := by
  intro u e w s m hu h1 he hw hs hms ub hb hm
  exact half48Leak _ _ _ (div_nonneg (sub_nonneg.mpr h1) (by positivity)) hw
    (meanClip u e w s (m^2) hu he hw hs (sq_nonneg m) hms ub hb hm)

theorem half48Mass : ∀ (J I : Finset ℕ) (R : ℕ → ℝ) (L : ℕ → ℕ → ℝ)
    (W N : ℝ), 0 < W → (∀ j ∈ J, 0 ≤ R j) →
    (∀ j ∈ J, (∑ i ∈ I, L i j)^2 ≤ 8*W*R j) →
    (∀ i ∈ I, N ≤ ∑ j ∈ J, L i j) →
    (I.card : ℝ)*N ≤ Real.sqrt (8*W)*(∑ j ∈ J, Real.sqrt (R j)) := by
  intro J I R L W N hW pos horiz vert
  exact meanWindow J I (fun j => Real.sqrt (R j)) L _ N (Real.sqrt_nonneg _)
    (fun j hj => half48Leak _ _ _ (pos j hj) hW (horiz j hj)) vert

theorem half48Average : ∀ (S W : ℝ), 0 ≤ S → 0 < W →
    Real.sqrt (S/W) = Real.sqrt S / Real.sqrt W := by
  intro S W hS _
  exact Real.sqrt_div hS W

theorem half48Endpoint : ∀ (S W : ℝ), 0 < W →
    (Real.sqrt (S/W) = 1 ↔ S = W) := by
  intro S W hW
  constructor
  · intro h
    have hp : 0 < S/W := Real.sqrt_pos.mp (by rw [h];norm_num)
    have he := Real.sq_sqrt hp.le
    rw [h,one_pow] at he
    exact (div_eq_iff hW.ne').mp he.symm |>.trans (one_mul _)
  · rintro rfl
    rw [div_self hW.ne',Real.sqrt_one]

theorem half48Marked : ∀ (p W : ℝ), 3571 ≤ p → 0 < W → W ≤ 10001/10000 →
    1999/1000 < (2-1/p)/Real.sqrt W := by
  intro p W hp hw hw'
  have pp : 0 < p := by linarith
  have h : Real.sqrt W < 10001/10000 := by nlinarith [Real.sq_sqrt hw.le]
  have hi : 1/p ≤ 1/3571 := by rw [div_le_div_iff₀ pp (by norm_num)]; linarith
  rw [lt_div_iff₀ (Real.sqrt_pos.mpr hw)]
  linarith

end F48
