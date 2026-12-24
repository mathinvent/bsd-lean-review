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
set_option maxRecDepth 30000
set_option exponentiation.threshold 6500
namespace F46

theorem probeSignCosts : Nat.factorial 56 > (2:ℕ)^200 ∧
    6 * 96^10 * (96 * 8192)^2 * 10^14 < (2:ℕ)^200 ∧
    8192 * 72 * 6^9 * 10^12 < (2:ℕ)^91 ∧
    (2:ℕ)^91 * 10^64 < 27^64 ∧
    18 * (2:ℕ)^8 < 9 * 5^6 := by
  decide +kernel

theorem probeAnalyticCosts : 3 * (23:ℕ)^8 > 2 * 24^8 ∧
    32 * (144:ℕ) < 7 * (2 * 1024)^7 ∧
    144 * (8:ℕ) < 165 * 7 ∧
    256 * 16 * 7000 * 89 * 32^10 * (10:ℕ)^70 < 27^70 ∧
    4 * (10:ℕ)^240 * 10^960 * 1000 ≤ 4 * 10^1203 := by
  decide +kernel

theorem probeInterpolationCosts : Nat.factorial 748 < 5904 * 49^372 * (10:ℕ)^1195 ∧
    ((8:ℕ)*560000^80 + 6400)*10^1299 < 80^4 * 3199^500 ∧
    (8:ℕ)*560000^80 + 6400 < 80^4 * 3199^132 := by
  decide +kernel

theorem probeProfile : ∀ w : ℝ, 0 ≤ w → w ≤ 1 →
    w ≤ 1-(1-w)^3 ∧ 1-(1-w)^3 ≤ 3*w := by
  intro w h a
  have u : 0 ≤ 1-w := by linarith
  have v : 0 ≤ 3-w := by linarith
  have q := mul_nonneg (mul_nonneg h u) (show 0 ≤ 2-w by linarith)
  have s := mul_nonneg (sq_nonneg w) v
  constructor <;> nlinarith

theorem probeFlatJet : ∀ y z : ℝ,
    (1-y^3*z)^2*(1+y)^2 - (1+2*y+y^2) =
      y^3*z*(y^3*z-2)*(1+y)^2 ∧
    (1-y^3*z)^2*(1-y)^2 - (1-2*y+y^2) =
      y^3*z*(y^3*z-2)*(1-y)^2 ∧
    (1-y^3*z)^2*(1-y^2)^2 - (1-2*y^2) =
      y^3*(y+z*(y^3*z-2)*(1-y^2)^2) := by
  intro y z
  refine ⟨?_,?_,?_⟩ <;> ring

theorem probeCone : ∀ x y H : ℝ, 0 ≤ H →
    -H ≤ 2*x+y → -H ≤ -2*x+y → -H ≤ -2*y →
    |x| ≤ 3*H/4 ∧ |y| ≤ H := by
  intro x y H h a b c
  constructor <;> apply abs_le.mpr <;> constructor <;> linarith

theorem probeLower : ∀ (T I d : ℝ), 0 ≤ T → I ≤ 200 →
    |T-I-d| ≤ 2/128 → -201 ≤ d := by
  intro T I d h a b
  linarith [(abs_le.mp b).2]

theorem probeTransfer : ∀ (x y P M Z a b c : ℝ),
    0 ≤ P → 0 ≤ M → 0 ≤ Z → a ≤ 200 → b ≤ 200 → c ≤ 200 →
    |P-a-(2*x+y)| ≤ 2/128 → |M-b-(-2*x+y)| ≤ 2/128 →
    |Z-c-(-2*y)| ≤ 2/128 → |x| ≤ 151 ∧ |y| ≤ 201 := by
  intro x y P M Z a b c hp hm hz ha hb hc ep em ez
  have v := probeCone x y 201 (by norm_num)
    (probeLower _ _ _ hp ha ep) (probeLower _ _ _ hm hb em) (probeLower _ _ _ hz hc ez)
  exact ⟨by linarith [v.1], v.2⟩

theorem probeMargin : ∀ T I d : ℝ, 1/32 ≤ I → |d| ≤ 4/1000 →
    |T-I-d| ≤ 2/128 → 0 < T := by
  intro T I d h a b
  linarith [(abs_le.mp a).1, (abs_le.mp b).1]

theorem probeSingle : ∀ (s : ℕ) (n D c : ℝ), 1 ≤ s → 1 ≤ n →
    5905 < D → c ≤ D+1 → -201 ≤ -2*(n^5*(D*s-c)) → s = 1 := by
  intro s n D c hs hn hd hc h
  by_contra b
  have two : (2:ℝ) ≤ s := by exact_mod_cast (show 2 ≤ s by omega)
  have f := mul_le_mul_of_nonneg_left two (show 0 ≤ D by linarith)
  have p := mul_le_mul_of_nonneg_right (one_le_pow₀ hn (n := 5))
    (show 0 ≤ D*s-c by linarith)
  linarith

