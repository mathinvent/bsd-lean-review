module
public import PaperAudit.Terms
public import PaperAudit.Limit
public import Mathlib.Tactic.NormNum
public section
set_option autoImplicit false
open Filter Topology
namespace F25

theorem normStep : ∀ (x y a b u : ℝ), a-x = -u*(y+b) → b-y = u*(x+a) →
    a^2 + b^2 = x^2 + y^2 := by
  intro x y a b u h k
  linarith only [congrArg (fun z : ℝ => (a+x)*z) h, congrArg (fun z : ℝ => (b+y)*z) k]

theorem slowStep : ∀ (x y a b u : ℝ), a-x = -u*(y+b) → |y| ≤ 1 → |b| ≤ 1 →
    |a-x| ≤ 2*|u| := by
  intro x y a b u h hy hb
  rw [h, abs_mul, abs_neg, mul_comm 2]
  exact mul_le_mul_of_nonneg_left ((abs_add_le y b).trans (by linarith)) (abs_nonneg _)

theorem prefixDrift : ∀ (u x : ℕ → ℝ) (n : ℕ), x 0 = 1 →
    (∀ j < n, |x (j+1)-x j| ≤ 2*|u j|) →
    |x n - 1| ≤ 2 * ∑ i ∈ Finset.range n, |u i| := by
  intro u x n h h'
  induction n with
  | zero => simp [h]
  | succ n ih =>
    rw [Finset.sum_range_succ, show x (n+1)-1 = x (n+1)-x n+(x n-1) by ring]
    exact (abs_add_le _ _).trans (by linarith [h' n (by omega), ih (fun j hj => h' j (by omega))])

theorem blockLower : ∀ (x : ℕ → ℝ) (n : ℕ), (∀ j ≤ n, |x j - 1| ≤ 1/2) →
    (n:ℝ) ≤ ∑ j ∈ Finset.range n, (x j + x (j+1)) := by
  intro x n h
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, Nat.cast_succ]
    linarith [(abs_le.mp (h n (by omega))).1, (abs_le.mp (h (n+1) (by omega))).1,
      ih (fun j hj => h j (by omega))]

theorem transportIdentity : ∀ (n : ℕ) (x y v : ℕ → ℝ),
    (∀ j < n, x j + x (j+1) = v j * (y (j+1)-y j)) →
    (∑ j ∈ Finset.range n, (x j + x (j+1))) =
      v n*y n - v 0*y 0 + ∑ j ∈ Finset.range n, (v j-v (j+1))*y (j+1) := by
  intro n x y v h
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, Finset.sum_range_succ, h n (by omega), ih (fun j hj => h j (by omega))]
    ring

theorem transportBound : ∀ (n : ℕ) (x y v : ℕ → ℝ) (B : ℝ),
    (∀ j < n, x j + x (j+1) = v j * (y (j+1)-y j)) →
    (∀ j ≤ n, |y j| ≤ 1) → |v n| ≤ B → |v 0| ≤ B →
    |∑ j ∈ Finset.range n, (x j + x (j+1))| ≤
      2*B + ∑ j ∈ Finset.range n, |v j - v (j+1)| := by
  intro n x y v B h hy hn hz
  have aux (w : ℝ) (i : ℕ) (hi : i ≤ n) : |w*y i| ≤ |w| := by
    rw [abs_mul]
    simpa using mul_le_mul_of_nonneg_left (hy i hi) (abs_nonneg w)
  rw [transportIdentity n x y v h]
  refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
  · refine (abs_sub _ _).trans ?_
    linarith [aux (v n) n le_rfl, aux (v 0) 0 (Nat.zero_le n)]
  · exact (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j hj =>
      aux _ _ (Finset.mem_range.mp hj))

