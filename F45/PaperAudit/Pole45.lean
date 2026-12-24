module
public import Mathlib.Topology.Algebra.Polynomial
public import PaperAudit.Hardy44
public import PaperAudit.Pair44
public import PaperAudit.Mass44
public import PaperAudit.Incidence44
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace F45

theorem capStable : ∀ (C : ℕ) (a : ℕ → ℕ), Monotone a →
    ∃ S M : ℕ, S ≤ C ∧ ∀ m ≥ M, min C (a m) = S := by
  intro C a mono
  induction C with
  | zero => exact ⟨0,0,le_rfl,fun m _ => by simp⟩
  | succ C h =>
    by_cases hit : ∃ m, C+1 ≤ a m
    · obtain ⟨i,hi⟩ := hit
      exact ⟨C+1,i,le_rfl,fun m hm => min_eq_left (hi.trans (mono hm))⟩
    · push Not at hit
      obtain ⟨S,M,hS,k⟩ := h
      refine ⟨S,M,by omega,fun m hm => ?_⟩
      have := k m hm
      have := hit m
      omega

theorem belowClip : ∀ (S C m : ℕ), min C m = S → S < C → m=S := by
  intros
  omega

theorem clipSeparated : ∀ (S C : ℕ) (L h R : ℝ), 0 < L → h ≤ R → R < L*C →
    h=L*S → S<C := by
  intro S C L h R a b c d
  have : (S : ℝ) < C := lt_of_mul_lt_mul_left (by linarith : L*S<L*C) a.le
  exact_mod_cast this

theorem boundedPole : ∀ (p : Polynomial ℝ) (z f : ℕ → ℝ) (T E : ℝ),
    Tendsto (fun m => ‖z m‖) atTop atTop →
    (∀ᶠ m in atTop, |f m - p.eval (z m)| ≤ E) →
    (∃ᶠ m in atTop, |f m| ≤ T) → p = Polynomial.C (p.coeff 0) := by
  intro p z f T E h err often
  apply Polynomial.eq_C_of_degree_le_zero
  by_contra! high
  have large := (p.tendsto_norm_atTop high h).eventually (eventually_gt_atTop (T+E))
  obtain ⟨m,small,a,b⟩ := (often.and_eventually (err.and large)).exists
  change T+E < ‖p.eval (z m)‖ at b
  rw [Real.norm_eq_abs] at b
  rcases abs_cases (p.eval (z m)) with hx | hx <;>
    linarith [(abs_le.mp small).1,(abs_le.mp small).2,(abs_le.mp a).1,(abs_le.mp a).2]

theorem coefficientTriangle : ∀ (n : ℕ) (w : ℕ → ℕ → ℝ) (a : ℕ → ℝ),
    (∀ i < n, w i i ≠ 0) →
    (∀ i < n, (∑ j ∈ Finset.range (i+1), w i j * a j) = 0) →
    ∀ i < n, a i = 0 := by
  intro n w a diag eq i
  induction i using Nat.strong_induction_on with
  | ind i ih =>
    intro hi
    have h := eq i hi
    rw [Finset.sum_range_succ, Finset.sum_eq_zero (fun j hj =>
      show w i j * a j = 0 by
        have lt := Finset.mem_range.mp hj
        rw [ih j lt (lt.trans hi),mul_zero]),zero_add] at h
    exact (mul_eq_zero.mp h).resolve_left (diag i hi)

theorem poleReverse : ∀ (n : ℕ) (w : ℕ → ℕ → ℝ) (a : ℕ → ℝ)
    (p : Polynomial ℝ) (z f : ℕ → ℝ) (T E : ℝ),
    (∀ i < n, w i i ≠ 0) →
    (∀ i < n, p.coeff (n-i) = ∑ j ∈ Finset.range (i+1), w i j * a j) →
    Tendsto (fun m => ‖z m‖) atTop atTop →
    (∀ᶠ m in atTop, |f m - p.eval (z m)| ≤ E) →
    (∃ᶠ m in atTop, |f m| ≤ T) → ∀ i < n, a i = 0 := by
  intro n w a p z f T E diag coeff zlim err hit
  have c := boundedPole p z f T E zlim err hit
  apply coefficientTriangle n w a diag
  intro i hi
  rw [← coeff i hi]
  have hh := congrArg (fun y : Polynomial ℝ => y.coeff (n-i)) c
  simpa [Polynomial.coeff_C,show n-i≠0 by omega,show 0≠n-i by omega] using hh

theorem markedRadius : 480*(7000:ℕ)^3*8 < 2^60 ∧
    36*(7000:ℕ)^2*8 < 3*5*10^9 ∧
    246*((3041:ℕ)^2-1) > 36*7000^2+2 := by
  decide +kernel

theorem shortTail : ∀ (m d A : ℝ), 1 ≤ m → 0 < A → d ≥ 1 →
    16*A*d*(1/(16*A*d*m)) ≤ 1/m := by
  intro m d A h a b
  have : 0<d := by linarith
  have : 0<m := by linarith
  field_simp
  exact le_rfl

theorem markedDiscrepancy : ∀ (m L Z : ℝ) (S : ℕ),
    1 ≤ m → 246 < L → 1 ≤ S → |Z-m*L| ≤ 1/2 →
    (|Z-m*L*S| ≤ 1 ↔ S=1) := by
  intro m L Z S h a b c
  constructor
  · intro d
    by_contra e
    have two : (2:ℝ) ≤ S := by exact_mod_cast (show 2 ≤ S by omega)
    have ml : 246 < m*L := by nlinarith
    nlinarith [(abs_le.mp c).2,(abs_le.mp d).1,
      mul_nonneg (show 0 ≤ m*L by linarith) (sub_nonneg.mpr two)]
  · intro e
    rw [e,Nat.cast_one,mul_one]
    linarith

end F45
