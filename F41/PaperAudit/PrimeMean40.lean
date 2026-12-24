module
public import PaperAudit.Sparse39
public import PaperAudit.Limits39
public import Mathlib.Analysis.SpecificLimits.Normed
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 4000000
namespace F40

@[expose] noncomputable def cost (e : ℕ → ℝ) (n : ℕ) : ℝ :=
  ∑ i ∈ Finset.range n, |e i|

@[expose] def smallMean (e : ℕ → ℝ) : Prop :=
  ∀ δ : ℝ, 0 < δ → ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧ F40.cost e n < δ*n

theorem compareCosts : ∀ (e : ℕ → ℝ) (C : ℝ) (n : ℕ),
    |F40.cost e n - n*(|C|)| ≤ F40.cost (fun i => e i-C) n := by
  intro e C n
  unfold cost
  rw [show (n:ℝ)*|C| = ∑ _i ∈ Finset.range n, |C| by simp, ← Finset.sum_sub_distrib]
  exact le_trans (Finset.abs_sum_le_sum_abs _ _)
    (Finset.sum_le_sum fun i _ => abs_abs_sub_abs_le_abs_sub (e i) C)

theorem costCorrection : ∀ (e : ℕ → ℝ) (C : ℝ), Summable (fun i => |e i-C|) →
    ∃ K : ℝ, Tendsto (fun n : ℕ => F40.cost e n - n*|C|) atTop (𝓝 K) := by
  intro e C h
  have s : Summable (fun i => |e i|-|C|) := by
    apply Summable.of_norm_bounded h
    intro i
    rw [Real.norm_eq_abs]
    exact abs_abs_sub_abs_le_abs_sub (e i) C
  refine ⟨∑' i, (|e i|-|C|), ?_⟩
  simpa only [F40.cost,Finset.sum_sub_distrib, Finset.sum_const,Finset.card_range,nsmul_eq_mul]
    using s.hasSum.tendsto_sum_nat

theorem boundedCosts : ∀ e : ℕ → ℝ, Summable (fun i => |e i|) →
    ∃ K : ℝ, ∀ n : ℕ, F40.cost e n ≤ K := by
  intro e h
  exact ⟨_, fun n => h.sum_le_tsum (Finset.range n) (fun i _ => abs_nonneg (e i))⟩

theorem boundedSmall : ∀ (e : ℕ → ℝ) (K : ℝ), (∀ n, F40.cost e n ≤ K) → F40.smallMean e := by
  intro e K h δ hd N
  obtain ⟨m,hm⟩ := exists_nat_gt (K/δ)
  have t : K < (m:ℝ)*δ := (div_lt_iff₀ hd).mp hm
  refine ⟨N+m, by omega, ?_⟩
  apply lt_of_le_of_lt (h _)
  push_cast
  nlinarith [mul_nonneg (Nat.cast_nonneg (α := ℝ) N) hd.le]

theorem centeredZero : ∀ (e : ℕ → ℝ) (C : ℝ),
    Summable (fun i => |e i-C|) → F40.smallMean e → C=0 := by
  intro e C h sm
  obtain ⟨K,b⟩ := boundedCosts (fun i => e i-C) h
  by_contra hn
  have p := half_pos (abs_pos.mpr hn)
  obtain ⟨N,hN⟩ := exists_nat_gt (K/(|C|/2))
  obtain ⟨n,l,u⟩ := sm _ p N
  have t := (div_lt_iff₀ p).mp (lt_of_lt_of_le hN (show (N:ℝ) ≤ n by exact_mod_cast l))
  have v := (abs_le.mp ((compareCosts e C n).trans (b n))).1
  linarith

theorem meanGap : ∀ (e : ℕ → ℝ) (δ : ℝ), 0 < δ →
    (∀ᶠ n : ℕ in atTop, δ*n ≤ F40.cost e n) → ¬ F40.smallMean e := by
  intro e δ p a h
  obtain ⟨N,x⟩ := eventually_atTop.1 a
  obtain ⟨n,b,c⟩ := h δ p N
  exact not_lt_of_ge (x n b) c

theorem meanRecovers : ∀ (e : ℕ → ℝ) (s W : ℝ), 0 < s → 0 < W →
    (Summable (fun i => |e i-2*Real.log (s/W)|) ∨
      ∃ δ : ℝ, 0 < δ ∧ ∀ᶠ n : ℕ in atTop, δ*n ≤ F40.cost e n) →
    F40.smallMean e → s=W ∧ Summable (fun i => |e i|) := by
  intro e s W x y h sm
  rcases h with h|⟨δ,p,g⟩
  · have z := centeredZero e _ h sm
    exact ⟨F39.logEquality s W x y z, by simpa only [z,sub_zero] using h⟩
  · exact False.elim (meanGap e δ p g sm)

theorem medianPair : ∀ (u v a : ℝ), u ≤ 0 → 0 ≤ v →
    |u|+|v| ≤ |u-a|+|v-a| := by
  intro u v a h k
  rw [abs_of_nonpos h, abs_of_nonneg k]
  linarith [neg_le_abs (u-a),le_abs_self (v-a)]

theorem driftPair : ∀ (l u v : ℝ), 4*(v-u) ≤ |l-4*u|+|l-4*v| := by
  intro l u v
  linarith [le_abs_self (l-4*u),neg_le_abs (l-4*v)]

end F40
