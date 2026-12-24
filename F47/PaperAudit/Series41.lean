module
public import PaperAudit.PrimeMean40
public import PaperAudit.Series40
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace F41

theorem lowerDetector : ∀ (a : ℕ → ℝ) (h : ℝ) (r n : ℕ), r ≤ n →
    (∀ i < r, |a i| ≤ h) → h < |a r| → IsLeast {i | i ≤ n ∧ h < |a i|} r := by
  intro a h r n u s t
  refine ⟨⟨u,t⟩,?_⟩
  intro i hi
  exact le_of_not_gt (fun v => not_lt_of_ge (s i v) hi.2)

theorem decayMargins : 6/(2.718:ℚ)^2 < 5/6 ∧ (5:ℚ)/6 < 9/10 := by
  norm_num

theorem guardFactor : ∀ A : ℝ, Real.exp ((1-1)*A) = 1 := by
  simp

theorem determinantFilter : ∀ (R e d : ℝ) (i : ℕ), 0 ≤ e → 2*e < R →
    |d - R*(i:ℝ)^2| ≤ e → (e < d ↔ 0 < i) := by
  intro R e d i h k l
  rcases abs_le.mp l with ⟨a,b⟩
  by_cases g : i = 0
  · subst i
    simp at b
    simp [not_lt.mpr b]
  have y : (1:ℝ) ≤ i := by exact_mod_cast (show 1 ≤ i by omega)
  have z := mul_le_mul_of_nonneg_left (one_le_pow₀ y (n := 2)) (show 0 ≤ R by linarith)
  exact iff_of_true (by linarith) (by omega)

theorem normalizedLimit : ∀ (D V s : ℕ → ℝ) (A R S c : ℝ),
    Tendsto D atTop (𝓝 A) → Tendsto V atTop (𝓝 R) → Tendsto s atTop (𝓝 S) →
    R ≠ 0 → S ≠ 0 →
    Tendsto (fun n => c*D n/(V n*s n)) atTop (𝓝 (c*A/(R*S))) := by
  intro D V s A R S c u v w hr hs
  exact (u.const_mul c).div (v.mul w) (mul_ne_zero hr hs)

theorem divergingOrder : ∀ (D V s : ℕ → ℝ) (A R c : ℝ),
    Tendsto D atTop (𝓝 A) → Tendsto V atTop (𝓝 R) → Tendsto s atTop atTop →
    R ≠ 0 → Tendsto (fun n => c*D n/(V n*s n)) atTop (𝓝 0) := by
  intro D V s A R c u v w hr
  have l := ((u.const_mul c).div v hr).mul (tendsto_inv_atTop_zero.comp w)
  simpa [div_eq_mul_inv,Function.comp_def,mul_assoc,mul_comm,mul_left_comm] using l

theorem ratioOne : ∀ (t D V s : ℝ), V ≠ 0 → s ≠ 0 →
    (t^2*D/(V*s) = 1 ↔ t^2*D = V*s) := by
  intro t D V s u v
  exact div_eq_one_iff_eq (mul_ne_zero u v)

end F41
