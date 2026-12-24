module
public import PaperAudit.Fiber42
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 3000000
namespace F42

theorem fourthCoordinate : ∀ (K V : Type) [Field K] [AddCommGroup V] [Module K V]
    (T : Module.End K V) (n : ℕ) (u r v : V) (a b c d e : K),
    T^(n+5) = 0 → (T^(n+4)) u ≠ 0 →
    r = a • u + T (b • u + T (c • u + T (d • u + T (e • u + T v)))) →
    (T^(n+1)) r = 0 →
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ (T^n) r = e • (T^(n+4)) u ∧
    ((T^n) r ≠ 0 ↔ e ≠ 0) := by
  intro K V _ _ _ T n u r v a b c d e nil top rep van
  have step : ∀ (m : ℕ) (x : V), (T^m) (T x) = (T^(m+1)) x := by
    intro m x
    rw [pow_succ]
    rfl
  have cut : ∀ (j : ℕ) (z : K) (w : V), j ≤ n+4 →
      (T^j) (z • u + T w) = 0 → z = 0 ∧ (T^(j+1)) w = 0 := by
    intro j z w bound h
    have last : (T^(n+4)) (z • u + T w) = 0 := by
      have g := congrArg (fun y : V => (T^(n+4-j)) y) h
      rw [← Nat.sub_add_cancel bound, pow_add]
      exact g.trans (map_zero _)
    rw [map_add, map_smul, step, nil, LinearMap.zero_apply, add_zero] at last
    have hz := (smul_eq_zero.mp last).resolve_right top
    rw [hz,zero_smul,zero_add,step] at h
    exact ⟨hz,h⟩
  rw [rep] at van
  obtain ⟨ha,hb'⟩ := cut _ _ _ (by omega : n+1 ≤ n+4) van
  obtain ⟨hb,hc'⟩ := cut _ _ _ (by omega : n+2 ≤ n+4) hb'
  obtain ⟨hc,hd'⟩ := cut _ _ _ (by omega : n+3 ≤ n+4) hc'
  obtain ⟨hd,_⟩ := cut _ _ _ (le_refl (n+4)) hd'
  have value : (T^n) r = e • (T^(n+4)) u := by
    rw [rep,ha,hb,hc,hd]
    simp only [zero_smul, zero_add]
    rw [step, step, step, step, map_add, map_smul, step, nil, LinearMap.zero_apply, add_zero]
  refine ⟨ha,hb,hc,hd,value,?_⟩
  rw [value]
  simp [smul_eq_zero, top]

end F42
