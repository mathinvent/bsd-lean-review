module
public import PaperAudit.Local32
public section
set_option autoImplicit false
namespace F32

theorem alternatingBlock : ∀ a b c d u v w e : ℝ,
    0 ≤ a → b ≤ 0 → 0 ≤ c → d ≤ 0 → 0 ≤ e →
    |a-u| ≤ e → |b-u| ≤ e →
    |(b-a)-v| ≤ e → |(c-b)-v| ≤ e →
    |(c-2*b+a)-w| ≤ e → |(d-2*c+b)-w| ≤ e →
    |u| ≤ e ∧ |v| ≤ e ∧ |w| ≤ e := by
  intro a b c d u v w e ha hb hc hd he h1 h2 h3 h4 h5 h6
  simp only [abs_le] at *
  constructor
  · constructor <;> linarith only [ha,hb,h1.1,h1.2,h2.1,h2.2]
  · constructor
    · constructor <;> linarith only [ha,hb,hc,h3.1,h3.2,h4.1,h4.2]
    · constructor <;> linarith only [ha,hb,hc,hd,h5.1,h5.2,h6.1,h6.2]

theorem stationary : ∀ (r a b z : ℝ), 1 ≤ r → 0 < b → b < a → 0 < z →
    -a*(r+a)+b*(r-1+b)-z < 0 := by
  intro r a b z hr hb ha hz
  nlinarith [mul_pos (sub_pos.mpr ha) (show 0 < r+a+b by linarith)]

theorem uniformRun : ∀ (P : ℕ → Prop) (success : Prop),
    (success → ∃ n, ∀ m, n ≤ m → P m) →
    (¬success → ∃ k n, ∀ m, n ≤ m → ∃ j, j < k ∧ ¬P (m+j)) →
    (success ↔ ∀ L : ℕ, ∃ m, L ≤ m ∧ ∀ j : ℕ, j < L → P (m+j)) := by
  intro P S h b
  constructor
  · intro s L
    obtain ⟨n,hn⟩ := h s
    exact ⟨n+L, by omega,fun j _ => hn _ (by omega)⟩
  · intro a
    by_contra hn
    obtain ⟨k,n,f⟩ := b hn
    obtain ⟨m,hm,w⟩ := a (k+n)
    obtain ⟨j,hj,hx⟩ := f m (by omega)
    exact hx (w j (by omega))

end F32
