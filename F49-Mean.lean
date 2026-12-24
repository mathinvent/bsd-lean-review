import Std
set_option autoImplicit false
namespace F49
theorem blockedMass (L p hits gone cost amount : Nat)
    (base : L - gone + hits * cost ≤ amount)
    (freq : L ≤ p * (hits + gone + 1)) :
    p*L + L*cost ≤ p*amount + p*gone + p*(gone+1)*cost := by
  have lower : L + hits*cost ≤ amount + gone := by omega
  have a := Nat.mul_le_mul_left p lower
  have b := Nat.mul_le_mul_right cost freq
  simp only [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_one] at a b ⊢
  omega
theorem massFloor (p : Nat) (h : 4093 ≤ p) : 4093*p < p + (p*p-1) := by
  have := Nat.mul_le_mul_right p h
  omega
theorem onePeriod (p : Nat) (hp : 1 ≤ p) :
    (p-1) + p*p = p + (p*p-1) := by
  have : 1 ≤ p*p := Nat.mul_le_mul hp hp
  omega
end F49
#print axioms F49.blockedMass
#print axioms F49.massFloor
#print axioms F49.onePeriod
