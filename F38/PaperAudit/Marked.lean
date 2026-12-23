module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

public section

set_option autoImplicit false
namespace F24

/-- After clearing D, the Taylor remainder for AG is multiplied by u,
    so only the linear coefficient in u changes through degree k+1. -/
theorem markedJetRemainder (u G D A h e R : ℝ) (k : ℕ)
    (hA : A * G = h + u ^ (k + 1) * R) :
    u * G * (u * D + e * A) - u ^ 2 * G * D - e * h * u =
      e * u ^ (k + 2) * R := by
  calc
    _ = e * u * (A * G - h) := by ring
    _ = _ := by rw [hA, pow_succ u (k + 1)]; ring

/-- Explicit two-root model for D=1+u and A=1. Both roots stay
    negative, while the u² coefficient of the cubic is unchanged. -/
theorem markedTwoRootModel (t : ℝ) (ht : 0 < t) (ht' : t < 1 / 2) :
    -1 + t < -t ∧ -t < 0 ∧ 0 < t * (1 - t) ∧
    ∀ u : ℝ, u * (u + t) * (u + (1 - t)) =
      u ^ 2 * (1 + u) + t * (1 - t) * u := by
  refine ⟨by linarith, by linarith, mul_pos ht (by linarith), ?_⟩
  intro u
  ring

end F24
