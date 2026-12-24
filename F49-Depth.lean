import Std
set_option autoImplicit false
namespace F49

theorem cut : ∀ (x : List Nat) (k b : Nat), b < k →
    ((x.map (Nat.min k)).sum = b ↔ x.sum = b) := by
  intro x
  induction x with
  | nil => simp
  | cons u xs ih =>
    intro k b h
    simp only [List.map_cons, List.sum_cons, Nat.min_def]
    by_cases g : k ≤ u
    · rw [ite_eq_left g]
      omega
    · rw [ite_eq_right g]
      have h' := ih k (b-u) (by omega)
      omega

theorem sharp : ∀ (x : List Nat) (k b z : Nat), b < k →
    (k*z + (x.map (Nat.min k)).sum = b ↔ z = 0 ∧ x.sum = b) := by
  intro x k b z h
  cases z with
  | zero => simpa using cut x k b h
  | succ z =>
    rw [Nat.mul_succ]
    omega

theorem double : ∀ t u : Nat, min t u + min t (u-t) = min (2*t) u := by
  intros
  omega

theorem mixed : ∀ j k u : Nat, min j u + min k u - (min j u + min k u - u) = min (j+k) u := by
  intros
  omega

theorem depth : ∀ e w : Nat, 1 ≤ w → w ≤ e → e-w < 2*((e-w+1)/2+1)-1 := by
  intros
  omega

theorem monoCut (x : List Nat) (j : Nat) :
    (x.map (Nat.min j)).sum ≤ (x.map (Nat.min (j+1))).sum := by
  induction x with
  | nil => exact Nat.le_refl _
  | cons u xs ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (show min j u ≤ min (j+1) u by omega) ih

theorem plateau : ∀ (x : List Nat) (j : Nat), (x.map (Nat.min j)).sum = (x.map (Nat.min (j+1))).sum → x.sum = (x.map (Nat.min j)).sum := by
  intro x j
  induction x with
  | nil => simp
  | cons u xs ih =>
    simp only [List.map_cons, List.sum_cons]
    intro h
    change min j u + _ = min (j+1) u + _ at h
    change u + _ = min j u + _
    have m := monoCut xs j
    have eq := ih (by omega)
    omega

theorem count : ∀ (n d : Nat), d ≠ 0 → 2 * 2^n ≤ 2^(n+d) := by
  intro n d hd
  rw [Nat.mul_comm, ← Nat.pow_succ]
  exact Nat.pow_le_pow_right (by decide) (by omega)
end F49
