module
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Abel
public section
set_option autoImplicit false
namespace F53B

theorem strictGap (d h t a b : ℕ) (sub : h ≤ d) (ha : a ≤ b) (hb : b ≤ 1)
    (hh : h+a=4) (hd : d+b=4+t) (he : 2 ∣ t) :
    (d=h ↔ t=0) ∧ (d≤4 ↔ t=0) ∧ (a=1 → d=h+t) := by omega

theorem pivotGuard (d h t a b v : ℕ) (ha : a=1) (hle : a ≤ b) (hb : b ≤ 1)
    (hh : h+a=4) (hd : d+b=4+t) (he : 2 ∣ t) (hv : d ≤ h+v) (ho : v≤1) :
    t=0 := by omega

theorem pivotContrast : ∃ d h t b : ℕ, h=4 ∧ b≤1 ∧ d+b=4+t ∧
    2 ∣ t ∧ d=h+1 ∧ t≠0 := by
  exact ⟨5,4,2,1,by decide⟩

theorem transition (x u a q B : ℝ) (hq : 0 ≤ q)
    (hx : x ≤ 2*u*a*q) (hub : u*a ≤ B) : x ≤ 2*B*q := by
  nlinarith [mul_le_mul_of_nonneg_right hub hq]

theorem telescope {G : Type} [AddCommGroup G] (f : ℕ → G) (n : ℕ) :
    (∑ i ∈ Finset.range n, (f (i+1)-f i)) = f n - f 0 := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ, ih]; abel

theorem correction {V W Y : Type} [AddCommGroup V] [AddCommGroup W]
    (P : V →+ W) (J : W →+ V) (H : Y → V) (pj : ∀ w, P (J w) = w)
    (ph : ∀ y, P (H y) = 0) :
    (∀ v, ∃ y, H y = v-J (P v)) ↔ (∀ v, P v=0 ↔ ∃ y, H y = v) := by
  constructor
  · intro c v
    constructor
    · intro hv
      simpa [hv] using c v
    · rintro ⟨y,rfl⟩
      exact ph y
  · intro c v
    apply (c _).mp
    rw [map_sub, pj, sub_self]

theorem dualSplit {V W Y : Type} [AddCommGroup V] [AddCommGroup W]
    (P : V →+ W) (J : W →+ V) (H : Y → V)
    (pj : ∀ w, P (J w) = w) (v : V) (w : W) :
    (∃ y, H y = (v + J w) - J (P (v + J w))) ↔ (∃ y, H y = v - J (P v)) := by
  simp only [map_add, pj, add_sub_add_right_eq_sub]

theorem probGap (q : ℕ) (hq : 1 < q) (u r : ℕ) (hu : r ≤ u)
    (h : q^u < q^r*q) : r = u := by
  by_contra e
  have w : r+1 ≤ u := by omega
  have z : q^(r+1) ≤ q^u := Nat.pow_le_pow_right (by omega) w
  rw [pow_succ] at z
  omega

theorem defectCost (q u r : ℕ) (hq : 1 < q) (hu : r+2 ≤ u) :
    q^r*q^2 ≤ q^u := by
  rw [← pow_add]
  exact Nat.pow_le_pow_right (by omega) hu

theorem sparseDivisor (a b c z : ℕ) (h : a ≤ z) (g : b ≤ z) (k : c ≤ z) :
    a+b+c ≤ 3*z := by omega

theorem ratioBound (p b f m n : ℕ) (hp : 1 < p)
    (h : p^(f*b) ≤ n^m) (z : n^m < p^(f*5)) : b ≤ 4 := by
  by_contra e
  have hm : f*5 ≤ f*b := Nat.mul_le_mul_left f (by omega)
  exact (not_le.mpr (lt_of_le_of_lt h z)) (Nat.pow_le_pow_right (by omega) hm)

end F53B
