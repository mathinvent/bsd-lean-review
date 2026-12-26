module
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Positivity
public section
set_option autoImplicit false
namespace F54
section
variable {U W A : Type} [AddCommGroup U] [AddCommGroup W] [AddCommGroup A]
variable (B : W →+ U) (x : U) (w : W) (h : B w = x)

def witnessEquiv (hw : B w = x) : {u : W // B u = x} ≃ {v : W // B v = 0} where
  toFun u := ⟨u.val - w, by rw [map_sub, u.property, hw, sub_self]⟩
  invFun v := ⟨v.val + w, by rw [map_add, v.property, zero_add, hw]⟩
  left_inv u := by ext; exact sub_add_cancel _ _
  right_inv v := by ext; exact add_sub_cancel_right _ _

theorem fibreCount (hw : B w = x) :
    Nat.card {u : W // B u = x} = Nat.card {v : W // B v = 0} :=
  Nat.card_congr (witnessEquiv B x w hw)

theorem commonProduct (S : AddSubgroup U) (u v c : U)
    (hu : u+c ∈ S) (hv : v+c ∈ S) : v-u ∈ S := by
  simpa only [add_sub_add_right_eq_sub] using S.sub_mem hv hu

theorem recover (F : W →+ U) (J : U →+ W) (proj : U →+ U)
    (fix : ∀ u, F (J u) = proj u)
    (stable : ∀ u, proj (proj u) = proj u) (x : U) :
    F (J (proj x)) = proj x := by rw [fix, stable]
end

theorem cancelTorsion (z m sel d t : ℕ) (ht : 0 < t)
    (hz : z*t = sel*m^2) (hs : d*t = sel) : z = m^2*d := by
  apply Nat.eq_of_mul_eq_mul_right ht
  rw [hz, mul_assoc, hs, mul_comm]

theorem localCount (u m r s z : ℕ) (hu : u = m^r*s) (hz : z = m^2*u) :
    z = m^(r+2)*s := by rw [hz, hu, pow_add]; ring

theorem changeCost (p A B I : ℕ) (hb : 0 < B) (hd : A*p ∣ B) (hi : I < p) :
    A*I ≤ B := le_trans (Nat.mul_le_mul_left A hi.le) (Nat.le_of_dvd hb hd)

theorem pairedCost (a b p : ℕ) (hp : p.Prime) (h : p ∣ b^2)
    (hz : 0 < b) (hs : a ≤ p) : a^2 ≤ b^2 := by
  rw [pow_two] at h
  have hd := (hp.dvd_mul.mp h).elim id id
  exact Nat.pow_le_pow_left (le_trans hs (Nat.le_of_dvd hz hd)) 2

theorem hitConflict (A B C D : ℝ) (ha : 0 < A) (hc : C ≤ 4*A)
    (hd : 5*A ≤ D) (hb : D ≤ B) (hu : B ≤ C) : False := by linarith

theorem plateauConflict (x y : ℝ) (hx : 9/10 ≤ x) (hy : y ≤ 11/10)
    (hg : 3*x ≤ 2*y) : False := by linarith

theorem powerWindow (x : ℝ) (n : ℕ) (hn : 0 < n)
    (hx : 0 ≤ x) (hl : 1/2 ≤ x^n) (hu : x^n ≤ 2) : 1/2 ≤ x ∧ x ≤ 2 := by
  constructor
  · by_contra! e
    have h := pow_le_pow_of_le_one hx (show x ≤ 1 by linarith) hn
    rw [pow_one] at h
    linarith
  · by_contra! e
    have h := pow_le_pow_right₀ (show 1 ≤ x by linarith) (show 1 ≤ n from hn)
    rw [pow_one] at h
    linarith
end F54
