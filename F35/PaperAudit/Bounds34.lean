module
public import PaperAudit.Transform33
public section
set_option autoImplicit false
open Filter Topology
namespace F34

theorem stepThirty : ∀ (T R b : ℕ → ℝ) (W : ℝ),
    Filter.Tendsto (fun n => T n / R n) Filter.atTop (nhds W) →
    (∀ᶠ n in Filter.atTop, 0 < R n) → 0.999 < W → W < 1.001 →
    (∀ n, b n = 1 ∨ 1097 ≤ b n) → Monotone b →
    ((∀ k : ℕ, ∃ n ≥ k, b n * R n ≤ 1000 * T n) ↔ (∀ n, b n = 1)) := by
  intro T R b W h hr lo hi gap mono
  obtain ⟨m,hm⟩ := Filter.eventually_atTop.1
    (hr.and ((h.eventually (lt_mem_nhds lo)).and (h.eventually (gt_mem_nhds hi))))
  constructor
  · intro hh k
    rcases gap k with hk|hk
    · exact hk
    obtain ⟨n,hn,ht⟩ := hh (max m k)
    obtain ⟨hp,_,hu⟩ := hm n (le_of_max_le_left hn)
    have g := hk.trans (mono (le_of_max_le_right hn))
    have u : T n < 1.001 * R n := (div_lt_iff₀ hp).mp hu
    nlinarith
  · intro hb k
    let n := max m k
    obtain ⟨hp,hl,_⟩ := hm n (le_max_left _ _)
    have a : 0.999 * R n < T n := (lt_div_iff₀ hp).mp hl
    refine ⟨n,le_max_right _ _,?_⟩
    rw [hb n]
    linarith

theorem finiteProductLoss : ∀ (ι : Type) (s : Finset ι) (f : ι → ℝ),
    (∀ i, 0 ≤ f i) → (∀ i, f i ≤ 1) →
    1 - ∏ i ∈ s, (1-f i) ≤ ∑ i ∈ s, f i := by
  intro ι s f h k
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih =>
    rw [Finset.prod_insert hi, Finset.sum_insert hi]
    have hp : (∏ j ∈ s, (1-f j)) ≤ 1 := by
      clear ih hi
      induction s using Finset.induction_on with
      | empty => simp
      | @insert j t hj ih' =>
        rw [Finset.prod_insert hj]
        have hh := ih'
        nlinarith [mul_le_mul_of_nonneg_left hh (sub_nonneg.mpr (k j)), h j]
    nlinarith [mul_le_mul_of_nonneg_left hp (h i)]

theorem oneSided : ∀ (A B G S : ℝ), 0 < A → 1-G/A ≤ S →
    S ≤ 2*(B/A-1) → 3*A-2*B ≤ G := by
  intro A B G S h f g
  have u := f.trans g
  field_simp at u
  linarith

theorem lowerProduct : ∀ (A B G : ℝ), 0 < A → A ≤ B → 5*B ≤ 6*A →
    3*A-2*B ≤ G → A^4 ≤ G*B^3 := by
  intro A B G h ha hb hc
  have v : 0 ≤ A^3 - 3*(B-A)*A^2 - 5*(B-A)^2*A - 2*(B-A)^3 := by
    have e : 0 ≤ B-A := by linarith
    have k : B-A ≤ A/5 := by linarith
    have h1 := mul_le_mul_of_nonneg_right k (sq_nonneg A)
    have h2 := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ e k 2) h.le
    have h3 := pow_le_pow_left₀ e k 3
    linarith [show 0 ≤ A^3 by positivity]
  have hu := mul_nonneg (sub_nonneg.mpr ha) v
  have bp : 0 < B := lt_of_lt_of_le h ha
  linarith [mul_le_mul_of_nonneg_right hc (show 0 ≤ B^3 by positivity)]

