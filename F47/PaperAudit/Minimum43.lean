module
public import PaperAudit.Cyclic42
public section
open Filter Topology
set_option autoImplicit false
set_option exponentiation.threshold 6500
set_option maxHeartbeats 5000000
namespace F43

theorem globalNorm : ∀ (v m j h s : ℕ),
    2*v = 2*m+h → 8+j=h+2*m → 2*s ≤ 8+j → 2*v=8+j ∧ s ≤ v := by
  intros
  omega

theorem strictSpace : ∀ (s t m r v h : ℕ), t ≤ m → 2*v = 2*m+h →
    2*(s-t) ≤ h → 2*(4-r) ≤ h → m+max (s-t) (4-r) ≤ v ∧ s ≤ v := by
  intros
  omega

theorem minimumCriterion43 : ∀ (I : Type) (s : ℕ) (m t v h d : I → ℕ) (nz : I → Prop),
    (∀ i, t i ≤ m i ∧ t i ≤ s) →
    (∀ i, 2*(s-t i) ≤ d i) →
    (∀ i, t i=m i → d i=2*(s-m i)) →
    (∀ i, nz i → 2*v i=2*m i+h i ∧ d i ≤ h i) →
    (∀ i, d i=0 → nz i) →
    (∀ i, nz i → d i=0 → h i=0) →
    (∃ i, m i=s ∧ t i=s) →
    IsLeast {w : ℕ | ∃ i, nz i ∧ v i=w} s ∧
    IsLeast {w : ℕ | ∃ i, nz i ∧ m i=w ∧ v i=w} s ∧
    (∀ i, m i=s → (nz i ∧ v i=s ↔ t i=s)) := by
  intro I s m t v h d nz ranks strict surj cm conv tors choice
  have low : ∀ i, nz i → s ≤ v i := by
    intro i z
    have a := ranks i
    have b := strict i
    have c := cm i z
    omega
  have sharp : ∀ i, m i=s → (nz i ∧ v i=s ↔ t i=s) := by
    intro i len
    constructor
    · rintro ⟨z,x⟩
      have a := ranks i
      have b := strict i
      have c := cm i z
      omega
    · intro t0
      have dd := surj i (by omega)
      have z := conv i (by omega)
      have e := tors i z (by omega)
      have k := cm i z
      exact ⟨z, by omega⟩
  obtain ⟨i,mi,ti⟩ := choice
  obtain ⟨zi,vi⟩ := (sharp i mi).mpr ti
  refine ⟨⟨⟨i,zi,vi⟩,?_⟩,⟨⟨i,zi,mi,vi⟩,?_⟩,sharp⟩
  · rintro w ⟨j,z,rfl⟩
    exact low j z
  · rintro w ⟨j,z,_,rfl⟩
    exact low j z

theorem uniformCut : ∀ (s a : ℕ) (r : ℕ) (attains : Prop),
    s=4+a → r=4 → (r=s → attains) → (attains → s ≤ 4) →
    (attains ↔ a=0) := by
  intro s a r attains size rank suc low
  constructor
  · intro h
    have t := low h
    omega
  · intro h
    have t : r=s := by omega
    exact suc t

theorem singleSlope : ∀ (k : Type) [Field k] (a x c y : k),
    a ≠ 1 → x ≠ 0 → y=(a-1)*x^4*c → (y ≠ 0 ↔ c ≠ 0) := by
  intro k _ a x c y u v h
  rw [h]
  simp [sub_ne_zero.mpr u,v]

theorem shiftedExclusion : ∀ p s : ℕ, 2543 ≤ p → p^2 ∣ s → 0 < s → 6466849 ≤ s := by
  intro p s h d u
  exact le_trans (Nat.pow_le_pow_left h 2) (Nat.le_of_dvd u d)

theorem tighterScore : ∀ s W : ℝ, 6466849 ≤ s → 0 < W → W ≤ 1.0001 →
    (W/s)^2 < 24/10^15 := by
  intro s W a h w
  have z : 0 < s := by linarith
  rw [div_pow,div_lt_iff₀ (by positivity)]
  nlinarith [pow_le_pow_left₀ h.le w 2, pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 6466849) a 2]

end F43
