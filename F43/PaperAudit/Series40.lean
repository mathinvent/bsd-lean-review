module
public import PaperAudit.Sparse39
public import PaperAudit.Limits39
public import Mathlib.Analysis.SpecificLimits.Normed
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 4000000
namespace F40

theorem diskIdentity : ∀ x y : ℝ, (64-63*x)^2+(63*y)^2 =
    1+4032*((1-x)^2+y^2)+63*(1-(x^2+y^2)) := by
  intros
  ring

theorem seriesStart : ∀ a b c : ℝ,
    (a*(b+a^2/2)+2*b*a+3*c)/3=c+a*b+a^3/6 := by
  intros
  ring

theorem summableRate : ∀ (P : ℕ → ℝ) (L D : ℝ),
    (∀ n, |P n-L| ≤ D*(100/101:ℝ)^n) → Summable (fun n => |P n-L|) := by
  intro P L D h
  exact Summable.of_nonneg_of_le (fun n => abs_nonneg _) h
    ((summable_geometric_of_lt_one (by norm_num : (0:ℝ) ≤ 100/101) (by norm_num)).mul_left D)

theorem seriesLimit : ∀ (P : ℕ → ℝ) (L : ℝ),
    Summable (fun n => |P n-L|) → Tendsto P atTop (𝓝 L) := by
  intro P L h
  have s : Summable (fun n => P n-L) := by
    apply Summable.of_norm_bounded h
    intro n
    exact le_of_eq (Real.norm_eq_abs _)
  simpa using (s.tendsto_atTop_zero.add (tendsto_const_nhds (x := L)))

theorem seriesRecovery : ∀ (P : ℕ → ℝ) (W s : ℝ), 0 < s →
    (Tendsto P atTop (𝓝 (W/s)) ∨ Tendsto P atTop (𝓝 0) ∨
       ∀ N : ℕ, ∃ n ≥ N, 2 ≤ |P n|) →
    Tendsto P atTop (𝓝 1) → W=s := by
  intro P W s hs alt h
  rcases alt with e|e|e
  · exact (div_eq_iff hs.ne').mp (tendsto_nhds_unique e h) |>.trans (one_mul s)
  · exact False.elim (zero_ne_one (tendsto_nhds_unique e h))
  · have b : ∀ᶠ n : ℕ in atTop, |P n| < 2 :=
      h.abs.eventually (gt_mem_nhds (by norm_num))
    obtain ⟨N,g⟩ := eventually_atTop.1 b
    obtain ⟨n,l,k⟩ := e N
    exact False.elim (not_lt_of_ge k (g n l))

theorem peakFactor : ∀ a c : ℝ, 5*a^3=2 →
    5*c^4-8*c+6*a=(c-a)^2*(5*c^2+10*a*c+15*a^2) := by
  intro a c h
  linear_combination (4*c-3*a)*h

theorem boundedPeak : ∀ a c : ℝ, 0 ≤ a → 5*a^3=2 → 0 ≤ c →
    8*c/15 - c^4/3 < 3/10 := by
  intro a c z h j
  have p : a < 3/4 := by
    by_contra! u
    have hh := pow_le_pow_left₀ (show (0:ℝ) ≤ 3/4 by norm_num) u 3
    linarith
  have g : 0 ≤ 5*c^4-8*c+6*a := by
    rw [peakFactor a c h]
    positivity
  linarith

theorem boundedCriterion : ∀ (v : ℕ → ℝ) (Q : Prop),
    (¬Q → ∀ᶠ n : ℕ in atTop, v n ≤ 3/10) →
    (∀ N, ∃ n ≥ N, 3/10 < v n) → Q := by
  intro v Q h x
  by_contra u
  obtain ⟨k,w⟩ := eventually_atTop.1 (h u)
  obtain ⟨n,a,b⟩ := x k
  exact not_lt_of_ge (w n a) b

end F40
