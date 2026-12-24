module
public import PaperAudit.Fields38
public section
set_option autoImplicit false
set_option maxHeartbeats 3000000
namespace F39

theorem squeeze : ∀ (h x y z m i j c e u w v : ℕ),
    4*h+x+i=z+m → i ≤ j → e ≤ c → c ≤ i → j+4*h ≤ i+z → j ≤ m →
    i+x ≤ e+y → 4*h+u+j=z+m → 4*h+w+c=z+m → 4*h+v+e=z+m →
    u ≤ x ∧ x ≤ 2*u ∧ x ≤ w ∧ w ≤ v ∧ v ≤ y := by
  intros
  omega

theorem support : ∀ (u x w : ℕ), u ≤ x → x ≤ 2*u → x ≤ w → w ≤ 2*x → 2 ∣ x →
    (u=0 ↔ x=0) ∧ (w<2 ↔ x=0) := by
  intros
  constructor <;> omega

theorem exactStable : ∀ (x y w : ℕ), x ≤ w → w ≤ y → y=x → w=x := by
  intros
  omega

theorem adjacent : ∀ (b x d i c : ℕ), i ≤ d → c ≤ d → b+i=x+c →
    x ≤ b+d ∧ b ≤ x+d := by
  intros
  omega

theorem adjacentSharp : ∀ (b x t i c : ℕ), c ≤ i → i+t ≤ c+x → b+i=x+c →
    t ≤ b ∧ b ≤ x := by
  intros
  omega

theorem liftSandwich : ∀ (p i j : ℕ), i ≤ j → p^i ∣ p^j := by
  intro p i j a
  exact pow_dvd_pow p a

theorem productBounds : ∀ (s : Finset ℕ) (u x w y : ℕ → ℕ),
    (∀ p ∈ s, u p ≤ x p ∧ x p ≤ 2*u p ∧ x p ≤ w p ∧ w p ≤ y p) →
    (∏ p ∈ s, p^u p) ∣ (∏ p ∈ s, p^x p) ∧
    (∏ p ∈ s, p^x p) ∣ (∏ p ∈ s, p^u p)^2 ∧
    (∏ p ∈ s, p^x p) ∣ (∏ p ∈ s, p^w p) ∧
    (∏ p ∈ s, p^w p) ∣ (∏ p ∈ s, p^y p) := by
  intro s u x w y H
  rw [← Finset.prod_pow]
  refine ⟨?_,?_,?_,?_⟩ <;> apply Finset.prod_dvd_prod_of_dvd <;> intro i h
  · exact pow_dvd_pow i (H i h).1
  · rw [← pow_mul,mul_comm (u i)]
    exact pow_dvd_pow i (H i h).2.1
  · exact pow_dvd_pow i (H i h).2.2.1
  · exact pow_dvd_pow i (H i h).2.2.2

end F39
