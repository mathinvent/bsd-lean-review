module
public import PaperAudit.Energy36
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.Analysis.Complex.ExponentialBounds
public section
set_option autoImplicit false
set_option maxHeartbeats 2500000
namespace F37

@[expose] noncomputable def central (m d : ℝ) : ℝ :=
  if d=0 then 1 else Real.sin (Real.pi*d) / (m*Real.sin (Real.pi*d/m))

theorem smallSine : ∀ v : ℝ, 0 ≤ v → v ≤ 1/100 →
    Real.sin v ≤ v*(1-0.16666*v^2) := by
  intro v hv l
  have t := (abs_le.mp (Real.sin_bound (x:=v) (by rw [abs_of_nonneg hv]; linarith))).2
  rw [abs_of_nonneg hv] at t
  have hv2 := pow_le_pow_left₀ hv l 2
  linarith [mul_le_mul_of_nonneg_left hv2 (show 0 ≤ v^3 by positivity),show 0 ≤ v^3 by positivity]

theorem smallDen : ∀ m v : ℝ, 1021 ≤ m → 0 < v → v ≤ 1/100 →
    v * (1 - 0.000001*v^2) ≤ m*Real.sin (v/m) ∧ m*Real.sin (v/m) ≤ v := by
  intro m v hm hv l
  have mp : 0 < m := by linarith
  have w := div_pos hv mp
  constructor
  · have h := mul_le_mul_of_nonneg_left (Real.sin_ge_sub_cube w.le) mp.le
    refine le_trans ?_ h
    have j : 1000000 ≤ m^2 := by nlinarith
    field_simp
    nlinarith [mul_le_mul_of_nonneg_left j (show 0 ≤ v^3 by positivity),show 0 ≤ v^3 by positivity]
  · have h := mul_le_mul_of_nonneg_left (Real.sin_le w.le) mp.le
    rwa [mul_div_cancel₀ _ mp.ne'] at h

theorem centralRange : ∀ m d : ℝ, 1021 ≤ m → 0 ≤ d → d ≤ 1/1000 →
    1 - (Real.pi*d)^2 / 6 ≤ F37.central m d ∧
    0 ≤ F37.central m d ∧ F37.central m d ≤ 1 - 1.64*d^2 := by
  intro m d hm hd lim
  rcases hd.eq_or_lt with hd|hd
  · subst d; norm_num [central]
  have lo : 3.14 ≤ Real.pi := Real.pi_gt_d2.le
  have hi : Real.pi ≤ 3.1416 := Real.pi_lt_d4.le
  have dt := mul_le_mul_of_nonneg_right hi hd.le
  have lb := mul_le_mul_of_nonneg_right lo hd.le
  have a : 0 < Real.pi*d := by linarith
  have b : Real.pi*d ≤ 1/100 := by linarith
  have l2 := pow_le_pow_left₀ (by positivity : 0 ≤ 3.14*d) lb 2
  generalize eq : Real.pi*d = v at a b l2
  unfold central
  rw [ite_eq_right hd.ne',eq]
  obtain ⟨l,h⟩ := smallDen m v hm a b
  have v2 : v^2 ≤ 1/10000 := by nlinarith
  have den : 0 < m*Real.sin (v/m) := by nlinarith [mul_le_mul_of_nonneg_left v2 a.le]
  have low : 1-v^2/6 ≤ Real.sin v/(m*Real.sin (v/m)) := by
    apply (le_div_iff₀ den).mpr
    have q := mul_le_mul_of_nonneg_left h (show 0 ≤ 1-v^2/6 by linarith)
    linarith [Real.sin_ge_sub_cube a.le]
  refine ⟨low,by linarith,?_⟩
  apply (div_le_iff₀ den).mpr
  have q := mul_le_mul_of_nonneg_left l (show 0 ≤ 1-1.64*d^2 by nlinarith)
  have j : 1.64*d^2 ≤ 0.166659*v^2 := by nlinarith
  linarith [smallSine v a.le b,mul_le_mul_of_nonneg_left j a.le,
    show 0 ≤ d^2*v^3 by positivity]

theorem geometricChord : ∀ (z : ℂ) (n : ℕ),
    ‖∑ i ∈ Finset.range n, z^i‖ * ‖z-1‖ = ‖z^n-1‖ := by
  intro z n
  rw [← norm_mul,geom_sum_mul]

theorem chord : ∀ x : ℝ, ‖Complex.exp (↑(2*x) * Complex.I)-1‖ = 2*|Real.sin x| := by
  intro x
  apply (sq_eq_sq₀ (by positivity) (by positivity)).mp
  rw [← Complex.normSq_eq_norm_sq,Complex.normSq_apply,Complex.sub_re,Complex.sub_im,
    Complex.one_re,Complex.one_im,Complex.exp_ofReal_mul_I_re,Complex.exp_ofReal_mul_I_im,
    Real.cos_two_mul',Real.sin_two_mul,mul_pow,sq_abs]
  linear_combination (Real.sin x ^2+Real.cos x ^2-1)*(Real.sin_sq_add_cos_sq x)

theorem seriesSine : ∀ (x : ℝ) (n : ℕ),
    ‖∑ i ∈ Finset.range n, Complex.exp (↑(2*x)*Complex.I)^i‖ * |Real.sin x| =
      |Real.sin (n*x)| := by
  intro x n
  have e := geometricChord (Complex.exp (↑(2*x)*Complex.I)) n
  rw [chord,← Complex.exp_natCast_mul] at e
  have w : (n:ℂ)*(↑(2*x)*Complex.I) = ↑(2*((n:ℝ)*x))*Complex.I := by push_cast; ring
  rw [w,chord] at e
  linarith

end F37
