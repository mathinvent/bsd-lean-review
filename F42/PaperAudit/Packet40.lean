module
public import PaperAudit.Sparse39
public import PaperAudit.Limits39
public section
set_option autoImplicit false
set_option maxHeartbeats 4000000
namespace F40

theorem packetError : ∀ (m a S D L e : ℝ), 0 ≤ e → |a| ≤ 2*m →
    |m*S-a*L| ≤ m*e → |D-L| ≤ e → |m*S-a*D| ≤ 3*m*e := by
  intro m a S D L e he ha h k
  rw [show m*S-a*D=m*S-a*L-a*(D-L) by ring]
  refine (abs_sub _ _).trans ?_
  rw [abs_mul]
  linarith [mul_le_mul_of_nonneg_left k (abs_nonneg a),
    mul_le_mul_of_nonneg_right ha he]

theorem packetRound : ∀ (m a S D L e : ℝ), 0 ≤ e → |a| ≤ 2*m →
    |m*S-a*L| ≤ m*e → |D-L| ≤ e → 6*m*e < D → |m*S/D-a| < 1/2 := by
  intro m a S D L e he ha h k p
  have b := abs_le.mp (packetError m a S D L e he ha h k)
  have hm : 0 ≤ m := by linarith [abs_nonneg a]
  have hd : 0 < D := by linarith [mul_nonneg hm he]
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hd, div_lt_iff₀ hd]
  constructor <;> linarith

theorem nearestInt : ∀ (x : ℝ) (a b : ℤ), |x-a| < 1/2 → |x-b| < 1/2 → a=b := by
  intro x a b h j
  have h₁ := abs_lt.mp h
  have h₂ := abs_lt.mp j
  have t : (a:ℝ) < b+1 := by linarith
  have u : (b:ℝ) < a+1 := by linarith
  have a1 : a < b+1 := by exact_mod_cast t
  have a2 : b < a+1 := by exact_mod_cast u
  omega

theorem heckeSeven : ∀ a : ℕ → ℤ, a 1=0 → (∀ n, a (n+2) = -7*a n) →
    ∀ j : ℕ, a (2*j)=(-7)^j*a 0 ∧ a (2*j+1)=0 := by
  intro a h r j
  induction j with
  | zero => simp [h]
  | succ j ih =>
    rw [Nat.mul_succ, r, show 2*j+2+1=2*j+1+2 by omega, r, ih.1, ih.2, pow_succ]
    constructor <;> ring

theorem primitiveCut : ∀ (q m k : ℕ), 14*m ≤ q → 1 ≤ k → 14*m ≤ k*q := by
  intro q m k h l
  exact h.trans (by simpa using Nat.mul_le_mul_right q l)

theorem aliasSep : ∀ (q m k : ℕ), 14*m ≤ q → 1 ≤ k → k*q ≤ 2*k*q-14*m := by
  intro q m k h l
  have t := primitiveCut q m k h l
  rw [mul_assoc]
  omega

theorem primitiveMass : ∀ x : ℝ, 7/6*(x-x/7) = x := by
  intro x
  ring

theorem absoluteFourth : ∀ (C R O s : ℝ), 0 < R → 0 < O →
    ((1/(4*O*R))*(C/24)=s ↔ C=96*O*R*s) := by
  intro C R O s r o
  field_simp
  constructor <;> intro h <;> linarith

theorem commonScale : ∀ (W V s t k : ℝ), 0 < k →
    (k*W*t=k*V*s ↔ W*t=V*s) := by
  intro W V s t k h
  rw [mul_assoc, mul_assoc, mul_right_inj' h.ne']

end F40
