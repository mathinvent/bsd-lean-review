module
public import PaperAudit.Calibration
public section
set_option autoImplicit false
namespace F52
open Filter Topology

/-- Once the log estimate is known, any unbounded increasing test sequence
    is sufficient to force the exact value. -/
theorem secondGrowth (U : ℕ → ℝ) (W M C : ℝ) (hM : 0 < M)
    (err : ∀ᶠ j : ℕ in atTop,
      (j:ℝ)*((1-min 2 (W/M))*Real.log 2)-C ≤ Real.log (U j) ∧
      Real.log (U j) ≤ (j:ℝ)*((1-min 2 (W/M))*Real.log 2)+C)
    (s : ℕ → ℕ) (hs : Tendsto s atTop atTop) :
    Tendsto (fun j => Real.log (U (s j)) / (s j : ℝ)) atTop (𝓝 0) ↔ W = M := by
  have h := (logRate U _ C err).comp hs
  rw [← calibrated W M hM]
  constructor
  · exact fun h0 => tendsto_nhds_unique h h0
  · intro he
    rw [← he]
    exact h

/-- Propagate the loss bound when one more local factor is included. -/
theorem appendPrime (C r s a h : ℝ)

    (prev : 1-s ≤ C*(1-r)) (localBound : s*(1-h) ≤ C*r*(1-a)) :
    1-s*h ≤ C*(1-r*a) := by linarith

theorem pairedLoss (p : ℝ) (hp : 3 ≤ p) :
    2*(p+1) ≤ p^2 := by nlinarith

theorem extremal (t : ℝ) :
    (4+t)*((1+t/4)-(1+t/16))*(1+t) =
    (1+t)*((1+t)-(1+t/4))*(1+t/4) := by ring

theorem commonScale (a b c d : ℝ) (ha : 0 < a) (hb : 0 < b)
    (h₁ : a ≤ c) (h₂ : c ≤ b) (h₃ : a ≤ d) (h₄ : d ≤ b) :
    a/b ≤ c/d ∧ c/d ≤ b/a := by
  have hd := ha.trans_le h₃
  constructor
  · exact div_le_div₀ (ha.le.trans h₁) h₁ hd h₄
  · exact div_le_div₀ hb.le h₂ ha h₃

end F52
