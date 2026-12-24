module
public import PaperAudit.Mass38
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 4000000
namespace F38

theorem integerLimit : ∀ (s f : ℕ → ℕ) (x : ℝ), Monotone s →
    Tendsto f atTop atTop → Tendsto (fun j => (s (f j):ℝ)) atTop (𝓝 x) →
    ∃ n : ℕ, x = (n:ℝ) ∧ ∀ᶠ j in atTop, s j = n := by
  intro s f x hs hf h
  obtain ⟨i,k⟩ := eventually_atTop.1 ((h.eventually (lt_mem_nhds
    (show x-1/3 < x by linarith))).and (h.eventually (gt_mem_nhds
    (show x < x+1/3 by linarith))))
  have const : ∀ j ≥ i, s (f j)=s (f i) := by
    intro j hj
    have r : (s (f j):ℝ)-1 < s (f i) := by linarith [(k j hj).2,(k i le_rfl).1]
    have t : (s (f i):ℝ)-1 < s (f j) := by linarith [(k i le_rfl).2,(k j hj).1]
    have a : s (f j) < s (f i)+1 := by
      exact_mod_cast (show (s (f j):ℝ) < s (f i)+1 by linarith)
    have b : s (f i) < s (f j)+1 := by
      exact_mod_cast (show (s (f i):ℝ) < s (f j)+1 by linarith)
    omega
  refine ⟨s (f i),?_,?_⟩
  · apply tendsto_nhds_unique h
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop i] with j hj
    exact congrArg Nat.cast (const j hj).symm
  · filter_upwards [eventually_ge_atTop (f i)] with j hj
    obtain ⟨n,hn,hm⟩ := ((eventually_ge_atTop i).and (hf.eventually (eventually_ge_atTop j))).exists
    exact le_antisymm ((hs hm).trans (const n hn).le) (hs hj)

theorem oneHit : ∀ (r a : ℕ) (s f : ℕ → ℕ) (P : ℕ → ℝ) (W : ℝ),
    Monotone s → (∀ᶠ j in atTop, 1 ≤ s j ∧ (s j:ℝ) ≤ Real.sqrt j) →
    (a > r → Tendsto P atTop (𝓝 0)) →
    (a < r → ∀ᶠ j in atTop, 2*Real.sqrt (j:ℕ) < |P j|) →
    (a = r → Tendsto P atTop (𝓝 W)) →
    Tendsto f atTop atTop → Tendsto (fun j => P (f j)/(s (f j):ℝ)) atTop (𝓝 1) →
    a = r ∧ ∃ n : ℕ, W = (n:ℝ) ∧ ∀ᶠ j in atTop, s j = n := by
  intro r a s f P W h b h1 h2 h3 hf hit
  have close := (hit.eventually (lt_mem_nhds (show (1:ℝ)/2<1 by norm_num))).and
    (hit.eventually (gt_mem_nhds (show (1:ℝ)<2 by norm_num)))
  have eq : a = r := by
    rcases lt_trichotomy a r with k|k|k
    · obtain ⟨j,⟨c,d⟩,⟨e,g⟩,u⟩ := (close.and (hf.eventually (b.and (h2 k)))).exists
      have m : (1:ℝ) ≤ s (f j) := by exact_mod_cast e
      have p : (0:ℝ)<s (f j) := by linarith
      have v := (lt_div_iff₀ p).mp c
      have w := (div_lt_iff₀ p).mp d
      have z : |P (f j)| ≤ 2*Real.sqrt (f j) := by
        rw [abs_le]
        constructor <;> linarith
      exact False.elim (not_lt_of_ge z u)
    · exact k
    · have h0 := (h1 k).eventually (gt_mem_nhds (show (0:ℝ)<1/2 by norm_num))
      obtain ⟨j,⟨c,_⟩,⟨e,_⟩,z⟩ := (close.and (hf.eventually (b.and h0))).exists
      have m : (1:ℝ) ≤ s (f j) := by exact_mod_cast e
      have v := (lt_div_iff₀ (show (0:ℝ) < s (f j) by linarith)).mp c
      exact False.elim (by linarith)
  refine ⟨eq,integerLimit s f W h hf ?_⟩
  have q := ((h3 eq).comp hf).div hit (by norm_num)
  rw [div_one] at q
  apply q.congr'
  filter_upwards [close, hf.eventually b] with j e t
  have m : (1:ℝ) ≤ s (f j) := by exact_mod_cast t.1
  have p : 0 < P (f j) := by
    linarith [(lt_div_iff₀ (show (0:ℝ)<s (f j) by linarith)).mp e.1]
  change P (f j) / (P (f j) / (s (f j):ℝ)) = (s (f j):ℝ)
  have sp : 0 < (s (f j):ℝ) := by linarith
  field_simp

theorem oneHitConverse : ∀ (s : ℕ → ℕ) (P : ℕ → ℝ) (n : ℕ), 0 < n →
    (∀ᶠ j in atTop, s j = n) → Tendsto P atTop (𝓝 (n:ℝ)) →
    Tendsto (fun j => P j/(s j:ℝ)) atTop (𝓝 1) := by
  intro s P n b h g
  have v := g.div_const (n:ℝ)
  rw [div_self (by positivity : (n:ℝ) ≠ 0)] at v
  apply v.congr'
  filter_upwards [h] with j hj
  simp [hj]

end F38
