module
public import PaperAudit.Relative
public section
set_option autoImplicit false
namespace F30

theorem globalCorestrictionLift : ∀ (A C B D L M N P : Type)
    [AddCommGroup A] [AddCommGroup C] [AddCommGroup B] [AddCommGroup D]
    [AddCommGroup L] [AddCommGroup M] [AddCommGroup N] [AddCommGroup P]
    (i : A →+ C) (f : C →+ B) (δ : B →+ D)
    (j : L →+ M) (g : M →+ N) (ε : N →+ P)
    (s : A →+ L) (t : C →+ M) (u : B →+ N) (v : D →+ P),
    (∀ a, f (i a) = 0) →
    (∀ b, δ b = 0 → ∃ c, f c = b) →
    (∀ m, g m = 0 → ∃ l, j l = m) →
    (∀ a, t (i a) = j (s a)) → (∀ c, g (t c) = u (f c)) →
    (∀ b, v (δ b) = ε (u b)) →
    Function.Surjective s → Function.Injective v →
    ∀ b, u b = 0 → ∃ c, t c = 0 ∧ f c = b := by
  intro A C B D L M N P _ _ _ _ _ _ _ _ i f δ j g ε s t u v hfi hδ hg hi hf hv hs hinj b hb
  have hz : δ b = 0 := hinj (by rw [hv, hb, map_zero, map_zero])
  obtain ⟨c, hc⟩ := hδ b hz
  have hm : g (t c) = 0 := by rw [hf, hc, hb]
  obtain ⟨l, hl⟩ := hg (t c) hm
  obtain ⟨a, ha⟩ := hs l
  exact ⟨c - i a, by rw [map_sub, hi, ha, hl, sub_self],
    by rw [map_sub, hc, hfi, sub_zero]⟩

