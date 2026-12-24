module
public import PaperAudit.Kernel
public section
set_option autoImplicit false
namespace F31

theorem primitiveLocalCocycles : ∀ (A I : Type) [AddCommGroup A]
    (s : I → A →+ A) (F G : A →+ A),
    (∀ i x, F (s i x) = s i (F x)) →
    (∀ i x, G (s i x) = s i (G x)) →
    (∀ x, G (F x) = F (G x)) →
    (∀ y, G y = 0 → (∀ i, s i y = y) → ∃ c, F c = y ∧ ∀ i, s i c = c) →
    (∀ y, F y = 0 → (∀ i, s i y = y) → ∃ c, G c = y ∧ ∀ i, s i c = c) →
    ∀ k : I → A,
    (∃ x, G x = 0 ∧ (∀ i, s i (F x) = F x) ∧ ∀ i, s i x = k i + x) ↔
    (∃ x, F x = 0 ∧ (∀ i, s i (G x) = G x) ∧ ∀ i, s i x = k i + x) := by
  intro A I _ s F G hF hG hcomm liftF liftG k
  constructor
  · rintro ⟨x,hx,hfix,hk⟩
    obtain ⟨c,hc,hs⟩ := liftF (F x) (by rw [hcomm,hx,map_zero]) hfix
    refine ⟨x-c, by rw [map_sub,hc,sub_self], ?_, ?_⟩
    · intro i
      rw [map_sub,hx,zero_sub,map_neg,← hG,hs]
    · intro i
      rw [map_sub,hs,hk,sub_eq_add_neg,sub_eq_add_neg,add_assoc]
  · rintro ⟨x,hx,hfix,hk⟩
    obtain ⟨c,hc,hs⟩ := liftG (G x) (by rw [← hcomm,hx,map_zero]) hfix
    refine ⟨x-c, by rw [map_sub,hc,sub_self], ?_, ?_⟩
    · intro i
      rw [map_sub,hx,zero_sub,map_neg,← hF,hs]
    · intro i
      rw [map_sub,hs,hk,sub_eq_add_neg,sub_eq_add_neg,add_assoc]

theorem primitiveComplementaryImages : ∀ (B C A : Type)
    [AddCommGroup B] [AddCommGroup C] [AddCommGroup A]
    (i : B →+ A) (j : C →+ A) (f : A →+ C) (g : A →+ B)
    (F G : A →+ A),
    Function.Injective j → Function.Surjective g →
    (∀ a, f a = 0 ↔ ∃ b, i b = a) →
    (∀ a, F a = j (f a)) → (∀ a, G a = i (g a)) →
    (∀ a, F a = 0 ↔ ∃ b, i b = a) ∧
    (∀ a, F a = 0 ↔ ∃ z, G z = a) := by
  intro B C A _ _ _ i j f g F G hj hg hex hF hG
  have he : ∀ a, F a = 0 ↔ ∃ b, i b = a := by
    intro a
    rw [← hex,hF]
    exact ⟨fun h => hj (h.trans (map_zero j).symm),
      fun h => by rw [h,map_zero]⟩
  refine ⟨he, ?_⟩
  intro a
  rw [he]
  constructor
  · rintro ⟨b,hb⟩
    obtain ⟨z,hz⟩ := hg b
    exact ⟨z,by rw [hG,hz,hb]⟩
  · rintro ⟨z,hz⟩
    exact ⟨g z,(hG z).symm.trans hz⟩

theorem primitiveHighStageControl : ∀ (D : Type) [AddCommGroup D] (p : ℕ)
    (M : Finset ℕ → D → Prop) (F : Finset ℕ → D →+ D),
    (∀ x, ∃ H, M H x) →
    (∀ S H : Finset ℕ, S ⊆ H → ∀ x, M S x → M H x) →
    (∀ S H : Finset ℕ, S ⊆ H → ∀ x, M H x → (F S x = 0 ↔ M S x)) →
    (∀ S R : Finset ℕ, Disjoint S R → ∀ x, M R x →
      ∃ y, M (S ∪ R) y ∧ F S y = x) →
    (∀ x : D, ∃ t : ℕ, (p^t) • x = 0) →
    (∀ (S H : Finset ℕ) (t : ℕ), ∃ R, Disjoint S R ∧
      ∀ x, M H x → F R x = (p^t) • x) →
    (∀ S x, F S x = 0 ↔ M S x) ∧
    (∀ (S : Finset ℕ) x, ∃ R, Disjoint S R ∧ M R x) ∧
    ∀ S, Function.Surjective (F S) := by
  intro D _ p M F cover mono control lift tors high
  have hker : ∀ S x, F S x = 0 ↔ M S x := by
    intro S x
    obtain ⟨H,hx⟩ := cover x
    have hS : S ⊆ S ∪ H := by
      intro a ha
      exact Finset.mem_union.mpr (Or.inl ha)
    have hH : H ⊆ S ∪ H := by
      intro a ha
      exact Finset.mem_union.mpr (Or.inr ha)
    exact control S (S ∪ H) hS x (mono H (S ∪ H) hH x hx)
  have hfar : ∀ (S : Finset ℕ) x, ∃ R, Disjoint S R ∧ M R x := by
    intro S x
    obtain ⟨H,hx⟩ := cover x
    obtain ⟨t,ht⟩ := tors x
    obtain ⟨R,hR,he⟩ := high S H t
    exact ⟨R,hR,(hker R x).mp ((he x hx).trans ht)⟩
  refine ⟨hker,hfar,?_⟩
  intro S x
  obtain ⟨R,hR,hx⟩ := hfar S x
  obtain ⟨y,_,hy⟩ := lift S R hR x hx
  exact ⟨y,hy⟩

