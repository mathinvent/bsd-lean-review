module
public import PaperAudit.Kernel
public section
set_option autoImplicit false
namespace F31

theorem localDimensionBound : ∀ (v s r l rho : ℕ), s+r ≤ v+rho → rho+4 ≤ s+l → rho ≤ r →
  s ≤ v ∧ 4+r ≤ v+l ∧ (v = 4 → r ≤ l) := by
  intro v s r l rho h h' d
  omega

theorem twoTranslatedGrids : ∀ (x y a b u v : ℤ), u*a+v*b=1 → a*x = y → b ∣ y → b ∣ x := by
  intro x y a b u v h e d
  obtain ⟨t,ht⟩ := d
  refine ⟨u*t+v*x, ?_⟩
  calc
    x = (u*a+v*b)*x := by rw [h, one_mul]
    _ = u*(a*x)+v*b*x := by ring
    _ = _ := by rw [e,ht]; ring

theorem residueWindow : ∀ (M k : ℤ), 0 < M → M ∣ k → -M < k → k < M → k = 0 := by
  intro M k h d l u
  obtain ⟨z,rfl⟩ := d
  by_cases hz : z = 0
  · rw [hz,mul_zero]
  rcases lt_or_gt_of_ne hz with hl|hr
  · have : z ≤ -1 := by omega
    nlinarith
  · have : 1 ≤ z := by omega
    nlinarith

theorem characterLevel : ∀ (a b c d t u : ℤ), a*d-b*c=1 → u=t*d → t-u*a = -t*b*c := by
  intro a b c d t u h hu
  rw [hu]
  linear_combination -t*h

theorem auxiliaryValence : ∀ (I n w b : ℝ), 0 < w → 8*w*n ≤ w*I → I=8*b → n ≤ b := by
  intro I n w b hw h hi
  rw [hi] at h
  nlinarith

theorem absoluteGap : ∀ (m h : ℕ), m=h^2 → (h=1 ∨ 1013 ≤ h) → m=1 ∨ 1026169 ≤ m := by
  intro m h e a
  rcases a with rfl | hh
  · left
    simp [e]
  · right
    rw [e]
    exact Nat.pow_le_pow_left hh 2

theorem normSquareResidue : ∀ (M n : ℤ), M ∣ (1+n*M)^2 - 1 := by
  intro M n
  refine ⟨2*n+n^2*M, ?_⟩
  ring

theorem bad31 : [401,409,419,421,431,433,439,443,449,457,461,463] = (List.range 63 |>.map (·+401) |>.filter (fun n => (List.range (n-2)).all fun k => n % (k+2) != 0)) ∧
    ([401,409,419,421,431,433,439,443,449,457,461,463] : List ℕ).all (fun p => [2,5,37,41].all
     (fun l => decide ((l:ℕ)^(p-1) % (p*p) ≠ 1))) = true := by
  set_option maxRecDepth 50000 in
    set_option maxHeartbeats 12000000 in
      decide +kernel

end F31
