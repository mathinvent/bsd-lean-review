module
public import PaperAudit.Grid35
public section
set_option autoImplicit false
set_option maxHeartbeats 1500000
namespace F36

theorem squareSum : ∀ (I : Finset ℕ) (v w : ℕ → ℝ),
    (∑ i ∈ I, ∑ j ∈ I, (v i*v j+w i*w j)) =
    (∑ i ∈ I, v i)^2 + (∑ i ∈ I, w i)^2 := by
  intro I v w
  simp only [sq,Finset.sum_mul_sum,Finset.sum_add_distrib]

theorem mass : ∀ (t : ℝ), -1 ≤ t → t ≤ 1 →
    let f := (t-1/2)*(1+t)
    let s := max f 0
    let w := s+2*max (-f) 0
    (if 1/2 < t then w else 0) = s ∧
    3*s-w = t+(2*t^2-1) ∧
    1+(4*t^3-3*t) ≤ 6*w ∧ 0 ≤ w := by
  intro t l r f s w
  have a : 0 ≤ 1+t := by linarith
  have q : 1+(4*t^3-3*t) = 2*(2*t-1)*f := by unfold f; ring
  by_cases c : 1/2 < t
  · have h : 0 ≤ f := mul_nonneg (by linarith) a
    simp only [ite_eq_left c,w,s,max_eq_left h,max_eq_right (neg_nonpos.mpr h)]
    refine ⟨by ring,by unfold f; ring,?_,by linarith⟩
    rw [q]
    nlinarith
  · have h : f ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (by linarith) a
    simp only [ite_eq_right c,w,s,max_eq_right h,max_eq_left (neg_nonneg.mpr h)]
    refine ⟨trivial,by unfold f; ring,?_,by linarith⟩
    rw [q]
    nlinarith

theorem gram : ∀ (I : Finset ℕ) (t : ℕ → ℕ → ℝ) (v w : ℕ → ℝ),
    (∀ i ∈ I, ∀ j ∈ I, t i j = v i*v j+w i*w j) →
    0 ≤ ∑ i ∈ I, ∑ j ∈ I, t i j := by
  intro I t v w h
  have e : (∑ i ∈ I, ∑ j ∈ I, t i j) = (∑ i ∈ I, ∑ j ∈ I, (v i*v j+w i*w j)) := by
    apply Finset.sum_congr rfl
    intro i hi
    exact Finset.sum_congr rfl (h i hi)
  rw [e,squareSum]
  exact add_nonneg (sq_nonneg _) (sq_nonneg _)

theorem doubleAngle : ∀ (a b c d : ℝ), a^2+b^2=1 → c^2+d^2=1 →
    2*(a*c+b*d)^2-1 = (a^2-b^2)*(c^2-d^2)+(2*a*b)*(2*c*d) := by
  intro a b c d l r
  linear_combination (c^2+d^2)*l+r

theorem tripleAngle : ∀ (a b c d : ℝ), a^2+b^2=1 → c^2+d^2=1 →
    4*(a*c+b*d)^3-3*(a*c+b*d) =
      (a^3-3*a*b^2)*(c^3-3*c*d^2)+(3*a^2*b-b^3)*(3*c^2*d-d^3) := by
  intro a b c d l r
  linear_combination 3*(a*c+b*d)*(c^2+d^2)*l+3*(a*c+b*d)*r

theorem pairEnergy : ∀ (I : Finset ℕ) (v w t s : ℕ → ℝ)
    (f : ℕ → ℕ → ℝ) (P D : ℕ → ℕ → ℝ),
    (∀ i ∈ I, v i^2+w i^2=1) →
    (∀ i ∈ I, ∀ j ∈ I, f i j=v i*v j+w i*w j) →
    (∀ i ∈ I, ∀ j ∈ I, 3*P i j-D i j=f i j+(2*(f i j)^2-1)) →
    (∀ i ∈ I, ∀ j ∈ I, 1+(4*(f i j)^3-3*f i j) ≤ 6*D i j) →
    (∀ i ∈ I, t i=v i^2-w i^2) → (∀ i ∈ I, s i=2*v i*w i) →
    (I.card:ℝ)^2 ≤ 6*(∑ i ∈ I, ∑ j ∈ I, D i j) ∧
    3*(∑ i ∈ I, ∑ j ∈ I, P i j)-(∑ i ∈ I, ∑ j ∈ I, D i j) =
     (∑ i ∈ I, v i)^2+(∑ i ∈ I, w i)^2+(∑ i ∈ I, t i)^2+(∑ i ∈ I, s i)^2 := by
  intro I v w t s f P D unit dot eq lo et es
  constructor
  · have h := gram I (fun i j => 4*(f i j)^3-3*f i j)
      (fun i => v i^3-3*v i*w i^2) (fun i => 3*v i^2*w i-w i^3) (by
        intro i hi j hj
        rw [dot i hi j hj]
        exact tripleAngle _ _ _ _ (unit i hi) (unit j hj))
    have h' := Finset.sum_le_sum (s:=I) (fun i hi =>
      Finset.sum_le_sum (s:=I) (fun j hj => lo i hi j hj))
    simp only [Finset.sum_add_distrib,← Finset.mul_sum] at h'
    have k : (∑ _i ∈ I, ∑ _j ∈ I, (1:ℝ))=(I.card:ℝ)^2 := by simp [sq]
    rw [k] at h'
    linarith
  · have p : (∑ i ∈ I, ∑ j ∈ I, (3*P i j-D i j)) =
        (∑ i ∈ I, ∑ j ∈ I, ((v i*v j+w i*w j)+(t i*t j+s i*s j))) := by
      apply Finset.sum_congr rfl
      intro i hi
      apply Finset.sum_congr rfl
      intro j hj
      rw [eq i hi j hj, dot i hi j hj, et i hi, et j hj, es i hi, es j hj,
         doubleAngle _ _ _ _ (unit i hi) (unit j hj)]
    simp only [Finset.sum_sub_distrib,← Finset.mul_sum] at p
    have u := squareSum I v w
    have y := squareSum I t s
    simp only [Finset.sum_add_distrib] at u y p
    linarith

theorem gain : ∀ P D E U V h : ℝ, 0 < h → h ≤ 6*D →
    3*P-D=E → 0 ≤ E → E ≤ U+V → 1/3 ≤ P/D ∧ P/D ≤ 1/3+2*(U+V)/h := by
  intro P D E U V h hp d e ep t
  have dp : 0 < D := by linarith
  constructor
  · apply (le_div_iff₀ dp).mpr
    linarith
  · apply (div_le_iff₀ dp).mpr
    field_simp
    nlinarith [mul_le_mul_of_nonneg_left d ep, mul_le_mul_of_nonneg_right t dp.le,
      congrArg (fun x : ℝ => x*h) e]
end F36
