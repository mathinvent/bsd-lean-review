module
public import PaperAudit.Mixed
public import Mathlib.Tactic.NormNum
public section
set_option autoImplicit false
namespace F23

theorem squareHeight : ∀ (s : ℕ) (m t u r Ω C N a Θ S : ℝ),
    m ≠ 0 → r ≠ 0 → Ω ≠ 0 → C ≠ 0 → N ≠ 0 → u ≠ 0 →
    Θ = t * m^s / r * a → S = (m^2)^s * u * N →
    u * Θ^2 / (Ω * C * S) = t^2 * a^2 / (Ω * C * r^2 * N) := by
  intro s m t u r Ω C N a Θ S hm hr hΩ hC hN hu hθ hS
  rw [hθ,hS, pow_right_comm m 2 s]
  field_simp

theorem classBound : ∀ (s d l v : ℕ),
    3+s ≤ d → d ≤ l → l ≤ v → v < 4 →
    s = 0 ∧ d = 3 ∧ l = 3 ∧ v = 3 := by
  intros
  omega

theorem stableTail : ∀ (N : ℕ → ℕ) (a : ℕ),
    Monotone N → (∀ j : ℕ, ∃ k ≥ j, N k = a) →
    ∃ m : ℕ, ∀ l ≥ m, N l = a := by
  intro N a mono hit
  obtain ⟨m,_,hm⟩ := hit 0
  refine ⟨m, fun l hl => ?_⟩
  obtain ⟨k,hk,he⟩ := hit l
  exact le_antisymm ((mono hk).trans he.le) (hm.ge.trans (mono hl))

theorem sparseGrowth : ∀ (N M : ℕ) (p A B ε : ℝ),
    0 < N → 0 < M → (M:ℝ) ≥ p*N → 2 ≤ p →
    ε < 1/10 → |A-(N:ℝ)| ≤ ε*N → |B-(M:ℝ)| ≤ ε*M →
    p*A ≤ 2*B := by
  intro N M p A B ε hN hM hg hp hε ha hb
  have hm : (0:ℝ) < M := by exact_mod_cast hM
  have hn : (0:ℝ) < N := by exact_mod_cast hN
  have h : A ≤ (11/10)*(N:ℝ) := by
    linarith [(abs_le.mp ha).2, mul_lt_mul_of_pos_right hε hn]
  have h' := mul_le_mul_of_nonneg_left h (show 0 ≤ p by linarith)
  linarith only [h', hg, (abs_le.mp hb).1, hm, mul_lt_mul_of_pos_right hε hm]

end F23
