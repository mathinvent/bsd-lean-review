module
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public section
set_option autoImplicit false
namespace F59
open Filter Topology Finset

theorem integerSpacing (a b : ℤ) (hne : a ≠ b) : 1 ≤ |(a : ℝ) - (b : ℝ)| := by
  rcases lt_or_gt_of_ne hne with h|h
  · have hg : a + 1 ≤ b := by omega
    have hr : (a : ℝ) + 1 ≤ (b : ℝ) := by exact_mod_cast hg
    linarith [neg_le_abs ((a : ℝ) - (b : ℝ))]
  · have hg : b + 1 ≤ a := by omega
    have hr : (b : ℝ) + 1 ≤ (a : ℝ) := by exact_mod_cast hg
    linarith [le_abs_self ((a : ℝ) - (b : ℝ))]

theorem exactDiagonalGap (a : ℤ) (t : ℝ) (ht : 0 ≤ t)
    (hs : |(a : ℝ)| * t ≤ 1/2) :
    |(a : ℝ) * (1+t) - (a : ℝ)| = |(a : ℝ)| * t ∧
    ∀ q : ℤ, |(a : ℝ)| * t ≤ |(a : ℝ) * (1+t) - (q : ℝ)| := by
  have e : |(a : ℝ) * (1+t) - (a : ℝ)| = |(a : ℝ)| * t := by
    rw [show (a : ℝ) * (1+t) - (a : ℝ) = (a : ℝ) * t by ring, abs_mul, abs_of_nonneg ht]
  refine ⟨e, ?_⟩
  intro q
  by_cases h : q = a
  · subst q
    exact e.ge
  · have htri := abs_sub_le (q : ℝ) ((a : ℝ) * (1+t)) (a : ℝ)
    rw [abs_sub_comm (q : ℝ) ((a : ℝ) * (1+t)), e] at htri
    linarith [integerSpacing q a h]

theorem diagonalHit (x t : ℕ → ℝ) (c : ℝ)
    (hx : Tendsto x atTop (𝓝 c)) (ht : Tendsto t atTop (𝓝 0))
    (hp : ∀ᶠ n in atTop, 0 < t n)
    (he : ∀ a : ℤ, c = (a : ℝ) → ∀ᶠ n in atTop, x n = (a : ℝ) * (1+t n)) :
    c = 0 ↔ ∀ N : ℕ, ∃ n ≥ N, ∃ q : ℤ, |x n - (q : ℝ)| < t n := by
  constructor
  · intro hc N
    obtain ⟨k,hk⟩ := eventually_atTop.1 ((he 0 (by simpa using hc)).and hp)
    obtain ⟨ez,hz⟩ := hk (max N k) (le_max_right _ _)
    refine ⟨max N k, le_max_left _ _, 0, ?_⟩
    simpa [ez] using hz
  · intro hits
    have near : ∀ ε : ℝ, 0 < ε → ∃ q : ℤ, |c - (q : ℝ)| < ε := by
      intro ε hε
      have heps : 0 < ε/2 := by linarith
      obtain ⟨k,hk⟩ := eventually_atTop.1
        ((Metric.tendsto_nhds.mp hx (ε/2) heps).and (ht.eventually (gt_mem_nhds heps)))
      obtain ⟨n,hn,q,hq⟩ := hits k
      obtain ⟨h1,h2⟩ := hk n hn
      change t n < ε/2 at h2
      rw [Real.dist_eq, abs_sub_comm] at h1
      exact ⟨q, by linarith [abs_sub_le c (x n) (q : ℝ)]⟩
    obtain ⟨a,ha⟩ := near (1/2) (by norm_num)
    have ca : c = (a : ℝ) := by
      by_contra hne
      have hd := abs_pos.mpr (sub_ne_zero.mpr hne)
      obtain ⟨q,hq⟩ := near |c - (a : ℝ)| hd
      have hne' : q ≠ a := by
        intro eq
        subst q
        exact (lt_irrefl _) hq
      rw [abs_sub_comm c (q : ℝ)] at hq
      linarith [integerSpacing q a hne', abs_sub_le (q : ℝ) c (a : ℝ)]
    by_cases az : a = 0
    · simpa [az] using ca
    have one : 1 ≤ |(a : ℝ)| := by simpa using integerSpacing a 0 az
    have apos : 0 < |(a : ℝ)| := by linarith
    have eps : 0 < (1/2) / |(a : ℝ)| := by positivity
    obtain ⟨k,hk⟩ := eventually_atTop.1
      ((he a ca).and (hp.and (ht.eventually (gt_mem_nhds eps))))
    obtain ⟨n,hn,q,hq⟩ := hits k
    obtain ⟨e,p,s⟩ := hk n hn
    change t n < (1/2) / |(a : ℝ)| at s
    have hs : |(a : ℝ)| * t n ≤ 1/2 := by
      rw [mul_comm]
      exact ((lt_div_iff₀ apos).mp s).le
    rw [e] at hq
    have low := (exactDiagonalGap a (t n) p.le hs).2 q
    linarith [mul_le_mul_of_nonneg_right one p.le]

theorem diagonalScale (K m h s q : ℝ) (hm : 0 < m) (hs : 0 < s) :
    |(K - (m+h)*s)/(2*m*s) - q| < h/m ↔ |K - (m+h)*s - 2*m*s*q| < 2*h*s := by
  have hd : 0 < 2*m*s := by positivity
  have he : (K - (m+h)*s)/(2*m*s) - q = (K - (m+h)*s - 2*m*s*q)/(2*m*s) := by
    apply (eq_div_iff hd.ne').mpr
    rw [sub_mul, div_mul_cancel₀ _ hd.ne']
    ring
  have hz : h/m * (2*m*s) = 2*h*s := by
    calc
      _ = 2*(h/m*m)*s := by ring
      _ = _ := by rw [div_mul_cancel₀ _ hm.ne']
  rw [he, abs_div, abs_of_pos hd, div_lt_iff₀ hd, hz]

theorem diagonalCompression (n z : ℝ) (hn : 0 < n) (hz : 0 ≤ z) :
    0 ≤ z - n^6*z/(n^6+z^4) ∧ z - n^6*z/(n^6+z^4) ≤ z^5/n^6 ∧
    (0 < z → n^6*z/(n^6+z^4) ≤ n^6/z^3) := by
  have hd : 0 < n^6+z^4 := by positivity
  have he : z - n^6*z/(n^6+z^4) = z^5/(n^6+z^4) := by
    apply (eq_div_iff hd.ne').mpr
    rw [sub_mul, div_mul_cancel₀ _ hd.ne']
    ring
  rw [he]
  refine ⟨by positivity, ?_, ?_⟩
  · apply (div_le_div_iff₀ hd (show 0 < n^6 by positivity)).mpr
    calc
      _ ≤ z^5*n^6 + z^9 := le_add_of_nonneg_right (by positivity)
      _ = _ := by ring
  · intro hp
    apply (div_le_div_iff₀ hd (show 0 < z^3 by positivity)).mpr
    calc
      _ ≤ n^6*z*z^3 + n^12 := le_add_of_nonneg_right (by positivity)
      _ = _ := by ring

end F59
