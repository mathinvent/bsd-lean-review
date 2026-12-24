module
public import PaperAudit.Cyclic42
public section
open Filter Topology
set_option autoImplicit false
set_option exponentiation.threshold 6500
set_option maxHeartbeats 5000000
namespace F43

theorem primeDescent : ∀ (k I : Type) [Field k] [Fintype I] (S : Finset I) (h x : I → k)
    (σ : k →+* k) (u : I ≃ I) (b : k) (e : k), S=Finset.univ →
    (∀ i, σ (h i) = h (u i)) → (∀ i, σ (x i)=e*x (u i)+b) → e^4=1 →
    (∑ i ∈ S, h i)=0 → (∑ i ∈ S, h i*x i)=0 →
    (∑ i ∈ S, h i*x i^2)=0 → (∑ i ∈ S, h i*x i^3)=0 →
    σ (∑ i ∈ S, h i*x i^4)=∑ i ∈ S, h i*x i^4 := by
  intro k I _ _ S h x σ u b e hs hu hx he z0 z1 z2 z3
  subst S
  simp only [map_sum,map_mul,map_pow,hu,hx]
  rw [Equiv.sum_comp u (fun i => h i*(e*x i+b)^4)]
  calc
    _ = ∑ i, (e^4*(h i*x i^4)+(4*e^3*b)*(h i*x i^3)+
       (6*e^2*b^2)*(h i*x i^2)+(4*e*b^3)*(h i*x i)+b^4*h i) := by
         apply Finset.sum_congr rfl
         intro i _
         ring
    _ = _ := by simp only [Finset.sum_add_distrib,← Finset.mul_sum, he,z0,z1,z2,z3,
      mul_zero,add_zero,one_mul]

theorem discriminantControl : ∀ (k : Type) [Field k] (a b c t : k),
    a+t*(b+t*c)=0 → (2*c*t+b)^2=b^2-4*a*c := by
  intro k _ a b c t h
  linear_combination 4*c*h

theorem supportGap : ∀ (s m v c : ℕ), 4+2*c=s → s ≤ v → m=4 → c≠0 → m+2 ≤ v := by
  intros
  omega

theorem errorSplit : ∀ (k : Type) [CommRing k] (p : k) (a b c d e w z : k),
    a=p^5*w → b=p^4*z → c=p^3*d →
    a+p*b+p^2*c+p^4*e=p^4*(e+p*(w+z+d)) := by
  rintro k _ p a b c d e w z rfl rfl rfl
  ring

end F43
