module
public import PaperAudit.Blocks
public section
set_option autoImplicit false
namespace F26

theorem rowCount : ((List.range 128).filter (fun x =>
    let bit := fun i => (x / 2^i) % 2
    (bit 0+bit 1+bit 4+bit 5+bit 6)%2 == 0 &&
    (bit 0+bit 2+bit 3+bit 5+bit 6)%2 == 0)).length = 32 := by
  set_option maxRecDepth 6000 in
    set_option maxHeartbeats 1500000 in
      decide +kernel

theorem normIndex : ∀ (n m : ℕ), n*2=32 → m*16^2=2^8 → n=16 ∧ m=1 := by
  omega

theorem relativePeriod : ∀ (L Ω R C : ℝ),
    4*L^2 / ((Ω^2/4)*(2^8*R^2/16^2)*C^2) = (4*L/(Ω*R*C))^2 := by
  intro L Ω R C
  rw [div_pow]
  rw [show (Ω^2/4)*(2^8*R^2/16^2)*C^2 = (Ω*R*C)^2/4 by ring]
  rw [div_div_eq_mul_div]
  ring

theorem residueTests : (List.map (fun u : ℕ => u^2%5) [3,2,4,4,3,2,3] = [4,4,1,1,4,4,4]) ∧
    (List.map (fun u : ℕ => u^2%5) [2,4,2,3,4,3,2] = [4,1,4,4,1,4,4]) ∧
    (5 * 37 * 41 : ℕ) = 7585 ∧ 7585%16=1 := by
  decide +kernel

end F26