theorem probeVanish : ∀ (d : ℕ) (x K : ℝ),
    (∀ j : ℕ, ∃ n : ℕ, j ≤ n ∧ 1 ≤ n ∧ |(n:ℝ)^(d+1)*x| ≤ K) → x = 0 := by
  intro d x K h
  by_contra hx
  have p := abs_pos.mpr hx
  obtain ⟨j,hj⟩ := exists_nat_gt (K/|x|)
  obtain ⟨n,jn,hn,b⟩ := h j
  have a : (1:ℝ) ≤ n := by exact_mod_cast hn
  have s := (div_lt_iff₀ p).mp
    (lt_of_lt_of_le hj (show (j:ℝ) ≤ n by exact_mod_cast jn))
  have t := mul_le_mul_of_nonneg_right (one_le_pow₀ a (n := d))
    (show 0 ≤ (n:ℝ)*|x| by linarith [mul_nonneg (Nat.cast_nonneg (α := ℝ) n) p.le])
  rw [one_mul] at t
  rw [abs_mul,abs_of_nonneg (pow_nonneg (Nat.cast_nonneg (α := ℝ) n) (d+1)),pow_succ,mul_assoc] at b
  exact (not_lt_of_ge (t.trans b)) s

theorem probeCofinal : ∀ (S : ℕ → ℕ) (u c D : ℝ),
    Monotone S → (∀ i, 1 ≤ S i) → 5905 < D → c ≤ D+1 →
    (∀ j : ℕ, ∃ n : ℕ, j ≤ n ∧ 1 ≤ n ∧
      -201 ≤ 2*((n:ℝ)^3*(-u)) + (n:ℝ)^5*(D*(S n)-c) ∧
      -201 ≤ -2*((n:ℝ)^3*(-u)) + (n:ℝ)^5*(D*(S n)-c) ∧
      -201 ≤ -2*((n:ℝ)^5*(D*(S n)-c))) →
    u = 0 ∧ c = D ∧ ∀ i, S i = 1 := by
  intro S u c D mono pos hd hc h
  have one : ∀ i, S i = 1 := by
    intro i
    obtain ⟨n,a,b,_,_,f⟩ := h i
    have q := probeSingle (S n) n D c (pos n) (by exact_mod_cast b) hd hc f
    exact le_antisymm ((mono a).trans q.le) (pos i)
  have hu : -u = 0 := by
    apply probeVanish 2 (-u) 151
    intro j
    obtain ⟨n,a,b,f,g,k⟩ := h j
    have q := probeCone _ _ 201 (by norm_num) f g k
    exact ⟨n,a,b,q.1.trans (by norm_num)⟩
  have hv : D-c = 0 := by
    apply probeVanish 4 (D-c) 201
    intro j
    obtain ⟨n,a,b,f,g,k⟩ := h j
    have q := (probeCone _ _ 201 (by norm_num) f g k).2
    rw [one n, Nat.cast_one,mul_one] at q
    exact ⟨n,a,b,q⟩
  exact ⟨by linarith,by linarith,one⟩

theorem probeMomentGrowth : ∀ (a b : ℝ) (M : ℕ → ℝ), 0 ≤ a → 49 < b →
    5904 < M 2 → b * M 1 < M 2 →
    (∀ j, 0 < M (j+2)-(a+b)*M (j+1)+a*b*M j) →
    ∀ j, 5904*(49:ℝ)^j < M (j+2) ∧ b*M (j+1) < M (j+2) := by
  intro a b M ha hb h2 h1 h j
  induction j with
  | zero => simpa using And.intro h2 h1
  | succ j ih =>
    have t := mul_nonneg ha (sub_nonneg.mpr ih.2.le)
    have v : b*M (j+2) < M (j+3) := by
      have p : 0 < M (j+3)-(a+b)*M (j+2)+a*b*M (j+1) := h (j+1)
      nlinarith
    have m : 0 < M (j+2) := lt_trans (by positivity) ih.1
    have z := mul_lt_mul_of_pos_right hb m
    change 5904*(49:ℝ)^(j+1) < M (j+3) ∧ b*M (j+2) < M (j+3)
    rw [pow_succ]
    exact ⟨by nlinarith [ih.1],v⟩

theorem probeEulerClamp : ∀ x u v E a b c : ℝ,
    1/2 ≤ u → 1/2 ≤ v → 0 ≤ E →
    a ≤ E → b ≤ E → c ≤ E →
    0 ≤ u*x+a+b → v*x ≤ b+c → |x| ≤ 4*E := by
  intro x u v E a b c hu hv he ha hb hc h k
  apply abs_le.mpr
  constructor
  · by_contra! neg
    linarith [mul_le_mul_of_nonpos_right hu (show x ≤ 0 by linarith)]
  · by_contra! pos
    linarith [mul_le_mul_of_nonneg_right hv (show 0 ≤ x by linarith)]

end F46
