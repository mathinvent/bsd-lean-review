module
public section
set_option autoImplicit false
namespace F59
theorem firstOdd (D j m t : Nat) (odd : j % 2 = 1) (big : j > m)
    (reading : D*j + 2*t = 2*m) : D = 0 ∧ t = m := by
  by_cases h : 2 ≤ D
  · have h' := Nat.mul_le_mul_right j h
    omega
  have hd : D = 0 ∨ D = 1 := by omega
  rcases hd with h0|h1
  · rw [h0, Nat.zero_mul] at reading
    omega
  · rw [h1, Nat.one_mul] at reading
    omega

theorem depthBound (m b j H : Nat) (hb : b ≤ m) (hj : j = m + 2 - b)
    (obs : H = 2*m) : ¬ (2*b + 2*(j-1) ≤ H) := by omega

theorem finiteThreshold : 5443^2 = (29626249 : Nat) := by decide
end F59
