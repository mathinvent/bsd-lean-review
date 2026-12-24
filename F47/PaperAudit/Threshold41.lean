module
public import PaperAudit.PrimeMean40
public import PaperAudit.Series40
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace F41

@[expose] def above (J : ℕ → ℝ) : Prop :=
  ∃ b : ℝ, 3/10 < b ∧ ∀ n : ℕ, ∃ m ≥ n, b < J m

theorem aboveOfLimit : ∀ (J : ℕ → ℝ) (L : ℝ), Tendsto J atTop (𝓝 L) →
    3/10 < L → F41.above J := by
  intro J L h t
  obtain ⟨b,g,k⟩ := exists_between t
  obtain ⟨N,l⟩ := eventually_atTop.1 (h.eventually (lt_mem_nhds k))
  exact ⟨b,g,fun n => ⟨max N n, le_max_right _ _, l _ (le_max_left _ _)⟩⟩

theorem belowOfLimit : ∀ (J : ℕ → ℝ) (L : ℝ), Tendsto J atTop (𝓝 L) →
    L < 3/10 → ¬ F41.above J := by
  rintro J L h t ⟨b,g,k⟩
  obtain ⟨N,l⟩ := eventually_atTop.1 (h.eventually (gt_mem_nhds (t.trans g)))
  obtain ⟨m,r,s⟩ := k N
  exact lt_asymm s (l m r)

theorem trivialScore : ∀ C : ℝ, |C| < 1/1000 → 999/1000 < Real.exp (-|C|) := by
  intro C h
  linarith [Real.add_one_le_exp (-|C|)]

theorem obstructedScore : ∀ C : ℝ, 29 < C → Real.exp (-|C|) < 1/30 := by
  intro C h
  rw [Real.exp_neg, inv_eq_one_div]
  exact one_div_lt_one_div_of_lt (by norm_num) (by
    linarith [le_abs_self C, Real.add_one_le_exp (|C|)])

theorem thresholdIff : ∀ (J : ℕ → ℝ) (R U : Prop) (C : ℝ),
    (R → Tendsto J atTop (𝓝 (Real.exp (-|C|)))) →
    (R → U → |C| < 1/1000) → (R → ¬U → 29 < C) →
    (¬R → ∀ᶠ n in atTop, J n ≤ 3/10) →
    (F41.above J ↔ R ∧ U) := by
  intro J R U C h s g d
  constructor
  · intro e
    have r : R := by
      apply F40.boundedCriterion J R d
      obtain ⟨b,t,k⟩ := e
      intro n
      obtain ⟨m,u,v⟩ := k n
      exact ⟨m,u,t.trans v⟩
    refine ⟨r,?_⟩
    by_contra w
    exact belowOfLimit _ _ (h r) ((obstructedScore _ (g r w)).trans (by norm_num)) e
  · rintro ⟨r,u⟩
    exact aboveOfLimit _ _ (h r) (lt_trans (by norm_num) (trivialScore _ (s r u)))

theorem scoreLower : ∀ (e : ℕ → ℝ) (C K : ℝ) (n : ℕ),
    F40.cost (fun i => e i-C) n ≤ K →
    (n:ℝ)*(1-|C|)-K ≤ ∑ i ∈ Finset.range n, Real.exp (-|e i|) := by
  intro e C K n h
  have h1 := (abs_le.mp ((F40.compareCosts e C n).trans h)).2
  have h2 : ∑ i ∈ Finset.range n, ((1:ℝ)-|e i|) ≤ ∑ i ∈ Finset.range n, Real.exp (-|e i|) := by
    apply Finset.sum_le_sum
    intro i _
    linarith [Real.add_one_le_exp (-|e i|)]
  rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one] at h2
  unfold F40.cost at h1
  linarith

theorem uniformMargin : ∀ (e : ℕ → ℝ) (C K : ℝ),
    |C| < 1/1000 → (∀ n, F40.cost (fun i => e i-C) n ≤ K) →
    ∀ᶠ n : ℕ in atTop, (99/100:ℝ)*n < ∑ i ∈ Finset.range n, Real.exp (-|e i|) := by
  intro e C K h k
  obtain ⟨m,t⟩ := exists_nat_gt (1000*K)
  filter_upwards [eventually_ge_atTop m] with n hn
  have a : (m:ℝ) ≤ n := by exact_mod_cast hn
  have b := mul_le_mul_of_nonneg_left h.le (Nat.cast_nonneg (α := ℝ) n)
  apply lt_of_lt_of_le _ (scoreLower e C K n (k n))
  linarith [Nat.cast_nonneg (α := ℝ) n]

@[expose] def lowerGap (J : ℕ → ℝ) : Prop :=
  ∃ a : ℝ, 48/10^15 < a ∧ ∀ᶠ n in atTop, a ≤ J n

theorem gapTransfer : ∀ (J : ℕ → ℝ) (R U : Prop) (C : ℝ),
    (R → Tendsto J atTop (𝓝 (Real.exp (-|C|)))) →
    (R → U → |C| < 1/1000) → (R → ¬U → 29 < C) →
    (¬R → ∀ᶠ n in atTop, J n ≤ 3/10) →
    (R → ¬U → Real.exp (-|C|) ≤ 48/10^15) →
    (¬R → ∀ a : ℝ, 0 < a → ¬ ∀ᶠ n in atTop, a ≤ J n) →
    (F41.above J ↔ F41.lowerGap J) := by
  intro J R U C h s g d u w
  rw [thresholdIff J R U C h s g d]
  constructor
  · rintro ⟨r,t⟩
    exact ⟨999/1000,by norm_num, (h r).eventually (le_mem_nhds (trivialScore C (s r t)))⟩
  · rintro ⟨a,k,l⟩
    have r : R := by by_contra z; exact w z a (by linarith) l
    refine ⟨r,?_⟩
    by_contra z
    obtain ⟨n,f,q⟩ := (l.and ((h r).eventually (gt_mem_nhds ((u r z).trans_lt k)))).exists
    exact (not_lt_of_ge f) q

theorem commonTriple : ∀ (a b : ℝ) (H : Prop), 0.99999989 < b →
    (H → a=b) → (¬H → a=0) → (0 < a ↔ H) := by
  intro a b H k u v
  constructor
  · intro h
    by_contra f
    linarith [v f]
  · intro h
    linarith [u h]

theorem cofinalSupport : ∀ (P : ℕ → Prop) (b : ℕ → ℝ),
    (∀ y, 0 < b y ↔ ∀ p ≤ y, P p) →
    ((∀ n, ∃ y ≥ n, 0 < b y) ↔ ∀ p, P p) := by
  intro P b h
  constructor
  · intro t p
    obtain ⟨y,u,v⟩ := t p
    exact (h y).mp v p u
  · exact fun t n => ⟨n,le_rfl,(h n).mpr (fun p _ => t p)⟩

end F41
