module
public import PaperAudit.Threshold
public section
set_option autoImplicit false

namespace F56
open Finset

theorem inversion {α : Type} (A : Finset α) (I : Finset ℕ)
    (w : ℕ → ℝ) (hit : ℕ → α → ℝ)
    (fiber : ∀ x ∈ A, ∑ n ∈ I, w n * hit n x = 1) :
    (∑ n ∈ I, w n * ∑ x ∈ A, hit n x) = (A.card : ℝ) := by
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm, Finset.sum_congr rfl fiber]
  simp

theorem sumError (I : Finset ℕ) (w e : ℕ → ℝ) (b : ℝ)
    (err : ∀ n ∈ I, |e n| ≤ b) :
    |∑ n ∈ I, w n * e n| ≤ (∑ n ∈ I, |w n|) * b := by
  refine le_trans (Finset.abs_sum_le_sum_abs _ _) ?_
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro n hn
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_left (err n hn) (abs_nonneg _)

theorem linearComparison {α : Type} (K : ℕ → Finset α)
    (mon : Monotone K) (exh : ∀ s : Finset α, ∃ n, s ⊆ K n)
    (v e : ℕ → ℝ) (C : ℝ) (P : Prop)
    (bd : ∀ n, v n + e n ≤ C)
    (rigid : ∀ s : Finset α, (∀ x, x ∈ s) →
      (P ↔ ∀ N, ∃ n ≥ N, |v n - s.card| ≤ e n)) :
    ((∃ s : Finset α, ∀ x, x ∈ s) ∧ P) ↔
      ∀ N, ∃ n ≥ N, |v n - (K n).card| ≤ e n := by
  classical
  have stable : ∀ s : Finset α, (∀ x, x ∈ s) → ∃ m, ∀ n ≥ m, K n = s := by
    intro s hs
    obtain ⟨m,hm⟩ := exh s
    exact ⟨m,fun n h => Finset.Subset.antisymm (fun x _ => hs x) (hm.trans (mon h))⟩
  constructor
  · rintro ⟨⟨s,hs⟩,hp⟩ N
    obtain ⟨m,hm⟩ := stable s hs
    obtain ⟨n,hn,h⟩ := (rigid s hs).mp hp (max m N)
    refine ⟨n,(le_max_right m N).trans hn,?_⟩
    rw [hm n ((le_max_left m N).trans hn)]
    exact h
  · intro late
    have fin : ∃ s : Finset α, ∀ x, x ∈ s := by
      by_contra! no
      have growth : ∀ j : ℕ, ∃ s : Finset α, j ≤ s.card := by
        intro j
        induction j with
        | zero => exact ⟨∅,Nat.zero_le _⟩
        | succ j ih =>
          obtain ⟨s,h⟩ := ih
          obtain ⟨x,hx⟩ := no s
          exact ⟨insert x s,by rw [Finset.card_insert_of_notMem hx]; omega⟩
      obtain ⟨j,hj⟩ := exists_nat_gt C
      obtain ⟨s,hs⟩ := growth j
      obtain ⟨m,hm⟩ := exh s
      obtain ⟨n,hn,h⟩ := late m
      have q : (j : ℝ) ≤ (K n).card := by
        exact_mod_cast hs.trans (Finset.card_le_card (hm.trans (mon hn)))
      linarith [(abs_le.mp h).1, bd n]
    obtain ⟨s,hs⟩ := fin
    obtain ⟨m,hm⟩ := stable s hs
    refine ⟨⟨s,hs⟩,(rigid s hs).mpr ?_⟩
    intro N
    obtain ⟨n,hn,h⟩ := late (max m N)
    rw [hm n ((le_max_left m N).trans hn)] at h
    exact ⟨n,(le_max_right m N).trans hn,h⟩

theorem slopeIdentity (t u y k : ℝ) (defn : 2*(1+t^2)*y = 2+t*u) :
    2*(1+t^2)*(y-k) = 2*(1-k)+t*(u-2*k*t) := by
  rw [mul_sub, defn]
  ring

end F56
