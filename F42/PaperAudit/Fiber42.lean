module
public import PaperAudit.Threshold41
public import PaperAudit.Series41
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace F42

theorem mixedPolar : ∀ (K : Type) [CommRing K] (a b c d : K),
    (a+b+c+d)^4-((a+b+c)^4+(a+b+d)^4+(a+c+d)^4+(b+c+d)^4)
      +((a+b)^4+(a+c)^4+(a+d)^4+(b+c)^4+(b+d)^4+(c+d)^4)
      -(a^4+b^4+c^4+d^4)=24*(a*b*c*d) := by
  intros
  ring

theorem fourthProjection : ∀ (K I : Type) [Field K] (S : Finset I)
    (v a b c d : I → K), (let f := fun x y z w : K => ∑ i ∈ S, v i*(x*a i+y*b i+z*c i+w*d i)^4;
    (∀ x y z w, x*y*z*w=0 → f x y z w=0) →
    f 1 1 1 1=24*∑ i ∈ S, v i*(a i*b i*c i*d i)) := by
  intro K I _ S v a b c d
  dsimp only
  intro h
  have u := fun i => congrArg (fun r : K => v i*r) (mixedPolar K (a i) (b i) (c i) (d i))
  have t := Finset.sum_congr (s₁:=S) (s₂:=S) rfl (fun i _ => u i)
  simp only [mul_add,mul_sub,Finset.sum_add_distrib,Finset.sum_sub_distrib] at t
  have q0 := h 1 0 0 0 (by simp)
  have q1 := h 0 1 0 0 (by simp)
  have q2 := h 1 1 0 0 (by simp)
  have q3 := h 0 0 1 0 (by simp)
  have q4 := h 1 0 1 0 (by simp)
  have q5 := h 0 1 1 0 (by simp)
  have q6 := h 1 1 1 0 (by simp)
  have q7 := h 0 0 0 1 (by simp)
  have q8 := h 1 0 0 1 (by simp)
  have q9 := h 0 1 0 1 (by simp)
  have q10 := h 1 1 0 1 (by simp)
  have q11 := h 0 0 1 1 (by simp)
  have q12 := h 1 0 1 1 (by simp)
  have q13 := h 0 1 1 1 (by simp)
  simp only [one_mul,zero_mul,add_zero,zero_add] at q0 q1 q2 q3 q4 q5 q6 q7 q8 q9 q10 q11 q12 q13 ⊢
  simp only [q0,q1,q2,q3,q4,q5,q6,q7,q8,q9,q10,q11,q12,q13,add_zero,sub_zero] at t
  rw [t,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  ring

theorem extractFive : ∀ (K I : Type) [Field K] (S : Finset I)
    (r f : I → K) (c : K),
    (∑ i ∈ S, r i) = 0 → (∑ i ∈ S, r i*f i) = 0 →
    (∑ i ∈ S, r i*f i^2) = 0 → (∑ i ∈ S, r i*f i^3) = 0 →
    (∑ i ∈ S, r i*f i^4) = 24*c →
    (∑ i ∈ S, r i*((f i+1)*(f i+2)*(f i+3)*(f i+4))) = 24*c := by
  intro K I _ S r f c h0 h1 h2 h3 h4
  calc
    _ = ∑ i ∈ S, (r i*f i^4 + 10*(r i*f i^3) + 35*(r i*f i^2)
        + 50*(r i*f i) + 24*r i) := by
          apply Finset.sum_congr rfl
          intro i _
          ring
    _ = _ := by simp only [Finset.sum_add_distrib,← Finset.mul_sum,h0,h1,h2,h3,h4,mul_zero,add_zero]

theorem weightRecurrence : ∀ (K : Type) [CommRing K] (i : K),
    (i+1)*((i+2)*(i+3)*(i+4)*(i+5)) =
    (i+5)*((i+1)*(i+2)*(i+3)*(i+4)) := by
  intros
  ring

theorem fiberRank : ∀ (K : Type) [Field K] (a b c d m : K),
    a ≠ 0 → b ≠ 0 → c ≠ 0 → d ≠ 0 →
    (a*b*c*d*m ≠ 0 ↔ m ≠ 0) := by
  intro K _ a b c d m ha hb hc hd
  simp [ha,hb,hc,hd]

end F42
