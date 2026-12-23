module
public import PaperAudit.Dyadic
public section
set_option autoImplicit false
namespace F26

theorem dyadicBudgets : (2^579*(2*(4*10^174)+1) < (4*10^174:ℕ)^2 ∧
    (4*10^174:ℕ)^2 < 2^580*(2*(4*10^174)+1)) ∧
    (2^1390*(2*10^419+1) < (10^419:ℕ)^2 ∧
    (10^419:ℕ)^2 < 2^1391*(2*10^419+1)) := by
  decide +kernel

theorem squareRound : ∀ (W e : ℝ) (b : ℕ) (u : ℤ), 0 < W → 0 ≤ e →
    |W-1| < e → (b:ℝ)*(2*e+e^2)<1 → 0 < b → (b:ℝ)*W^2=u → W=1 := by
  intro W e b u hw he hi hb hp hu
  have p : (0:ℝ)<b := by exact_mod_cast hp
  have hi' : |W^2-1| ≤ 2*e+e^2 := by
    rw [show W^2-1=(W-1)*(W+1) by ring, abs_mul, abs_of_pos (by linarith : 0<W+1)]
    have t := (abs_lt.mp hi).2
    nlinarith [mul_le_mul_of_nonneg_right hi.le (show 0 ≤ W+1 by linarith)]
  have h : u-(b:ℤ)=0 := by
    apply tinyInt <;> push_cast <;> rw [← hu] <;>
      nlinarith [mul_le_mul_of_nonneg_left (abs_le.mp hi').1 p.le,
        mul_le_mul_of_nonneg_left (abs_le.mp hi').2 p.le]
  have k : (u:ℝ)=(b:ℝ) := by exact_mod_cast sub_eq_zero.mp h
  have l : W^2 = (1:ℝ) := mul_left_cancel₀ p.ne' (by rw [hu,k,mul_one])
  nlinarith

theorem sixthSupport : ∀ (W : ℝ) (g u : ℕ),
    0 < W → W < 11/10 → 0 < g → W^6=(u:ℝ)*g^2 → g=1 ∧ W=1 := by
  intro W g u hw hk hg he
  have gu : (1:ℝ) ≤ g := by exact_mod_cast hg
  have hu : 0 < u := by
    by_contra! h
    have h0 : u=0 := by omega
    have := pow_pos hw 6
    rw [h0,Nat.cast_zero,zero_mul] at he
    linarith
  have hq : W^6 < 2 := (pow_lt_pow_left₀ hk hw.le (by decide : (6:ℕ)≠0)).trans (by norm_num)
  have u1 : (1:ℝ) ≤ u := by exact_mod_cast hu
  have g2 : (g:ℝ)^2 ≤ W^6 := by nlinarith [mul_le_mul_of_nonneg_right u1 (sq_nonneg (g:ℝ))]
  have z : g=1 := by
    by_contra h
    have : (2:ℝ) ≤ g := by exact_mod_cast (show 2 ≤ g by omega)
    nlinarith
  subst g
  norm_num at he
  have u0 : u=1 := by
    have : (u:ℝ)<2 := by linarith
    have : u<2 := by exact_mod_cast this
    omega
  rw [u0,Nat.cast_one] at he
  constructor
  · rfl
  rcases lt_trichotomy W 1 with hl|hl|hl
  · have k := pow_lt_pow_left₀ hl hw.le (by decide : (6:ℕ)≠0)
    norm_num [he] at k
  · exact hl
  · have k := pow_lt_pow_left₀ hl (by norm_num) (by decide : (6:ℕ)≠0)
    norm_num [he] at k

theorem phaseFloor : ∀ (N X Y : ℝ), 102 ≤ N → (93/100)*N ≤ X → |Y| ≤ 52*(55/100)+1 →
    60 < X+Y := by
  intro N X Y hn hx hy
  linarith [(abs_le.mp hy).1]

theorem phaseCounts : (10:ℕ)^208 < 10609^52 ∧
    2*(10:ℕ)^418 < (142*10^207)^2 ∧
    15*((4:ℕ)^690*10+2^690)<10^419 := by
  decide +kernel

theorem lateCrossing : ∀ (t B : ℝ) (f : ℕ → ℝ), B < t → (∀ᶠ n : ℕ in Filter.atTop, f n ≤ B) →
    ¬ (∃ᶠ n : ℕ in Filter.atTop, t < f n) := by
  intro t B f hb h
  exact fun h' => h' (h.mono (fun _ hk => not_lt.mpr (hk.trans hb.le)))

end F26
