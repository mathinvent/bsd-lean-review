module
public import PaperAudit.Descent32
public section
set_option autoImplicit false
namespace F32

theorem fiberQuartic : ∀ i p h : ℤ,
    (i+p*h)*(i+p*h-1)*(i+p*h-2)*(i+p*h-3)
    = i*(i-1)*(i-2)*(i-3)+p*h*(4*i^3-18*i^2+22*i-6)
      +p^2*h^2*(6*i^2-18*i+11+p*h*(4*i-6)+p^2*h^2) := by
  intros
  ring

theorem fiberSum : ∀ (n : ℕ) (u v : ℕ → ℤ) (a b p : ℤ),
    (∑ i ∈ Finset.range n, u i) = 0 →
    (∑ i ∈ Finset.range n, (a*u i + p*b*v i)) = p*b*∑ i ∈ Finset.range n, v i := by
  intro n u v a b p h
  rw [Finset.sum_add_distrib,← Finset.mul_sum,h,mul_zero,zero_add,Finset.mul_sum]

theorem rootRatio : ∀ (K : Type) [Field K] (e o u v a : K), a ≠ 0 → (2 : K) ≠ 0 →
    ((e+a*o)*(u-a*v) = (e-a*o)*(u+a*v) ↔ u*o = v*e) := by
  intro K _ e o u v a ha h2
  constructor
  · intro h
    apply sub_eq_zero.mp
    apply (mul_eq_zero.mp (show (2*a)*(u*o-v*e) = 0 by linear_combination h)).resolve_left
    exact mul_ne_zero h2 ha
  · intro h
    linear_combination 2*a*h

theorem commonVector : ∀ (K X : Type) [Field K] [AddCommGroup X] [Module K X]
    (G : X →ₗ[K] X) (k r l : X) (a b : K),
    Function.Injective G → G k = a • l → G r = b • l → b • k = a • r := by
  intro K X _ _ _ G k r l a b h x y
  apply h
  rw [map_smul,map_smul,x,y,smul_comm]

theorem signedDet : ∀ (K : Type) [Field K] (a p A B : K), a^2 = -p →
    (a-1)^2*(A+2*a*B) = ((1-p)*A+4*p*B)+a*(-2*A+2*(1-p)*B) := by
  intro K _ a p A B h
  linear_combination (A+2*a*B-4*B)*h

theorem thirdResidue : ∀ A b t p : ℤ, p ∣ A-2*t-b →
    p^2 ∣ ((1-3*p)*A+4*p*b)-((1+p)*A-8*p*t) := by
  rintro A b t p ⟨k,hk⟩
  refine ⟨-4*k, ?_⟩
  linear_combination -4*p*hk

theorem towerCongruence : ∀ u v x y a b n : ℤ, u*y = v*x →
    n ∣ y-b → n ∣ x-a → n ∣ u*b-v*a := by
  rintro u v x y a b n h ⟨i,hb⟩ ⟨j,ha⟩
  refine ⟨v*j-u*i, ?_⟩
  linear_combination h-u*hb+v*ha

theorem localScalar : ∀ (K : Type) [Field K] (e o u v : K), u ≠ 0 →
    u*o = v*e → ∃ q, e = q*u ∧ o = q*v := by
  intro K _ e o u v hu h
  refine ⟨e/u, (div_mul_cancel₀ e hu).symm, ?_⟩
  rw [div_mul_eq_mul_div, eq_div_iff hu, mul_comm o, h,mul_comm v]

theorem polynomialWindow : ∀ (f M : ℤ) (z d T : ℝ), 0 < M → 0 < T →
    M ∣ f → |(f : ℝ)| ≤ d*|z-1| → 0 ≤ d → d ≤ (M:ℝ)*T →
    |z-1| *T < 1 → f = 0 := by
  intro f M z d T hM hT hdiv hb _ hd he
  have hm : 0 < (M : ℝ) := by exact_mod_cast hM
  have hf : |(f : ℝ)| < (M : ℝ) := calc
    _ ≤ (M:ℝ)*T*|z-1| := hb.trans (mul_le_mul_of_nonneg_right hd (abs_nonneg _))
    _ = (M:ℝ)*(|z-1| *T) := by ring
    _ < (M:ℝ)*1 := mul_lt_mul_of_pos_left he hm
    _ = (M:ℝ) := mul_one _
  have h := abs_lt.mp hf
  apply F31.residueWindow M f hM hdiv
  · exact_mod_cast h.1
  · exact_mod_cast h.2

theorem averageElimination : ∀ p d e o q a b : ℤ,
    4*d*e = q*((1-p)*a+4*p*b) →
    4*d*o = q*(-2*a+2*(1-p)*b) →
    4*d*((1-p)*e-2*p*o) = q*a*(1+p)^2 := by
  intro p d e o q a b h k
  linear_combination (1-p)*h-2*p*k

theorem traceElimination : ∀ (K : Type) [Field K] (p d e o q a b : K),
    4*d*e = q*((1-p)*a+4*p*b) →
    4*d*o = q*(-2*a+2*(1-p)*b) →
    4*d*((1-p)*e-2*p*o) = q*a*(1+p)^2 := by
  intro K _ p d e o q a b h k
  linear_combination (1-p)*h-2*p*k

theorem firstFailure : ∀ p x y : ℤ,
    p^2 ∣ (1-p)*x-y → p^2 ∣ x-(1+p)*y := by
  rintro p x y ⟨k,h⟩
  refine ⟨(1+p)*k+x,?_⟩
  linear_combination (1+p)*h

end F32
