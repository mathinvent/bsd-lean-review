module
public import PaperAudit.Volume

public section
set_option autoImplicit false
namespace F51
open Filter Topology

/-- Removing the twist from the second coordinate once the first has gained a digit. -/
theorem untwist {R : Type} [CommRing R] (p y z ρ : R) (k : ℕ)
    (hz : p^k ∣ z) (hr : p ∣ ρ - 1) (hy : p^(k+1) ∣ y - ρ*z) :
    p^(k+1) ∣ y - z := by
  have hd : p^(k+1) ∣ (ρ-1)*z := by
    rw [pow_succ, mul_comm (p^k)]
    exact mul_dvd_mul hr hz
  rw [show y-z = (y-ρ*z)+(ρ-1)*z by ring]
  exact dvd_add hy hd

theorem twoDigits {R : Type} [CommRing R] (p x : R) (b s : ℕ)
    (hs : b+2 ≤ s) (hx : p^s ∣ x) :
    ∃ a : R, x = p^b * a ∧ p^2 ∣ a := by
  obtain ⟨z,hz⟩ := dvd_trans (pow_dvd_pow p hs) hx
  exact ⟨p^2*z, by rw [hz,pow_add,mul_assoc], dvd_mul_right _ _⟩

theorem noLift {M : Type} [AddCommGroup M] (p : ℕ)
    (ht : ∀ x : M, ∃ k : ℕ, (p^k) • x = 0)
    (h : ∀ y : M, (p^2) • y = 0 → p • y = 0) : ∀ x : M, p • x = 0 := by
  intro x
  obtain ⟨k,hk⟩ := ht x
  induction k with
  | zero =>
    simp only [pow_zero,one_smul] at hk
    rw [hk,smul_zero]
  | succ n ih =>
    cases n with
    | zero => simpa using hk
    | succ m =>
      apply ih
      rw [pow_succ', mul_smul]
      apply h
      rw [← mul_smul, ← pow_add, Nat.add_comm 2]
      exact hk

theorem window (x : ℝ) :
    0 < (500*x-1)*(1-125*x) ↔ 1/500 < x ∧ x < 1/125 := by
  rw [mul_pos_iff]
  constructor
  · rintro (⟨h,g⟩ | ⟨h,g⟩) <;> constructor <;> linarith
  · rintro ⟨h,g⟩
    left
    constructor <;> linarith

theorem recurring (f : ℕ → ℝ) (c : ℝ) (hf : Tendsto f atTop (𝓝 c))
    (hw : ∀ n, 0 < (500*f n-1)*(1-125*f n)) :
    1/500 ≤ c ∧ c ≤ 1/125 := by
  constructor
  · exact ge_of_tendsto hf (Eventually.of_forall fun i => ((window _).mp (hw i)).1.le)
  · exact le_of_tendsto hf (Eventually.of_forall fun i => ((window _).mp (hw i)).2.le)

theorem consecutive (q c a b r t : ℝ)
    (ha : a = c + r) (hb : b = q*c + t) :
    b - a = (q-1)*c + (t-r) := by rw [ha,hb]; ring

theorem boundary :
    2*6100^2 + 4*6100*10000 > 2*15625*10000 ∧
    246*49^10 > 93*54^10 ∧
    9*100*201^2 < 120000*4*80 ∧
    110*31^2 < 3000*6^2 ∧
    133000*4^100*10^6 < 28*5^100 := by decide +kernel

end F51
