module
public import PaperAudit.Levels38
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 4500000
namespace F39

theorem lineStep : ∀ (x y t b i c : ℕ), t ≤ x → x ≤ y → i ≤ c →
    c+y+t ≤ i+2*x → b+c=x+i → t+(y-x) ≤ b ∧ b ≤ x := by
  intros
  omega

theorem monotoneMeasurements : ∀ (x b : ℕ → ℕ),
    (∀ h, x h ≤ b (h+1) ∧ b (h+1) ≤ x (h+1)) →
    Monotone (fun h => b (h+1)) := by
  intro x b a
  exact monotone_nat_of_le_succ (fun n => le_trans (a n).2 (a (n+1)).1)

theorem stopAt : ∀ (x b : ℕ → ℕ) (k : ℕ),
    Monotone x → (∀ h, x (h+2)+x h ≤ 2*x (h+1)) →
    (∀ h, x h ≤ b (h+1) ∧ b (h+1) ≤ x (h+1)) →
    b (k+1) = b (k+3) → ∀ j ≥ k+1, x j=b (k+1) := by
  intro x b k m c a h
  have t : x (k+1)=b (k+1) ∧ x (k+2)=b (k+1) := by
    have i := a k
    have r := a (k+2)
    change x (k+2) ≤ b (k+3) ∧ b (k+3) ≤ x (k+3) at r
    have e := m (show k+1 ≤ k+2 by omega)
    omega
  have d : ∀ j ≥ k+1, x j=b (k+1) ∧ x (j+1)=b (k+1) := by
    intro j hj
    induction j, hj using Nat.le_induction with
    | base => exact t
    | succ n _ ih =>
      have u := c n
      have l := m (show n+1 ≤ n+2 by omega)
      change x (n+1)=b (k+1) ∧ x (n+2)=b (k+1)
      constructor <;> omega
  exact fun j hj => (d j hj).1

theorem stopExists : ∀ (x b : ℕ → ℕ),
    (∀ h, x h ≤ b (h+1) ∧ b (h+1) ≤ x (h+1)) →
    (∃ n, ∀ᶠ j in atTop, x j=n) → ∃ k, b (k+1)=b (k+3) := by
  intro x b a p
  obtain ⟨n,e⟩ := p
  obtain ⟨k,h⟩ := eventually_atTop.1 e
  exact ⟨k, by
    have r := a k
    have t := a (k+2)
    change x (k+2) ≤ b (k+3) ∧ b (k+3) ≤ x (k+3) at t
    have h0 := h k le_rfl
    have h1 := h (k+1) (by omega)
    have h2 := h (k+2) (by omega)
    have h3 := h (k+3) (by omega)
    omega⟩

theorem oneFlat : ∀ (b c x y z : ℕ), b ≤ x → x ≤ y → y ≤ z →
    x+(z-y) ≤ c → b=c → z=y ∧ b=x := by
  intros
  omega

theorem fieldClamp : ∀ (s t u : ℕ) (f cap : ℝ), 0 < s → s ∣ t → t ∣ u → 0 < t → 0 < u →
    min (f+2*Real.log s) cap ≤ min (f+2*Real.log t) cap ∧
    min (f+2*Real.log t) cap ≤ min (f+2*Real.log u) cap := by
  intro s t u f cap p a b q r
  have i : Real.log s ≤ Real.log t := Real.log_le_log (by positivity)
    (by exact_mod_cast Nat.le_of_dvd q a)
  have j : Real.log t ≤ Real.log u := Real.log_le_log (by positivity)
    (by exact_mod_cast Nat.le_of_dvd r b)
  exact ⟨min_le_min_right _ (by linarith),min_le_min_right _ (by linarith)⟩

theorem pointwiseSqueeze : ∀ (I : Finset ℕ) (w f g : ℕ → ℝ),
    (∀ i ∈ I, 0 ≤ w i) → (∀ i ∈ I, f i ≤ g i) →
    F38.moment I w f ≤ F38.moment I w g := by
  intro I w f g p q
  exact Finset.sum_le_sum (fun i a => mul_le_mul_of_nonneg_left (q i a) (p i a))

end F39
