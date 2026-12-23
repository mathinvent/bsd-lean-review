module
public import PaperAudit.Windows
public import PaperAudit.Energy
public section
set_option autoImplicit false
namespace F28

theorem adaptiveCarry : ∀ c : ℕ → ℤ, c 0=0 →
    (∀ n, (|c (n+1)-c (n+2)| < 2 ∧ |c n+4*c (n+1)+c (n+2)| < 4) ∨
          (|c (n+2)| < 2 ∧ |7*c n+13*c (n+1)+c (n+2)| < 12)) →
    ∀ n, c n=0 := by
  intro c hz h n
  induction n with
  | zero => exact hz
  | succ i ih =>
    rcases h i with ⟨a,b⟩ | ⟨a,b⟩ <;>
      obtain ⟨u,v⟩ := abs_lt.mp a <;> obtain ⟨w,t⟩ := abs_lt.mp b <;> omega

theorem energySupport : ∀ (x y : ℝ) (S : ℕ → Prop) (z c : ℕ → ℤ) (e : ℕ → ℝ),
    |x| < 1/100 → |y-1| < 1/100 →
    (∀ p, S p → Nat.Prime p ∧ p ≠ 2) →
    (∀ p, S p → ∃ n, (p:ℤ) ∣ z n) →
    (∀ n, e n = 4^n*x+2^n*y-z n) →
    e 0=x+(y-1) → e 1=4*x+2*(y-1) →
    (∀ n, (c n : ℝ) = 8*e n - 6*e (n+1) + e (n+2)) →
    Summable (fun i => (e i)^2) →
    x^2/15 + 2*x*(y-1)/7 + (y-1)^2/3 + (∑' i, (e i)^2) < 2/105 →
    x=0 ∧ y=1 ∧ ∀ p, ¬S p := by
  intro x y S z c e hx hy hp hd he e0 e1 hc hsum hb
  obtain ⟨_, _, h⟩ := sharpEnergyGap e c x (y-1) e0 e1 hc hsum hb
  apply (F26.pairedCriterion x y S hx hy hp).mp
  refine ⟨z, ?_, hd⟩
  intro i
  rw [← he, h]
  norm_num

end F28
