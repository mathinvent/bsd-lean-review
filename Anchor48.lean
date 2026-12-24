module
public import PaperAudit.Anchor47
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace F48

theorem anc48Resolvent : ∀ (K : Type) [CommRing K] (p : ℕ) (z : K)
    (x y : ℕ → K),
    (∑ i ∈ Finset.range p, x i * z^i) * (∑ j ∈ Finset.range p, y j * z^(p-j)) =
      ∑ i ∈ Finset.range p, ∑ j ∈ Finset.range p, x i*y j*z^(i+(p-j)) := by
  intro K _ p z x y
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [pow_add]
  ring

theorem anc48Diagonal : ∀ (K : Type) [CommRing K] (x y : ℤ → K)
    (S : Finset ℤ) (σ : K →+* K) (a b u : K),
    (∀ n ∈ S, σ (x n) = a*x n) → (∀ n ∈ S, σ (y n) = b*y n) →
    a*b = 1 → u = (∑ n ∈ S, x n) * (∑ n ∈ S, y n) →
    σ u = u := by
  intro K _ x y S σ a b u hx hy hab hu
  rw [hu, map_mul, map_sum, map_sum, Finset.sum_congr rfl hx, Finset.sum_congr rfl hy,
    ← Finset.mul_sum, ← Finset.mul_sum, mul_mul_mul_comm, hab, one_mul]

theorem anc48Tame : ∀ (K : Type) [CommRing K] (x z : K) (i p : ℕ),
    i ≤ p → x^p = z → (p:K)*x^i*((p:K)*x^(p-i)) = (p:K)^2*z := by
  intro K _ x z i p hi hx
  rw [mul_mul_mul_comm, ← pow_add, Nat.add_sub_of_le hi, hx, sq]

theorem anc48Components : ∀ (K : Type) [CommRing K] (a d : K) (b : ℕ),
    ((2:K)^(1+b)*a^2)*(2^(1+b)*d^2) = 4^(1+b)*(a*d)^2 := by
  intro K _ a d b
  rw [mul_mul_mul_comm, ← mul_pow, ← mul_pow]
  norm_num

theorem anc48Period : ∀ (K : Type) [Field K] (t L O : K),
    t ≠ 0 → L ≠ 0 → (O^2*t)/(L*t) = O^2/L := by
  intro K _ t L O ht hL
  field_simp

theorem anc48Scale : ∀ (K : Type) [Field K] (C L B O t h k : K),
    C ≠ 0 → L ≠ 0 → B ≠ 0 → O ≠ 0 → t ≠ 0 →
    ((C*L*h/O)*(C*L*k/O)/t^4)/(C^2*B*L) = L*h*k/(O^2*B*t^4) := by
  intro K _ C L B O t h k hc hl hb ho ht
  field_simp

theorem anc48Order : ∀ (K : Type) [Field K] (L B O t h k s : K),
    L ≠ 0 → B ≠ 0 → O ≠ 0 → t ≠ 0 →
    h*k = (O^2/L)*s*(B*t^2) → L*h*k/(O^2*B*t^4) = s/t^2 := by
  intro K _ L B O t h k s hl hb ho ht hh
  rw [mul_assoc,hh]
  field_simp

theorem anc48Relative : ∀ (r c j a b : ℤ), r-c = 4 → a+c = j+r →
    b+4=a → b=j := by
  intros
  omega

theorem anc48Pairing : ∀ (e v : ℕ), 4+e ≤ v → 2 ∣ v →
    2 ∣ v-4 ∧ 2*(v-4) ≥ 2*e ∧ (2 ≤ e → 4 ≤ 2*(v-4)) := by
  intros
  omega

theorem anc48Filter : ∀ (e v w T p : ℕ), e = 0 ∨ 2 ≤ e →
    4+e ≤ v → 2*(v-4) ≤ w → (4 ≤ w → 4*p ≤ T) → T < 4*p → e = 0 := by
  intros
  omega

theorem anc48Shock : ∀ (p m : ℕ), 2 ≤ p → 1 < m → (p ∣ m+1 ∨ p ∣ m-1) →
    p-1 ≤ m := by
  intro p m hp hm h
  rcases h with h|h
  · have := Nat.le_of_dvd (by omega) h
    omega
  · have := Nat.le_of_dvd (by omega) h
    omega

theorem anc48Gap : ∀ (p X z m : ℕ), 2 ≤ p → 2 ≤ z → 2 ∣ z →
    1 ≤ m → (m = 1 ∨ p-1 ≤ m) → X = p^z*m^2 →
    X=p^2 ∨ p^2*(p-1)^2 ≤ X := by
  intro p X z m hp hz hz' hm hd hx
  rcases hd with hd|hd
  · rw [hx,hd,one_pow,mul_one]
    by_cases he : z=2
    · exact Or.inl (by rw [he])
    right
    have h : p^2*(p-1)^2 ≤ p^2*p^2 :=
      Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by omega) _)
    rw [← pow_add] at h
    exact h.trans (Nat.pow_le_pow_right (by omega) (by omega))
  · right
    rw [hx]
    exact Nat.mul_le_mul (Nat.pow_le_pow_right (by omega) hz)
      (Nat.pow_le_pow_left hd _)

end F48
