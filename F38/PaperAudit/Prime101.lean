module
public import Mathlib.Tactic.Primality
public import Mathlib.Tactic.NormNum
public section
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 12000
namespace F24

theorem certificate101 : Nat.Prime 16188378596205696401 ∧
 Nat.Prime 101 ∧
 (1+15170*101*0)^2+(15170*101*2626)^2 = (16188378596205696401:ℕ) ∧
 ((1+15170*101*0+15170*101*2626*4023478420):ℕ) % 16188378596205696401 = 0 ∧
 ((10:ℕ)^2+1) % 101 = 0 ∧
 (0+2626:ℕ) % 2 = 0 ∧
 ((4023478420:ℕ)^2+1) % 16188378596205696401 = 0 ∧
 (16188378596205696401-1:ℕ) % 101^4 = 0 ∧
 (15119644547686714589:ℕ)^101 % 16188378596205696401 = 1 ∧
 (15119644547686714589:ℕ) % 16188378596205696401 ≠ 1 := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · primality (cert := .witnesses [.lucas { root := 7, primeFactors := [2,5,13,37,41,101] }])
  · norm_num
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · rw [← Mathlib.Tactic.Primality.powMod_def]; decide +kernel
  · decide +kernel

end F24
