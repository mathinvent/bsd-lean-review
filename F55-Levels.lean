module
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
public section
set_option autoImplicit false
namespace F55

theorem closeAtHit (x t a s : ℝ)
    (ap : |t-a*x| < 1/4) (hit : |t-a*s| < 1/2) :
    a * |x-s| < 1 := by
  rcases abs_lt.mp ap with ⟨l,r⟩
  rcases abs_lt.mp hit with ⟨v,w⟩
  rcases le_total s x with h|h
  · rw [abs_of_nonneg (sub_nonneg.mpr h)]
    nlinarith
  · rw [abs_of_nonpos (sub_nonpos.mpr h)]
    nlinarith

theorem largeEnough (a x s : ℝ) (ha : 3 ≤ a) (hx : a * |x-s| < 1) :
    |x-s| < 1/3 := by
  nlinarith [mul_le_mul_of_nonneg_right ha (abs_nonneg (x-s))]

theorem sameInteger (m n : ℕ) (x : ℝ)
    (hm : |x-m| < 1/3) (hn : |x-n| < 1/3) : m = n := by
  rcases abs_lt.mp hm with ⟨a,b⟩
  rcases abs_lt.mp hn with ⟨c,d⟩
  rcases lt_trichotomy m n with h|h|h
  · have hh : (m:ℝ)+1 ≤ n := by exact_mod_cast Nat.succ_le_of_lt h
    linarith
  · exact h
  · have hh : (n:ℝ)+1 ≤ m := by exact_mod_cast Nat.succ_le_of_lt h
    linarith

def Late {ι : Type} (s : ℕ → ℕ) (a : ℕ → ℝ) (t : ℕ → ι → ℝ) : Prop :=
  ∀ b : ℕ, ∃ n : ℕ, b ≤ n ∧ ∀ j, |t n j-a n*s n| < 1/2

theorem massLimit {ι : Type} [Nonempty ι]
    (s : ℕ → ℕ) (a : ℕ → ℝ) (t : ℕ → ι → ℝ) (u : ι → ℝ)
    (mono : Monotone s) (scale : ∀ n : ℕ, (n:ℝ) ≤ a n)
    (approximation : ∃ b : ℕ, ∀ n ≥ b, ∀ j, |t n j-a n*u j| < 1/4) :
    Late s a t ↔ ∃ m : ℕ, (∃ b : ℕ, ∀ n ≥ b, s n = m) ∧ ∀ j, u j = m := by
  obtain ⟨N,hN⟩ := approximation
  constructor
  · intro hits
    obtain ⟨k,hk,hk'⟩ := hits (max 3 N)
    obtain ⟨j₀⟩ := ‹Nonempty ι›
    have h3 : (3:ℝ) ≤ a k := le_trans (by exact_mod_cast (le_max_left 3 N).trans hk) (scale k)
    have hNk := (le_max_right 3 N).trans hk
    have close := largeEnough _ _ _ h3 (closeAtHit _ _ _ _ (hN k hNk j₀) (hk' j₀))
    have stable : ∀ n ≥ k, s n = s k := by
      intro n hn
      obtain ⟨i,hi,hit⟩ := hits n
      have hi3 : (3:ℝ) ≤ a i := le_trans
        (by exact_mod_cast (((le_max_left 3 N).trans hk).trans hn).trans hi) (scale i)
      have eq := sameInteger (s i) (s k) (u j₀)
        (largeEnough _ _ _ hi3 (closeAtHit _ _ _ _ (hN i ((hNk.trans hn).trans hi) j₀) (hit j₀))) close
      exact le_antisymm ((mono hi).trans_eq eq) (mono hn)
    refine ⟨s k, ⟨k,stable⟩, ?_⟩
    intro j
    by_contra bad
    have pos : 0 < |u j-s k| := abs_pos.mpr (sub_ne_zero.mpr bad)
    obtain ⟨b,hb⟩ := exists_nat_gt (1 / |u j-s k|)
    obtain ⟨i,hi,hit⟩ := hits (max b k)
    have ki := (le_max_right b k).trans hi
    have hc := closeAtHit _ _ _ _ (hN i (hNk.trans ki) j) (hit j)
    rw [stable i ki] at hc
    have big : (b:ℝ) ≤ a i := le_trans (by exact_mod_cast (le_max_left b k).trans hi) (scale i)
    exact (not_lt.mpr ((div_lt_iff₀ pos).mp (hb.trans_le big)).le) hc
  · rintro ⟨m,⟨k,hk⟩,hu⟩ b
    let n := max b (max N k)
    have aux : max N k ≤ n := le_max_right _ _
    refine ⟨n, le_max_left _ _, ?_⟩
    intro j
    have h := hN n ((le_max_left N k).trans aux) j
    rw [hk n ((le_max_right N k).trans aux), ← hu j]
    exact lt_trans h (by norm_num)

theorem stableExhaustion {α : Type} (K : ℕ → Finset α)
    (mon : Monotone K) (exh : ∀ x, ∃ n, x ∈ K n)
    (b : ℕ) (hs : ∀ n ≥ b, (K n).card = (K b).card) :
    ∀ x, x ∈ K b := by
  intro x
  obtain ⟨n,hn⟩ := exh x
  have eq := Finset.eq_of_subset_of_card_le (mon (le_max_left b n)) (hs _ (le_max_left b n)).le
  rw [eq]
  exact mon (le_max_right b n) hn

theorem finiteCapture {α : Type} (K : ℕ → Finset α)
    (mon : Monotone K) (exh : ∀ x, ∃ n, x ∈ K n)
    (s : Finset α) : ∃ n, s ⊆ K n := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨0, Finset.empty_subset _⟩
  | @insert x s _ ih =>
    obtain ⟨n,hn⟩ := exh x
    obtain ⟨m,hm⟩ := ih
    exact ⟨max n m, Finset.insert_subset (mon (le_max_left n m) hn)
      (hm.trans (mon (le_max_right n m)))⟩

end F55
