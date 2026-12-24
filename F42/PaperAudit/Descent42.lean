module
public import PaperAudit.Threshold41
public import PaperAudit.Series41
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace F42

theorem projectionLoss : ∀ x v y : ℝ, x ≤ v+y → y ≤ x/4 → 3*x/4 ≤ v := by
  intros
  linarith

theorem strictIndex : ∀ I B : ℕ, ∀ U η : ℝ,
    0 < η → (I:ℝ)^2*η ≤ U → U < η*B → I^2<B := by
  intro I B U η h t k
  have a : (I:ℝ)^2 < B := by
    apply lt_of_mul_lt_mul_right _ h.le
    nlinarith
  exact_mod_cast a

theorem completeIndex : ∀ I B : ℕ, 0 < I → I^2<B →
    (∀ p : ℕ, Nat.Prime p → p^2 < B → ¬p ∣ I) → I=1 := by
  intro I B u h d
  by_contra c
  have t := Nat.minFac_prime c
  have b := Nat.minFac_dvd I
  exact d _ t (lt_of_le_of_lt (Nat.pow_le_pow_left (Nat.le_of_dvd u b) 2) h) b

theorem smithCorrection : ∀ (V d j R m s : ℝ), d ≠ 0 → m ≠ 0 →
    V = R*j^2 → (V*(m*s))/(m*d^2)=R*(j/d)^2*s := by
  rintro V d j R m s h w rfl
  field_simp

theorem subrankBound : ∀ (R I m s η : ℝ), 0 < η → η ≤ R → 1 ≤ I → 0 ≤ m → 1 ≤ s →
    η*m ≤ R*I^2*m*s := by
  intro R I m s η h k i g u
  have a : η ≤ R*I^2 := by
    nlinarith [mul_le_mul_of_nonneg_left (one_le_pow₀ i (n := 2)) (h.le.trans k)]
  have q := mul_le_mul_of_nonneg_right a g
  exact q.trans (le_mul_of_one_le_right ((mul_nonneg h.le g).trans q) u)

theorem saturationCut : ∀ (m s B : ℕ), 0 < s → s<B → B ≤ m^2 → ¬ m^2 ∣ s := by
  intro m s B a b c t
  exact not_lt.mpr (c.trans (Nat.le_of_dvd a t)) b

theorem noPrimeSquare : ∀ (s B : ℕ), 0 < s → s<B →
    (∀ p : ℕ, Nat.Prime p → p ∣ s → p^2 ∣ s) →
    (∀ p : ℕ, Nat.Prime p → p^2<B → ¬p ∣ s) → s=1 := by
  intro s B h k t w
  by_contra a
  have u := Nat.minFac_prime a
  have v := Nat.minFac_dvd s
  exact w _ u (lt_of_le_of_lt (Nat.le_of_dvd h (t _ u v)) k) v

theorem nextFloor : ∀ p s : ℕ, 2347 ≤ p → p^2 ∣ s → 0 < s → 5508409 ≤ s := by
  intro p s h d u
  exact le_trans (Nat.pow_le_pow_left h 2) (Nat.le_of_dvd u d)

theorem floorScore : ∀ s W : ℝ, 5508409 ≤ s → 0 < W → W ≤ 1.0001 →
    (W/s)^2 < 33/10^15 := by
  intro s W a h w
  have z : 0 < s := by linarith
  rw [div_pow,div_lt_iff₀ (by positivity)]
  nlinarith [pow_le_pow_left₀ h.le w 2, pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 5508409) a 2]

end F42
