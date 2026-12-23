module
public import PaperAudit.Bridge37
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 3000000
namespace F38

@[expose] noncomputable def moment (I : Finset ℕ) (w x : ℕ → ℝ) : ℝ :=
  ∑ i ∈ I, w i * x i

theorem massError : ∀ (I : Finset ℕ) (w x : ℕ → ℝ) (l e C : ℝ) (g : ℕ → Prop)
    [DecidablePred g], 0 ≤ e → (∀ i ∈ I, 0 ≤ w i) →
    (∀ i ∈ I, |x i-l| ≤ C) → (∀ i ∈ I, g i → |x i-l| ≤ e) →
    |F38.moment I w x - (∑ i ∈ I, w i)*l| ≤
      (∑ i ∈ I, w i)*e + (∑ i ∈ I, if g i then 0 else w i)*C := by
  intro I w x l e C g _ ep wp bd good
  unfold moment
  rw [Finset.sum_mul,Finset.sum_mul,Finset.sum_mul,← Finset.sum_sub_distrib,← Finset.sum_add_distrib]
  apply le_trans (Finset.abs_sum_le_sum_abs _ _)
  apply Finset.sum_le_sum
  intro i hi
  have h := wp i hi
  rw [← mul_sub,abs_mul,abs_of_nonneg h]
  split
  · next t => simpa using mul_le_mul_of_nonneg_left (good i hi t) h
  · exact le_add_of_nonneg_of_le (mul_nonneg h ep) (mul_le_mul_of_nonneg_left (bd i hi) h)

theorem concentration : ∀ (I : ℕ → Finset ℕ) (w : ℕ → ℕ → ℝ) (x : ℕ → ℝ)
    (l M C : ℝ) (e : ℕ → ℝ) (g : ℕ → ℕ → Prop)
    [∀ j, DecidablePred (g j)], (∀ j, 0 ≤ e j) →
    (∀ j, ∀ i ∈ I j, 0 ≤ w j i) → (∀ i, |x i-l| ≤ C) →
    (∀ j, ∀ i ∈ I j, g j i → |x i-l| ≤ e j) →
    Tendsto e atTop (𝓝 0) → Tendsto (fun j => ∑ i ∈ I j, w j i) atTop (𝓝 M) →
    Tendsto (fun j => ∑ i ∈ I j, if g j i then 0 else w j i) atTop (𝓝 0) →
    Tendsto (fun j => F38.moment (I j) (w j) x) atTop (𝓝 (M*l)) := by
  intro I w x l M C e g _ hp hw hb hg he hm ht
  have lim := (hm.mul he).add (ht.mul_const C)
  simp only [mul_zero,zero_mul,add_zero] at lim
  have err := fun j => massError (I j) (w j) x l (e j) C (g j) (hp j)
    (hw j) (fun i _ => hb i) (hg j)
  have hl := (hm.mul_const l).sub lim
  have hu := (hm.mul_const l).add lim
  rw [sub_zero] at hl
  rw [add_zero] at hu
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le hl hu ?_ ?_
  · intro j
    exact sub_le_comm.mp (by linarith [(abs_le.mp (err j)).1])
  · intro j
    exact sub_le_iff_le_add'.mp (abs_le.mp (err j)).2

theorem tailMass : ∀ (I : Finset ℕ) (w x : ℕ → ℝ) (m t : ℝ), 0 < t →
    (∀ i ∈ I, 0 ≤ w i) →
    (∑ i ∈ I, if |x i-m| < t then 0 else w i)*t^2 ≤ ∑ i ∈ I, w i*(x i-m)^2 := by
  intro I w x m t p h
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro i hi
  split
  · rw [zero_mul]
    exact mul_nonneg (h i hi) (sq_nonneg _)
  · next n =>
      have v := pow_le_pow_left₀ p.le (le_of_not_gt n) 2
      rw [sq_abs] at v
      exact mul_le_mul_of_nonneg_left v (h i hi)

theorem capEvent : ∀ (b s r : ℝ), |b| ≤ r/2 → r ≤ s → min (b+2*s) r = r := by
  intro b s r a h
  rw [abs_le] at a
  exact min_eq_right (by linarith)

theorem capRange : ∀ (b s r : ℝ), |b| ≤ r → 0 ≤ s → |min (b+2*s) r| ≤ r := by
  intro b s r a h
  rw [abs_le] at *
  exact ⟨le_min (by linarith) (by linarith),min_le_right _ _⟩

theorem capAverage : ∀ (I : Finset ℕ) (w x y : ℕ → ℝ) (q : ℝ),
    (∀ i ∈ I, 0 < y i) →
    F38.moment I (fun i => q * w i * y i) (fun i => x i / y i) = q*F38.moment I w x := by
  intro I w x y q h
  unfold moment
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  have := h i hi
  field_simp

end F38
