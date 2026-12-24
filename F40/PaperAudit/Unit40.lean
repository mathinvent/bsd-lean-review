module
public import PaperAudit.Field39
public import PaperAudit.Stop39
public section
set_option autoImplicit false
namespace F40

theorem classSpan : ∀ (d s : ℕ), d ≤ s → s ≤ d+1 → 2 ∣ s → s = 2*((d+1)/2) := by
  intros
  omega

theorem orderStep : ∀ (t c b : ℕ), c > 0 → c ≤ b →
    t+c ≤ b+(t-b) → t ≤ b-c := by
  intros
  omega

theorem chainLoss : ∀ (a c : ℕ → ℕ) (N L : ℕ),
    (∀ i < N, a i + c i ≤ a (i+1) + c (i+1)) →
    a N = 0 → c N ≤ L → a 0 + c 0 ≤ L := by
  intro a c N L step last e
  have q : ∀ i ≤ N, a 0+c 0 ≤ a i+c i := by
    intro i
    induction i with
    | zero => exact fun _ => le_rfl
    | succ k ih =>
      intro h
      exact (ih (by omega)).trans (step k (by omega))
  have x := q N le_rfl
  omega

theorem derivativeBound : ∀ (s d j t L c : ℕ), 4 ≤ s → 2 ∣ s →
    s ≤ 1+d → d ≤ j+t → t+c ≤ L → 0 < c → j+L ≤ 5 → s=4 := by
  intros
  omega

theorem minimumCriterion : ∀ (s d : ℕ), 4 ≤ s → 2 ∣ s → d ≤ s → s ≤ 1+d →
    (s=4 ↔ d ≤ 4) := by
  intros
  omega

theorem precisionFloor : ∀ (s d j t L c : ℕ), 6 ≤ s → s ≤ 1+d →
    d ≤ j+t → t+c ≤ L → j+L ≤ 5 → c=0 := by
  intros
  omega

theorem splitShort : ∀ (p a s : ℕ), 1783 ≤ p → 100*a ≤ 97*(p-1) →
    s ≤ 1+a → s ≤ p-2 := by
  intros
  omega

theorem logBound : ∀ (a n l : ℝ), 7.48 ≤ l → 0 ≤ n →
    2*a*l ≤ n*(0.51*l+10.65) → 100*a ≤ 97*n := by
  intro a n l h k t
  by_contra! i
  nlinarith [mul_nonneg k (sub_nonneg.mpr h),
    mul_pos (sub_pos.mpr i) (show 0 < l by linarith)]

theorem floor40 : ∀ (p s : ℕ), 1987 ≤ p → p^2 ∣ s → 0 < s → 3948169 ≤ s := by
  intro p s h d u
  exact le_trans (Nat.pow_le_pow_left h 2) (Nat.le_of_dvd u d)

theorem shortNoBlock : ∀ (p s m b : ℕ), s ≤ m + b → m < 6 → b*p ≤ p-2 →
    1783 ≤ p → 4 ≤ s → 2 ∣ s → s=4 := by
  intro p s m b h e k q lo d
  have z : b = 0 := by
    by_contra hn
    have t := Nat.mul_le_mul_right p (show 1 ≤ b by omega)
    omega
  omega

end F40
