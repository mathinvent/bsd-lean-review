module
public import PaperAudit.Pole45
public import PaperAudit.Point45
public import PaperAudit.Jets45
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option exponentiation.threshold 6500
namespace F46


theorem guardPower : ∀ (n r j S u : ℕ), 0 < n → 0 < S → S < n →
    0 < u → u < n → n^r*S = n^j*u → S = u := by
  intro n r j S u hn hs hs' hu hu' h
  have e : ∀ (a b x y : ℕ), a < b → x < n → 0 < y →
      n^a*x < n^b*y := by
    intro a b x y hab hx hy
    calc
      n^a*x < n^a*n := Nat.mul_lt_mul_of_pos_left hx (by positivity)
      _ = n^(a+1) := (pow_succ n a).symm
      _ ≤ n^b := Nat.pow_le_pow_right hn hab
      _ ≤ n^b*y := Nat.le_mul_of_pos_right _ hy
  rcases lt_trichotomy r j with hj|hj|hj
  · exact False.elim ((e r j S u hj hs' hu).ne h)
  · subst j
    exact Nat.eq_of_mul_eq_mul_left (by positivity : 0 < n^r) h
  · exact False.elim ((e j r u S hj hu' hs).ne h.symm)

theorem guardGap : ∀ (w k L S : ℝ) (d : ℕ), 0 < w → 1 ≤ k →
    2 < w*k → k ≤ L → S ≤ k → w*L^(2*d) ≤ 2*S → d = 0 := by
  intro w k L S d hw hk hb hL hS h
  by_contra ne
  have hpow : k^2 ≤ L^(2*d) :=
    (pow_le_pow_left₀ (by linarith : 0 ≤ k) hL 2).trans
      (pow_le_pow_right₀ (by linarith : 1 ≤ L) (by omega))
  have hbad : w*k^2 ≤ 2*k :=
    (mul_le_mul_of_nonneg_left hpow hw.le).trans (h.trans (by linarith))
  nlinarith [mul_lt_mul_of_pos_right hb (show 0 < k by linarith)]

end F46
