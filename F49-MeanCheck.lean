import Mean49
set_option autoImplicit false
example (L p hits gone cost amount : Nat)
    (base : L - gone + hits * cost ≤ amount)
    (freq : L ≤ p * (hits + gone + 1)) :
    p*L + L*cost ≤ p*amount + p*gone + p*(gone+1)*cost :=
  F49.blockedMass L p hits gone cost amount base freq
example (p : Nat) (h : 4093 ≤ p) : 4093*p < p + (p*p-1) := F49.massFloor p h
example (p : Nat) (hp : 1 ≤ p) : (p-1) + p*p = p + (p*p-1) := F49.onePeriod p hp
#print axioms F49.blockedMass
#print axioms F49.massFloor
#print axioms F49.onePeriod
