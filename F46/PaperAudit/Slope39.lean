module
public import PaperAudit.Window38
public section
open Filter Topology
set_option autoImplicit false
set_option exponentiation.threshold 6500
set_option maxHeartbeats 5000000
namespace F39

theorem realPair : ∀ (v D : ℝ), v ≠ 0 → D ≠ 0 →
    ((D/v^2+D)/(D/v^2)) * (D*v^2+D) = D*(1+v^2)^2 := by
  intro v D hv hD
  field_simp
  ring

theorem meanIdentity : ∀ (m L d j p l a : ℝ),
    2*L = 3*l-p/2 → a=2*L/3 →
    m = L/2+(p/2-j)/2-d/4-l/4+a/4 →
    m = 3*l/4+p/12-d/4-j/2 := by
  intros
  linarith

theorem seriesTerm : ∀ (n : ℕ) (d : ℝ), 0 < d →
    (2*(n:ℝ)+1)*(4*n+1)^2 / ((2*n+2)*(4*n+5)^2*d) < 1/d := by
  intro n d h
  rw [div_lt_div_iff₀ (by positivity) h,one_mul]
  exact mul_lt_mul_of_pos_right (by nlinarith [sq_nonneg (n:ℝ),show (0:ℝ) ≤ n by positivity]) h

theorem coefficientBox : ∀ (g l d p j : ℝ),
    5772156649015328606065 ≤ g*10^22 → g*10^22 ≤ 5772156649015328606066 →
    6931471805599453094172 ≤ l*10^22 → l*10^22 ≤ 6931471805599453094173 →
    89339278917826326228356 ≤ d*10^22 → d*10^22 ≤ 89339278917826326228357 →
    31415926535897932384626 ≤ p*10^22 → p*10^22 ≤ 31415926535897932384627 →
    1634669727470176891497 ≤ j*10^22 → j*10^22 ≤ 1634669727470176891498 →
    132.9785951131002608641 < 63*(g-(3*l/4+p/12-d/4-j/2)) ∧
    63*(g-(3*l/4+p/12-d/4-j/2)) < 132.9785951131002608643 := by
  intros
  constructor <;> linarith

theorem translatedWindow : ∀ (w y n : ℝ), 0 < n → |w-1| ≤ 1.7/10^1207 →
    132 < n*(y+2*Real.log w) → n*(y+2*Real.log w) < 133 →
    132/n-5.1/10^1207 < y ∧ y < 133/n+5.1/10^1207 := by
  intro w y n hp a b c
  have m := abs_le.mp (F38.smallCenter w (1.7/10^1207) (by norm_num) (by norm_num) a)
  rw [mul_comm] at b c
  constructor
  · linarith [(div_lt_iff₀ hp).mpr b]
  · linarith [(lt_div_iff₀ hp).mpr c]

theorem sharpFloor : ∀ (p s : ℕ), 1783 ≤ p → p^2 ∣ s → 0 < s → 3179089 ≤ s := by
  intro p s a b c
  exact le_trans (Nat.pow_le_pow_left a 2) (Nat.le_of_dvd c b)

theorem strictGap : ∀ (k w : ℝ), 3179089 ≤ k → 0 < w → w ≤ 1.001 →
    29.9 < 2*Real.log (k/w) := by
  intro k w h p q
  have v : 3170000 < k/w := (lt_div_iff₀ p).mpr (by linarith)
  have e : Real.exp (14.95) < 3170000 := by
    have l : Real.exp 1 < 2.719 := by linarith [Real.exp_one_lt_d9]
    have t : Real.exp 15 < 3328500 := by
      rw [show (15:ℝ) = ↑(15:ℕ)*1 by norm_num,Real.exp_natCast_mul]
      exact lt_of_le_of_lt (pow_le_pow_left₀ (Real.exp_pos _).le l.le 15) (by norm_num)
    rw [show (15:ℝ) = 14.95+0.05 by norm_num,Real.exp_add] at t
    nlinarith [Real.add_one_le_exp 0.05,Real.exp_pos 14.95]
  linarith [(Real.lt_log_iff_exp_lt (by linarith : 0 < k/w)).mpr (e.trans v)]

end F39
