module
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Ring
public section
open Filter Topology
set_option autoImplicit false
namespace F24

theorem localRatio : ∀ (s : ℕ) (m n t u N R e f : ℝ),
    m ≠ 0 → n ≠ 0 → t ≠ 0 → u ≠ 0 → R ≠ 0 → e ≠ 0 → N ≠ 0 →
    u * (t * (m*n)^s / R * f) / ((u * n^s * N) * (t * m^s / R * e)) =
    f / (N * e) := by
  intro s m n t u N R e f hm hn ht hu hr he hN
  rw [mul_pow]
  field_simp

theorem protectedBounds : ∀ (x b w : ℝ),
    0 ≤ b → b ≤ 2 → 0 ≤ w → w ≤ 1 →
    |x| * w ≤ |x * (b + w)| ∧ |x * (b + w)| ≤ 3 * |x| := by
  intro x b w hb hb' hw hw'
  rw [abs_mul,abs_of_nonneg (add_nonneg hb hw)]
  constructor
  · exact mul_le_mul_of_nonneg_left (by linarith) (abs_nonneg _)
  · rw [mul_comm 3]
    exact mul_le_mul_of_nonneg_left (by linarith) (abs_nonneg _)

theorem generatorCriterion : ∀ (s h ρ : ℕ),
    (∃ a : ℕ, s = 2*a) → ρ ≤ 1 → h + ρ = 4 + s →
    s = 2*((h-3)/2) ∧ (s = 0 ↔ h ≤ 4) := by
  rintro s h ρ ⟨a,ha⟩ hr hh
  omega

theorem evenBound : ∀ (s d ℓ : ℕ), (∃ a : ℕ, s = 2*a) →
    4+s ≤ d → d ≤ ℓ → ℓ ≤ 5 → s = 0 := by
  rintro s d l ⟨a,ha⟩ hd he hf
  omega

theorem zeroLocal {G M : Type} [Zero M] (f : G → M) (σ : G → G) (g : M → M)
    (he : ∀ u, f (σ u) = g (f u)) (hu : ∀ u, σ u = u)
    (h : ∀ y, g y = y → y = 0) : ∀ u, f u = 0 := by
  intro u
  apply h
  rw [← he, hu]

end F24
