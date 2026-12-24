module
public import Mathlib.Topology.Algebra.Polynomial
public import PaperAudit.Hardy44
public import PaperAudit.Pair44
public import PaperAudit.Mass44
public import PaperAudit.Incidence44
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace F46

theorem trace46Order : ∀ (s e v : ℕ), s = 4+e → s ≤ v →
    8 ≤ 2*v ∧ (2 ≤ e → 4 ≤ 2*v-8) := by
  intros
  omega

theorem trace46Cancel : ∀ (K : Type) [CommRing K] (A : Finset ℕ)
    (x y : ℕ → K) (c L : K), L = -(c^2) →
    (∀ a ∈ A, y a = -x a) →
    L + (∑ a ∈ A, x a) + (∑ a ∈ A, y a) = -(c^2) := by
  intro K _ A x y c L h e
  have eqs : (∑ a ∈ A, y a) = ∑ a ∈ A, -x a :=
    Finset.sum_congr rfl e
  rw [eqs, Finset.sum_neg_distrib, h]
  ring

theorem trace46Quotient : ∀ (K : Type) [Field K] (a c : K), a ≠ 0 →
    ((a^4*c)*((-a)^4*c))/(a*(-a))^4 = c^2 := by
  intro K _ a c ha
  rw [div_eq_iff (pow_ne_zero 4 (mul_ne_zero ha (neg_ne_zero.mpr ha)))]
  ring

theorem trace46Signs : ∀ (K : Type) [Field K] (a b : K), (2:K) ≠ 0 →
    ((a+b=0 ∧ a-b=0) ↔ a=0 ∧ b=0) := by
  intro K _ a b h
  constructor
  · rintro ⟨u,v⟩
    have ha : 2*a=0 := by linear_combination u + v
    have hb : 2*b=0 := by linear_combination u - v
    exact ⟨(mul_eq_zero.mp ha).resolve_left h,(mul_eq_zero.mp hb).resolve_left h⟩
  · rintro ⟨rfl,rfl⟩
    simp

theorem trace46Residue : ∀ (K : Type) [Field K] (a b k x y : K),
    x = -(a^2) → y = -(b^2) → (∀ z : K, z^2 ≠ -k) →
    (x+k*y=0 ↔ a=0 ∧ b=0) := by
  intro K _ a b k x y hx hy h
  rw [hx,hy]
  constructor
  · intro e
    have hb : b=0 := by
      by_contra hne
      apply h (a/b)
      rw [div_pow, div_eq_iff (pow_ne_zero 2 hne)]
      linear_combination -1 * e
    exact ⟨by simpa [hb] using e,hb⟩
  · rintro ⟨rfl,rfl⟩
    ring

theorem trace46Arms : ∀ (a b c : ℕ), 1 ≤ a → a ≤ b → b ≤ c →
    8 < a+b+c+1 → (a < 2) → (b < 3) → (b=2 → c≤4) →
    a=1 ∧ b=1 := by
  intros
  omega

theorem trace46Determinant : ∀ (p a Δ T : ℕ), 11 ≤ p → 0 < a →
    T = p * (2*a) → p^3 ≤ Δ → (a=1 → Δ=p ∨ Δ=4) → 4*p ≤ T := by
  intro p a Δ T hp ha ht hΔ hroot
  have hp2 : 1 < p^2 := by nlinarith
  have hp3 : p < p^3 := by
    rw [pow_succ]
    exact lt_of_eq_of_lt (one_mul p).symm (Nat.mul_lt_mul_of_pos_right hp2 (by omega))
  have ha2 : 2 ≤ a := by
    by_contra h
    have := hroot (by omega)
    omega
  rw [ht, mul_comm p]
  exact Nat.mul_le_mul_right p (by omega)

