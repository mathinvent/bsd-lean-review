module
public import PaperAudit.Direct
public section
set_option autoImplicit false
namespace F28

theorem bound263 : 269^2 = (72361 : ℕ) ∧ (10:ℕ)^208 < 269^86 ∧ (10:ℕ)^89 < 269^38 ∧
    (2000:ℕ) * 8 * (64*7585^3) * 263 * 73 < 86 * 10^20 := by
  decide +kernel

theorem signed263 : ∀ (m : ℕ) (s : ℝ),
    269^(2*m) ≤ 10^208 → 997/1000*268-55/100*m-1 ≤ s →
    243<s ∧ (269^(2*m) ≤ 10^89 → 256296/1000 ≤ s) := by
  intro m s hm hs
  constructor
  · have h : m ≤ 42 := by
      by_contra! he
      have hp : (269:ℕ)^86 ≤ 269^(2*m) := Nat.pow_le_pow_right (by decide) (by omega)
      exact (not_le.mpr bound263.2.1) (hp.trans hm)
    have : (m:ℝ) ≤ 42 := by exact_mod_cast h
    linarith
  · intro hm'
    have h : m ≤ 18 := by
      by_contra! he
      have hp : (269:ℕ)^38 ≤ 269^(2*m) := Nat.pow_le_pow_right (by decide) (by omega)
      exact (not_le.mpr bound263.2.2.1) (hp.trans hm')
    have : (m:ℝ) ≤ 18 := by exact_mod_cast h
    linarith

theorem layerFloor : ∀ (p d k s l r : ℕ), 5 ≤ p → 4 ≤ l → 4 ≤ r →
    min (p*p) d = min (p*p) (min (p*(p-1)+l) (p-1+r)) →
    d = k + s → k = 4 → p-1 ≤ s := by
  intro p d k s l r hp hl hr hd he hk
  have h1 : 5*(p-1) ≤ p*(p-1) := Nat.mul_le_mul_right _ hp
  have h2 : 5*p ≤ p*p := Nat.mul_le_mul_right _ hp
  omega

theorem smithEven : ∀ (s v : ℕ), s%2 = 0 → s ≤ v → v < 2 → s = 0 := by
  intro s v hs h hv
  omega

theorem finiteTransfer : ∀ (n j v : ℕ), n ≤ j+2 → j+v < n → v < 2 := by
  intro n j v h he
  omega

theorem layerGenerators : ∀ (a b s : ℕ), a = s + 4 → a ≤ b → b ≤ a+1 →
    (b=4 → s=0) ∧ (s=0 → b=4 ∨ b=5) := by
  intro a b s ha h hb
  omega

end F28
