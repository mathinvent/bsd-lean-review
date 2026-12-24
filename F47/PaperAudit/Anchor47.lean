module
public import PaperAudit.Trace46
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace F47

theorem anc47Orbit : ∀ (K : Type) [CommRing K] (i x : K), i^2 = -1 →
    (i^2*x)^2 = x^2 := by
  intro K _ i x hi
  rw [hi]
  ring

theorem anc47OldCut : ∀ (p a : ℕ), 11 ≤ p → p-1 ≤ a →
    4*p < 7585*a := by
  intros
  omega

theorem anc47LocalPoint : ∀ (K : Type) [CommRing K] (i w : K),
    i^2 = -1 → w^2 = 3793 → ((1+i)*i*w)^2 = i^3-7585*i := by
  intro K _ i w hi hw
  rw [mul_pow, hw, mul_pow, hi, pow_succ i 2, hi]
  linear_combination -3793 * hi

theorem anc47Translate : ∀ (K : Type) [Field K] (x r : K), x ≠ r →
    x*(x+r)/(x-r)-x-r = r+2*r^2/(x-r) := by
  intro K _ x r hx
  have h := sub_ne_zero.mpr hx
  field_simp
  ring

theorem anc47Component : ∀ (a : ℕ), 0 < a → 2 ∣ a → a ≤ 4 → a ≠ 2 →
    a = 4 := by
  intros
  omega

theorem anc47Norm : ∀ (K : Type) [Field K] (C L B P Y p : K) (n : ℕ),
    L ≠ 0 → p ≠ 0 → P^2 = Y*p^4*B^n/L^n →
    (C*L)^(2*n)*P^2/p^8 = (C^2*B*L)^n*(Y/p^4) := by
  intro K _ C L B P Y p n hL hp hP
  rw [hP, pow_mul, mul_pow, mul_pow, mul_pow, mul_pow, ← pow_mul L, mul_comm 2 n, pow_mul L]
  field_simp

theorem anc47Scale : ∀ (b : ℕ),
    (16*7585)^2*4^(1+b) = (2*7585)*(512*7585*4^b) := by
  intro b
  rw [pow_add]
  ring

theorem anc47TraceCut : ∀ (p b t : ℕ), 11 ≤ p →
    512*7585*4^b*(p-1) ≤ t → 4*p < t := by
  intro p b t hp ht
  have h : 1 ≤ (4:ℕ)^b := Nat.succ_le_of_lt (pow_pos (by decide) b)
  have hh := Nat.mul_le_mul_right (p-1) (Nat.mul_le_mul_left (512*7585) h)
  omega

theorem anc47Exponent : ∀ (e v z : ℕ), v ≥ 4+e →
    2*z+4=2*(v-2) → z ≥ e ∧ z+4=v := by
  intros
  omega

theorem anc47Replace : ∀ (p X e : ℕ), 1 < p → 0 < X → X < p^2 →
    (e = 0 ∨ 2 ≤ e) → p^e ∣ X → e = 0 := by
  intro p X e hp hX hbound hpar hdiv
  rcases hpar with h|h
  · exact h
  · exact False.elim ((not_le_of_gt hbound)
      ((Nat.pow_le_pow_right (by omega : 0 < p) h).trans
        (Nat.le_of_dvd hX hdiv)))

theorem anc47Square : ∀ (K : Type) [Field K] (a c t : K) (m : ℕ),
    t ≠ 0 → a*t^2 = c^2 → c ≠ 0 →
    (∀ x : K, x ≠ 0 → x^(2*m) = 1) → a^m=1 := by
  intro K _ a c t m ht h hc hF
  have he : a=(c/t)^2 := by
    rw [div_pow, eq_div_iff (pow_ne_zero 2 ht)]
    exact h
  rw [he, ← pow_mul]
  exact hF _ (div_ne_zero hc ht)

theorem anc47Product : ∀ (A : Finset ℕ) (p : ℕ) (X e : ℕ → ℕ),
    (∀ i ∈ A, p^(e i) ∣ X i) →
    p^(∑ i ∈ A, e i) ∣ ∏ i ∈ A, X i := by
  intro A p X e h
  induction A using Finset.induction_on with
  | empty => simp
  | @insert i A hi ih =>
    rw [Finset.sum_insert hi, Finset.prod_insert hi, pow_add]
    exact mul_dvd_mul (h i (Finset.mem_insert_self _ _))
      (ih (fun j hj => h j (Finset.mem_insert_of_mem hj)))

end F47
