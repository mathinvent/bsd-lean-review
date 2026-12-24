module
public import PaperAudit.Tower
public section
set_option autoImplicit false
namespace F29

theorem badGenerators : [103,107,109,113,127,131,137,139,149,151,157,163,167,173,179,181,191,193,197,199,211,223,227,229,233,239,241,251,257,263,269,271,277,281,283,293,307,311] = (List.range 209 |>.map (·+103) |>.filter (fun n => (List.range (n-2)).all fun k => n % (k+2) != 0)) ∧
    ([103,107,109,113,127,131,137,139,149,151,157,163,167,173,179,181,191,193,197,199,211,223,227,229,233,239,241,251,257,263,269,271,277,281,283,293,307,311] : List ℕ).all (fun p => [2,5,37,41].all
     (fun l => decide ((l:ℕ)^(p-1) % (p*p) ≠ 1))) = true := by
  set_option maxRecDepth 50000 in
    set_option maxHeartbeats 12000000 in
      decide +kernel

theorem secondIndex : ∀ (p x y : ℤ), let r := x + y + p*x*y
    2*r-p*r^2 - (2*x-p*x^2) - (2*y-p*y^2) =
      -(p^2)*x*y*(2*x+2*y+p*x*y) := by
  intro p x y
  dsimp
  ring

theorem relativeOrder : ∀ (n : ℕ) (d : ℕ → ℕ),
    ∑ i ∈ Finset.range n, (4+d i) = 4*n + ∑ i ∈ Finset.range n, d i := by
  intro n d
  rw [Finset.sum_add_distrib]
  simp [Nat.mul_comm]

theorem dilatedFamily : ∀ (u v : ℝ), 1 ≤ u → 1/2 ≤ v → 3/4 ≤ (u+v)/2 := by
  intro u v h k
  linarith

end F29
