module
public import PaperAudit.PrimeMean40
public import PaperAudit.Series40
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace F41

theorem scalarCriterion : ∀ (K : Type) [Field K] (c d : K), c*d^2 ≠ 0 ↔ c ≠ 0 ∧ d ≠ 0 := by
  intros
  simp

theorem minimalPairs : ∀ (d s j : ℕ), d ≤ s → s ≤ d+1 → 2*j < s →
    Even s → 2*j < d := by
  rintro d s j _ h k ⟨b,u⟩
  omega

theorem alternateRows : ∀ (K : Type) [CommRing K] (a b c d u v : K),
    (a*u+b*v)*d-(c*u+d*v)*b=(a*d-b*c)*u := by
  intros
  ring

theorem differentGap : ∀ p : ℕ, 3 ≤ p → 2*(p^2-1)<p^2*(p^2-1) := by
  intro p h
  have t : 2 < p^2 := by nlinarith
  exact Nat.mul_lt_mul_of_pos_right t (by omega)

theorem uniformizerOrder : ∀ q : ℕ, 2 ≤ q → q+q-((q-1)+(q-1))=2 := by
  intros
  omega

theorem firstOrder : ∀ (K : Type) [CommRing K] (x : K), x*x=0 →
    ∀ n : ℕ, (1+x)^n=1+(n:K)*x := by
  intro K _ x h n
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ,ih,Nat.cast_succ]
    linear_combination (n:K)*h

theorem residueFactor : ∀ (N p : ℕ), 1 < p → N % p = 0 →
    ∀ n : ℕ, (∑ i ∈ Finset.range (n+1), N^i) % p = 1 := by
  intro N p hp hn n
  induction n with
  | zero => simp [Nat.mod_eq_of_lt hp]
  | succ n ih =>
    rw [Finset.sum_range_succ,Nat.add_mod,ih,pow_succ,Nat.mul_mod,hn]
    simp [Nat.mod_eq_of_lt hp]

theorem testWithBasis : ∀ (K : Type) [Field K] (c d u : K) (H : Prop),
    (H ↔ c ≠ 0) → u = c*d^2 → d ≠ 0 → (u ≠ 0 ↔ H) := by
  intro K _ c d u H e b k
  rw [b,scalarCriterion,e,and_iff_left k]

end F41
