module
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public section
set_option autoImplicit false
namespace F56
open Finset

def total (s : ℕ → ℕ) (x : ℕ) : ℕ := ∑ i ∈ range x, s (i+1)

theorem finalTerm (s : ℕ → ℕ) (x : ℕ) (hx : 0 < x) :
    s x ≤ total s x := by
  cases x with
  | zero => omega
  | succ k => simp [total, Finset.sum_range_succ]

theorem oddMass (s : ℕ → ℕ) (h : ∀ n : ℕ, n ≤ s n) (x : ℕ) :
    x*(x+1) ≤ 2 * total s x := by
  induction x with
  | zero => simp
  | succ k ih =>
    have e : total s (k+1) = total s k + s (k+1) := Finset.sum_range_succ _ _
    rw [e]
    nlinarith [h (k+1)]

theorem boundedMass (s : ℕ → ℕ) (B : ℕ) (h : ∀ n, s n ≤ B) (x : ℕ) :
    total s x ≤ x*B := by
  apply le_trans (Finset.sum_le_sum (s := range x) (fun i _ => h (i+1)))
  simp

theorem quadraticGate {α : Type} (K : ℕ → Finset α)
    (exhaust : ∀ t : Finset α, ∃ n, t ⊆ K n)
    (dichotomy : (∀ n, n ≤ (K n).card) ∨
      ∀ b : ℕ, (∃ n, b < (K n).card) → ∃ m, b < m ∧ m^2 ≤ (K m).card) :
    (∃ t : Finset α, ∀ a, a ∈ t) ↔
    ∃ N, ∀ x ≥ N, 2 * total (fun n => (K n).card) x < x^2 := by
  classical
  let s := fun n => (K n).card
  constructor
  · rintro ⟨t,ht⟩
    have h : ∀ n, s n ≤ t.card := fun n =>
      Finset.card_le_card (show K n ⊆ t from fun a _ => ht a)
    refine ⟨2*t.card+1, fun x hx => ?_⟩
    have a := Nat.mul_lt_mul_of_pos_left (show 2*t.card < x by omega) (show 0 < x by omega)
    change 2 * total s x < x^2
    nlinarith [boundedMass s t.card h x]
  · rintro ⟨N,hN⟩
    change ∀ x ≥ N, 2 * total s x < x^2 at hN
    have bnd : ∀ n, s n ≤ N := by
      intro n
      by_contra! bad
      rcases dichotomy with odd | even
      · have e := oddMass s odd N
        nlinarith [hN N le_rfl]
      · obtain ⟨m,hm,hc⟩ := even N ⟨n,bad⟩
        change m^2 ≤ s m at hc
        have he := hN m hm.le
        have ht := finalTerm s m (by omega)
        omega
    by_contra! no
    have growth : ∀ j : ℕ, ∃ k, j ≤ s k := by
      intro j
      induction j with
      | zero => exact ⟨0,Nat.zero_le _⟩
      | succ j ih =>
        obtain ⟨k,hk⟩ := ih
        obtain ⟨a,ha⟩ := no (K k)
        obtain ⟨n,hn⟩ := exhaust (insert a (K k))
        have hcard := Finset.card_le_card hn
        rw [Finset.card_insert_of_notMem ha] at hcard
        exact ⟨n,le_trans (Nat.succ_le_succ hk) hcard⟩
    obtain ⟨k,hk⟩ := growth (N+1)
    exact Nat.not_succ_le_self _ (hk.trans (bnd k))

theorem ratioPropagation (a b m y : ℕ) (h : m^2 * a ≤ b) :
    a * (m*y)^2 ≤ b * y^2 := by
  rw [mul_pow, ← mul_assoc, mul_comm a]
  exact Nat.mul_le_mul_right _ h

theorem parityExcess (p : ℕ) (hp : 2 ≤ p) : 2*p < p + (p^2-1) := by
  have h : p+1 < p^2 := by nlinarith
  omega

theorem missingPrime (p : ℕ) (hp : 2 ≤ p) :
    p^2 < p^2 + (p-1) := by omega

theorem determinantCost (d b T cost : ℕ)
    (debit : T+d ≤ b+cost) (nz : b+cost < T+5) : d ≤ 4 := by omega

theorem capacity (a r : ℕ) :
    r ≤ (r+1-a) + (a-1) := by omega

theorem minimalBudget (b t : ℕ) (need : b < t+5) :
    b-4 ≤ t ∧ b < (b-4)+5 := by omega

end F56
