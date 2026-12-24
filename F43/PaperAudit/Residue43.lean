module
public import PaperAudit.Cyclic42
public section
open Filter Topology
set_option autoImplicit false
set_option exponentiation.threshold 6500
set_option maxHeartbeats 5000000
namespace F43

theorem extractMixed : ∀ (R k I J : Type) [CommRing R] [Field k] (ρ : R →+* k)
    (π : R) (S : Finset I) (G : Finset J) (v : J → R) (q : I → J → R)
    (w : I → J → k), (∀ i x, ρ (q i x) = w i x) →
    (∑ x ∈ G, v x * ∏ i ∈ S, (π * q i x)) =
      π^S.card * (∑ x ∈ G, v x * ∏ i ∈ S, q i x) ∧
    ρ (∑ x ∈ G, v x * ∏ i ∈ S, q i x) = ∑ x ∈ G, ρ (v x) * ∏ i ∈ S, w i x := by
  intro R k I J _ _ ρ π S G v q w h
  constructor
  · rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro x _
    rw [Finset.prod_mul_distrib, Finset.prod_const]
    ring
  · simp only [map_sum, map_prod, map_mul, h]

theorem firstDifference : ∀ (R k : Type) [CommRing R] [Field k] (ρ : R →+* k)
    (π : R), ρ π = 0 → ∀ j : ℕ,
    ∃ a : R, (1+π)^j-1 = π*a ∧ ρ a = (j : k) := by
  intro R k _ _ ρ π h j
  induction j with
  | zero => exact ⟨0, by ring, by simp⟩
  | succ j ih =>
    obtain ⟨a,ha,he⟩ := ih
    refine ⟨a+1+π*a, ?_, by simp [h,he]⟩
    rw [pow_succ, show (1+π)^j = π*a+1 from sub_eq_iff_eq_add.mp ha]
    ring

theorem largeGap : ∀ (R : Type) [CommRing R] (T : Type) (S : Finset T)
    (m e : ℕ) (π : R) (size : T → ℕ) (coeff : T → R),
    2 ≤ e → (∀ t ∈ S, size t < m) →
    π^(m+(e-1)) ∣ ∑ t ∈ S, π^(size t + e*(m-size t)) * coeff t := by
  intro R _ T S m e π size coeff he h
  apply Finset.dvd_sum
  intro t ht
  have l := h t ht
  have b : (e-1)*1 ≤ (e-1)*(m-size t) :=
    Nat.mul_le_mul_left _ (by omega)
  apply dvd_mul_of_dvd_left
  apply pow_dvd_pow
  rw [show e*(m-size t) = (m-size t)+(e-1)*(m-size t) by
    conv => lhs; arg 1; rw [show e = 1+(e-1) by omega]
    ring]
  omega

theorem sharpResidue : ∀ (R k : Type) [CommRing R] [IsDomain R] [Field k]
    (ρ : R →+* k) (π : R) (m : ℕ) (A B u : R),
    π ≠ 0 → ρ π = 0 → (∀ x : R, ρ x = 0 → π ∣ x) →
    A = π^m*u+B → π^(m+1) ∣ B →
    π^m ∣ A ∧ (¬ π^(m+1) ∣ A ↔ ρ u ≠ 0) := by
  intro R k _ _ _ ρ π m A B u nz z red expr high
  have h : π^(m+1) ∣ A ↔ π ∣ u := by
    rw [expr, dvd_add_left high, pow_succ]
    exact mul_dvd_mul_iff_left (pow_ne_zero m nz)
  constructor
  · rw [expr]
    exact dvd_add (dvd_mul_right _ _) (dvd_trans (pow_dvd_pow _ (by omega)) high)
  · rw [h]
    constructor
    · exact fun g y => g (red u y)
    · rintro v ⟨w,hw⟩
      exact v (by rw [hw,map_mul,z,zero_mul])

theorem normProduct : ∀ (m p v : ℕ), 1 < p →
    (p-1)*m = (p-1)*v → m=v := by
  intro m p v h e
  exact Nat.eq_of_mul_eq_mul_left (by omega : 0<p-1) e

end F43
