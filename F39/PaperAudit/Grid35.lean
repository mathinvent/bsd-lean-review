module
public import PaperAudit.Stability34
public section
set_option autoImplicit false
namespace F35

theorem gridWidth : ∀ (b n : ℕ), 1193 ≤ b → (b % 6 = 1 ∨ b % 6 = 5) →
    b ≠ 1195 → 3*n ≤ b+2 → 1201*n ≤ 401*b := by
  intro b n l r e h
  omega

theorem gridLower : ∀ (b n : ℕ), 1193 ≤ b → b ≤ 3*n+2 →
    397*b ≤ 1193*n := by
  intro b n h k
  omega

theorem broadGrid : ∀ (b n : ℝ), 10000 ≤ b →
    n ≤ b*(1/3+2/1000000)+1 → 1201*n ≤ 401*b := by
  intro b n h k
  linarith

theorem wideLower : ∀ (b n : ℝ), 10000 ≤ b →
    b*(1/3-2/1000000)-1 ≤ n → 397*b ≤ 1193*n := by
  intro b n h k
  linarith

theorem smallGrid : ∀ (b n : ℕ), b < 10000 → b % 3 ≠ 0 →
    (n:ℝ) ≤ (b:ℝ)*(1/3+2/1000000)+1 →
    (b:ℝ)*(1/3-2/1000000)-1 ≤ n →
    3*n ≤ b+2 ∧ b ≤ 3*n+2 := by
  intro b n h e k l
  have v : (b:ℝ)<10000 := by exact_mod_cast h
  have w : 3*(n:ℝ) < b+4 := by linarith
  have z : 3*n < b+4 := by exact_mod_cast w
  have r : (b:ℝ)<3*n+4 := by linarith
  have s : b < 3*n+4 := by exact_mod_cast r
  omega

theorem contactUnit : ∀ (R : Type) [CommRing R] (x k : R),
    x+(x-1)^2*k-1=(x-1)*(1+(x-1)*k) := by
  intros
  ring

theorem contactRigidity : ∀ (K : Type) [Field K] (x k : K),
    (1+(x-1)*k) ≠ 0 → x+(x-1)^2*k = 1 → x=1 := by
  intro K _ x k h e
  have g := contactUnit K x k
  rw [e,sub_self] at g
  exact sub_eq_zero.mp ((mul_eq_zero.mp g.symm).resolve_right h)

theorem diagonalChange : ∀ (K : Type) [CommRing K] (a b c d : K),
    a*c*(b*d)+b*d*(-a*c)=0 ∧
    (a^2*(b*d)+b^2*(-a*c))*(c^2*(b*d)+d^2*(-a*c)) =
    (a*d-b*c)^2*(b*d)*(-a*c) := by
  intros
  constructor <;> ring

theorem intervalEdge : (1201:Nat)=6*200+1 ∧ (1193:Nat)=6*198+5 ∧
    (1195:Nat)=5*239 ∧ (401:Nat)=2*200+1 ∧ (397:Nat)=2*198+1 := by
  decide

end F35
