module
public import PaperAudit.Hardy44
public import PaperAudit.Pair44
public import PaperAudit.Mass44
public import PaperAudit.Incidence44
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace F45

theorem complementaryRank : ∀ (e i j a b : ℕ),
    i+j=e → e+i ≤ a → e+j ≤ b → 3*e ≤ 2*max a b := by
  intro e i j a b h ha hb
  omega

theorem contrastCut : ∀ (e a b L : ℕ),
    e ≤ L → 3*e ≤ 2*max a b →
    (e = min a (2*L) → e = min b (2*L) → e = 0) := by
  intro e a b L h k x y
  omega

theorem gapRatio : ∀ (s v : ℕ), 6 ≤ s → 2*s-4 ≤ v → 4*s ≤ 3*v := by
  intros
  omega

theorem splitDirection : ∀ (k : Type) [Field k] (a b c d : k),
    a*d-b*c≠0 →
    Function.Bijective (fun u : k × k => (a*u.1+b*u.2,c*u.1+d*u.2)) := by
  intro k _ a b c d det
  constructor
  · rintro ⟨x,y⟩ ⟨u,v⟩ h
    change (a*x+b*y,c*x+d*y)=(a*u+b*v,c*u+d*v) at h
    have e := Prod.mk.inj h
    apply Prod.ext
    · exact mul_left_cancel₀ det (show (a*d-b*c)*x=(a*d-b*c)*u by
        linear_combination d*e.1-b*e.2)
    · exact mul_left_cancel₀ det (show (a*d-b*c)*y=(a*d-b*c)*v by
        linear_combination a*e.2-c*e.1)
  · rintro ⟨x,y⟩
    refine ⟨((d*x-b*y)/(a*d-b*c),(a*y-c*x)/(a*d-b*c)),?_⟩
    apply Prod.ext
    · change a*((d*x-b*y)/(a*d-b*c))+b*((a*y-c*x)/(a*d-b*c))=x
      rw [← mul_div_assoc, ← mul_div_assoc, ← add_div, div_eq_iff det]
      ring
    · change c*((d*x-b*y)/(a*d-b*c))+d*((a*y-c*x)/(a*d-b*c))=y
      rw [← mul_div_assoc, ← mul_div_assoc, ← add_div, div_eq_iff det]
      ring

theorem varianceExpansion : ∀ (N r m v : ℝ),
    m=N*r → v=N*r+N*(N-1)*r^2 →
    v-2*N*r*m+(N*r)^2=N*r*(1-r) := by
  intro N r m v h k
  rw [h,k]
  ring

theorem massConcentration : ∀ (q P N p : ℝ), 0 < q → 0 < N →
    1 ≤ p*q → P*(N*q)^2 ≤ N*(1-q)*q → P ≤ (p-1)/N := by
  intro q P N p a b h k
  rw [le_div_iff₀ b]
  apply le_of_mul_le_mul_right _ a
  have u := le_of_mul_le_mul_left (show N*q*(P*N*q) ≤ N*q*(1-q) by
    linear_combination k) (mul_pos b a)
  nlinarith

theorem varianceFloor : ∀ (p q r : ℝ), 2 ≤ p → 1/p ≤ q → q ≤ 1/2 → r = 1-q →
    2*(p-1)/p^2 ≤ 2*q*r := by
  intro p q r a b c d
  have hp : 0 < p := by linarith
  have u : 0 ≤ (q-1/p)*(1-q-1/p) := mul_nonneg (by linarith) (by linarith)
  rw [d]
  have z : 2*(p-1)/p^2 = 2*(1/p)*(1-1/p) := by field_simp
  rw [z]
  nlinarith

theorem shiftedCubes : ∀ (k : Type) [Field k] (c x : k),
    x^3 = (x-c)^3+3*c*(x-c)^2+3*c^2*x-2*c^3 ∧
    x^4 = (x-c)^4+4*c*(x-c)^3+6*c^2*(x-c)^2+4*c^3*x-3*c^4 := by
  intros
  constructor <;> ring

theorem newThreshold : ∀ (n W : ℝ), 9247681 ≤ n → 0 < W → W ≤ 1.0001 →
    (W/n)^2 < 117/10^16 := by
  intro n W a h w
  have z : 0 < n := by linarith
  rw [div_pow,div_lt_iff₀ (by positivity)]
  nlinarith [pow_le_pow_left₀ h.le w 2, pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 9247681) a 2]

theorem orderBound : ∀ n : ℕ, 3041 ≤ n → 9247681 ≤ n^2 := by
  intro n h
  exact Nat.pow_le_pow_left h 2

end F45
