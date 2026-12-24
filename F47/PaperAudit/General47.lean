module
public import PaperAudit.Guard46
public import PaperAudit.Reciprocal46
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace F47

theorem towerPropagate : ∀ (G : Type) [AddCommGroup G] (p b : ℕ),
    (∀ x : G, (b*p) • x = 0 → b • x = 0) →
    ∀ (t : ℕ) (x : G), (b*p^t) • x = 0 ↔ b • x = 0 := by
  intro G _ p b h t
  induction t with
  | zero => simp
  | succ t ih =>
    intro x
    rw [pow_succ, ← mul_assoc, mul_smul, ih (p • x)]
    constructor
    · intro hx
      exact h x (by rw [mul_smul]; exact hx)
    · intro hx
      rw [smul_comm, hx, smul_zero]

theorem towerFork : ∀ H : ℕ → ℕ, 1 ≤ H 0 →
    (∀ i, H (i+1) = H i ∨ 2*H i ≤ H (i+1)) →
    (∀ i, H (i+1) = H i → ∀ j, H (i+j) = H i) →
    (∀ i, 2^i ≤ H i) ∨ ∃ i, ∀ j ≥ i, H j = H i := by
  intro H h0 step freeze
  by_cases h : ∃ i, H (i+1) = H i
  · obtain ⟨i,hi⟩ := h
    right
    refine ⟨i, ?_⟩
    intro j hj
    obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le hj
    exact freeze i hi t
  · left
    intro i
    induction i with
    | zero => simpa using h0
    | succ i ih =>
      have s := (step i).resolve_left (fun e => h ⟨i,e⟩)
      rw [pow_succ]
      omega

theorem towerSplit : ∀ (k S B H h e : ℕ), S = B*H → 1 ≤ B →
    B*h ≤ k → (H=h ∨ 2^e ≤ H) → S ≤ k ∨ 2^e ≤ S := by
  intro k S B H h e hs hb hsmall hfork
  subst S
  rcases hfork with rfl | hg
  · exact Or.inl hsmall
  · exact Or.inr (hg.trans (Nat.le_mul_of_pos_left _ hb))

theorem towerRank : ∀ (w k L S M : ℝ) (d : ℕ), 0 < w → 1 ≤ k →
    2 < w*k → k ≤ L → (S ≤ k ∨ M ≤ S) → 2*w*L^(2*d) < M →
    S ≤ 2*w*L^(2*d) → w*L^(2*d) ≤ 2*S → d = 0 := by
  intro w k L S M d hw hk hb hL hfork hM hlo hhi
  exact F46.guardGap w k L S d hw hk hb hL
    (hfork.resolve_right (not_le.mpr (hlo.trans_lt hM))) hhi

theorem towerFiber : ∀ (K : Type) [Field K] (a b c d x y : K),
    a*d-b*c ≠ 0 → a*x+b*y=0 → c*x+d*y=0 → x=0 ∧ y=0 := by
  intro K _ a b c d x y hd h g
  constructor
  · apply (mul_eq_zero.mp (show (a*d-b*c)*x=0 by
      linear_combination d*h - b*g)).resolve_left hd
  · apply (mul_eq_zero.mp (show (a*d-b*c)*y=0 by
      linear_combination a*g - c*h)).resolve_left hd

theorem towerVariation : ∀ (x y a b e f : ℝ), b ≤ a →
    |x-a| ≤ e → |y-b| ≤ f → |y-x| ≤ a-b+e+f := by
  intro x y a b e f h g q
  rw [abs_le] at g q ⊢
  constructor <;> linarith

theorem towerTotal : ∀ (v f e : ℕ → ℝ),
    (∀ i, 0 ≤ f i) → (∀ i, f (i+1) ≤ f i) →
    (∀ i, |v i-f i| ≤ e i) →
    ∀ n : ℕ, (∑ i ∈ Finset.range n, |v (i+1)-v i|) ≤
      f 0 + ∑ i ∈ Finset.range n, (e i + e (i+1)) := by
  intro v f e hp hm he n
  have aux : ∀ j : ℕ, (∑ i ∈ Finset.range j, |v (i+1)-v i|) ≤
      f 0 - f j + ∑ i ∈ Finset.range j, (e i + e (i+1)) := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      rw [Finset.sum_range_succ, Finset.sum_range_succ]
      linarith [towerVariation (v j) (v (j+1)) (f j) (f (j+1)) (e j)
        (e (j+1)) (hm j) (he j) (he (j+1))]
  linarith [aux n, hp n]

theorem towerSqueeze : ∀ (v : ℕ → ℝ) (L t : ℝ),
    Tendsto v atTop (𝓝 L) →
    (∀ ε : ℝ, 0 < ε → ∃ᶠ i in atTop, t-ε ≤ v i) →
    (∀ ε : ℝ, 0 < ε → ∃ᶠ i in atTop, v i ≤ t+ε) → L=t := by
  intro v L t hl lo hi
  rcases lt_trichotomy L t with h|h|h
  · obtain ⟨i,a,b⟩ := ((lo ((t-L)/2) (by linarith)).and_eventually
      (hl.eventually (gt_mem_nhds (show L < t-(t-L)/2 by linarith)))).exists
    change v i < t-(t-L)/2 at b
    linarith
  · exact h
  · obtain ⟨i,a,b⟩ := ((hi ((L-t)/2) (by linarith)).and_eventually
      (hl.eventually (lt_mem_nhds (show t+(L-t)/2 < L by linarith)))).exists
    change t+(L-t)/2 < v i at b
    linarith

end F47
