module
public import PaperAudit.Mass38
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 3500000
namespace F38

theorem jumpBand : ∀ (Y y : ℕ) (s : ℕ → ℝ) (b : ℕ → ℝ), Monotone s →
    (Y:ℝ) ≤ s Y → Y ≤ y → y ≤ Y^2 → |b y| ≤ Real.sqrt y / 2 →
    min (b y+2*s y) (Real.sqrt y) = Real.sqrt y := by
  intro Y y s b h big lo hi t
  have z : (y:ℝ) ≤ (Y:ℝ)^2 := by exact_mod_cast hi
  have m : Real.sqrt y ≤ Y := Real.sqrt_le_iff.mpr ⟨by positivity,z⟩
  exact capEvent _ _ _ t ((m.trans big).trans (h lo))

theorem plateau : ∀ (I : ℕ → Finset ℕ) (w : ℕ → ℕ → ℝ) (x r : ℕ → ℝ)
    (q : ℕ → ℝ) (M C : ℝ) (g : ℕ → ℕ → Prop)
    [∀ j, DecidablePred (g j)],
    (∀ j, ∀ i ∈ I j, 0 < r i) → (∀ j, ∀ i ∈ I j, 0 ≤ q j*w j i*r i) →
    (∀ i, |x i/r i-1| ≤ C) → (∀ j, ∀ i ∈ I j, g j i → x i=r i) →
    Tendsto (fun j => ∑ i ∈ I j, q j*w j i*r i) atTop (𝓝 M) →
    Tendsto (fun j => ∑ i ∈ I j, if g j i then 0 else q j*w j i*r i) atTop (𝓝 0) →
    Tendsto (fun j => q j*F38.moment (I j) (w j) x) atTop (𝓝 M) := by
  intro I w x r q M C g _ p a b h k u
  have e := concentration I (fun j i => q j*w j i*r i) (fun i => x i/r i)
    1 M C (fun _ => 0) g (fun _ => le_rfl) a b (by
      intro j i m t
      simp [h j i m t,(p j i m).ne']) tendsto_const_nhds k u
  rw [mul_one] at e
  apply e.congr'
  exact Eventually.of_forall (fun j => capAverage _ _ _ _ _ (p j))

theorem bandIndex : ∀ (a t j u : ℝ), 0 < a → 0 < t →
    7*t/6 ≤ a*j → a*j ≤ 11*t/6 → |u-a*j| < t/6 → t ≤ u ∧ u ≤ 2*t := by
  intro a t j u _ _ l h e
  rw [abs_lt] at e
  constructor <;> linarith

theorem sparseNet : ∀ (j t a k : ℝ), 0 < a → 0 < t →
    a*j < 7*t/6 → 7*t/6 ≤ a*k → k ≤ 3*j/2 → a*k ≤ 11*t/6 := by
  intro j t a k p q h _ b
  linarith [mul_le_mul_of_nonneg_left b p.le]

theorem growthFactor : ∀ (x : ℝ), 54 < x → x < 55 →
    let q := (64-x)/63
    0 < q ∧ q < 1 ∧ 6 < 1/q ∧ 1/q < 7 ∧
    (63/8)/(q*63/(8*x)) = 63*x/(64-x) := by
  intro x l h q
  have a : 0 < q := by unfold q; linarith
  refine ⟨a,by unfold q; linarith, (lt_div_iff₀ a).mpr ?_,
    (div_lt_iff₀ a).mpr ?_,?_⟩
  · unfold q
    linarith
  · unfold q
    linarith
  · have px : 0 < x := by linarith
    have m : 0 < 64-x := by linarith
    unfold q
    field_simp

theorem expFour : (54:ℝ) < Real.exp 4 ∧ Real.exp 4 < 55 := by
  rw [show (4:ℝ) = (↑(4:ℕ):ℝ)*1 by norm_num, Real.exp_natCast_mul]
  constructor
  · exact lt_of_lt_of_le (by norm_num : (54:ℝ)<2.718^4)
      (pow_le_pow_left₀ (by norm_num) (by linarith [Real.exp_one_gt_d9]) 4)
  · exact lt_of_le_of_lt (pow_le_pow_left₀ (Real.exp_pos 1).le
      (by linarith [Real.exp_one_lt_d9] : Real.exp 1 ≤ 2.719) 4) (by norm_num)

end F38
