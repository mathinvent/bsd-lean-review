module
public import PaperAudit.Bridge37
public section
set_option autoImplicit false
set_option maxHeartbeats 4500000
set_option exponentiation.threshold 6500
namespace F38

theorem windowRatio : ∀ (c a : ℝ), 5905 ≤ a → |c-a| ≤ 1/10^1203 →
    |c/a-1| ≤ 1.7/10^1207 := by
  intro c a h b
  have ap : 0 < a := by linarith
  rw [div_sub_one ap.ne',abs_div,abs_of_pos ap]
  apply (div_le_iff₀ ap).mpr
  exact b.trans (le_trans (by norm_num : (1:ℝ)/10^1203 ≤ 1.7/10^1207*5905)
    (mul_le_mul_of_nonneg_left h (by positivity)))

theorem newWindow : ∀ (m K : ℕ) (d : ℝ), 1021 ≤ m → 1 ≤ K →
    (K:ℝ) ≤ 7.6727648041259*10^4823 → 0 ≤ d → d ≤ 1.7/10^1207 →
    1/3 + Real.exp (-Real.sqrt K) <
    F37.mean m (10*K) (F37.turn m d) F37.pos / F37.mean m (10*K) (F37.turn m d) F37.mass := by
  intro m K d hm hk u a b
  have j : (1021:ℝ) ≤ m := by exact_mod_cast hm
  obtain ⟨l,h,e⟩ := F37.lawCentral m K d j a (b.trans (by norm_num))
  have r : (1000000000000000000:ℝ) ≤ 10^2412 := by norm_num
  have t : d*10^1207 ≤ 1.86282811176968671 :=
    le_trans ((le_div_iff₀ (by positivity : (0:ℝ)<10^1207)).mp b) (by norm_num)
  have p := F37.twoPowers (10^2412) (10^1207) m d K r (by norm_num) (by norm_num) j a t
  have v : (K:ℝ) ≤ 0.76727648041259*(10^2412:ℝ)^2 := u.trans (by norm_num)
  exact F37.margin _ K _ _ _ _ r hk v p.1 p.2 (lt_of_lt_of_le (by norm_num) l) h e

theorem newFloor : ∀ (p s : ℕ), 1601 ≤ p → p^2 ∣ s → 0 < s → 2563201 ≤ s := by
  intro p s a b c
  exact le_trans (Nat.pow_le_pow_left a 2) (Nat.le_of_dvd c b)

theorem smallCenter : ∀ (w e : ℝ), 0 ≤ e → e ≤ 1/4 → |w-1| ≤ e →
    |2*Real.log w| ≤ 3*e := by
  intro w e a b c
  rw [abs_le] at c ⊢
  have wp : 0 < w := by linarith
  have z := Real.log_le_sub_one_of_pos (inv_pos.mpr wp)
  rw [Real.log_inv] at z
  have p : w⁻¹ ≤ 1+3*e/2 := by
    rw [inv_le_iff_one_le_mul₀ wp]
    nlinarith
  constructor <;> linarith [Real.log_le_sub_one_of_pos wp]

theorem centerGap : ∀ (k w : ℝ), 2563201 ≤ k → 0 < w → w ≤ 1.001 →
    29 < 2 * Real.log (k/w) := by
  intro k w h p b
  have v : 2500000 < k/w := (lt_div_iff₀ p).mpr (by linarith)
  have u : Real.exp (14+1/2) < 2500000 := by
    rw [Real.exp_add,show (14:ℝ) = ↑(14:ℕ) * 1 by norm_num,Real.exp_natCast_mul]
    have t : Real.exp (1/2) < 1.65 := by
      have j : Real.exp (1/2)^2 = Real.exp 1 := by
        rw [sq,← Real.exp_add]
        norm_num
      nlinarith [Real.exp_one_lt_d9]
    have l : Real.exp 1 < 2.719 := by linarith [Real.exp_one_lt_d9]
    have r := mul_le_mul (pow_le_pow_left₀ (Real.exp_pos _).le l.le 14) t.le
      (Real.exp_pos _).le (by norm_num)
    exact lt_of_le_of_lt r (by norm_num)
  linarith [(Real.lt_log_iff_exp_lt (by linarith : 0 < k/w)).mpr (u.trans v)]

end F38
