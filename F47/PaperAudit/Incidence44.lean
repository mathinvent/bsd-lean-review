module
public import PaperAudit.Minimum43
public import PaperAudit.Pencil43
public section
open Filter Topology
set_option autoImplicit false
set_option exponentiation.threshold 6500
set_option maxHeartbeats 5000000
namespace F44

theorem commutator : ∀ (k : Type) [Field k] (G : Type) [Group G]
    (u v : G → k) (r : G → k),
    (∀ g h, r (g*h) = r g + r h - u g * v h) →
    (∀ x y, u (x*y*(y*x)⁻¹) = 0) →
    ∀ x y, r (x*y*(y*x)⁻¹) = u y * v x - u x * v y := by
  intro k _ G _ u v r h z x y
  have f := h (x*y*(y*x)⁻¹) (y*x)
  rw [z,zero_mul,sub_zero,inv_mul_cancel_right,h x y,h y x] at f
  linear_combination -f

theorem doubledShift : ∀ (k : Type) [Field k] (base offset scale : k),
    (2:k) ≠ 0 → scale ≠ 0 →
    Function.Bijective (fun x : k => scale*(base+2*x)+offset) := by
  intro k _ base offset scale two nz
  constructor
  · intro x y h
    exact mul_left_cancel₀ two (add_left_cancel
      (mul_left_cancel₀ nz (add_right_cancel h)))
  · intro y
    refine ⟨((y-offset)/scale-base)/2,?_⟩
    dsimp
    field_simp
    ring

theorem atMostOne : ∀ (k : Type) [Field k] (a b x y : k),
    x ≠ y → a+b*x=0 → a+b*y=0 → a=0 ∧ b=0 := by
  intro k _ a b x y ne h g
  have z := (mul_eq_zero.mp (show b*(x-y)=0 by linear_combination h-g)).resolve_right
    (sub_ne_zero.mpr ne)
  rw [z,zero_mul,add_zero] at h
  exact ⟨h,z⟩

theorem twoTests : ∀ (k : Type) [Field k] (a b : k) (pass : k → Prop),
    (1:k) ≠ -1 → (∀ t, t ≠ 0 → (pass t ↔ a+b*t≠0)) →
    ((∃ t, t ≠ 0 ∧ pass t) ↔ pass 1 ∨ pass (-1)) := by
  intro k _ a b pass one h
  constructor
  · rintro ⟨t,nt,v⟩
    by_contra u
    have x : a+b*1=0 := by
      by_contra ne
      exact u (Or.inl ((h 1 one_ne_zero).mpr ne))
    have y : a+b*(-1)=0 := by
      by_contra ne
      exact u (Or.inr ((h (-1) (neg_ne_zero.mpr one_ne_zero)).mpr ne))
    obtain ⟨rfl,rfl⟩ := atMostOne k a b 1 (-1) one x y
    exact (h t nt).mp v (by ring)
  · rintro (u|u)
    · exact ⟨1,one_ne_zero,u⟩
    · exact ⟨-1,neg_ne_zero.mpr one_ne_zero,u⟩

theorem radicalCut : ∀ (k W : Type) [Field k] [AddCommGroup W] [Module k W]
    (B : W →ₗ[k] W →ₗ[k] k) (L : W →ₗ[k] k) (P : W),
    P ≠ 0 → (∀ x, B x P=0) → (∀ x, (∀ y, B x y=0) ↔ ∃ c : k, x=c • P) →
    ((∀ x, L x=0 → (∀ y, L y=0 → B x y=0) → x=0) ↔ L P≠0) := by
  intro k W _ _ _ B L P ne right rad
  constructor
  · intro good z
    exact ne (good P z (fun y _ => (rad P).mpr ⟨1,by simp⟩ y))
  · intro h x hx restricted
    have kill : ∀ y, B x y=0 := by
      intro y
      have z : L (y - (L y / L P) • P) = 0 := by
        rw [map_sub,map_smul,smul_eq_mul,div_mul_cancel₀ _ h,sub_self]
      have t := restricted _ z
      rw [map_sub,map_smul,right,smul_zero,sub_zero] at t
      exact t
    obtain ⟨c,rfl⟩ := (rad x).mp kill
    rw [map_smul,smul_eq_mul] at hx
    rw [(mul_eq_zero.mp hx).resolve_right h,zero_smul]

theorem projectiveDiscriminant : ∀ (k : Type) [Field k] (A B C a b : k),
    (∀ x y, A*x^2+B*x*y+C*y^2=0 ↔ a*x+b*y=0) →
    B^2=4*A*C := by
  intro k _ A B C a b h
  by_cases ha : a=0
  · have hA : A=0 := by simpa using (h 1 0).mpr (by simp [ha])
    subst A
    by_cases hB : B=0
    · simp [hB]
    have hb : b=0 := by
      have z : (0:k)*(-C/B)^2+B*(-C/B)*1+C*1^2=0 := by
        field_simp
        ring
      simpa [ha] using (h (-C/B) 1).mp z
    have hc : C=0 := by simpa using (h 0 1).mpr (by simp [hb])
    have hh := (h 1 1).mpr (by simp [ha,hb])
    simp [hc] at hh
    exact (hB hh).elim
  have hA : A≠0 := by
    intro z
    exact ha (by simpa using (h 1 0).mp (by simp [z]))
  let r := -b/a
  have hr : a*r+b=0 := by dsimp [r]; field_simp; ring
  have root : A*r^2+B*r+C=0 := by simpa using (h r 1).mpr (by simpa using hr)
  let t := -B/A-r
  have e : A*t+B+A*r=0 := by dsimp [t]; field_simp; ring
  have other : A*t^2+B*t+C=0 := by linear_combination root + (t-r)*e
  have ht : a*t+b=0 := by simpa using (h t 1).mp (by simpa using other)
  have tr : t=r := mul_left_cancel₀ ha (add_right_cancel (ht.trans hr.symm))
  rw [tr] at e
  linear_combination (B+2*A*r)*e - 4*A*root

theorem momentIdentity : ∀ (k : Type) [Field k] (x y z a b : k),
    (∀ u v, (4*x)*u^2+(6*y)*u*v+(4*z)*v^2=0 ↔ a*u+b*v=0) →
    36*y^2=64*x*z := by
  intro k _ x y z a b h
  linear_combination projectiveDiscriminant k (4*x) (6*y) (4*z) a b h

theorem depthWeight : ∀ (p s v h ν : ℕ), 2 ≤ s →
    2*v=2*(p+1)+h → 2*(s-2)+2*ν ≤ h → (ν=0 → h=2*(s-2)) →
    p+s-1+ν ≤ v ∧ (v=p+s-1 ↔ ν=0) := by
  intros
  omega

theorem truncatedStability : ∀ (u v b : ℕ), min u b=min v b → u<b → v=u := by
  intros
  omega

theorem densityPartition : ∀ (p : ℚ), 0 < p →
    1/p^2+2*(p-1)/p^2+(p-1)^2/p^2=1 := by
  intro p hp
  field_simp
  ring

end F44
