module
public import PaperAudit.Pair47
public import PaperAudit.General47
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace F48

theorem meanLayer : ∀ (G : Type) [AddCommGroup G] (p m : ℕ) (x y : G),
    m • (p • x - p • y) = 0 ↔ (m*p) • (x-y) = 0 := by
  intro G _ p m x y
  rw [mul_smul, smul_sub p x y]

theorem meanCalibrate : ∀ (D : ℕ → ℝ) (h : ℝ) (g : ℕ), 0 < h →
    (∀ a, a < g → h*D a ≤ D (a+1)) →
    ∀ a, a < g → D a / h^a ≤ D (a+1) / h^(a+1) := by
  intro D h g pos step a ha
  rw [pow_succ, div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [mul_le_mul_of_nonneg_right (step a ha) (pow_pos pos a).le]

theorem meanTelescope : ∀ (B : ℕ → ℝ) (a : ℕ), B 0 = 1 →
    1 + ∑ i ∈ Finset.range a, (B (i+1) - B i) = B a := by
  intro B a b
  induction a with
  | zero => simp [b]
  | succ i ih =>
    rw [Finset.sum_range_succ]
    linarith

theorem meanWeights : ∀ (B : ℕ → ℝ) (p : ℝ) (a : ℕ), B 0 = 1 → 1 ≤ p →
    (∀ i, i < a → B i ≤ B (i+1)) →
    B a ≤ 1 + ∑ i ∈ Finset.range a, p^(i+1)*(B (i+1) - B i) ∧
    1 + ∑ i ∈ Finset.range a, p^(i+1)*(B (i+1) - B i) ≤ p^a*B a := by
  intro B p a b hp m
  have h := meanTelescope B a b
  constructor
  · apply le_trans h.ge
    apply add_le_add (le_refl (1:ℝ))
    apply Finset.sum_le_sum
    intro i hi
    exact le_mul_of_one_le_left (sub_nonneg.mpr (m i (Finset.mem_range.mp hi)))
      (one_le_pow₀ hp)
  · rw [← h, mul_add, mul_one, Finset.mul_sum]
    apply add_le_add (one_le_pow₀ hp)
    apply Finset.sum_le_sum
    intro i hi
    have z := Finset.mem_range.mp hi
    exact mul_le_mul_of_nonneg_right (pow_le_pow_right₀ hp (show i+1 ≤ a from z)) (sub_nonneg.mpr (m i z))

theorem meanInverse : ∀ (u w s : ℝ), 0 < w → 0 < s → u = w/(s+w) →
    (1-u)/u = s/w := by
  intro u w s pw ps eq
  subst u
  field_simp
  ring

theorem meanClip : ∀ (u e w s m : ℝ), 0 ≤ u → 0 < e → 0 < w → 0 < s →
    0 ≤ m → m ≤ s → u ≤ w/(s+w)+e → 2*e*(s+w) ≤ s →
    e*m ≤ w → m ≤ 8*w*((1-u)/(u+e)) := by
  intro u e w s m hu pe pw ps pm hm up small budget
  have pp : 0 < s+w := by positivity
  have pu := (le_div_iff₀ pp).mp (show u-e ≤ w/(s+w) by linarith)
  have lo : s ≤ 2*(1-u)*(s+w) := by linarith
  have small2 : 2*e*m ≤ s := by
    nlinarith [mul_le_mul_of_nonneg_left hm pe.le, mul_pos pe pw]
  have low : m*(u+e)*(s+w) ≤ 4*w*s := by
    nlinarith [mul_le_mul_of_nonneg_left pu pm,
      mul_le_mul_of_nonneg_right hm pw.le,
      mul_le_mul_of_nonneg_right budget ps.le,
      mul_le_mul_of_nonneg_right small2 pw.le]
  rw [← mul_div_assoc, le_div_iff₀ (by positivity)]
  apply le_of_mul_le_mul_right _ pp
  nlinarith [mul_le_mul_of_nonneg_left lo pw.le]

theorem meanWindow : ∀ (J I : Finset ℕ) (A : ℕ → ℝ) (L : ℕ → ℕ → ℝ)
    (C N : ℝ), 0 ≤ C →
    (∀ j ∈ J, (∑ i ∈ I, L i j) ≤ C*A j) →
    (∀ i ∈ I, N ≤ ∑ j ∈ J, L i j) →
    (I.card : ℝ)*N ≤ C*(∑ j ∈ J, A j) := by
  intro J I A L C N _ horiz vert
  calc
    _ = ∑ _i ∈ I, N := by simp
    _ ≤ ∑ i ∈ I, ∑ j ∈ J, L i j := Finset.sum_le_sum vert
    _ = ∑ j ∈ J, ∑ i ∈ I, L i j := Finset.sum_comm
    _ ≤ ∑ j ∈ J, C*A j := Finset.sum_le_sum horiz
    _ = _ := (Finset.mul_sum _ _ _).symm

theorem meanOrderMass : ∀ (J I : Finset ℕ) (A : ℕ → ℝ) (L : ℕ → ℕ → ℝ)
    (c : ℕ → ℝ) (N : ℝ), (∀ j ∈ J, A j = ∑ i ∈ I, L i j) →
    (∀ i ∈ I, |(∑ j ∈ J, L i j) - N| ≤ c i) →
    |(∑ j ∈ J, A j) - (I.card : ℝ)*N| ≤ ∑ i ∈ I, c i := by
  intro J I A L c N row col
  rw [Finset.sum_congr rfl row, Finset.sum_comm,
    show (I.card:ℝ)*N = ∑ _i ∈ I, N by simp, ← Finset.sum_sub_distrib]
  exact (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum col)

theorem meanEscape : ∀ (A : ℕ → ℝ) (C : ℝ), 0 < C →
    (∀ m : ℕ, ∀ᶠ n in atTop, (m : ℝ) ≤ C*A n) → Tendsto A atTop atTop := by
  intro A C pos mass
  apply tendsto_atTop.2
  intro b
  obtain ⟨m,hm⟩ := exists_nat_gt (C*b)
  filter_upwards [mass m] with n hn
  exact le_of_mul_le_mul_left (hm.le.trans hn) pos

theorem meanEndpoint : ∀ (A : ℕ → ℝ) (G : Type) (r a : ℕ) (W : ℝ),
    (¬(r=a ∧ Finite G ∧ 0 < W) → Tendsto A atTop atTop) →
    (r=a → ∀ T : Finset G, (∀ g, g ∈ T) → 0 < W →
      Tendsto A atTop (𝓝 ((T.card:ℝ)/W))) →
    ((∀ e : ℝ, 0 < e → ∃ᶠ n in atTop, |A n-1| ≤ e) ↔
     r=a ∧ 0 < W ∧ ∃ T : Finset G, (∀ g, g ∈ T) ∧ W=T.card) := by
  intro A G r a W esc good
  classical
  constructor
  · intro close
    have ok : r=a ∧ Finite G ∧ 0 < W := by
      by_contra bad
      obtain ⟨n,hn,big⟩ := ((close 1 (by norm_num)).and_eventually
        ((esc bad).eventually (eventually_ge_atTop (3:ℝ)))).exists
      linarith [(abs_le.mp hn).2]
    let _ : Finite G := ok.2.1
    let _ : Fintype G := Fintype.ofFinite G
    have allG : ∀ g : G, g ∈ (Finset.univ : Finset G) := fun g => Finset.mem_univ g
    have lim := good ok.1 _ allG ok.2.2
    have eq := F47.towerSqueeze A _ 1 lim
      (fun e he => (close e he).mono fun n hn => by linarith [(abs_le.mp hn).1])
      (fun e he => (close e he).mono fun n hn => by linarith [(abs_le.mp hn).2])
    exact ⟨ok.1,ok.2.2,_,allG,by simpa using ((div_eq_iff ok.2.2.ne').mp eq).symm⟩
  · rintro ⟨h,pos,T,hh,equal⟩ e pe
    have lim := good h T hh pos
    rw [← equal, div_self pos.ne'] at lim
    apply (Metric.tendsto_nhds.mp lim e pe).frequently.mono
    intro n hn
    rw [Real.dist_eq] at hn
    exact hn.le

end F48
