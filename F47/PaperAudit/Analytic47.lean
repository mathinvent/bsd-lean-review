module
public import PaperAudit.Probes46
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 30000
set_option exponentiation.threshold 6500
namespace F47

theorem deepConstants : 3^80 < (10:ℕ)^39 ∧
    32*10^42*(8:ℕ)^268 < 13^268 ∧
    Nat.factorial 1196 * (10:ℕ)^42 < 13^1196 * 10^1875 ∧
    597 * (10:ℕ)^1875 < 10^1880 ∧
    768^2 < (2:ℕ)^20 ∧ 54 < (2:ℕ)^6 := by
  decide +kernel

theorem deepTail : ∀ (p q x y a : ℝ), 0 < p →
    q ≤ p → 2*p ≤ x → y ≤ q → a = x-y → p ≤ a := by
  intro p q x y a _ h h1 h2 h3
  linarith

theorem deepProduct : ∀ (p q t : ℝ), (p-t)*(q-t) ≤ 0 →
    min p q ≤ t ∧ t ≤ max p q := by
  intro p q t h
  constructor
  · by_contra! e
    exact (not_lt_of_ge h) (mul_pos (sub_pos.mpr (lt_min_iff.mp e).1)
      (sub_pos.mpr (lt_min_iff.mp e).2))
  · by_contra! e
    exact (not_lt_of_ge h) (mul_pos_of_neg_of_neg (sub_neg.mpr (max_lt_iff.mp e).1)
      (sub_neg.mpr (max_lt_iff.mp e).2))

theorem deepLimit : ∀ (p q t : ℕ → ℝ) (c : ℝ),
    Tendsto p atTop (𝓝 c) → Tendsto q atTop (𝓝 c) →
    (∀ i, (p i-t i)*(q i-t i) ≤ 0) → Tendsto t atTop (𝓝 c) := by
  intro p q t c hp hq h
  have a := hp.min hq
  have b := hp.max hq
  rw [min_self] at a
  rw [max_self] at b
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le a b
    (fun i => (deepProduct _ _ _ (h i)).1)
    (fun i => (deepProduct _ _ _ (h i)).2)

theorem deepPole : ∀ (p q : ℕ → ℝ) (x y : ℝ),
    Tendsto p atTop (𝓝 x) → Tendsto q atTop (𝓝 y) →
    (∀ i, p i * q i ≤ 0) → x*y ≤ 0 := by
  intro p q x y hp hq h
  exact le_of_tendsto (hp.mul hq) (Filter.Eventually.of_forall h)

theorem deepRescale : ∀ p q t a b : ℝ, 0 ≤ a → 0 ≤ b →
    (p-t)*(q-t) ≤ 0 → (a*(p-t))*(b*(q-t)) ≤ 0 := by
  intro p q t a b ha hb h
  rw [mul_mul_mul_comm]
  exact mul_nonpos_of_nonneg_of_nonpos (mul_nonneg ha hb) h

theorem deepDominant : ∀ (p q : ℕ → ℝ) (x : ℝ),
    Tendsto p atTop (𝓝 x) → Tendsto q atTop (𝓝 x) →
    (∀ i, p i * q i ≤ 0) → x = 0 := by
  intro p q x hp hq h
  nlinarith [deepPole p q x x hp hq h]

theorem deepOrders : ∀ (S : ℕ → ℕ) (p q l : ℕ → ℝ) (C L : ℝ),
    Monotone S → 0 < L →
    (∀ i, ∃ j, i ≤ j ∧ L ≤ l j ∧ p j ≤ C ∧ q j ≤ C ∧
      (p j-(S j:ℝ)*l j)*(q j-(S j:ℝ)*l j) ≤ 0) →
    ∀ i, (S i:ℝ) ≤ C/L := by
  intro S p q l C L mono pos h i
  obtain ⟨j,hj,hl,hp,hq,he⟩ := h i
  apply (le_div_iff₀ pos).mpr
  have u : (S i:ℝ) ≤ S j := by exact_mod_cast mono hj
  exact (mul_le_mul u hl pos.le (Nat.cast_nonneg _)).trans
    ((deepProduct _ _ _ he).2.trans (max_le hp hq))

theorem deepMargins : ∀ (p q x e : ℝ), 0 < e →
    p ≤ x-e → x+e ≤ q → (p-x)*(q-x) < 0 := by
  intro p q x e h h1 h2
  exact mul_neg_of_neg_of_pos (by linarith) (by linarith)

theorem deepSafe : ∀ (x y a b E w : ℝ), 0 < E → |x| ≤ w → |y| ≤ w →
    |a| ≤ w → |b| ≤ w → 2*w < E →
    (x+a-E)*(y+b+E) < 0 := by
  intro x y a b E w _ hx hy ha hb h
  exact mul_neg_of_neg_of_pos (by linarith [(abs_le.mp hx).2,(abs_le.mp ha).2])
    (by linarith [(abs_le.mp hy).1,(abs_le.mp hb).1])

end F47
