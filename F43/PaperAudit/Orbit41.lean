module
public import PaperAudit.PrimeMean40
public import PaperAudit.Series40
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace F41

theorem uniqueLift : ∀ (M x y : ℤ), 2*|x| < M → 2*|y| < M → M ∣ x-y → x=y := by
  rintro M x y hx hy ⟨k,t⟩
  have hm : 0 < M := by linarith [abs_nonneg x]
  have u : -M < x-y ∧ x-y < M := by
    constructor <;> linarith [le_abs_self x,neg_le_abs x,le_abs_self y,neg_le_abs y]
  rcases lt_trichotomy k 0 with a|a|a
  · nlinarith [show k ≤ -1 by omega]
  · subst k
    linarith
  · nlinarith [show 1 ≤ k by omega]

theorem shortRotation : ∀ (m n L : ℤ), 0 < m → 0 < n → m ≤ L → n ≤ L →
    0 < n^2-n*m+m^2 ∧ n^2+n*m+m^2 ≤ 3*L^2 := by
  intro m n L h g u v
  constructor
  · nlinarith [sq_nonneg (m-n)]
  · nlinarith [mul_le_mul v u h.le (g.le.trans v)]

theorem shortProduct : ∀ (m n M : ℕ), 0 < m → 0 < n → 1+m*n < M →
    (m*n % M = 1 ∨ m*n % M = M-1) → m=1 ∧ n=1 := by
  intro m n M h g v k
  rw [Nat.mod_eq_of_lt (show m*n < M by omega)] at k
  have l : m*n=1 := by omega
  constructor <;> nlinarith

theorem orbitPolynomial : ∀ x : ℤ,
    (1+x^1-x^5-x^6-x^7-x^8+x^10+x^11+x^12+x^13+x^14-x^16-x^17-x^18-x^19+x^23+x^24)*(1-x+x^2-x^3+x^4) = 1-x^7+x^14-x^21+x^28 := by
  intro x
  ring

theorem contrastEnergy : ∀ (u v : ℝ), 1 ≤ |u-v| →
    1 ≤ 2*(u^2+v^2) := by
  intro u v h
  nlinarith [sq_abs (u-v),sq_nonneg (u+v)]

theorem absorbError : ∀ (M A e : ℝ), 0 ≤ M → 0 ≤ A →
    e ≤ 1/2 → M ≤ A + e*M → M ≤ 2*A := by
  intros
  nlinarith

theorem strictRounding : ∀ (x : ℝ) (j k : ℤ), |x-j| < 1/2 → |x-k| < 1/2 → j=k := by
  intro x j k h g
  rcases abs_lt.mp h with ⟨a,b⟩
  rcases abs_lt.mp g with ⟨c,d⟩
  have u : (j:ℝ) < k+1 := by linarith
  have v : (k:ℝ) < j+1 := by linarith
  have ju : j < k+1 := by exact_mod_cast u
  have kv : k < j+1 := by exact_mod_cast v
  omega

end F41
