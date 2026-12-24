module
public import PaperAudit.Minimum43
public import PaperAudit.Pencil43
public section
open Filter Topology
set_option autoImplicit false
set_option exponentiation.threshold 6500
set_option maxHeartbeats 5000000
namespace F44

theorem hardyBudgets : 9041*(5:ℕ)^3013 < 2^3013*10^1203 ∧
    200000*(181:ℕ)^8 < 244*450^8 ∧
    4*42*(7000:ℕ)^2 < 91000^2 ∧ (5905:ℕ)>24*246 := by
  decide +kernel

theorem reflected : ∀ x : ℝ, 9/25 ≤ x → x ≤ 4/9 →
    4/25 ≤ x*(181/225-x) ∧ x*(181/225-x) ≤ (181/450)^2 := by
  intro x a b
  constructor
  · nlinarith
  · nlinarith [sq_nonneg (x-181/450)]

theorem finiteOrder : ∀ (S : ℕ) (E b : ℝ), 1 ≤ S → 0 ≤ E → 0 ≤ b →
    200000*b < 244 → (S=1 → E < 91001) →
    (2 ≤ S → 245 < b*E+91000*b) →
    (E^2 ≤ 10^10 ↔ S=1) := by
  intro S E b h e b0 small yes no
  constructor
  · intro a
    have u : E ≤ 100000 := by nlinarith
    by_contra bad
    have k : 2 ≤ S := by omega
    nlinarith [no k, mul_le_mul_of_nonneg_left u b0]
  · intro a
    nlinarith [yes a]

theorem scaledGap : ∀ (b E M d : ℝ), 0 < b → d ≤ b * (E+M) → d / b - M ≤ E := by
  intro b E M d hb h
  rw [sub_le_iff_le_add,div_le_iff₀ hb,mul_comm]
  exact h

theorem pairedInteger : ∀ (m n : ℕ), 0<m → m ∣ n →
    ¬ (5*m < 4*n ∧ 4*n < 7*m) := by
  rintro m n hm ⟨r,rfl⟩ ⟨a,b⟩
  by_cases z : r ≤ 1
  · have := Nat.mul_le_mul_left m z
    omega
  · have := Nat.mul_le_mul_left m (show 2 ≤ r by omega)
    omega

theorem limitSeparation : ∀ (m : ℕ → ℕ) (c d L : ℝ) (x y D : ℕ → ℝ),
    (∀ i, 1 ≤ m i) → Monotone m → 0 < L → d < 2*L →
    Tendsto x atTop (𝓝 0) → Tendsto y atTop (𝓝 0) →
    (∀ i, |c| ≤ x i) →
    (∀ i, |d - L*(m i : ℝ) + D i*c| ≤ y i) →
    c=0 ∧ d=L ∧ ∀ i, m i=1 := by
  intro m c d L x y D pos mono hL small hx hy bound err
  have hc : c=0 := by
    have h := le_of_tendsto_of_tendsto' (tendsto_const_nhds (x := |c|)) hx bound
    exact abs_nonpos_iff.mp h
  simp only [hc,mul_zero,add_zero] at err
  have allone : ∀ i, m i=1 := by
    intro i
    obtain ⟨N,h⟩ := eventually_atTop.1 (hy.eventually (gt_mem_nhds (show 0 < 2*L-d by linarith)))
    let k := max i N
    have u := h k (le_max_right _ _)
    have z := (abs_le.mp (err k)).1
    by_contra bad
    have mm := mono (show i ≤ k by exact le_max_left _ _)
    have mi := pos i
    have ge : (2:ℝ) ≤ m k := by exact_mod_cast (show 2 ≤ m k by omega)
    linarith [mul_le_mul_of_nonneg_left ge hL.le]
  simp only [allone,Nat.cast_one,mul_one] at err
  have hh := le_of_tendsto_of_tendsto' (tendsto_const_nhds (x := |d-L|)) hy err
  exact ⟨hc,sub_eq_zero.mp (abs_nonpos_iff.mp hh),allone⟩

theorem strictRecovery : ∀ (correct lost : ℝ) (obs perturbed : ℝ),
    lost < correct → correct-lost ≤ perturbed-obs → obs < perturbed := by
  intros
  linarith

theorem twoSlopesIndependent : ∀ (k : Type) [Field k], (2:k)≠0 →
    Function.Bijective (fun v : k × k => (v.1+v.2,v.1-v.2)) := by
  intro k _ two
  constructor
  · rintro ⟨a,b⟩ ⟨c,d⟩ h
    change (a+b,a-b)=(c+d,c-d) at h
    have e := Prod.mk.inj h
    exact Prod.ext (show a=c from mul_left_cancel₀ two
      (show 2*a=2*c by linear_combination e.1+e.2))
      (show b=d from mul_left_cancel₀ two (show 2*b=2*d by linear_combination e.1-e.2))
  · rintro ⟨x,y⟩
    refine ⟨((x+y)/2,(x-y)/2),?_⟩
    apply Prod.ext
    · change (x+y)/2+(x-y)/2=x
      field_simp
      ring
    · change (x+y)/2-(x-y)/2=y
      field_simp
      ring

theorem lossBound : ∀ (x a b r : ℝ), 0 ≤ x → x ≤ 1/10 →
    0 ≤ a → a ≤ x^4 → 0 ≤ b → b ≤ x^3 → 0 ≤ r → r ≤ 2*x →
    1- (1-a)*(1-b)*(1-r^2) ≤ 5*x^2 := by
  intro x a b r h u a0 a1 b0 b1 r0 r1
  have h1 : x^3 ≤ x^2/10 := by nlinarith [mul_le_mul_of_nonneg_left u (sq_nonneg x)]
  have h2 : x^4 ≤ x^2/10 := by nlinarith [mul_le_mul_of_nonneg_left h1 h]
  have rs : r^2 ≤ 4*x^2 := by nlinarith
  have ab : 0 ≤ a+b-a*b := by nlinarith [mul_le_mul_of_nonneg_left (show b≤1 by nlinarith) a0]
  nlinarith [mul_nonneg ab (sq_nonneg r),mul_nonneg a0 b0]

theorem unitGap : ∀ n : ℕ, 2713 ≤ n → 0 < n → 7360369 ≤ n^2 := by
  intro n hn _
  exact Nat.pow_le_pow_left hn 2

theorem newCut : ∀ s W : ℝ, 7360369 ≤ s → 0 < W → W ≤ 1.0001 →
    (W/s)^2 < 185/10^16 := by
  intro s W a h w
  have z : 0 < s := by linarith
  rw [div_pow,div_lt_iff₀ (by positivity)]
  nlinarith [pow_le_pow_left₀ h.le w 2, pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 7360369) a 2]

end F44
