module
public import PaperAudit.Recover38
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 4000000
namespace F39

theorem geometricLimit : ∀ (T : ℕ → ℝ) (C L : ℝ),
    Tendsto (fun n : ℕ => (n:ℝ)*(T n-C)) atTop (𝓝 L) →
    Tendsto T atTop (𝓝 C) := by
  intro T C L a
  have b := (a.div_atTop (tendsto_natCast_atTop_atTop (R := ℝ))).add_const C
  rw [zero_add] at b
  apply b.congr'
  filter_upwards [eventually_gt_atTop 0] with n hn
  have x : (n:ℝ) ≠ 0 := by positivity
  change (n:ℝ)*(T n-C)/n+C = T n
  field_simp
  ring

theorem shiftedLimit : ∀ (T : ℕ → ℝ) (C L : ℝ) (k : ℕ),
    Tendsto (fun n : ℕ => (n:ℝ)*(T n-C)) atTop (𝓝 L) →
    Tendsto (fun n : ℕ => (n:ℝ)*(T (n+k)-C)) atTop (𝓝 L) := by
  intro T C L k h
  have r := tendsto_add_atTop_nat k
  have a := h.comp r
  have b := ((geometricLimit T C L h).comp r).sub_const C
  rw [sub_self] at b
  have d := a.sub (b.const_mul (k:ℝ))
  rw [mul_zero,sub_zero] at d
  apply d.congr'
  apply Eventually.of_forall
  intro n
  change ((↑(n+k):ℝ)*(T (n+k)-C)-(k:ℝ)*(T (n+k)-C))=_
  push_cast
  ring

theorem finiteDrift : ∀ (T : ℕ → ℝ) (C L : ℝ),
    Tendsto (fun n : ℕ => (n:ℝ)*(T n-C)) atTop (𝓝 L) →
    Tendsto (fun n : ℕ => (n:ℝ)*(T (n+2)-3*T (n+1)+2*T n)) atTop (𝓝 0) := by
  intro T C L h
  have e := ((shiftedLimit T C L 2 h).sub ((shiftedLimit T C L 1 h).const_mul 3)).add
    (h.const_mul 2)
  rw [show L-3*L+2*L=0 by ring] at e
  apply e.congr'
  apply Eventually.of_forall
  intro n
  dsimp
  ring

theorem intervalEventually : ∀ (T : ℕ → ℝ) (C L : ℝ),
    132 < L → L < 133 → Tendsto (fun n : ℕ => (n:ℝ)*(T n-C)) atTop (𝓝 L) →
    ∀ᶠ n : ℕ in atTop, 132 < (n:ℝ)*(T n-C) ∧ (n:ℝ)*(T n-C) < 133 := by
  intro T C L a b h
  exact (h.eventually (lt_mem_nhds a)).and (h.eventually (gt_mem_nhds b))

theorem windowRecurrence : ∀ (T : ℕ → ℝ) (C L : ℝ),
    132 < L → L < 133 → Tendsto (fun n : ℕ => (n:ℝ)*(T n-C)) atTop (𝓝 L) →
    ((∀ N : ℕ, ∃ n ≥ N, 132 < (n:ℝ)*T n ∧ (n:ℝ)*T n < 133) ↔ C=0) := by
  intro T C L a b h
  obtain ⟨m,e⟩ := eventually_atTop.1 (intervalEventually T C L a b h)
  constructor
  · intro hits
    by_contra v
    have p := abs_pos.mpr v
    obtain ⟨r,hr⟩ := exists_nat_gt (1/|C|)
    obtain ⟨n,l,u,w⟩ := hits (max m r)
    obtain ⟨k,t⟩ := e n ((le_max_left _ _).trans l)
    have i : 1 < (n:ℝ)*|C| :=
      (div_lt_iff₀ p).mp (hr.trans_le (by exact_mod_cast ((le_max_right _ _).trans l)))
    rcases le_total 0 C with c|c
    · rw [abs_of_nonneg c] at i
      linarith
    · rw [abs_of_nonpos c] at i
      linarith
  · intro j N
    subst C
    refine ⟨max N m,le_max_left _ _,?_⟩
    simpa only [sub_zero] using e (max N m) (le_max_right _ _)

theorem tailGrowth : ∀ d : ℕ, (1:ℝ)+15*d ≤ 16^d := by
  intro d
  induction d with
  | zero => norm_num
  | succ d ih =>
    rw [pow_succ,Nat.cast_succ]
    linarith [show (0:ℝ) ≤ d by positivity]

theorem sparseSeparation : ∀ (j r s : ℝ) (d : ℕ), 0 < j → 0 < d → 2 < j*r →
    16^d*r ≤ s → j*(s-r) ≤ 5*d+2 → False := by
  intro j r s d a b c e f
  have u : 1 ≤ (d:ℝ) := by exact_mod_cast b
  have t : 0 < j*r := by linarith
  have q := mul_le_mul_of_nonneg_left e a.le
  have v := mul_le_mul_of_nonneg_right (tailGrowth d) t.le
  linarith [mul_le_mul_of_nonneg_left c.le (by linarith : (0:ℝ) ≤ d)]

theorem extraPower : ∀ (x y t : ℝ), 0 ≤ t → 5*t ≤ y → -t ≤ x →
    0 ≤ (x+y)^2-3*t*y := by
  intro x y t i j k
  nlinarith [mul_nonneg (show 0 ≤ y by linarith) (show 0 ≤ x+t by linarith),
    mul_nonneg (show 0 ≤ y by linarith) (show 0 ≤ y-5*t by linarith),sq_nonneg x]

end F39