theorem corestrictionKernelExact : ∀ (U A C B V L M W : Type)
    [AddCommGroup U] [AddCommGroup A] [AddCommGroup C] [AddCommGroup B]
    [AddCommGroup V] [AddCommGroup L] [AddCommGroup M] [AddCommGroup W]
    (b : U →+ A) (i : A →+ C) (f : C →+ B)
    (e : V →+ L) (j : L →+ M) (r : U →+ V)
    (s : A →+ L) (t : C →+ M) (q : V →+ W),
    Function.Injective b → Function.Injective e →
    (∀ a, i a = 0 ↔ ∃ u, b u = a) →
    (∀ c, f c = 0 ↔ ∃ a, i a = c) →
    (∀ l, j l = 0 ↔ ∃ v, e v = l) →
    (∀ u, s (b u) = e (r u)) → (∀ a, t (i a) = j (s a)) →
    Function.Surjective s → Function.Surjective q →
    (∀ v, q v = 0 ↔ ∃ u, r u = v) →
    let J : AddSubgroup C := f.ker ⊓ t.ker
    (∀ a, s a = 0 ∧ i a = 0 ↔ ∃! u, r u = 0 ∧ b u = a) ∧
    (∀ a, s a = 0 → i a ∈ J) ∧
    ∃ d : J →+ W, Function.Surjective d ∧
      (∀ (x : J) (a : A) (v : V), i a = x.val → s a = e v → d x = q v) ∧
      (∀ x : J, d x = 0 ↔ ∃ a, s a = 0 ∧ i a = x.val) := by
  intro U A C B V L M W _ _ _ _ _ _ _ _ b i f e j r s t q hb he hi hf hj hsb hti hs hq hr J
  constructor
  · intro a
    constructor
    · rintro ⟨hsa, hia⟩
      obtain ⟨u, hu⟩ := (hi a).mp hia
      have hru : r u = 0 := he (by rw [← hsb, hu, hsa, map_zero])
      exact ⟨u, ⟨hru, hu⟩, fun y hy => hb (hy.2.trans hu.symm)⟩
    · rintro ⟨u, ⟨hru, hu⟩, _⟩
      exact ⟨by rw [← hu, hsb, hru, map_zero], (hi a).mpr ⟨u, hu⟩⟩
  constructor
  · intro a ha
    exact ⟨(hf (i a)).mpr ⟨a, rfl⟩, show t (i a) = 0 by rw [hti, ha, map_zero]⟩
  let R : J → W → Prop := fun x w =>
    ∃ (a : A) (v : V), i a = x.val ∧ s a = e v ∧ q v = w
  have total (x : J) : ∃ w, R x w := by
    have hx : f x.val = 0 ∧ t x.val = 0 := x.property
    obtain ⟨a, ha⟩ := (hf x.val).mp hx.1
    have hz : j (s a) = 0 := by rw [← hti, ha, hx.2]
    obtain ⟨v, hv⟩ := (hj (s a)).mp hz
    exact ⟨q v, a, v, ha, hv.symm, rfl⟩
  have unique (x : J) (w z : W) (hw : R x w) (hz : R x z) : w = z := by
    obtain ⟨a, v, ha, hav, hv⟩ := hw
    obtain ⟨a', v', ha', hav', hv'⟩ := hz
    have hdiff : i (a - a') = 0 := by rw [map_sub, ha, ha', sub_self]
    obtain ⟨u, hu⟩ := (hi (a - a')).mp hdiff
    have hru : r u = v - v' := by
      apply he
      rw [← hsb, hu, map_sub, hav, hav', map_sub]
    have hzero := (hr (v - v')).mpr ⟨u, hru⟩
    rw [map_sub, hv, hv'] at hzero
    exact sub_eq_zero.mp hzero
  let D : J → W := fun x => Classical.choose (total x)
  have spec (x : J) : R x (D x) := Classical.choose_spec (total x)
  have hzero : D 0 = 0 := by
    apply unique 0 (D 0) 0 (spec 0)
    exact ⟨0, 0, map_zero i, (map_zero s).trans (map_zero e).symm, map_zero q⟩
  have hadd (x y : J) : D (x + y) = D x + D y := by
    apply unique (x + y) _ _ (spec (x + y))
    obtain ⟨a, v, ha, hav, hv⟩ := spec x
    obtain ⟨a', v', ha', hav', hv'⟩ := spec y
    refine ⟨a + a', v + v', ?_, ?_, ?_⟩
    · change i (a + a') = x.val + y.val
      rw [map_add, ha, ha']
    · rw [map_add, hav, hav', map_add]
    · rw [map_add, hv, hv']
  let d : J →+ W := { toFun := D, map_zero' := hzero, map_add' := hadd }
  have formula (x : J) (a : A) (v : V) (ha : i a = x.val)
      (hav : s a = e v) : d x = q v :=
    unique x (D x) (q v) (spec x) ⟨a, v, ha, hav, rfl⟩
  refine ⟨d, ?_, formula, ?_⟩
  · intro w
    obtain ⟨v, hv⟩ := hq w
    obtain ⟨a, ha⟩ := hs (e v)
    have hz : j (e v) = 0 := (hj (e v)).mpr ⟨v, rfl⟩
    have hx : i a ∈ J :=
      ⟨(hf (i a)).mpr ⟨a, rfl⟩, show t (i a) = 0 by rw [hti, ha, hz]⟩
    exact ⟨⟨i a, hx⟩, (formula ⟨i a, hx⟩ a v rfl ha).trans hv⟩
  · intro x
    constructor
    · intro hx
      obtain ⟨a, v, ha, hav, hv⟩ := spec x
      have hqv : q v = 0 := hv.trans hx
      obtain ⟨u, hu⟩ := (hr v).mp hqv
      have hbu : i (b u) = 0 := (hi (b u)).mpr ⟨u, rfl⟩
      exact ⟨a - b u, by rw [map_sub, hav, hsb, hu, sub_self],
        by rw [map_sub, ha, hbu, sub_zero]⟩
    · rintro ⟨a, hsa, ha⟩
      exact (formula x a 0 ha (hsa.trans (map_zero e).symm)).trans (map_zero q)

end F30
