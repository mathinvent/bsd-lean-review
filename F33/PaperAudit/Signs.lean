module
public import PaperAudit.Direct
public section
set_option autoImplicit false
namespace F28

theorem phaseIdentity : ∀ (a b s c u v : ℝ), b*a=1 → u^2+v^2=1 →
    s*(1+a^2)=2*a → c^2+s^2=1 →
    ((b*u)^2-(b*(u*c-v*s))*(b*(u*c+v*s)))*(1+a^2)^2=4 := by
  intro a b s c u v h1 h2 h3 h4
  have he : (b*u)^2-(b*(u*c-v*s))*(b*(u*c+v*s)) = (b*s)^2 := by
    linear_combination -b^2*u^2*h4 + b^2*s^2*h2
  rw [he,← mul_pow, mul_assoc,h3]
  have : b*(2*a)=2 := by linarith
  rw [this]
  norm_num

theorem closedArcCount : ∀ (l k : ℕ), 3 ≤ l → l ≠ 4 → k ≤ l/2+1 → 3*k ≤ 2*l := by
  intro l k hl he hk
  omega

theorem jumpChain : ∀ (m n H : ℕ), m^2 ≤ H → H^2 < n^3 → m^4 < n^3 := by
  intro m n H hm hn
  calc
    m^4 = (m^2)^2 := by ring
    _ ≤ H^2 := Nat.pow_le_pow_left hm _
    _ < n^3 := hn

theorem weightedCount : ∀ (z : ℕ → ℝ) (w : ℕ → ℝ) (n l : ℕ),
    (∀ k < l, 0 ≤ z (n+k)) → (∀ k < l, w (n+k) ≤ w n) →
    0 ≤ w n → 3 * (∑ k ∈ Finset.range l, z (n+k)) ≤ 2*l →
    3 * (∑ k ∈ Finset.range l, z (n+k)*w (n+k)) ≤ 2*l*w n := by
  intro z w n l hz hw hp h
  have hl : (∑ k ∈ Finset.range l, z (n+k)*w (n+k)) ≤
      ∑ k ∈ Finset.range l, z (n+k)*w n := by
    apply Finset.sum_le_sum
    intro k hk
    exact mul_le_mul_of_nonneg_left (hw k (Finset.mem_range.mp hk)) (hz k (Finset.mem_range.mp hk))
  rw [← Finset.sum_mul] at hl
  linarith [mul_le_mul_of_nonneg_right h hp]

end F28
