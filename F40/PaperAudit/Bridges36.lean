module
public import PaperAudit.Grid35
public section
set_option autoImplicit false
set_option maxHeartbeats 1300000
namespace F36

theorem idempotent : ∀ (L r q c : ℤ), L ∣ r*(r-1) →
    L ∣ (q*r-c*L)*(q*r-c*L-q) := by
  intro L r q c h
  rw [show (q*r-c*L)*(q*r-c*L-q) = q^2*(r*(r-1))+L*(c^2*L+c*q-2*c*q*r) by ring]
  exact dvd_add (dvd_mul_of_dvd_right h _) (dvd_mul_right _ _)

theorem inverseCollapse : ∀ (L a q : ℤ), 0 < L → 0 < a → L ∣ a*(a-q) →
    |a*(a-q)| < L → a=q := by
  intro L a q h p d e
  exact sub_eq_zero.mp ((mul_eq_zero.mp (F34.rigidDifference _ _ h d e)).resolve_left p.ne')

theorem localWeight : ∀ (b : ℕ), b%6=1 ∨ b%6=5 →
    3*(1+2*(b/6)) + (if b%6=1 then 0 else 4) = b+2 := by
  intro b r
  split <;> omega

theorem growth : (31:ℕ)^200 < 1021*30^200 := by decide +kernel

theorem absoluteFactor : ∀ (B Q R W M A C s : ℝ),
    0 < Q → 0 < W → 0 < M → 0 < A →
    16*B^4=R^2*Q^4 → C=s*A → 2*144^2*M^8*A^2=7^2*R^2*W^2 →
    49/2592*(B/Q)^4*C^2/(M^8*A^4) = s^2/W^2 := by
  intro B Q R W M A C s q w m a b c h
  rw [c]
  field_simp
  linear_combination s^2*(49*W^2/16*b - Q^4/16*h)

theorem jumps : ∀ (a b p : ℕ), 0 < a → 0 < b →
    (b=a ∨ p*a ≤ b) → b^2 < p^2*a^2 → b=a := by
  intro a b p _ _ h t
  rcases h with r|r
  · exact r
  rw [← mul_pow] at t
  exact False.elim (not_le.mpr t (Nat.pow_le_pow_left r 2))

theorem dimension : ∀ d : ℕ,
    2*(4+d)+(4+d)*(4+d+1)/2 = 18+d*(d+13)/2 ∧
    (2 ≤ d → 33 ≤ 2*(4+d)+(4+d)*(4+d+1)/2) := by
  intro d
  have h : (4+d)*(4+d+1) = 20+9*d+d*d := by ring
  have k : d*(d+13)=d*d+13*d := by ring
  constructor
  · omega
  intro g
  have l := Nat.mul_le_mul g g
  omega

theorem markov : ∀ (N n a c d : ℝ), 0 < N → 0 < d → 0 ≤ a →
    n*d ≤ a → a < c*N → N*(1-c/d) < N-n := by
  intro N n a c d hp dp _ h k
  field_simp
  linarith

theorem pivot : ∀ (p D : ℝ), 1 < p → 0 < D → D ≤ 1 →
    1-1/p ≤ D → 0 < D/p ∧ (1-1/p)/p ≤ D/p ∧ D/p ≤ 1/p := by
  intro p D g d b h
  exact ⟨div_pos d (by linarith),div_le_div_of_nonneg_right h (by linarith),
    div_le_div_of_nonneg_right b (by linarith)⟩

theorem FourierStep : ∀ (x y a b u v : ℝ),
    a^2+b^2=1 → u=(1-a)*x+b*y → v=(1-a)*y-b*x →
    u^2+v^2=2*(1-a)*(x^2+y^2) := by
  intro x y a b u v h l k
  rw [l,k]
  linear_combination (x^2+y^2)*h

theorem firstGap : (1283:ℕ)^2=1646089 ∧ (1283:ℕ)%6=5 ∧
    (1285:ℕ)=5*257 ∧ (1291:ℕ)=6*215+1 := by decide

end F36
