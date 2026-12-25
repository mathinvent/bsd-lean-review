module
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity

public section
set_option autoImplicit false
namespace F52
open Filter Topology

/-- N is the complete numerator, including the approximation error.
    S is the kernel cardinality, viewed as a real number. -/
noncomputable def weight (N S : ℕ → ℝ) (n : ℕ) : ℝ :=
  Real.exp (-(Real.log 2) * min 2 (max 0 (N n / S n)))

noncomputable def mean (N S : ℕ → ℝ) (j : ℕ) : ℝ :=
  (∑ n ∈ Finset.Ioc (2^j) (2^(j+1)), (weight N S n)^j) / (2:ℝ)^j

theorem shellCard (j : ℕ) :
    (Finset.Ioc (2^j : ℕ) (2^(j+1))).card = 2^j := by
  rw [Nat.card_Ioc, pow_succ]
  omega

theorem weightBound (N S : ℕ → ℝ) (n : ℕ) (a M : ℝ)
    (ha : 0 < a) (hN : a ≤ N n) (hs : 0 < S n) (hm : S n ≤ M) :
    weight N S n ≤ Real.exp (-(Real.log 2) * min 2 (a / M)) := by
  have h : a / M ≤ N n / S n := div_le_div₀ (ha.le.trans hN) hN hs hm
  exact Real.exp_le_exp.mpr
    (mul_le_mul_of_nonpos_left (min_le_min le_rfl (le_max_of_le_right h))
      (neg_nonpos.mpr (Real.log_pos (by norm_num : (1:ℝ) < 2)).le))

theorem shellBound (N S : ℕ → ℝ) (j : ℕ) (a M : ℝ) (ha : 0 < a)
    (data : ∀ n ∈ Finset.Ioc (2^j : ℕ) (2^(j+1)), a ≤ N n ∧ 0 < S n ∧ S n ≤ M) :
    mean N S j ≤ Real.exp (-(Real.log 2) * min 2 (a / M)) ^ j := by
  unfold mean
  apply (div_le_iff₀ (by positivity : 0 < (2:ℝ)^j)).mpr
  let b := Real.exp (-(Real.log 2) * min 2 (a / M))
  calc
    _ ≤ ∑ _n ∈ Finset.Ioc (2^j : ℕ) (2^(j+1)), b ^ j := by
      apply Finset.sum_le_sum
      intro n hn
      obtain ⟨hN, hs, hm⟩ := data n hn
      exact pow_le_pow_left₀ (Real.exp_pos _).le (weightBound N S n a M ha hN hs hm) j
    _ = _ := by rw [Finset.sum_const, shellCard, nsmul_eq_mul]; simp [b, mul_comm]

theorem firstGrowth (N S : ℕ → ℝ) (a M : ℝ) (ha : 0 < a) (hM : 0 < M)
    (data : ∀ᶠ n in atTop, a ≤ N n ∧ 0 < S n ∧ S n ≤ M) (k : ℕ) :
    Tendsto (fun j : ℕ => (j:ℝ)^k * mean N S j) atTop (𝓝 0) := by
  let b := Real.exp (-(Real.log 2) * min 2 (a / M))
  have h1 : b < 1 := Real.exp_lt_one_iff.mpr
    (mul_neg_of_neg_of_pos (neg_neg_of_pos (Real.log_pos (by norm_num : (1:ℝ)<2)))
    (lt_min (by norm_num) (div_pos ha hM)))
  have ht := tendsto_pow_const_mul_const_pow_of_lt_one k (Real.exp_pos _).le h1
  obtain ⟨m, hm⟩ := eventually_atTop.1 data
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds ht ?_ ?_
  · exact Eventually.of_forall fun j => by unfold mean weight; positivity
  · filter_upwards [eventually_ge_atTop m] with j hj
    refine mul_le_mul_of_nonneg_left (shellBound N S j a M ha ?_) (by positivity)
    intro n hn
    have h := (Finset.mem_Ioc.mp hn).1
    exact hm n (le_trans hj ((Nat.lt_two_pow_self).le.trans h.le))

end F52
