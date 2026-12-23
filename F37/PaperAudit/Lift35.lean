module
public import PaperAudit.Stability34
public section
open Filter Topology
set_option autoImplicit false
set_option exponentiation.threshold 1024
namespace F35

theorem indicatorDivisibility : ∀ (S G a d : ℤ), S ∣ a → G ∣ a-d →
    S*G ∣ a*(a-d) := by
  intro S G a d u v
  exact mul_dvd_mul u v

theorem indicatorCollapse : ∀ (S G a d : ℤ), 0 < S → 0 < G → a ≠ 0 →
    S ∣ a → G ∣ a-d → |a*(a-d)| < S*G → a=d ∧ S ∣ d := by
  intro S G a d sp gp an h k b
  have y := F34.rigidDifference _ _ (mul_pos sp gp) (indicatorDivisibility _ _ _ _ h k) b
  have e := sub_eq_zero.mp ((mul_eq_zero.mp y).resolve_left an)
  exact ⟨e,e ▸ h⟩

theorem indicatorEdge : ∀ (S G : ℤ), 0 < S → 0 < G →
    S ∣ S ∧ G ∣ S-(S+G) ∧ S ≠ S+G ∧ |S*(S-(S+G))|=S*G := by
  intro S G sp gp
  rw [show S-(S+G) = -G by ring,mul_neg,abs_neg,abs_of_pos (mul_pos sp gp)]
  exact ⟨dvd_refl _, dvd_neg.mpr (dvd_refl _), by omega, rfl⟩

theorem sizeTest : ∀ a d M e : ℝ, 0 < d → 0 < M → 0 ≤ e →
    |a/d-1| ≤ e → d^2*e*(1+e) < M → |a*(a-d)| < M := by
  intro a d M e dp mp ep approx bd
  have v : |a-d| ≤ d*e := by
    have t := abs_le.mp approx
    have u := (div_le_iff₀ dp).mp (show a/d ≤ 1+e by linarith)
    have w := (le_div_iff₀ dp).mp (show 1-e ≤ a/d by linarith)
    rw [abs_le]
    constructor <;> linarith
  have z : |a| ≤ d*(1+e) := by
    have t := abs_le.mp v
    rw [abs_le]
    constructor <;> linarith
  rw [abs_mul]
  apply lt_of_le_of_lt (mul_le_mul z v (abs_nonneg _) (by positivity))
  linarith

theorem finiteWindow : ∀ (M K : ℕ) (W : ℝ), 0 < M → 0 < K →
    K ≤ 10^420 → |W-1| < 11/(5905*10^420) →
    ∀ i : ℕ, i < 10*K*M → |(i:ℝ)-i*W| < (M:ℝ)/6 := by
  intro M K W mp kp u e i hi
  have y : (i:ℝ) < 10*(K:ℝ)*M := by exact_mod_cast hi
  have z : (K:ℝ) ≤ 10^420 := by exact_mod_cast u
  have h : (i:ℝ) < 10*10^420*M :=
    y.trans_le (mul_le_mul_of_nonneg_right (by linarith) (by positivity))
  rw [show (i:ℝ)-i*W = i*(1-W) by ring,abs_mul,abs_of_nonneg (Nat.cast_nonneg _), abs_sub_comm]
  have k := mul_le_mul_of_nonneg_left e.le (Nat.cast_nonneg (α := ℝ) i)
  have hm : (0:ℝ) < M := by positivity
  linarith

theorem strictPrefix : ∀ (M : ℕ) (e : ℝ), 1 ≤ M → 0 ≤ e →
    e ≤ 11/(5905*10^420) →
    1*(e+11/(5905*10^420)) < (M:ℝ) ∧
    1*1*(e+e) < (M:ℝ) := by
  intro M e mp ep b
  have u : (1:ℝ) ≤ M := by exact_mod_cast mp
  constructor <;> linarith

theorem flatNormalizer : ∀ (K : Type) [CommGroup K] (A B : K) (m : ℕ),
    A^2=B^(2*m+1) →
    ∃! u : K, u^2*B=1 ∧ u^(2*m+1)*A=1 := by
  intro K _ A B m h
  refine ⟨B^m/A,?_,?_⟩
  · have v := F34.cochainInverse K A B B 1 m h (mul_one B)
    have e : (B^m/A)^2 * B = 1 := by
      rw [sq]
      rw [one_mul] at v
      rw [mul_div_assoc] at v
      rw [← v]
      ac_rfl
    have z := F34.cochainNormalize K A B 1 A⁻¹ m h (by simp)
    simp only [one_mul] at z
    exact ⟨e, by rw [z,inv_mul_cancel]⟩
  · rintro u ⟨f,g⟩
    have y : u^(2*m)*B^m = 1 := by
      rw [pow_mul,← mul_pow, f, one_pow]
    rw [pow_succ] at g
    have eq : u*A=B^m := mul_left_cancel (a:=u^(2*m)) (by rw [← mul_assoc,g,y])
    rw [← eq,div_eq_mul_inv,mul_assoc,mul_inv_cancel,mul_one]

theorem orbitParity : ∀ (p c : ℕ), p % 2 = 1 → 0 < p*c → p*c < 2*p →
    (p*c) % 2 ≠ 0 := by
  intro p c odd h t
  have e : c < 2 := by
    by_contra! ne
    have v := Nat.mul_le_mul_left p ne
    nlinarith
  have y : c ≠ 0 := by intro z; simp [z] at h
  rw [show c=1 by omega, mul_one, odd]
  decide

theorem weightedCup : ∀ (K : Type) [CommRing K] (k j a b c d : K),
    2*k=a+b+c-2*d → j= -a+b+c → 2*k-j=2*(a-d) := by
  intro K _ k j a b c d h e
  linear_combination h-e

theorem traceCancellation : ∀ (K : Type) [CommRing K] (x y a : K),
    x+y=0 → x+a*y=(1-a)*x := by
  intro K _ x y a h
  linear_combination a*h

theorem towerDefect : ∀ (A B T w : ℝ), 0 < T → A=T*B →
    |A-w*T|=T*|B-w| := by
  intro A B T w hp e
  rw [e, mul_comm w T,← mul_sub, abs_mul, abs_of_pos hp]

theorem towerExponent : ∀ (m j : ℤ),
    -2*(m-1)-4*j+j*m+4*j+j*(j-1) = (j-2)*m+j*(j-1)+2 := by
  intros
  ring

theorem firstUnexcluded : (1193:Nat)^2=1423249 := by
  decide +kernel

end F35
