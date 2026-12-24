module
public import PaperAudit.Threshold41
public import PaperAudit.Series41
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace F42

theorem jetGcd : Nat.gcd 1825854608343056384000000
    62387415843962045647764281516991184896000000 = 37704318976000000 := by
  decide +kernel

theorem jetFactors : (37704318976000000 : ℕ) = 2^20*5^6*37^2*41^2 := by
  decide +kernel

theorem jetsSurvive : ∀ p : ℕ, Nat.Prime p → 2143 ≤ p →
    ¬ (p ∣ 1825854608343056384000000 ∧ p ∣ 62387415843962045647764281516991184896000000) := by
  rintro p hp u ⟨a,b⟩
  have h := Nat.dvd_gcd a b
  rw [jetGcd,jetFactors] at h
  have hl : ∀ q n : ℕ, 0 < q → q ≤ 41 → ¬ p ∣ q^n := by
    intro q n t m k
    have := Nat.le_of_dvd t (hp.dvd_of_dvd_pow k)
    omega
  rcases hp.dvd_mul.mp h with k|k
  · rcases hp.dvd_mul.mp k with j|j
    · rcases hp.dvd_mul.mp j with i|i
      · exact hl 2 20 (by decide) (by decide) i
      · exact hl 5 6 (by decide) (by decide) i
    · exact hl 37 2 (by decide) (by decide) j
  · exact hl 41 2 (by decide) (by decide) k

theorem firstFour : ∀ (e p : ℕ), e=4 ∨ e=8 → 2143 ≤ p →
    0 < e*(e-1)*(e-2)*(e-3) ∧ e*(e-1)*(e-2)*(e-3)<p := by
  rintro e p (rfl|rfl) h <;> norm_num <;> omega

theorem higherCoeff : ∀ (K : Type) [Field K] (c d a b e f : K),
    c ≠ 0 → d ≠ 0 → a ≠ 0 → b ≠ 0 → e ≠ 0 → f ≠ 0 →
    c*d*(a*b*e*f) ≠ 0 := by
  intros
  repeat' first | assumption | apply mul_ne_zero

theorem fourthDifference : ∀ (K : Type) [CommRing K] (a b c d A B C D : K),
    let f := fun t : K => (a+t*A)*(b+t*B)*(c+t*C)*(d+t*D)
    f 4 - 4*f 3 + 6*f 2 - 4*f 1 + f 0 = 24*A*B*C*D := by
  intro K _ a b c d A B C D
  dsimp
  ring

theorem shiftFour : ∀ (K : Type) [CommRing K] (v b : K) (N n m : ℕ),
    b^N=b*v^n → b*v^(N*m+n)=(b*v^m)^N := by
  intro K _ v b N n m h
  rw [mul_pow,h,pow_add,← pow_mul,Nat.mul_comm m N]
  ring

theorem shiftResidue : ∀ (K : Type) [CommRing K] (v b x : K) (N n : ℕ),
    N=4*n+1 → b^4=x^4*v → x^(4*n)=1 → b^N=b*v^n := by
  rintro K _ v b x N n rfl h k
  rw [pow_succ,pow_mul,h,mul_pow,← pow_mul,k,one_mul,mul_comm]

end F42