theorem boundedAlternative : ∀ (P : Prop) (S : ℕ → ℝ),
    (P → ∀ᶠ n : ℕ in atTop, (n:ℝ) ≤ S n) →
    (¬ P → ∃ B : ℝ, ∀ᶠ n : ℕ in atTop, S n ≤ B) →
    (P ↔ ∀ B : ℝ, ∃ᶠ n : ℕ in atTop, B < S n) := by
  intro P S h k
  constructor
  · intro hp B
    have he : ∀ᶠ n : ℕ in atTop, B < (n:ℝ) :=
      tendsto_natCast_atTop_atTop.eventually (eventually_gt_atTop B)
    exact ((he.and (h hp)).mono (fun _ hi => hi.1.trans_le hi.2)).frequently
  · intro h'
    by_contra hp
    obtain ⟨B,hB⟩ := k hp
    exact (h' B) (hB.mono (fun _ hi => not_lt.mpr hi))

theorem rotationCriterion : ∀ (P : Prop) (x y u : ℕ → ℕ → ℝ),
    (∀ m, x m 0 = 1) → (∀ m j, |y m j| ≤ 1) →
    (∀ m j, x m (j+1) - x m j = -(u m j)*(y m j + y m (j+1))) →
    (∀ m j, y m (j+1) - y m j = u m j*(x m j + x m (j+1))) →
    (P → ∀ᶠ m : ℕ in atTop, ∀ k ≤ m, (∑ j ∈ Finset.range k, |u m j|) ≤ 1/4) →
    (¬P → ∃ C : ℝ, ∀ᶠ m : ℕ in atTop, (∀ j ≤ m, u m j ≠ 0 ∧ |(u m j)⁻¹| ≤ C) ∧
      (∑ j ∈ Finset.range m, |(u m j)⁻¹ - (u m (j+1))⁻¹|) ≤ C) →
    (P ↔ ∀ B : ℝ, ∃ᶠ m : ℕ in atTop, B < ∑ j ∈ Finset.range m, (x m j + x m (j+1))) := by
  intro P x y u hx hy h1 h2 hlow hupp
  apply boundedAlternative P (fun m => ∑ j ∈ Finset.range m, (x m j + x m (j+1)))
  · intro hp
    refine (hlow hp).mono ?_
    intro m hm
    apply blockLower
    intro k hk
    refine (prefixDrift (u m) (x m) k (hx m) ?_).trans (by linarith [hm k hk])
    intro j _
    exact slowStep _ _ _ _ _ (h1 m j) (hy m j) (hy m (j+1))
  · intro hp
    obtain ⟨C,hC⟩ := hupp hp
    refine ⟨3*C,hC.mono ?_⟩
    intro m hm
    have lemma1 : ∀ j < m, x m j + x m (j+1) = (u m j)⁻¹ * (y m (j+1)-y m j) := by
      intro j hj
      rw [h2, inv_mul_cancel_left₀ (hm.1 j hj.le).1]
    have hb := transportBound m (x m) (y m) (fun j => (u m j)⁻¹) C lemma1
      (fun j _ => hy m j) (hm.1 m le_rfl).2 (hm.1 0 (Nat.zero_le m)).2
    exact ((le_abs_self _).trans hb).trans (by linarith [hm.2])

theorem phaseGap : ∀ (y H : ℝ), 0 < y → y < 2 → 2 ≤ H →
    0 < y/H ∧ y/H < 1 := by
  intro y H h h' hH
  have : 0 < H := by linarith
  exact ⟨div_pos h this, (div_lt_one this).mpr (by linarith)⟩

theorem phaseCutoff : ∀ (x L : ℝ), |x| < 3 / 10^174 → L^2 ≤ 2*|x| → L < 245 / 10^89 := by
  intro x L hx hL
  by_contra! h
  nlinarith [mul_self_le_mul_self (by norm_num : (0:ℝ) ≤ 245/10^89) h]

theorem halfInteger : ∀ (b h k : ℕ) (W : ℝ), 0 < b → b ≤ 102 → 0 < h →
    (h = 1 ∨ 103 ≤ h) → 0 < W → |W-1| < 1/103 →
    (b:ℝ)*W = (k:ℝ)*h → h = 1 ∧ W = 1 := by
  intro b h k W hb hb' hh hd hw he eq
  have bp : (0:ℝ) < b := by exact_mod_cast hb
  have bl : (b:ℝ) ≤ 102 := by exact_mod_cast hb'
  have hp : (0:ℝ) < h := by exact_mod_cast hh
  have hk : 0 < k := by
    by_contra! h0
    have : k=0 := by omega
    rw [this,Nat.cast_zero,zero_mul] at eq
    exact (mul_pos bp hw).ne' eq
  have kp : (1:ℝ) ≤ k := by exact_mod_cast hk
  obtain ⟨hl,hu⟩ := abs_lt.mp he
  have h1 : h=1 := by
    rcases hd with z|z
    · exact z
    have hz : (103:ℝ) ≤ h := by exact_mod_cast z
    nlinarith
  rw [h1,Nat.cast_one,mul_one] at eq
  have hz : b=k := by
    rcases lt_trichotomy b k with l|e|g
    · have l' : (b:ℝ)+1 ≤ k := by exact_mod_cast l
      nlinarith
    · exact e
    · have g' : (k:ℝ)+1 ≤ b := by exact_mod_cast g
      nlinarith
  subst k
  exact ⟨h1, mul_left_cancel₀ bp.ne' (eq.trans (mul_one _).symm)⟩

end F25
