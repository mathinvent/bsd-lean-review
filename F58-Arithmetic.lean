module
public import PaperAudit.Phase
public section
set_option autoImplicit false
namespace F58

theorem noSmallMultiple (m n : ℕ) (nz : 0 < n) (sm : n < m) : ¬ m ∣ n := by
  intro h
  exact (Nat.not_le_of_lt sm) (Nat.le_of_dvd nz h)

theorem pairedJump (s t p : ℕ) (hr : s*p^2 ∣ t)
    (ht : 0 < t) (hp : 2 ≤ p) : 4*s ≤ t := by
  have a : 4 ≤ p^2 := by nlinarith
  exact (Nat.mul_le_mul_right s a).trans (by rw [Nat.mul_comm]; exact Nat.le_of_dvd ht hr)

theorem gapDen (B H S : ℝ) (h : 10*B ≤ 11*H)
    (hs : 4*H ≤ S) : 40*B ≤ 11*S := by linarith

theorem gapFloor (x y : ℝ) (hx : 0 < x) (hy : 40*x ≤ 11) :
    48*x^3 < 1+y^4*x^2 := by
  have h : 0 ≤ (11-40*x)*(121+440*x+1600*x^2) :=
    mul_nonneg (by linarith) (by positivity)
  have h0 : 0 ≤ y^4*x^2 := by positivity
  linarith

theorem momentRec (a b x y z : ℝ) (ha : 0 < a)
    (h : b*x < y) (h2 : (a+b)*y - a*b*x < z) : b*y < z := by
  linarith [mul_lt_mul_of_pos_left h ha]

theorem diskMajorant : (9541:ℕ)*9 < 215*400 ∧
    (1200:ℕ)*13*3*64 < 2500*3*5*81 := by decide

theorem localBound (p m : ℕ) (odd : p%2=1) (even : m%2=0)
    (hm : 0 < m) (b : m < 2*p) : ¬ p ∣ m := by
  rintro ⟨k,rfl⟩
  have hk : k < 2 := by
    by_contra! ha
    have hh := Nat.mul_le_mul_left p ha
    omega
  have he : k=0 ∨ k=1 := by omega
  rcases he with he|he <;> subst k <;> simp_all

theorem pointTable :
    17*16*(17^2-16^2)=561*4^2 ∧ 33*16*(33^2-16^2)=561*28^2 ∧
    25*8*(25^2-8^2)=1122*10^2 ∧ 297*128*(297^2-128^2)=1122*1560^2 := by decide

theorem excludedAux : (188473-1)%5233=84 ∧ 188473+1-86=36*5233 := by decide

theorem threshold : (5351:ℕ)^2=28633201 := by decide

end F58
