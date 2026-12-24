module
public import PaperAudit.Hardy44
public import PaperAudit.Pair44
public import PaperAudit.Mass44
public import PaperAudit.Incidence44
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace F45

theorem harmonicStep : ∀ i : ℝ, 0 < i →
    (i+1)/i-i/(i+1)=1/i+1/(i+1) := by
  intro i h
  field_simp
  ring

theorem derivativeCancel : ∀ a b d h y x : ℝ,
    x = a-b → y=d*a-h → y-d*x=d*b-h := by
  intro a b d h y x xx yy
  rw [xx,yy]
  ring

theorem cubicIdentity : ∀ d s t : ℝ,
    d*((d^2+s)/2)-(d^3+3*d*s+2*t)/6=(d^3-t)/3 := by
  intros
  ring

theorem jetSeparation : ∀ m d u : ℝ, 5 ≤ m → 5*m/6 ≤ d → u ≤ 5*m →
    m^3/10 ≤ (d^3-u)/3 := by
  intro m d u a b c
  have h := pow_le_pow_left₀ (show 0 ≤ 5*m/6 by linarith) b 3
  have q : 25 ≤ m^2 := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_left q (show 0 ≤ m by linarith)]

theorem periodSeparation : ∀ (x y : ℝ) (a b : ℕ), 0<a → 0<b →
    (∀ r s : ℚ, (r:ℝ)*x+(s:ℝ)*y=0 → r=0 ∧ s=0) →
    (a:ℝ)*x ≠ (b:ℝ)*y := by
  intro x y a b ha _ indep h
  have k := (indep (a:ℚ) (-(b:ℚ)) (by push_cast; linarith)).1
  have t : a = 0 := by exact_mod_cast k
  omega

theorem queryGap : ∀ a b c : ℕ, a < b → min (2*b) (2*(a+1)) ≤ c →
    2*a+2 ≤ c := by
  intros
  omega

theorem scaledGap : ∀ (a b U W L M : ℝ), 0 ≤ M → U ≤ 1+M →
    W ≥ L*(b-a)-1-M → 2+2*M < L*(b-a) → U < W := by
  intros
  linarith

theorem gammaFactor : ∀ (x y : ℝ), 0 < y → 0 ≤ x →
    x/(1+x) ≤ 1 ∧ x*y/(1+x) ≤ y := by
  intro x y hy hx
  have : 0 < 1+x := by linarith
  rw [div_le_iff₀ this,div_le_iff₀ this]
  constructor <;> nlinarith

theorem markedCubic : ∀ m : ℝ, 1 ≤ m →
    m*(m+1)*(m+2)/6 + m ≤ 2*m^3 := by
  intro m a
  have b : m^2 ≤ m^3 := by nlinarith [mul_le_mul_of_nonneg_left a (sq_nonneg m)]
  nlinarith

theorem finiteBudget : 2*(10:ℕ)^1200 * 8 < 10^1203 ∧
    9041*5^3013 < 2^3013*(10:ℕ)^1203 := by
  decide +kernel

end F45
