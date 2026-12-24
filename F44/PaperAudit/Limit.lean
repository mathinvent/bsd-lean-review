module
public import PaperAudit.Scale
public import Mathlib.Topology.MetricSpace.Sequences
public import Mathlib.Tactic.NormNum
public section
open Filter Topology
set_option autoImplicit false
namespace F24

theorem oneSample : ∀ (s r : ℕ) (K b : ℝ) (D B w : ℕ → ℝ),
    Tendsto B atTop (𝓝 b) → Tendsto w atTop (𝓝 0) →
    (∀ᶠ m in atTop, 0 ≤ B m ∧ 0 ≤ w m) →
    (s = r → Tendsto D atTop (𝓝 K)) →
    (s < r → Tendsto D atTop (𝓝 0)) →
    (r < s → Tendsto (fun m => |D m| * w m) atTop atTop) →
    ((∃ a : ℕ → ℕ, Tendsto a atTop atTop ∧
      Tendsto (fun k => D (a k) * (B (a k) + w (a k))) atTop (𝓝 1)) ↔
      s = r ∧ K * b = 1) := by
  intro s r K b D B w hB hw hpos he hl hg
  have hbw : Tendsto (fun n => B n + w n) atTop (𝓝 b) := by
    simpa only [add_zero] using hB.add hw
  constructor
  · rintro ⟨a,ha,h⟩
    rcases lt_trichotomy s r with hlt | hEq | hgt
    · have heq : 0 * b = (1:ℝ) :=
        tendsto_nhds_unique (((hl hlt).mul hbw).comp ha) h
      simp at heq
    · exact ⟨hEq, tendsto_nhds_unique (((he hEq).mul hbw).comp ha) h⟩
    · have hlow := ha.eventually ((hg hgt).eventually (eventually_gt_atTop (2:ℝ)))
      have hu := h.abs.eventually (gt_mem_nhds (show |(1:ℝ)| < 2 by rw [abs_one]; norm_num))
      obtain ⟨i,hi,hlo,hup⟩ := ((ha.eventually hpos).and (hlow.and hu)).exists
      change 2 < |D (a i)| * w (a i) at hlo
      change |D (a i) * (B (a i) + w (a i))| < 2 at hup
      rw [abs_mul, abs_of_nonneg (add_nonneg hi.1 hi.2)] at hup
      exact False.elim ((not_lt.mpr (mul_le_mul_of_nonneg_left
        (le_add_of_nonneg_left hi.1) (abs_nonneg (D (a i))))) (hup.trans hlo))
  · rintro ⟨hEq,hK⟩
    refine ⟨id,tendsto_id,?_⟩
    rw [← hK]
    exact (he hEq).mul hbw

end F24
