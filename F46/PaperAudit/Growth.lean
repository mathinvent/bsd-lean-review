module
public import PaperAudit.Terms
public import PaperAudit.Limit
public import Mathlib.Tactic.NormNum
public section
set_option autoImplicit false
open Filter Topology
namespace F25

theorem oddCost : ∀ (m : ℕ) (N : ℕ → ℝ),
    (∀ i : ℕ, (i:ℝ)+1 ≤ N i) →
    (m:ℝ)*((m:ℝ)+1) ≤ 2 * ∑ i ∈ Finset.range m, N i := by
  intro m N h
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Finset.sum_range_succ, Nat.cast_succ]
    linarith [h m]

theorem twoSpikes : ∀ (p a S : ℝ), 0 < p → 0 < a →
    (p*a)^2 + a^2 ≤ S → 1 + 1/p^2 ≤ S/(p*a)^2 := by
  intro p a S hp ha h
  rw [le_div_iff₀ (by positivity : 0 < (p*a)^2)]
  convert h using 1
  field_simp

theorem layerFormula : ∀ (b a l : ℕ), b+l=4+a → l ≤ 1 → a%2=0 →
    a = 2*((b-3)/2) ∧ (b≤4 ↔ a=0) ∧ b≥3 := by
  intro b a l h g f
  omega

theorem singleLevel : ∀ (H n q u : ℕ), H=3*n+q+u → H < 5*n → q < 2*n := by
  intro H n q u h g
  omega

theorem localDefect : ∀ (n d e q u H : ℕ), d<n → e≤n → 2*e≤q →
    d≤u+(e+d-n) → u≤d → H=3*n+q+u → (e=0 → q=0) →
    (H≤3*n+d+1 ↔ q=0) := by
  intro n d e q u H hn he hq hd hu h hh
  omega

end F25
