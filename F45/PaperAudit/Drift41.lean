module
public import PaperAudit.PrimeMean40
public import PaperAudit.Series40
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace F41

theorem movingWindow : ∀ (t a j : ℝ), 0 < a →
    (j ≤ t/a ↔ a*j ≤ t) := by
  intro t a j ha
  rw [le_div_iff₀ ha,mul_comm]

theorem smallEnvelope : ∀ c : ℝ, 0 ≤ c → c ≤ 1 → c^4/5 ≤ 1/5 := by
  intro c h g
  linarith [pow_le_one₀ h g (n := 4)]

theorem largeEnvelope : ∀ (a c : ℝ), 0 ≤ a → 5*a^3=2 → 1 ≤ c →
    8/(15*c)-1/(3*c^4) < 3/10 := by
  intro a c h w k
  have z : 0 < c := by linarith
  have b := F40.boundedPeak a (1/c) h w (by positivity)
  convert b using 1
  field_simp

theorem peakValue : ∀ (a : ℝ), 5*a^3=2 → 8*a/15-a^4/3=2*a/5 := by
  intro a h
  linear_combination (-a/15)*h

theorem averagedJump : ∀ (u v n : ℝ), 0 ≤ u → u ≤ 1 → 0 ≤ v → v ≤ 1 → 0 < n →
    |(n*u+v)/(n+1)-u| ≤ 1/(n+1) := by
  intro u v n l k g e hn
  have b : (n*u+v)/(n+1)-u=(v-u)/(n+1) := by field_simp; ring
  rw [b,abs_div,abs_of_pos (show 0 < n+1 by linarith)]
  exact div_le_div_of_nonneg_right (abs_le.mpr ⟨by linarith, by linarith⟩) (by positivity)

theorem newFloor41 : ∀ p s : ℕ, 2143 ≤ p → p^2 ∣ s → 0 < s → 4592449 ≤ s := by
  intro p s h d u
  exact le_trans (Nat.pow_le_pow_left h 2) (Nat.le_of_dvd u d)

theorem squareCap : ∀ s W : ℝ, 4592449 ≤ s → 0 < W → W ≤ 1.0001 →
    (W/s)^2 < 48/10^15 := by
  intro s W a h w
  have z : 0 < s := by linarith
  rw [div_pow,div_lt_iff₀ (by positivity)]
  nlinarith [pow_le_pow_left₀ h.le w 2, pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 4592449) a 2]

theorem finiteScore : ∀ s W : ℝ, 0 < W → W ≤ s →
    Real.exp (-|2*Real.log (s/W)|)=(W/s)^2 := by
  intro s W h k
  have b : 0 < s := h.trans_le k
  rw [abs_of_nonneg (mul_nonneg (by norm_num : (0:ℝ) ≤ 2)
    (Real.log_nonneg ((one_le_div h).mpr k))), Real.exp_neg, two_mul, Real.exp_add,
    Real.exp_log (by positivity : 0 < s/W), ← sq, ← inv_pow, inv_div]

theorem zeroSubsequence : ∀ (J : ℕ → ℝ) (f : ℕ → ℕ) (a : ℝ),
    Tendsto f atTop atTop → Tendsto (J ∘ f) atTop (𝓝 0) → 0 < a →
    ¬ ∀ᶠ j in atTop, a ≤ J j := by
  intro J f a h u g b
  obtain ⟨n,k,l⟩ := ((h.eventually b).and (u.eventually (gt_mem_nhds g))).exists
  exact (not_lt_of_ge k) l

end F41
