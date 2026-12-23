module
public import PaperAudit.Transfer
public section
set_option autoImplicit false
namespace F27

theorem overlapSign : ∀ (L W : ℝ), 4*L < 3 → W ≠ 0 →
    8*W^2*(1-L)-2*W^2=(6-8*L)*W^2 ∧ 0 < (6-8*L)*W^2 := by
  intro L W h hw
  exact ⟨by ring, mul_pos (by linarith) (sq_pos_of_ne_zero hw)⟩

theorem failureSlope : ∀ (a r : ℝ), a ≠ 0 → 0 ≤ r → r^2*(1+a^2) ≤ 4 → r<2 := by
  intro a r ha hr h
  by_contra! k
  have t : (4:ℝ) ≤ r^2 := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_right t (sq_nonneg a), sq_pos_of_ne_zero ha]

theorem markedSlope : ∀ (a r : ℝ), 53/60 ≤ |a| → r^2*(1+a^2) ≤ 4 → r<3/2 := by
  intro a r ha h
  have t : (53/60:ℝ)^2 ≤ a^2 := by
    rw [← sq_abs a]
    exact pow_le_pow_left₀ (by norm_num) ha 2
  by_contra! k
  have b : (9/4:ℝ) ≤ r^2 := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_right b (sq_nonneg a)]

theorem markedOrder : ∀ (H W a : ℝ), 9 ≤ H → W ≤ 101/100 → H*(a+1)=W →
    53/60 < |a| := by
  intro H W a h hw ha
  have z : a < -(53/60) := by
    by_contra! k
    nlinarith [mul_le_mul_of_nonneg_left k (show 0 ≤ H by linarith)]
  linarith [neg_le_abs a]

theorem twoLengths : ∀ (P : Prop) (D : ℕ → ℝ),
    (P → ∃ N, ∀ n ≥ N, 2 < D n) →
    (¬P → ∃ B : ℝ, B < 2 ∧ ∃ N, ∀ n ≥ N, D n ≤ B) →
    (P ↔ ∀ m, ∃ n ≥ m, 2 < D n) := by
  intro P D good bad
  constructor
  · intro hp m
    obtain ⟨N,h⟩ := good hp
    exact ⟨max m N, le_max_left _ _, h _ (le_max_right _ _)⟩
  · intro h
    by_contra hn
    obtain ⟨B,hb,N,hh⟩ := bad hn
    obtain ⟨n,hn',hv⟩ := h N
    exact (not_lt_of_ge (hh n hn')) (hb.trans hv)

theorem lateInteger : ∀ (b : ℕ) (t : ℝ) (z : ℕ → ℤ), 2 ≤ b →
    (∀ n, |(b:ℝ)^n*t-z n| < 1/((b:ℝ)+1)) → t=(z 0:ℝ) := by
  intro b t z hb h
  have bp : (1:ℝ)<b := by exact_mod_cast (show 1<b by omega)
  have hex : ∀ n, z (n+1)=(b:ℤ)*z n := by
    intro n
    have u : 1/((b:ℝ)+1)+b*(1/((b:ℝ)+1))=1 := by field_simp; ring
    obtain ⟨a,c⟩ := abs_lt.mp (h n)
    obtain ⟨d,e⟩ := abs_lt.mp (h (n+1))
    rw [pow_succ] at d e
    have z1 := mul_lt_mul_of_pos_left a (show (0:ℝ)<b by linarith)
    have z2 := mul_lt_mul_of_pos_left c (show (0:ℝ)<b by linarith)
    apply sub_eq_zero.mp
    apply F26.tinyInt <;> push_cast <;> linarith
  apply sub_eq_zero.mp
  apply F26.boundedPowers b _ bp
  intro n
  have he : (z n:ℝ)=(b:ℝ)^n*(z 0:ℝ) := by
    induction n with
    | zero => simp
    | succ i ih => rw [hex]; push_cast; rw [ih,pow_succ]; ring
  rw [mul_sub, ← he]
  exact (h n).trans ((div_lt_iff₀ (by linarith : (0:ℝ)<b+1)).mpr (by linarith))

end F27
