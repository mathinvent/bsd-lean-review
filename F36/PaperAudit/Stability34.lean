module
public import PaperAudit.Bounds34
public section
open Filter Topology
set_option autoImplicit false
namespace F34

theorem normalizeQuotient : ∀ (K : Type) [Field K] (q a m H C : K),
    (2:K) ≠ 0 → q = 1 → a ≠ 2 → m = C*(a-2)*H →
    (1-3/(4*q))*(1-a/(q*(a-2)))*(-m/(2*q)) = (C/4)*H := by
  intro K _ q a m H C h e ne f
  rw [e,f]
  have h4 : (4:K) ≠ 0 := by
    rw [show (4:K) = 2*2 by ring]
    exact mul_ne_zero h h
  have h0 : a-2 ≠ 0 := sub_ne_zero.mpr ne
  field_simp
  ring

theorem commonDivisor : ∀ (a b c d M t : ℤ), M ∣ a-t*b → M ∣ c-t*d →
    M ∣ a*d-c*b := by
  intro a b c d M t h k
  rw [show a*d-c*b = (a-t*b)*d-(c-t*d)*b by ring]
  exact dvd_sub (dvd_mul_of_dvd_left h d) (dvd_mul_of_dvd_left k b)

theorem crossRigidity : ∀ (a d M : ℕ → ℤ),
    a 0 = d 0 → (∀ k, d k ≠ 0) → (∀ k, 0 < M k) →
    (∀ k, M k ∣ a k * d (k+1) - a (k+1) * d k) →
    (∀ k, |a k * d (k+1) - a (k+1) * d k| < M k) →
    ∀ k, a k = d k := by
  intro a d M seed dn hp hd hs k
  induction k with
  | zero => exact seed
  | succ k ih =>
    have e := sub_eq_zero.mp (rigidDifference _ _ (hp k) (hd k) (hs k))
    rw [ih,mul_comm (d k)] at e
    exact (mul_right_cancel₀ (dn k) e).symm

theorem jointLimit : ∀ (a d M : ℕ → ℤ) (e : ℕ → ℝ) (W : ℝ),
    a 0 = d 0 → (∀ k, 0 < d k) → (∀ k, 0 < M k) →
    (∀ k, M k ∣ a k * d (k+1) - a (k+1) * d k) →
    (∀ k, |(a k : ℝ) / (d k : ℝ) - W| ≤ e k) →
    (∀ k, (d k : ℝ)*(d (k+1) : ℝ)*(e k+e (k+1)) < (M k : ℝ)) →
    Filter.Tendsto e Filter.atTop (nhds 0) →
    (∀ k, a k = d k) ∧ W = 1 := by
  intro a d M e W seed dp hp hd he hsmall hlim
  have de : ∀ k, 0 < (d k : ℝ) := fun k => by exact_mod_cast dp k
  have eq : ∀ k, a k = d k := by
    refine crossRigidity a d M seed (fun k => (dp k).ne') hp hd ?_
    intro k
    have x := de k
    have y := de (k+1)
    have sub := (abs_sub_le ((a k : ℝ)/d k) W ((a (k+1) : ℝ)/d (k+1)))
    rw [abs_sub_comm W] at sub
    have cmp := mul_le_mul_of_nonneg_left (sub.trans (add_le_add (he k) (he (k+1))))
      (mul_pos x y).le
    have u := cmp.trans_lt (hsmall k)
    rw [← abs_of_pos (mul_pos x y), ← abs_mul] at u
    have v : (d k : ℝ)*d (k+1)*(a k/(d k : ℝ)-a (k+1)/(d (k+1) : ℝ)) =
        (a k : ℝ)*d (k+1)-a (k+1)*(d k : ℝ) := by
      field_simp
    rw [v] at u
    exact_mod_cast u
  refine ⟨eq,?_⟩
  have g : |1-W| ≤ 0 := by
    apply le_of_tendsto_of_tendsto tendsto_const_nhds hlim
    filter_upwards with k
    have h := he k
    rwa [eq k, div_self (de k).ne'] at h
  exact (sub_eq_zero.mp (abs_eq_zero.mp (le_antisymm g (abs_nonneg _)))).symm

end F34
