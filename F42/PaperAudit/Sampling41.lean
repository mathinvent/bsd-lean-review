module
public import PaperAudit.PrimeMean40
public import PaperAudit.Series40
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace F41

theorem sampleBasis : ∀ p : ℤ, (p^2-1)*(p^2-p)*(p^2+1)*(p^2+p+1)=
    (p^4-1)*(p^4-p) := by intro p; ring

theorem rankDeficient : ∀ p : ℤ, p^8-(p^4-1)*(p^4-p)=p^5+p^4-p := by
  intro p
  ring

theorem starSize : ∀ p : ℤ, (p^5+p^4-p)+(p^2-1)*(p^2-p)*(p^2+p+1)=p^6+p^5-p^3 := by
  intro p
  ring

theorem repeatedPlane : ∀ p : ℤ, 2*(p+1)-(p+1)^2+p^2=1 := by
  intro p
  ring

theorem threePairs : ∀ r t : ℝ, 1-(3*r*t-3*r*t^2+r*t^3) = 1-r+r*(1-t)^3 := by
  intros
  ring

theorem pivotFailure : ∀ (x : ℝ), 0 ≤ x → x ≤ 1/2000 →
    1-(1-x^3)*(1-x^4)+(1-x^3)*(1-x^4)*(1-(1-x)*(1-x^2))^3 ≤ 2.01*x^3 := by
  intro x h j
  let a := (1-x^3)*(1-x^4)
  have z : 0 ≤ x^3 := by positivity
  have h1 : a ≤ 1 := by
    have t : x^3 ≤ 1 := by exact pow_le_one₀ h (by linarith)
    unfold a
    nlinarith [mul_nonneg (sub_nonneg.mpr t) (show 0 ≤ x^4 by positivity)]
  have h2 : 1-a ≤ 1.001*x^3 := by
    unfold a
    nlinarith [mul_le_mul_of_nonneg_right j z, show 0 ≤ x^7 by positivity]
  have h3 : 0 ≤ 1-(1-x)*(1-x^2) := by
    nlinarith [mul_nonneg (show 0 ≤ 1-x by linarith) (sq_nonneg x)]
  have h4 : 1-(1-x)*(1-x^2) ≤ 1.001*x := by
    nlinarith [mul_le_mul_of_nonneg_right j h]
  have u := pow_le_pow_left₀ h3 h4 3
  have v := mul_le_mul_of_nonneg_right h1 (pow_nonneg h3 3)
  change 1-a+a*(1-(1-x)*(1-x^2))^3 ≤ _
  linarith only [h2,v,show (1-(1-x)*(1-x^2))^3 ≤ 1.001^3*x^3 by rwa [← mul_pow],z]

theorem oddStep : ∀ p : ℝ, 2 < p → 4/p^3 ≤ 1/(p-2)^2 - 1/p^2 := by
  intro p h
  have z : 0 < p := by linarith
  have w : 0 < p-2 := by linarith
  field_simp
  nlinarith

theorem uniformTail : (2.01:ℚ)/(4*2141^2) < 11/100000000 := by
  norm_num

theorem finiteTelescoping : ∀ (a f : ℕ → ℝ) (n : ℕ),
    (∀ i < n, a i ≤ f i - f (i+1)) → (∑ i ∈ Finset.range n, a i) ≤ f 0 - f n := by
  intro a f n h
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ]
    linarith [ih (fun i hi => h i (by omega)),h n (by omega)]

theorem survival : ∀ (a f : ℕ → ℝ) (n : ℕ), 0 ≤ f n → (∀ i < n, 0 ≤ a i ∧ a i ≤ 1) →
    (∀ i < n, a i ≤ f i - f (i+1)) →
    1 - f 0 ≤ ∏ i ∈ Finset.range n, (1-a i) := by
  intro a f n hn h0 h
  by_cases bad : ∀ i < n, 0 ≤ a i ∧ a i ≤ 1
  · have z : 1 - (∑ i ∈ Finset.range n, a i) ≤ ∏ i ∈ Finset.range n, (1-a i) := by
      clear h hn h0
      induction n with
      | zero => simp
      | succ k ih =>
        have v := bad k (by omega)
        have b := ih (fun i u => bad i (by omega))
        have q : 0 ≤ ∑ i ∈ Finset.range k, a i :=
          Finset.sum_nonneg (fun i hi => (bad i (by have := Finset.mem_range.mp hi; omega)).1)
        rw [Finset.sum_range_succ, Finset.prod_range_succ]
        nlinarith [mul_le_mul_of_nonneg_right b (sub_nonneg.mpr v.2)]
    linarith [finiteTelescoping a f n h]
  · contradiction

end F41
