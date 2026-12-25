module
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.LinearCombination

public section
set_option autoImplicit false
namespace F50

theorem edge (q a b z : ℕ) (hz : q^2 * a ≤ z) :
    2*q^3*a*b ≤ z^2 + q^2*b^2 := by
  have h := Nat.mul_le_mul_left (2*q*b) hz
  rcases le_total z (q*b) with hl | hl
  · have he := Nat.sub_add_cancel hl
    nlinarith [congrArg (fun t : ℕ => t^2) he, congrArg (fun t : ℕ => z * t) he]
  · have he := Nat.sub_add_cancel hl
    nlinarith [congrArg (fun t : ℕ => t^2) he, congrArg (fun t : ℕ => q*b*t) he]

theorem localRatio (k a b : ℕ) (hk : 2 ≤ k) (hab : a ≤ b) :
    (1+2*b)*(1+k*a) ≤ (1+2*a)*(1+k*b) := by
  have h' := Nat.mul_le_mul_right (b - a) hk
  have he := Nat.sub_add_cancel hab
  nlinarith [congrArg (fun t => k*t) he]

theorem phase (x y : ℤ) :
    (3*x - 4*y)^2 + (4*x + 3*y)^2 = 25*(x^2+y^2) := by ring

theorem jump (x y p d : ℕ) (hx : 0 < x)
    (hl : p^2*x ≤ y) (hu : y ≤ d*x) : p^2 ≤ d :=
  Nat.le_of_mul_le_mul_right (hl.trans hu) hx


@[expose] def rot : ℕ → ℤ × ℤ
  | 0 => (3, 4)
  | n+1 => let v := rot n
           (3*v.1-4*v.2, 4*v.1+3*v.2)

theorem nonreal (n : ℕ) : (rot n).1 % 5 = 3 ∧ (rot n).2 % 5 = 4 := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [rot]
    omega

theorem nonvanish (n : ℕ) : (rot n).2 ≠ 0 := by
  have h := (nonreal n).2
  omega

theorem normRot (n : ℕ) : (rot n).1 ^ 2 + (rot n).2 ^ 2 = 25 ^ (n+1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [rot, phase, ih]
    rw [pow_succ _ (n + 1), mul_comm]

theorem scalar (a b j : ℤ) : 1 - (2*a - (a^2+b^2) - j*b) =
    (1-a)^2 + b^2 + j*b := by ring


/-- Scaled coordinates X=p*x, Y=p*y. Take b = rho * sigma(a).
    The displayed antecedent is exactly membership in p^k times the
    image of the generated lattice after multiplying both coordinates by p. -/
theorem lattice {R : Type} [CommRing R] (σ : R →+* R)
    (p a invA ρ X Y : R) (k : ℕ) (hp : σ p = p) (ha : invA*a = 1) :
    (∃ c u v : R, X = p^k*(c*a+p^2*u) ∧
      Y = p^k*(σ c*(ρ*σ a)+p^2*v)) ↔
    p^k ∣ X ∧ p^(k+2) ∣ Y - ρ*σ X := by
  constructor
  · rintro ⟨c,u,v,hx,hy⟩
    refine ⟨⟨_, hx⟩, v - ρ*σ u, ?_⟩
    rw [hy, hx]
    simp only [map_mul, map_add, map_pow, hp]
    ring
  · rintro ⟨⟨w,hw⟩, z, hz⟩
    refine ⟨w*invA,0,z,?_,?_⟩
    · rw [hw, mul_assoc w invA a, ha, mul_one, mul_zero, add_zero]
    · have h' : σ invA * σ a = 1 := by rw [← map_mul, ha, map_one]
      rw [sub_eq_iff_eq_add.mp hz, hw, map_mul, map_pow, hp, map_mul]
      linear_combination -(p^k*σ w*ρ) * h'

theorem powerDepth (p s d : ℕ) (h : d ≤ (p-1)*s) (hp : 1 ≤ p) :
    min (p*s) (s+d) = s+d := by
  have e : (p-1)*s+s = p*s := by rw [← Nat.succ_mul, Nat.succ_eq_add_one, Nat.sub_add_cancel hp]
  omega

theorem certifiedTail :
    43050502617315934636145 < 584 * 73786976294838206464 ∧
    585001 * 100 < 98 * 599000 := by decide +kernel


theorem coupling (p : ℤ) :
    (2-2*p-p^3)*(1+p-p^3) - (2-2*p^2-3*p^3) = p^4*(1+p^2) := by ring

end F50
