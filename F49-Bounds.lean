module
public import Mathlib.Basic.Real.Basic
public section
set_option autoImplicit false
set_option exponentiation.threshold 8000
set_option maxRecDepth 150000
namespace F49

theorem separate : ∀ (r H : ℝ), 0 ≤ r → H*r < 1 → r ≤ H*r*r → r = 0 := by
  intro r H hr h t
  by_contra hn
  have hp := lt_of_le_of_ne hr (Ne.symm hn)
  have u := mul_lt_mul_of_pos_right h hp
  rw [one_mul] at u
  exact (not_lt_of_ge t) u

theorem scale : (10:Nat)^1894 * (10^32 + 10^28) < 2^6400 := by
  decide +kernel

theorem end2 : 16 * (4:Nat)^3125 * 3125^2 * (10^32+10^28) < 15*2*2^6400 := by
  decide +kernel

theorem end4 : 16 * (4:Nat)^3125 * 3125^4 * (10^32+10^28) < 15*24*2^6400 := by
  decide +kernel

theorem boundary : 15*24*(2:Nat)^6400 < 16*4^3126 * 3126^4 * (10^32+10^28) := by
  decide +kernel

theorem dominance : (128:Nat)*128*7000*100^2*9^256 < 7^2*10^256 := by
  decide +kernel

theorem backward : ∀ x y a b : Nat, 4*x ≤ y → y ≤ 17*b → a ≤ x + b → 0 < b → a < 16*b := by
  intros
  omega

theorem traceCost : ∀ n d s p : Nat, d ≤ n → 2*n ≤ s → 2*p*d ≤ p*s := by
  intro n d s p hd hs
  rw [Nat.mul_comm 2 p, Nat.mul_assoc]
  exact Nat.mul_le_mul_left p (by omega)

theorem support : (4093:Nat)^2 = 16752649 := by
  decide +kernel

end F49
