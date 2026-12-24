module
public import PaperAudit.Cyclic42
public section
open Filter Topology
set_option autoImplicit false
set_option exponentiation.threshold 6500
set_option maxHeartbeats 5000000
namespace F43

theorem elementaryClip : ∀ b : ℕ, 6 ≤ b → b*(b-1)*(b-2)>2*b^2 := by
  intro b h
  have a : (b-1)*(b-2)>2*b := by
    have x : b-1≥5 := by omega
    have u := Nat.mul_le_mul_right (b-2) x
    omega
  have q := Nat.mul_lt_mul_of_pos_left a (by omega : 0<b)
  rw [← mul_assoc b (b-1) (b-2)] at q
  rw [show b*(2*b)=2*b^2 by ring] at q
  exact q

theorem clippingGuard : ∀ (b m z : ℕ), b^2<m → m ≤ z →
    (if z < b^2 then z else 0)=0 := by
  intro b m z h a
  have q : ¬ z < b^2 := by omega
  simp [q]

theorem shellEstimate : (4:ℚ)*(22/7)*7000 < 300^2 ∧ 150*(5/2:ℚ) < 20^2 := by
  norm_num

theorem ratioRecovery : ∀ (a x y l : ℝ), 0<y → x*(l+1)=y*a → (l+1)*x/y=a := by
  intro a x y l h e
  exact (div_eq_iff h.ne').2 (by rw [mul_comm,e,mul_comm])

theorem fourthRelation : ∀ (l u v a : ℝ),
    l=u^2+v^2 → (a^2=4*u^2 ∨ a^2=4*v^2) →
    a^4-4*l*a^2+16*u^2*v^2=0 := by
  intro l u v a h f
  rw [h, show a^4=(a^2)^2 by ring]
  rcases f with f|f <;> rw [f] <;> ring

theorem clippedExponents :
    (1:ℚ)/2-2*(13/44)+1/11=0 ∧ -(1:ℚ)/8+(11/8)*(1/11)=0 ∧
    12*(13/44:ℚ)=39/11 ∧ 12*(1/11-1/253:ℚ)=24/23 := by
  norm_num

theorem markRank : ∀ a r : ℕ, 4 ≤ r → r ≤ a+1 → Even a → a ≤ 4 → a=4 := by
  rintro a r lo up ⟨j,h⟩ hi
  omega

end F43
