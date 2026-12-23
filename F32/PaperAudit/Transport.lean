module
public import PaperAudit.Relative
public section
set_option autoImplicit false
namespace F30

theorem bad30 : [313,317,331,337,347,349,353,359,367,373,379,383,389,397] = (List.range 85 |>.map (·+313) |>.filter (fun n => (List.range (n-2)).all fun k => n % (k+2) != 0)) ∧
    ([313,317,331,337,347,349,353,359,367,373,379,383,389,397] : List ℕ).all (fun p => [2,5,37,41].all
     (fun l => decide ((l:ℕ)^(p-1) % (p*p) ≠ 1))) = true := by
  set_option maxRecDepth 50000 in
    set_option maxHeartbeats 12000000 in
      decide +kernel

theorem traceFormula : ∀ (P A R G L C I H v w : ℕ),
    G = v*I → L = I*C → A = v*R → H = R*C →
    A*L*w=P → H*G*w=P := by
  intro P A R G L C I H v w hG hL hA hH h
  rw [← h,hG,hL,hA,hH]
  ring

theorem splitOff : ∀ (B C : Type) [AddCommGroup B] [AddCommGroup C]
    (u : B →+ C) (N : C →+ B) (q : ℕ), 
    (∀ b, N (u b) = q • b) →
    (∀ x : C, ∃ z, q • z = x) →
    (∀ b : B, q • b = 0 → b = 0) →
    (∀ x : C, ∃! b : B, N (x - u b) = 0) ∧
    Function.Surjective N ∧ Function.Injective u := by
  intro B C _ _ u N q h sur inj
  have hi : Function.Injective (fun b : B => q • b) := by
    intro a b e
    exact sub_eq_zero.mp (inj (a-b) (by rw [smul_sub]; exact sub_eq_zero.mpr e))
  refine ⟨?_, ?_, ?_⟩
  · intro x
    obtain ⟨z,hz⟩ := sur x
    refine ⟨N z, ?_, ?_⟩
    · change N (x - u (N z)) = 0
      rw [map_sub, h, ← map_nsmul, hz, sub_self]
    · intro b hb
      change N (x - u b) = 0 at hb
      rw [map_sub, h] at hb
      apply hi
      simp only [← map_nsmul, hz]
      exact (sub_eq_zero.mp hb).symm
  · intro b
    obtain ⟨z,hz⟩ := sur (u b)
    exact ⟨z,hi (by simp only [← map_nsmul,hz,h])⟩
  · intro a b he
    apply hi
    exact (h a).symm.trans ((congrArg N he).trans (h b))

theorem tangentTrace : ∀ (B C : Type) [AddCommGroup B] [AddCommGroup C]
    (u : B →+ C) (N : C →+ B) (q : ℕ), 
    (∀ b, N (u b) = q • b) →
    (∀ x, N (q • x - u (N x)) = 0 ∧ q • x - u (N x) + u (N x) = q • x) ∧
    (∀ a b, N a = 0 → q • (a + u b) - u (N (a + u b)) = q • a ∧ N (a+u b) = q • b) := by
  intro B C _ _ u N q h
  constructor
  · intro x
    simp [h]
  · intro a b ha
    simp [ha,h,smul_add]

theorem rankDelta : ∀ (p a b s : ℕ), 0 < p → b * p^s = p^s * a → b = a := by
  intro p a b s hp h
  rw [Nat.mul_comm] at h
  exact Nat.eq_of_mul_eq_mul_left (by positivity : 0 < p^s) h

end F30
