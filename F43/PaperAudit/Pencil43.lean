module
public import PaperAudit.Cyclic42
public section
open Filter Topology
set_option autoImplicit false
set_option exponentiation.threshold 6500
set_option maxHeartbeats 5000000
namespace F43

theorem slopeExpansion : ∀ (k I : Type) [Field k] (G : Finset I) (h x y : I → k)
    (t : k), (∑ i ∈ G, h i * x i ^ 4) = 0 → (∑ i ∈ G, h i * y i ^ 4) = 0 →
    (∑ i ∈ G, h i * (x i + t*y i)^4) =
    t*(4*(∑ i ∈ G, h i*x i^3*y i) + t*(6*(∑ i ∈ G, h i*x i^2*y i^2)
      + t*(4*(∑ i ∈ G, h i*x i*y i^3)))) := by
  intro k I _ G h x y t a b
  calc
    _ = ∑ i ∈ G, (h i*x i^4+t^4*(h i*y i^4)+
        t*(4*(h i*x i^3*y i)+t*(6*(h i*x i^2*y i^2)+t*(4*(h i*x i*y i^3))))) := by
          apply Finset.sum_congr rfl
          intro i _
          ring
    _ = _ := by simp only [Finset.sum_add_distrib, ← Finset.mul_sum, a, b, mul_zero, zero_add]

theorem threeTests : ∀ (k : Type) [Field k] (a b c : k), (2:k) ≠ 0 → (3:k) ≠ 0 →
    (a+b+c = 0 ∧ a-b+c = 0 ∧ a+2*b+4*c = 0 ↔ a=0 ∧ b=0 ∧ c=0) := by
  intro k _ a b c two three
  constructor
  · rintro ⟨x,y,z⟩
    have hb : b=0 := (mul_eq_zero.mp (show 2*b=0 by linear_combination x-y)).resolve_left two
    have hc : c=0 := (mul_eq_zero.mp (show 3*c=0 by linear_combination z-x-hb)).resolve_left three
    exact ⟨by linear_combination x-hb-hc,hb,hc⟩
  · rintro ⟨rfl,rfl,rfl⟩
    simp

theorem atMostTwo : ∀ (k : Type) [Field k] (a b c x y z : k),
    x ≠ y → y ≠ z → x ≠ z → a+x*(b+x*c)=0 →
    a+y*(b+y*c)=0 → a+z*(b+z*c)=0 → a=0 ∧ b=0 ∧ c=0 := by
  intro k _ a b c x y z xy yz xz A B C
  have u : b+(x+y)*c=0 := (mul_eq_zero.mp (show (x-y)*(b+(x+y)*c)=0 by
    linear_combination A-B)).resolve_left (sub_ne_zero.mpr xy)
  have v : b+(y+z)*c=0 := (mul_eq_zero.mp (show (y-z)*(b+(y+z)*c)=0 by
    linear_combination B-C)).resolve_left (sub_ne_zero.mpr yz)
  have w : c=0 := (mul_eq_zero.mp (show (x-z)*c=0 by
    linear_combination u-v)).resolve_left (sub_ne_zero.mpr xz)
  rw [w,mul_zero,add_zero] at u
  rw [u,w,mul_zero,add_zero,mul_zero,add_zero] at A
  exact ⟨A,u,w⟩

theorem saturatedPencil : ∀ (s t v h : ℕ), 4 ≤ s → t ≤ 2 →
    2*v = 4+h → 2*(s-t) ≤ h → v=4 → s=4 ∧ t=2 ∧ h=4 := by
  intros
  omega

theorem fourthTaylor : ∀ (k I : Type) [Field k] (G : Finset I) (h x : I → k),
    (∑ i ∈ G, h i*x i) = 0 → (∑ i ∈ G, h i*x i^2) = 0 → (∑ i ∈ G, h i*x i^3) = 0 →
    (∑ i ∈ G, h i*(x i*(x i-1)*(x i-2)*(x i-3))) = (∑ i ∈ G, h i*x i^4) := by
  intro k I _ G h x a b c
  calc
    _ = ∑ i ∈ G, (h i*x i^4 - 6*(h i*x i^3) + 11*(h i*x i^2) - 6*(h i*x i)) := by
      apply Finset.sum_congr rfl
      intro i _
      ring
    _ = _ := by simp only [Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum,
      a,b,c,mul_zero,sub_zero,add_zero]

end F43
