module
public import PaperAudit.Closure
public section
set_option autoImplicit false
namespace F27

theorem directTest : ∀ (x y : ℝ) (v : ℕ → ℝ) (S : ℕ → Prop) (d : ℕ → ℤ),
    |x| < 1/100 → |y-1| < 1/100 →
    (∀ p, S p → Nat.Prime p ∧ p ≠ 2) →
    (∀ p, S p → ∃ n, (p:ℤ) ∣ d n) →
    ((∀ p, ¬S p) → ∀ n, d n=1) →
    (∀ n, |4^n*x+2^n*y-v n| < 1/1000) →
    ((∀ n, ∃ z : ℤ, d n ∣ z ∧ |v n-z| ≤ 1/16) ↔
     (x=0 ∧ y=1 ∧ ∀ p, ¬S p)) := by
  intro x y v S d hx hy hp hhit hemp herr
  constructor
  · intro good
    choose z hz using good
    apply (F26.pairedCriterion x y S hx hy hp).mp
    refine ⟨z, ?_, ?_⟩
    · intro n
      obtain ⟨a,b⟩ := abs_lt.mp (herr n)
      obtain ⟨c,e⟩ := abs_le.mp (hz n).2
      apply abs_lt.mpr
      constructor <;> linarith
    · intro p h
      obtain ⟨n,t⟩ := hhit p h
      exact ⟨n, dvd_trans t (hz n).1⟩
  · rintro ⟨rfl,rfl,h⟩ n
    refine ⟨2^n, by rw [hemp h n]; exact one_dvd _, ?_⟩
    have t := herr n
    rw [mul_zero, zero_add, mul_one, abs_sub_comm] at t
    push_cast
    exact le_of_lt (t.trans (by norm_num))

theorem earlyProduct : 4 * 2^1392 * 2^24 < (2^24-4) * 5905 * (10:ℕ)^416 := by
  decide +kernel

theorem directTail : 4*(7000:ℕ)^4*24*32*2 < 2^64 ∧ (2:ℕ)^128 < 7^48 := by
  norm_num

theorem rationalHeight : (24:ℕ)*4*6^3*48 < 2^20 ∧
    (4:ℕ)*(9*24*5^4+2^20)<2^23 := by
  norm_num

theorem smoothedBudget : ∀ (m : ℕ) (a b : ℝ), 12 ≤ m → (6:ℝ)*m < a → 64 < b →
    1160/(a*b)*(32/b)^(m-1) < 1/(2:ℝ)^m := by
  intro m a b hm ha hb
  have hm' : (12:ℝ) ≤ m := by exact_mod_cast hm
  have hap : 72<a := by linarith
  have bp : 0<b := by linarith
  have ap : 0<a := by linarith
  have hb' : 32/b ≤ (1:ℝ)/2 := by rw [div_le_iff₀ bp]; linarith
  have h1 : 1160/(a*b)<1/2 := by
    rw [div_lt_iff₀ (mul_pos ap bp)]
    nlinarith [mul_lt_mul_of_pos_left hb ap]
  calc
    _ ≤ 1160/(a*b)*((1:ℝ)/2)^(m-1) :=
      mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) hb' _) (by positivity)
    _ < 1/2*((1:ℝ)/2)^(m-1) := mul_lt_mul_of_pos_right h1 (by positivity)
    _ = _ := by
      rw [← pow_succ', show m-1+1=m by omega, one_div, inv_pow, one_div]

end F27
