module
public import PaperAudit.Transport
public section
set_option autoImplicit false
namespace F30

theorem restrictionMiddle : ∀ (B C : Type) [AddCommGroup B] [AddCommGroup C]
    (u : B →+ C) (N : C →+ B) (q : ℕ),
    (∀ b, N (u b) = q • b) →
    (∀ x, (∃ b, N x = q • b) ↔ ∃ y b, N y = 0 ∧ x = y + u b) ∧
    (∀ b, N (u b) = 0 ↔ q • b = 0) := by
  intro B C _ _ u N q h
  refine ⟨?_, fun b => by rw [h]⟩
  intro x
  constructor
  · rintro ⟨b,hb⟩
    exact ⟨x-u b,b, by rw [map_sub,h,hb,sub_self], by rw [sub_add_cancel]⟩
  · rintro ⟨y,b,hy,rfl⟩
    exact ⟨b,by rw [map_add,hy,h,zero_add]⟩

theorem firstLayerVanishing : ∀ (B C : Type) [AddCommGroup B] [AddCommGroup C]
    (u : B →+ C) (N : C →+ B) (p : ℕ),
    (∀ b, N (u b) = p • b) → Function.Injective u →
    (∀ y, N y = 0 → p • y = 0 → y = 0) →
    (∀ b : B, p • b = 0 → b = 0) ∧ (∀ c : C, p • c = 0 → c = 0) := by
  intro B C _ _ u N p h hu hN
  have he : ∀ b : B, p • b = 0 → b = 0 := by
    intro b hb
    apply hu
    rw [map_zero]
    exact hN (u b) ((h b).trans hb) (by rw [← map_nsmul,hb,map_zero])
  exact ⟨he,fun c hc => hN c (he (N c) (by rw [← map_nsmul,hc,map_zero])) hc⟩

theorem corankAdjustment : ∀ (p t r u v a x j : ℕ),
    0 < v → u = p^(t*r)*v → j = u*a → x = a*v → j=x*p^(t*r) := by
  intro p t r u v a x j _ h hj hx
  rw [hj,h,hx]
  ring

end F30
