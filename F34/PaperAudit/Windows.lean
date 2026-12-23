module
public import PaperAudit.Direct
public section
set_option autoImplicit false
namespace F28

theorem pairCarry : ∀ (e : ℕ → ℝ) (c : ℕ → ℤ),
    (∀ n, (c n : ℝ) = 8*e n - 6*e (n+1) + e (n+2)) →
    c 0 = 0 → (∀ n, |e n| + |e (n+1)| < 2/15) → ∀ n, c n = 0 := by
  intro e c hr h0 hp n
  induction n with
  | zero => exact h0
  | succ k ih =>
    have hd : |((c (k+1) - c (k+2) : ℤ) : ℝ)| < 2 := by
      push_cast
      rw [hr, hr]
      apply abs_lt.mpr
      constructor <;> linarith! only [hp (k+1), hp (k+2), hp (k+3),
        le_abs_self (e (k+1)), neg_le_abs (e (k+1)),
        le_abs_self (e (k+2)), neg_le_abs (e (k+2)),
        le_abs_self (e (k+3)), neg_le_abs (e (k+3)),
        le_abs_self (e (k+4)), neg_le_abs (e (k+4))]
    have hs : |((c k + 4*c (k+1) + c (k+2) : ℤ) : ℝ)| < 4 := by
      push_cast
      rw [hr, hr, hr]
      apply abs_lt.mpr
      constructor <;> linarith! only [hp k, hp (k+1), hp (k+3),
        le_abs_self (e k), neg_le_abs (e k),
        le_abs_self (e (k+1)), neg_le_abs (e (k+1)),
        le_abs_self (e (k+2)), neg_le_abs (e (k+2)),
        le_abs_self (e (k+3)), neg_le_abs (e (k+3)),
        le_abs_self (e (k+4)), neg_le_abs (e (k+4))]
    have d : |c (k+1) - c (k+2)| < 2 := by exact_mod_cast hd
    have s : |c k + 4*c (k+1) + c (k+2)| < 4 := by exact_mod_cast hs
    obtain ⟨d₁, d₂⟩ := abs_lt.mp d
    obtain ⟨s₁, s₂⟩ := abs_lt.mp s
    omega

theorem tripleCarry : ∀ (e : ℕ → ℝ) (c : ℕ → ℤ),
    (∀ n, (c n : ℝ) = 8*e n - 6*e (n+1) + e (n+2)) →
    c 0 = 0 → (∀ n, |e n| + |e (n+1)| + |e (n+2)| < 4/21) → ∀ n, c n = 0 := by
  intro e c hr h0 ht n
  induction n with
  | zero => exact h0
  | succ k ih =>
    have hn : |(c (k+2) : ℝ)| < 2 := by
      rw [hr]
      apply abs_lt.mpr
      constructor <;> linarith! only [ht (k+2),
        le_abs_self (e (k+2)), neg_le_abs (e (k+2)),
        le_abs_self (e (k+3)), neg_le_abs (e (k+3)),
        le_abs_self (e (k+4)), neg_le_abs (e (k+4))]
    have hs : |((7*c k + 13*c (k+1) + c (k+2) : ℤ) : ℝ)| < 12 := by
      push_cast
      rw [hr, hr, hr]
      apply abs_lt.mpr
      constructor <;> linarith! only [ht k, ht (k+1), ht (k+2),
        le_abs_self (e k), neg_le_abs (e k),
        le_abs_self (e (k+1)), neg_le_abs (e (k+1)),
        le_abs_self (e (k+2)), neg_le_abs (e (k+2)),
        le_abs_self (e (k+3)), neg_le_abs (e (k+3)),
        le_abs_self (e (k+4)), neg_le_abs (e (k+4))]
    have b : |c (k+2)| < 2 := by exact_mod_cast hn
    have s : |7*c k + 13*c (k+1) + c (k+2)| < 12 := by exact_mod_cast hs
    obtain ⟨b₁, b₂⟩ := abs_lt.mp b
    obtain ⟨s₁, s₂⟩ := abs_lt.mp s
    omega

end F28
