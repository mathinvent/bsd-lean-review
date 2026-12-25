module
public import PaperAudit.Relations
public section
set_option autoImplicit false
namespace F53B
open Filter Topology

theorem traceSign (c L v : ℝ) (hc : 0 ≤ c) (hv : 0 ≤ v) (hl : v < L) :
    (∀ n : ℕ, L^(2*n) ≤ c^(2*n) + v^(2*n)) ↔ L ≤ c := by
  have hL : 0 < L := lt_of_le_of_lt hv hl
  constructor
  · intro h
    by_contra! hn
    have ta := tendsto_pow_atTop_nhds_zero_of_lt_one
      (div_nonneg hc hL.le) ((div_lt_one hL).mpr hn)
    have tb := tendsto_pow_atTop_nhds_zero_of_lt_one
      (div_nonneg hv hL.le) ((div_lt_one hL).mpr hl)
    have t : Tendsto (fun n : ℕ => 2*n) atTop atTop :=
      tendsto_atTop_mono (fun n => show n ≤ 2*n by omega) tendsto_id
    have bad : (1:ℝ) ≤ 0+0 := by
      apply ge_of_tendsto ((ta.add tb).comp t)
      apply Eventually.of_forall
      intro n
      change (1:ℝ) ≤ (c/L)^(2*n)+(v/L)^(2*n)
      rw [div_pow, div_pow, ← add_div, le_div_iff₀ (by positivity), one_mul]
      exact h n
    norm_num at bad
  · intro h n
    exact le_add_of_le_of_nonneg (pow_le_pow_left₀ hL.le h _) (pow_nonneg hv _)

theorem domination (x w u : ℝ) (hu : u < 9/10*w)
    (hl : w-u ≤ x) : 1/10*w < x := by linarith

theorem traceRemainder (c v w : ℝ) (hc : 0 ≤ c) (hc' : c < 247)
    (hv : 0 ≤ v) (hv' : v < 4) (hw : 380 < w) : c^2+v^2 < w^2 := by
  nlinarith

theorem oldformGap (x y z a : ℝ) (h : y = x + z)
    (hz : z = 0 ∨ a ≤ |z|) (he : |y-x| < a) : y=x := by
  have t : y-x=z := by linarith
  rw [t] at he
  rcases hz with hs|hs
  · linarith
  · exact False.elim ((not_lt_of_ge hs) he)

theorem dividedMargin (e m b v w : ℝ) (he : 0 < e) (hm : 0 < m)
    (hb : -4*e*m ≤ b) (hv : -6*e*m ≤ v) (hw : 250*e*m ≤ w) :
    0 < b+v+w := by nlinarith

theorem removeOld (x y : ℝ) :
    (6*(x+y) - ((-4)*x+6*y))/10=x := by ring

theorem archProduct (u v c R : ℝ) (hc : 0 ≤ c)
    (hv : v ≤ R^2*u) (h : c*u ≤ R) : v*c ≤ R^3 := by
  calc
    _ ≤ (R^2*u)*c := mul_le_mul_of_nonneg_right hv hc
    _ = R^2*(c*u) := by ring
    _ ≤ R^2*R := mul_le_mul_of_nonneg_left h (sq_nonneg R)
    _ = _ := by ring

theorem shortColumns : (3937950:ℕ)+170000 < 9*456500 ∧
    (4293172:ℕ)+170000 < 98*45650 := by decide

theorem oldformLoss (x h k : ℝ) (hk : 0 < k) (he : |x-1| < 1/k)
    (hh : h ≤ k) (lo : x ≠ 1 → 1 ≤ |x-1| * h) : x=1 := by
  by_contra hn
  have m := mul_le_mul_of_nonneg_left hh (abs_nonneg (x-1))
  have a := (lt_div_iff₀ hk).mp he
  linarith [lo hn]
end F53B