theorem rigidDifference : ∀ (h x : ℤ), 0 < h → h ∣ x → |x| < h → x = 0 := by
  intro h x hp hd hs
  by_contra hn
  have hd' : h ∣ |x| := by
    rcases le_total 0 x with ha|ha
    · rwa [abs_of_nonneg ha]
    · rw [abs_of_nonpos ha]; exact dvd_neg.mpr hd
  have ht : h ≤ |x| := Int.le_of_dvd (abs_pos.mpr hn) hd'
  exact (not_le.mpr hs) ht

theorem liftInduction : ∀ (a d M : ℕ → ℤ),
    (∀ k, 0 < M k) → (∀ k, |a k - d k| < M k) →
    M 0 ∣ a 0 - d 0 →
    (∀ k, a k = d k → M (k+1) ∣ a (k+1)-d (k+1)) →
    ∀ k, a k = d k := by
  intro a d M h g e j k
  induction k with
  | zero => exact sub_eq_zero.mp (rigidDifference _ _ (h 0) e (g 0))
  | succ k ih => exact sub_eq_zero.mp (rigidDifference _ _ (h _) (j k ih) (g _))

theorem scaledExclusion : ∀ (a d h p : ℤ), 0 < h → h ∣ a - d →
    |a-d| < h → ¬p ∣ d → ¬p ∣ a := by
  intro a d h p hh e w g
  rwa [sub_eq_zero.mp (rigidDifference h _ hh e w)]

theorem twistFactor : ∀ (u v t a p : ℝ),
    u+v=1 → (p+1)*(u-v)=a →
    u*(1-p*t)*(1-t)+v*(1+p*t)*(1+t)=1-a*t+p*t^2 := by
  intro u v t a p h k
  linear_combination (1+p*t^2)*h - t*k

theorem fourthShift : ∀ (K : Type) [CommRing K] (ι : Type) (s : Finset ι)
    (u f : ι → K) (t : K), (∑ i ∈ s, u i) = 0 →
    (∑ i ∈ s, u i * f i) = 0 → (∑ i ∈ s, u i * f i ^ 2) = 0 →
    (∑ i ∈ s, u i * f i ^ 3) = 0 →
    (∑ i ∈ s, u i * (t-f i)^4) = ∑ i ∈ s, u i * f i ^ 4 := by
  intro K _ ι s u f t h0 h1 h2 h3
  have e : ∀ i, u i * (t-f i)^4 = t^4 * u i - (4*t^3)*(u i*f i) +
      (6*t^2)*(u i*f i^2) - (4*t)*(u i*f i^3) + u i*f i^4 := by
    intro i
    ring
  simp_rw [e]
  rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_add_distrib,
    Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum, ← Finset.mul_sum,
    ← Finset.mul_sum, h0,h1,h2,h3]
  ring

theorem cochainNormalize : ∀ (K : Type) [CommGroup K] (A B f r : K) (m : ℕ),
    A^2 = B^(2*m+1) → f^(2*m+1)=A*r →
    (f*B^m/A)^(2*m+1)=r := by
  intro K _ A B f r m h e
  rw [div_pow,mul_pow,e,← pow_mul, mul_comm m, pow_mul,← h,← pow_mul,pow_succ]
  rw [div_eq_iff_eq_mul]
  ac_rfl

theorem cochainInverse : ∀ (K : Type) [CommGroup K] (A B f g : K) (m : ℕ),
    A^2 = B^(2*m+1) → f*g=B →
    (f*B^m/A)*(g*B^m/A)=1 := by
  intro K _ A B f g m h e
  rw [div_mul_div_comm,← sq,h,pow_succ,pow_mul,← e]
  rw [div_eq_one,← pow_mul, mul_comm 2, pow_mul, sq]
  ac_rfl

theorem duplicationPolynomial : ∀ (x : ℚ),
    (1+x)^4 - 16*x*(1-x)^2 = (x^2-6*x+1)^2 := by
  intro x
  ring

theorem realFold : ∀ (x t : ℝ),
    2*(t*(4*x-1)) + t*(4*(1-2*x)-1) = t := by
  intros
  ring

theorem numericalThreshold : (1097:Nat)^2=1203409 := by
  decide +kernel

end F34
