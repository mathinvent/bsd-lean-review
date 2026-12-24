module
public import PaperAudit.Hardy44
public import PaperAudit.Pair44
public import PaperAudit.Mass44
public import PaperAudit.Incidence44
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace F45

theorem torusCut : ∀ (G : Type) [AddCommGroup G] (A : AddSubgroup G)
    (p m a b : ℤ) (T : G), a*m + b*p = 1 → m • T ∈ A →
    (∀ x : G, p • x ∈ A → ∃ y ∈ A, p • y = p • x) →
    ((∃ x : G, p • x = T) ↔ ∃ y ∈ A, p • y = m • T) := by
  intro G _ A p m a b T bez mem sat
  constructor
  · rintro ⟨x,h⟩
    have h' : p • (m • x) = m • T := by rw [smul_comm p m, h]
    rw [← h'] at mem ⊢
    exact sat _ mem
  · rintro ⟨y,_,hy⟩
    refine ⟨a • y + b • T, ?_⟩
    rw [smul_add, smul_comm p a, smul_comm p b, hy, ← mul_smul, ← mul_smul,
      ← add_smul, bez, one_smul]

theorem liftTest : ∀ (G H : Type) [AddCommGroup G] [AddCommGroup H]
    (π : G →+ H) (p : ℕ) (T R : G),
    (∀ y : H, p • y = 0 → ∃ z : G, π z = y ∧ p • z = 0) →
    π T = p • π R →
    ((∃ g : G, p • g = T) ↔ ∃ u : G, π u = 0 ∧ p • u = T - p • R) := by
  intro G H _ _ π p T R lift h
  constructor
  · rintro ⟨g,hg⟩
    obtain ⟨z,hz,kz⟩ := lift (π (g-R)) (by rw [← map_nsmul, smul_sub, hg, map_sub,
      map_nsmul,h,sub_self])
    exact ⟨g-R-z,by rw [map_sub,hz,sub_self],by rw [smul_sub,kz,sub_zero,smul_sub,hg]⟩
  · rintro ⟨u,_,hu⟩
    exact ⟨u+R,by rw [smul_add,hu,sub_add_cancel]⟩

theorem pointPlane : ∀ (k : Type) [Field k] (a x y : k), a ≠ 0 →
    (∀ u v : k, a * (x*v-y*u) = 0) → x=0 ∧ y=0 := by
  intro k _ a x y h test
  constructor
  · simpa using (mul_eq_zero.mp (test 0 1)).resolve_left h
  · simpa using (mul_eq_zero.mp (test 1 0)).resolve_left h

theorem selectedPair : ∀ (s e : ℕ) (test nonsing : Prop), s = 4 + e →
    (test → s ≤ 4) → (s = 4 → nonsing) →
    (s = 4 → nonsing → test) → (test ↔ e = 0) := by
  intro s e test non hs bound plane hit
  constructor
  · intro h
    have := bound h
    omega
  · intro h
    have hs' : s=4 := by omega
    exact hit hs' (plane hs')

theorem blockReduction : ∀ (A B : Type) [AddCommGroup A] [AddCommGroup B]
    (l : B →+ A) (r : A →+ B) (d : B →+ B),
    (∀ x y, x + l y = 0 → r x + d y = 0 → x = 0 ∧ y = 0) ↔
    (∀ y, d y - r (l y) = 0 → y = 0) := by
  intro A B _ _ l r d
  constructor
  · intro h y e
    exact (h (-(l y)) y (neg_add_cancel _) (by rw [map_neg,add_comm,← sub_eq_add_neg,e])).2
  · intro h x y e f
    have hx : x = -l y := eq_neg_of_add_eq_zero_left e
    rw [hx,map_neg,add_comm,← sub_eq_add_neg] at f
    have hy := h y f
    exact ⟨by rw [hx,hy,map_zero,neg_zero],hy⟩

theorem couplingFailure : ∀ (k : Type) [Field k] (a b : k),
    ((∀ x y : k, x+a*y=0 → b*x+y=0 → x=0 ∧ y=0) ↔ 1-a*b≠0) := by
  intro k _ a b
  constructor
  · intro h e
    exact one_ne_zero (h (-a) 1 (by ring) (by linear_combination e)).2
  · intro e x y h g
    have z : (1-a*b)*y=0 := by linear_combination g-b*h
    have hy := (mul_eq_zero.mp z).resolve_left e
    exact ⟨by simpa [hy] using h,hy⟩

theorem crtPrime : ∀ (p n M : ℕ), p ∣ M →
    (p ∣ Nat.gcd n M ↔ p ∣ n) := by
  intro p n M h
  exact ⟨fun t => dvd_trans t (Nat.gcd_dvd_left _ _),fun t => Nat.dvd_gcd t h⟩

theorem twoPowers : ∀ (k : Type) [Field k] (c h u v : k),
    u = -2*c^3+3*c*h → v = -3*c^4+6*c^2*h →
    v-2*c*u=c^4 ∧ ((u=0 ∧ v=0) ↔ c=0) := by
  intro k _ c h u v hu hv
  have e : v-2*c*u=c^4 := by rw [hu,hv]; ring
  refine ⟨e, ?_⟩
  constructor
  · rintro ⟨a,b⟩
    simpa [a,b] using e.symm
  · intro a
    simp [hu,hv,a]

theorem nonsquareCut : ∀ (k : Type) [Field k] (x y r : k),
    (∀ a : k, a^2 ≠ r) → (x^2-r*y^2=0 ↔ x=0 ∧ y=0) := by
  intro k _ x y r h
  constructor
  · intro e
    have b : y=0 := by
      by_contra hy
      exact h (x/y) (by rw [div_pow,div_eq_iff (pow_ne_zero 2 hy)]; exact sub_eq_zero.mp e)
    exact ⟨by simpa [b] using e,b⟩
  · rintro ⟨rfl,rfl⟩
    ring

end F45
