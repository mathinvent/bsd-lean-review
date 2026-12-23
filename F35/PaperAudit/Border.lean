module
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public section
set_option autoImplicit false
namespace F28

/-- Extract a single scaled column of a square minor, including over rings with zero divisors. -/
theorem borderSingle : ∀ (R : Type) [CommRing R] (ι : Type) [Fintype ι] [DecidableEq ι]
    (M : Matrix ι ι R) (i : ι) (s : R) (v : ι → R),
    (fun k => M k i) = s • v → M.det = s * (M.updateCol i v).det := by
  intro R _ ι _ _ M i s v hi
  have e := M.updateCol_eq_self i
  rw [hi] at e
  exact (congrArg Matrix.det e.symm).trans (M.det_updateCol_smul i s v)

/-- The mixed minor has the full factor T*A*B before passing to the quotient. -/
theorem borderFactor : ∀ (R : Type) [CommRing R] (ι : Type) [Fintype ι] [DecidableEq ι]
    (M : Matrix ι ι R) (i j : ι) (T A B : R) (w v : ι → R),
    i ≠ j → (fun k => M k i) = B • (T • w - v) → (fun k => M k j) = A • v →
    M.det = T * A * B * ((M.updateCol j v).updateCol i w).det := by
  intro R _ ι _ _ M i j T A B w v hij hi hj
  have hi' : (fun k => (M.updateCol j v) k i) = B • (T • w - v) := by
    simp only [Matrix.updateCol_ne hij]
    exact hi
  have hz : ((M.updateCol j v).updateCol i v).det = 0 := by
    apply Matrix.det_zero_of_column_eq hij
    intro k
    rw [Matrix.updateCol_self, Matrix.updateCol_ne hij.symm, Matrix.updateCol_self]
  rw [borderSingle R ι M j A v hj, borderSingle R ι _ i B _ hi',
      sub_eq_add_neg, ← neg_one_smul R v, Matrix.det_updateCol_add,
      Matrix.det_updateCol_smul, Matrix.det_updateCol_smul, hz, mul_zero, add_zero]
  ac_rfl

/-- In a finite layer with T*A*B = 0, no mixed minor contributes. -/
theorem borderMixed : ∀ (R : Type) [CommRing R] (ι : Type) [Fintype ι] [DecidableEq ι]
    (M : Matrix ι ι R) (i j : ι) (T A B : R) (w v : ι → R),
    i ≠ j → (fun k => M k i) = B • (T • w - v) → (fun k => M k j) = A • v →
    T * A * B = 0 → M.det = 0 := by
  intro R _ ι _ _ M i j T A B w v hij hi hj h
  rw [borderFactor R ι M i j T A B w v hij hi hj, h, zero_mul]

end F28
