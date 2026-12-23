module
public import PaperAudit.Direct
public section
set_option autoImplicit false
namespace F29

theorem signedValuation : ∀ (x u v a b : ℕ), a+4=x+u → b+4=x+v →
    min a b+4=x+min u v ∧ (u=4 → v=4 → (a=0 ↔ x=0 ∧ b=0)) := by
  intro x u v a b h k
  omega

theorem signedUpdate : ∀ (A B t : ℤ), (A+t*B)*(A-t*B)=A^2-t^2*B^2 ∧
   (A+t*B)-(A-t*B)=2*t*B := by
  intro A B t
  constructor <;> ring

theorem towerNorm : ∀ (R : Type) [CommRing R] (x : R) (p : ℕ),
    x=1 → (∑ j ∈ Finset.range p, x^j) = (p:R) := by
  intro R _ x p hx
  subst x
  simp

theorem towerCancellation : ∀ (R : Type) [CommRing R] (p c : R)
    (_ : Function.Injective (fun x : R => p*x)) (x y : R),
    (∃ z, p*x-p*y=(p*c)*z) ↔ ∃ z, x-y=c*z := by
  intro R _ p c hp x y
  constructor
  · rintro ⟨z,h⟩
    refine ⟨z,hp ?_⟩
    change p*(x-y) = p*(c*z)
    rw [mul_sub, h, mul_assoc]
  · rintro ⟨z,h⟩
    exact ⟨z,by rw [← mul_sub,h,mul_assoc]⟩

theorem towerFormula : ∀ (p : ℤ) (d : ℕ → ℤ), d 0 = 0 →
    (∀ i, d (i+1)+d i=p^(i+1)-1) →
    ∀ i, (p+1)*(d (i+1)-d i)=(p-1)*(p^(i+1)-(-1:ℤ)^(i+1)) := by
  intro p d h hd i
  induction i with
  | zero =>
    have k := hd 0
    rw [h,pow_one,add_zero] at k
    rw [k,h]
    ring
  | succ i ih =>
    have hx := hd i
    have hy := hd (i+1)
    rw [pow_succ p (i+1)] at hy
    rw [pow_succ p (i+1), pow_succ (-1:ℤ) (i+1)]
    linear_combination (p+1)*hy - (p+1)*hx - ih

theorem secondLayer223 : (223:ℕ)^2-223=49506 ∧ 223-1=222 ∧ 49506-222=49284 ∧
    49506+4=49510 := by
  decide +kernel

theorem noLocalGenerator : ∀ (R : Type) [CommRing R] (h : R), (1:R)+h=0 → IsUnit h := by
  intro R _ h hx
  have e : h = -1 := by linear_combination hx
  rw [e]
  exact isUnit_one.neg

theorem signGrid : ∀ (n r : ℕ), 3 ≤ n → n%2=1 →
    (2*r=n+1 ∨ 2*r+1=n) → (n=3 → r=2) →
    2*n ≤ 5*r ∧ 3*r ≤ 2*n ∧ (n ≠ 3 → 5*r ≤ 3*n) := by
  intro n r a b c d
  omega

theorem averageBound : ∀ (u v : ℝ), 1 ≤ u → 2/5 ≤ v → 7/10 ≤ (u+v)/2 := by
  intro u v h k
  linarith

theorem cutoff311 : (313:ℕ)^84 > 10^208 ∧ (313:ℕ)^36 > 10^89 ∧
    (997:ℕ)*312-550*41-1000 > 287000 ∧
    (997:ℕ)*312-550*17-1000 > 300000 := by
  decide +kernel

end F29
