module
public import Mathlib.Topology.Algebra.Polynomial
public import PaperAudit.Hardy44
public import PaperAudit.Pair44
public import PaperAudit.Mass44
public import PaperAudit.Incidence44
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace F46

theorem countNormalize : ∀ (n X R t S a C : ℝ) (r j : ℕ), 0 < n →
    (t^2 * (n*X)^r * a) / (R*C*(n^r*S)*X^j) =
    (t^2 * X^r * a) / (R*C*S*X^j) := by
  intro n X R t S a C r j hn
  rw [mul_pow]
  calc
    _ = (n^r * (t^2 * X^r * a)) / (n^r * (R*C*S*X^j)) := by
      congr 1 <;> ring
    _ = _ := mul_div_mul_left _ _ (pow_ne_zero r hn.ne')

theorem countLayerCut : ∀ (a b h : ℕ), 0 < b → b ≤ h →
    |(a:ℝ) / b - 1| < 1 / (h:ℝ) → a = b := by
  intro a b h hb hbh dist
  have bb : (0:ℝ) < b := by exact_mod_cast hb
  have bh : (b:ℝ) ≤ h := by exact_mod_cast hbh
  have h' : |(a:ℝ)/b-1| < 1/(b:ℝ) :=
    dist.trans_le (one_div_le_one_div_of_le bb bh)
  rw [div_sub_one bb.ne', abs_div, abs_of_pos bb] at h'
  have lt := (div_lt_div_iff_of_pos_right bb).mp h'
  have h₁ : (a:ℝ) < b + 1 := by linarith [(abs_lt.mp lt).2]
  have h₂ : (b:ℝ) < a + 1 := by linarith [(abs_lt.mp lt).1]
  have u : a < b+1 := by exact_mod_cast h₁
  have v : b < a+1 := by exact_mod_cast h₂
  omega

theorem countDensityCut : ∀ (d L u : ℝ), u^2 ≤ d*L → d*L ≤ 1 + u → d*L < 3 := by
  intro d L u h k
  by_contra! high
  have v : 2 ≤ u := by linarith
  nlinarith [sq_nonneg (u-2)]

theorem countScoreBounds : ∀ u : ℝ,
    1 - 2*|u| ≤ max (1-|u|) 0 - max (-u) 0 ∧
    max (1-|u|) 0 - max (-u) 0 ≤ 1 ∧
    max (1-|u|) 0 - max (-u) 0 ≤ 1+u := by
  intro u
  have a : max (-u) 0 ≤ |u| := max_le (neg_le_abs u) (abs_nonneg u)
  have b : 1-|u| ≤ max (1-|u|) 0 := le_max_left _ _
  have c : max (1-|u|) 0 ≤ 1 := max_le (by linarith [abs_nonneg u]) zero_le_one
  have d : -u ≤ max (-u) 0 := le_max_left _ _
  have f : 0 ≤ max (-u) 0 := le_max_right _ _
  exact ⟨by linarith, by linarith, by linarith⟩

theorem countNoHit : ∀ u : ℝ, 1 ≤ |u| → max (1-|u|) 0 - max (-u) 0 ≤ 0 := by
  intro u hi
  rw [max_eq_right (show 1-|u| ≤ 0 by linarith)]
  exact sub_nonpos.mpr (le_max_right _ _)

theorem countOvershoot : ∀ u : ℝ, 1 ≤ u → max (1-|u|) 0 - max (-u) 0 = 0 := by
  intro u hi
  rw [abs_of_pos (by linarith : 0 < u), max_eq_right (show 1-u ≤ 0 by linarith),
    max_eq_right (show -u ≤ 0 by linarith), sub_zero]

theorem countDeficit : ∀ W S d : ℝ, 0 ≤ W → 0 < d → W+d ≤ S →
    W / S - 1 ≤ -d / (W+d) := by
  intro W S d hw hd hs
  have h : 0 < W+d := by linarith
  have v := div_le_div_of_nonneg_left hw h hs
  have z : W / (W+d) - 1 = -d / (W+d) := by
    rw [div_sub_one h.ne']
    congr 1
    ring
  linarith

theorem countMarkedBudget : 27*(3000:ℕ)^2 < (16*1024)^2 ∧
    (1+(4096:ℕ)^2)*10^8 < 246*10^13 ∧
    28000*(20000:ℕ) < 246*(1536^2-1) ∧
    (1:ℝ)/3000 + 1/10^8 + 1/20000 < 1/2000 := by
  norm_num

theorem countMarkedCut : ∀ u k s : ℝ, 36 ≤ k → 2 ≤ s →
    |u - k*(1/s-1)| ≤ 1/2000 → max (1-|u|) 0 - max (-u) 0 < -16 := by
  intro u k s hk hs h
  have t : 1/s ≤ 1/(2:ℝ) := one_div_le_one_div_of_le (by norm_num) hs
  have v := mul_le_mul_of_nonneg_left t (show 0 ≤ k by linarith)
  linarith [(abs_le.mp h).2,(countScoreBounds u).2.2]

theorem countScalePower : ∀ (r j : ℕ) (s : ℝ),
    s^r * ((2:ℝ)^r)^(2*j) = (s * (4:ℝ)^j)^r := by
  intro r j s
  rw [mul_pow]
  have t : ((2:ℝ)^r)^(2*j) = ((4:ℝ)^j)^r := by
    rw [← pow_mul, show (4:ℝ) = 2^2 by norm_num, ← pow_mul, ← pow_mul]
    congr 1
    ring
  rw [t]

end F46