theorem sharpSeparatedDescent : ∀ (W B : Type) [AddCommGroup W] [AddCommGroup B]
    (q : W →+ B) (T F : W →+ W) (p : ℕ) (P : ℕ → W → Prop),
    (∀ w, q w = 0 ↔ ∃ y, T y = w) →
    (∀ w, q (F w) = p • q w) →
    (∀ b : B, p • b = 0 → b = 0) →
    (∀ w, ∃ z, F z = T w) →
    (∀ w, P 0 w) →
    (∀ n w, P n w → P (n+1) (F w)) →
    (∀ w, (∀ n, P n w) → w = 0) →
    (∀ w, T w = 0) ∧ Function.Injective q ∧ (∀ w, F w = p • w) := by
  intro W B _ _ q T F p P hker hF hp hsharp hzero hstep hsep
  have hdiv : ∀ w, ∃ y, F (T y) = T w := by
    intro w
    obtain ⟨z,hz⟩ := hsharp w
    have hq : q z = 0 := by
      apply hp
      rw [← hF,hz]
      exact (hker (T w)).mpr ⟨w,rfl⟩
    obtain ⟨y,hy⟩ := (hker z).mp hq
    exact ⟨y,by rw [hy,hz]⟩
  have hall : ∀ n w, P n (T w) := by
    intro n
    induction n with
    | zero => exact fun w => hzero (T w)
    | succ n ih =>
      intro w
      obtain ⟨y,hy⟩ := hdiv w
      rw [← hy]
      exact hstep n (T y) (ih y)
  have ht : ∀ w, T w = 0 := fun w => hsep (T w) (fun n => hall n w)
  have hi : Function.Injective q := by
    intro x y hxy
    have h : q (x-y) = 0 := by rw [map_sub,hxy,sub_self]
    obtain ⟨z,hz⟩ := (hker (x-y)).mp h
    exact sub_eq_zero.mp (hz.symm.trans (ht z))
  exact ⟨ht,hi,fun w => hi (by rw [hF,map_nsmul])⟩

theorem primitiveDualFactor : ∀ (D B : Type) [AddCommGroup D] [AddCommGroup B]
    (F : D →+ D), Function.Surjective F →
    (∀ a b : D →+ B, (∀ x, a (F x) = b (F x)) → a = b) ∧
    (∀ a : D →+ B, (∀ x, F x = 0 → a x = 0) ↔
      ∃! b : D →+ B, ∀ x, b (F x) = a x) := by
  intro D B _ _ F sur
  have hinj : ∀ a b : D →+ B, (∀ x, a (F x) = b (F x)) → a = b := by
    intro a b hab
    ext y
    obtain ⟨x,hx⟩ := sur y
    rw [← hx,hab]
  refine ⟨hinj,?_⟩
  intro a
  constructor
  · intro ha
    let r : D → D := fun y => Classical.choose (sur y)
    have hr : ∀ y, F (r y) = y := fun y => Classical.choose_spec (sur y)
    have same : ∀ x y, F x = F y → a x = a y := by
      intro x y hxy
      have h := ha (x-y) (by rw [map_sub,hxy,sub_self])
      rw [map_sub] at h
      exact sub_eq_zero.mp h
    have hadd : ∀ x y, a (r (x+y)) = a (r x) + a (r y) := by
      intro x y
      rw [← map_add]
      exact same _ _ (by rw [hr,map_add,hr,hr])
    let b : D →+ B :=
      { toFun := fun y => a (r y)
        map_zero' := ha (r 0) (hr 0)
        map_add' := hadd }
    have hb : ∀ x, b (F x) = a x := fun x => same (r (F x)) x (hr (F x))
    exact ⟨b,hb,fun c hc => hinj c b (fun x => (hc x).trans (hb x).symm)⟩
  · rintro ⟨b,hb,_⟩ x hx
    rw [← hb,hx,map_zero]

end F31
