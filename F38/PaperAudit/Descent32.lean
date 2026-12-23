module
public import PaperAudit.Bridge
public section
set_option autoImplicit false
namespace F32

theorem normIntersection : ∀ (B C I : Type) [AddCommGroup B] [AddCommGroup C]
    (N : B →+ C) (g : I → B →+ B) (R : B),
    (∃ z, N z = 0 ∧ ∀ i, g i z - z = g i R - R) ↔
    (∃ b, N b = N R ∧ ∀ i, g i b = b) := by
  intro B C I _ _ N g R
  constructor
  · rintro ⟨z, hz, h⟩
    refine ⟨R-z, by rw [map_sub,hz,sub_zero],fun i => ?_⟩
    rw [map_sub]
    have H := h i
    rw [show g i R = g i z - z + R from sub_eq_iff_eq_add.mp H.symm]
    abel
  · rintro ⟨b,hb,h⟩
    refine ⟨R-b,by rw [map_sub,hb,sub_self],fun i => ?_⟩
    rw [map_sub,h]
    abel

theorem transverse : ∀ (X V K : Type) [Zero V] [Zero K] (loc : X → V)
    (off : X → Prop) (U W : V → Prop) (pair : V → V → K),
    U 0 → W 0 → (∀ v, U v → W v → v = 0) →
    (∀ v, (∀ u, U u → pair v u = 0) → U v) →
    (∀ u, U u → ∃ y, off y ∧ loc y = u) →
    (∀ x y, off x → off y → W (loc x) → U (loc y) → pair (loc x) (loc y) = 0) →
    ∀ x, (off x ∧ W (loc x)) ↔ ((off x ∧ U (loc x)) ∧ loc x = 0) := by
  intro X V K _ _ loc off U W pair _ w0 ht ha hs hr x
  constructor
  · rintro ⟨hx,hw⟩
    have hu : U (loc x) := by
      apply ha
      intro u h
      obtain ⟨y,hy,rfl⟩ := hs u h
      exact hr x y hx hy hw h
    exact ⟨⟨hx,hu⟩,ht _ hu hw⟩
  · rintro ⟨⟨hx,_⟩,he⟩
    exact ⟨hx,he.symm ▸ w0⟩

theorem strictQuotient : ∀ (S U X : Type) [AddCommGroup S] [AddCommGroup U] [AddCommGroup X]
    (loc : S →+ U) (proj : S →+ X), Function.Surjective proj →
    (∀ u, ∃ s, proj s = 0 ∧ loc s = u) →
    (∀ s, proj s = 0 → loc s = 0 → s = 0) →
    (∀ x, ∃! s, loc s = 0 ∧ proj s = x) := by
  intro S U X _ _ _ loc proj hs hl hi x
  obtain ⟨a,rfl⟩ := hs x
  obtain ⟨b,hb,he⟩ := hl (loc a)
  refine ⟨a-b,⟨by rw [map_sub,he,sub_self],by rw [map_sub,hb,sub_zero]⟩,?_⟩
  rintro c ⟨hc,h⟩
  apply sub_eq_zero.mp
  apply hi
  · rw [map_sub,map_sub,hb,sub_zero,h,sub_self]
  · rw [map_sub,map_sub,he,sub_self,hc,sub_self]

theorem nilKernel : ∀ (X : Type) [AddCommGroup X] (T : X →+ X),
    (∀ x, T x = 0 → x = 0) → ∀ n x, T^[n] x = 0 → x = 0 := by
  intro X _ T ht n
  induction n with
  | zero => exact fun _ h => h
  | succ n ih =>
    intro x h
    rw [Function.iterate_succ_apply'] at h
    exact ih x (ht _ h)

theorem selectedMinimum : ∀ (I : Type) (v r rho : I → ℕ) (s : ℕ),
    (∀ i, s+r i ≤ v i+rho i) → (∀ i, rho i ≤ r i) →
    (∃ i, r i = s ∧ v i = r i) → (∀ i, s ≤ v i) ∧ ∃ i, v i = s := by
  intro I v r rho s h d a
  obtain ⟨j,u,w⟩ := a
  exact ⟨fun i => by have hx := h i; have hy := d i; omega, j, w.trans u⟩

theorem towerStep : ∀ (A B : Type) [AddCommGroup A] [AddCommGroup B]
    (i : A →+ B) (N : B →+ A) (p : ℕ), Function.Injective i →
    Function.Surjective N → (∀ b, i (N b) = p • b) →
    (∀ b, N b = 0 ↔ p • b = 0) ∧ (∀ a, ∃ b, p • b = i a) := by
  intro A B _ _ i N p hi hn h
  constructor
  · intro b
    rw [← h]
    exact ⟨fun e => by rw [e,map_zero], fun e => hi (e.trans (map_zero i).symm)⟩
  · intro a
    obtain ⟨b,rfl⟩ := hn a
    exact ⟨b,(h b).symm⟩

theorem adjacentNorm : ∀ (B : Type) [AddCommGroup B] (p k : ℕ) (x y : B),
    p • y = 0 → p • x + (p*k) • y = p • x := by
  intro B _ p k x y hy
  rw [Nat.mul_comm, mul_smul,hy,smul_zero,add_zero]

theorem gap32 : ∀ h : ℕ, h = 1 ∨ 1019 ≤ h → h^2 = 1 ∨ 1038361 ≤ h^2 := by
  intro h hh
  rcases hh with rfl|h
  · exact Or.inl rfl
  · exact Or.inr (Nat.pow_le_pow_left h 2)

end F32