theorem trace46OrbitSum : ∀ (A : Finset ℕ) (P : ℕ → Prop) [DecidablePred P]
    (L : ℕ → ℤ), (∀ p ∈ A, (p:ℤ)-1 ≤ L p) →
    (∀ p ∈ A, P p → 4*(p:ℤ) ≤ L p) →
    (∑ p ∈ A, ((p:ℤ)-1)) + (∑ p ∈ A, if P p then 3*(p:ℤ)+1 else 0)
      ≤ ∑ p ∈ A, L p := by
  intro A P _ L h k
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro p hp
  by_cases hP : P p
  · rw [ite_eq_left hP]
    have := k p hp hP
    omega
  · rw [ite_eq_right hP, add_zero]
    exact h p hp

theorem trace46OddTail : ∀ (p : ℝ), 1 < p →
    2/(p^2-1) = 1/(p-1) - 1/(p+1) := by
  intro p hp
  have ha : p-1 ≠ 0 := by linarith
  have hb : p+1 ≠ 0 := by linarith
  have h : p^2-1 = (p-1)*(p+1) := by ring
  rw [h]
  field_simp
  ring

theorem trace46Cutoff : ∀ (x : ℚ), x ≤ 1/3040 + 1/3040^2 →
    2499/2500 < 1-x := by
  intro x h
  linarith

theorem trace46Wrap : ∀ (K : Type) [CommRing K] (h k : K)
    (f : K → K), k=h^2+h+1 → (∀ z : K, f z = z^3-k*z) →
    f (h+1) = f (-h) ∧ f (h+2) - f (1-h) = 6*(2*h+1) ∧
    (∀ z : K, f (z+2)-3*f (z+1)+3*f z-f (z-1) = 6) := by
  intro K _ h k f hk hf
  constructor
  · rw [hf,hf,hk]
    ring
  constructor
  · rw [hf,hf,hk]
    ring
  · intro z
    rw [hf,hf,hf,hf]
    ring

theorem trace46Carry : ∀ (t : ℕ),
    (∑ i ∈ Finset.range t, 15*(2*(i:ℤ)+1)^3*(2*(t:ℤ)-2*(i:ℤ)-1)^2)
      = 8*(t:ℤ)^6+7*(t:ℤ)^2 := by
  intro t
  have aux : ∀ n : ℕ,
      (∑ i ∈ Finset.range n, 15*(2*(i:ℤ)+1)^3*(2*(t:ℤ)-2*(i:ℤ)-1)^2)
        = 80*(n:ℤ)^6-100*(n:ℤ)^4+35*(n:ℤ)^2
          +(t:ℤ)^2*(120*(n:ℤ)^4-60*(n:ℤ)^2)
          +(t:ℤ)*(-192*(n:ℤ)^5+160*(n:ℤ)^3-28*(n:ℤ)) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Finset.sum_range_succ, ih, Nat.cast_succ]
      ring
  rw [aux t]
  ring

theorem trace46Split : ∀ (i j k l : ℕ), 1 ≤ i → 1 ≤ j → 1 ≤ k → 1 ≤ l →
    i+j ≥ 4 → k+l ≥ 4 → i+k ≤ 6 → j+l ≤ 2 →
    i=3 ∧ j=1 ∧ k=3 ∧ l=1 := by
  intros
  omega

theorem trace46Higher : ∀ (K : Type) [CommRing K] (c h : K), h=2*c^2 →
    h-c^2=c^2 ∧ -2*c^3+3*c*h=4*c^3 ∧ -3*c^4+6*c^2*h=9*c^4 := by
  intro K _ c h hh
  rw [hh]
  constructor
  · ring
  constructor <;> ring

theorem trace46Binomial : ∀ (K : Type) [CommRing K] (c : K) (m : ℕ),
    (1-((m:K)+2))*c^(m+2)+((m:K)+2)*((m:K)+1)*c^m*c^2
      = ((m:K)+1)^2*c^(m+2) := by
  intro K _ c m
  rw [pow_add]
  ring

end F46

