module
public import PaperAudit.Lower
public section
set_option autoImplicit false
namespace F53

theorem squeeze (j y p : ℝ) (h₁ : |y-p| < 1/(2*j))
    (h₂ : |p-1| < 1/(2*j)) : 1-1/j ≤ y ∧ y ≤ 1+1/j := by
  rw [abs_lt] at h₁ h₂
  have e : 1/(2*j) + 1/(2*j) = 1/j := by ring
  constructor <;> linarith

theorem noReturn (x x' r r' : ℝ) (h : x' < x) (m : r ≤ r')
    (fail : ¬r ≤ x) : ¬r' ≤ x' := by linarith

theorem threshold (j z x : ℝ) (hj : 1 < j) (hz : 0 < z)
    (h : |x - (1-1/z)| < 1/(4*j^2)) :
    (j+1 ≤ z → 1-1/j ≤ x) ∧ (z+1 ≤ j → x < 1-1/j) := by
  rw [abs_lt] at h
  have pos : 0 < j := by linarith
  constructor
  · intro e
    have a := one_div_le_one_div_of_le (show 0 < j+1 by linarith) e
    have b : 1/(j+1) + 1/(4*j^2) < 1/j := by
      field_simp
      linarith
    linarith
  · intro e
    have b : 1/j + 1/(4*j^2) < 1/z := by
      field_simp
      nlinarith
    linarith

theorem calibratedBase : 4*60^2*(10^9:ℕ)*43^4 < 246*2^60 := by decide

theorem heightCoefficient :
    (102:ℕ)*(14000*(625+44)+35000*51^2) < 100*(2*10^8) := by decide

theorem fourthGap (L U c b d : ℝ) (hb : 0 < b) (hd : 0 < d) (hle : d ≤ b)
    (left : 99/100*b-69/1000*d ≤ c-L ∧ c-L ≤ 101/100*b+69/1000*d)
    (right : 29/90*d-69/1000*d ≤ U-c ∧ U-c ≤ 31/90*101/100*d+69/1000*d) :
    9/10*b < c-L ∧ c-L < 11/10*b ∧ d/4 < U-c ∧ U-c < d/2 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem padded (P c E : ℝ) (h : |P-c| < E) :
    E < P+2*E-c ∧ P+2*E-c < 3*E ∧ E < c-(P-2*E) ∧ c-(P-2*E) < 3*E := by
  rw [abs_lt] at h
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem lengthTest (L t s : ℕ) (hs : 4 ≤ s) (par : 2 ∣ s)
    (cnt : t+s ≤ L) (test : L ≤ t+5) : s = 4 := by omega

theorem firstDepth (a b c d n : ℕ)
    (ab : a ≥ b) (bc : b ≥ c) (cd : c ≥ d) :
    (a-n) + (b-n) + (c-n) + (d-n) ≤ 1 ↔ max (a-1) b ≤ n := by omega

theorem depthBound (a b c d : ℕ)
    (ab : a ≥ b) (bc : b ≥ c) (cd : c ≥ d) (hd : 1 ≤ d) :
    max (a-1) b ≤ max 1 (a+b+c+d-4) := by omega

theorem indistinguishable (L n : ℕ) (hL : 6 ≤ L) (hn : n ≤ L-5) :
    min n (L-3) - 1 = min n (L-5) - 1 := by omega

theorem componentGap (M W : ℝ) (hM : M = 1 ∨ 2 ≤ M) (hW : W < 2) :
    M ≤ W ↔ M = 1 ∧ 1 ≤ W := by
  rcases hM with hm|hm
  · simp [hm]
  · constructor
    · intro h
      linarith
    · rintro ⟨h,_⟩
      linarith
end F53
