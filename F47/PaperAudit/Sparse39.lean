module
public import PaperAudit.Recover38
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 4500000
namespace F39

@[expose] noncomputable def diff (n x y z : ℝ) := n*(z-3*y+2*x)
@[expose] noncomputable def test (n x y z : ℝ) := y^2 + (F39.diff n x y z)^2

theorem positiveTest : ∀ (n x y z : ℝ), 0 ≤ F39.test n x y z := by
  intros
  unfold test
  positivity

theorem response : ∀ (n x y z L a b c : ℝ),
    F39.diff n (x+L+a) (y+L+b) (z+L+c) = F39.diff n x y z + F39.diff n a b c := by
  intros
  unfold diff
  ring

theorem farMass : ∀ (n a b c : ℝ), 0 ≤ n → 0 ≤ a → 0 ≤ b → 16*b ≤ c →
    0 ≤ F39.diff n a b c := by
  intro n a b c h i j k
  exact mul_nonneg h (by linarith)

theorem harmonicDrift : ∀ (n a : ℝ), 8 ≤ n →
    3.9 ≤ F39.diff n a (a-4/(n+1)) (a-4/(n+1)-4/(n+2)) := by
  intro n a hn
  unfold diff
  have p : 0 < n+1 := by linarith
  have q : 0 < n+2 := by linarith
  field_simp
  nlinarith

theorem threeGap : ∀ (n a b c h e u v w x y z : ℝ),
    0 ≤ n → 3.9 ≤ F39.diff n a b c → 0 ≤ u → 0 ≤ v → 16*v ≤ w →
    x=a+h+u → y=b+h+v → z=c+h+w+e → -0.9 ≤ n*e →
    9 ≤ F39.test n x y z := by
  intro n a b c h e u v w x y z p q r s t i j k l
  have f := farMass n u v w p r s t
  subst x y z
  have g : 3 ≤ diff n (a+h+u) (b+h+v) (c+h+w+e) := by
    unfold diff at *
    linarith
  unfold test
  nlinarith [sq_nonneg (b+h+v)]

theorem localTest : ∀ (n x y z : ℝ), F39.test n x y z < 1 → |y| < 1 ∧ |F39.diff n x y z| < 1 := by
  intro n x y z a
  unfold test at a
  rw [abs_lt,abs_lt]
  constructor <;> constructor <;> nlinarith [sq_nonneg y,sq_nonneg (diff n x y z)]

theorem peakRatio : ∀ (n u : ℝ), 64 ≤ n → 128*n ≤ u →
    16*(n+1) ≤ (63/64)*(n+u/8) := by
  intros
  linarith

theorem hitLimit : ∀ (T : ℕ → ℝ) (C : ℝ),
    Tendsto (fun j => T (j+1)) atTop (𝓝 C) →
    Tendsto (fun (j : ℕ) => F39.diff j (T j) (T (j+1)) (T (j+2))) atTop (𝓝 0) →
    Tendsto (fun (j : ℕ) => F39.test j (T j) (T (j+1)) (T (j+2))) atTop (𝓝 (C^2)) := by
  intro T C a b
  simpa only [zero_pow (by decide : 2 ≠ 0), add_zero, test] using (a.pow 2).add (b.pow 2)

theorem oneSparse : ∀ (q : ℕ → ℝ) (f : ℕ → ℕ) (C : ℝ),
    ((∀ᶠ j in atTop, 1 ≤ q j) ∨ Tendsto q atTop (𝓝 (C^2))) →
    Tendsto f atTop atTop → Tendsto (q ∘ f) atTop (𝓝 0) → C=0 := by
  intro q f C a b c
  rcases a with k|k
  · obtain ⟨i,d,e⟩ := ((b.eventually k).and
       (c.eventually (gt_mem_nhds (show (0:ℝ)<1 by norm_num)))).exists
    exact False.elim (not_lt_of_ge d e)
  have e := tendsto_nhds_unique (k.comp b) c
  nlinarith

theorem logEquality : ∀ (S W : ℝ), 0 < S → 0 < W → 2*Real.log (S/W)=0 → S=W := by
  intro S W a b h
  have H : Real.log (S/W) = 0 := by linarith
  have d := Real.exp_log (div_pos a b)
  rw [H,Real.exp_zero] at d
  exact (div_eq_one_iff_eq b.ne').mp d.symm

theorem driftVsGain : ∀ (j x y z u v w : ℝ), 0 ≤ j → 0 ≤ u → 0 ≤ v → 16*v ≤ w →
    j*(y-x) ≥ -4.01 → j*(y-x) ≤ -3.99 → -1 ≤ j*((y+v)-(x+u)) →
    -4.01 ≤ j*(z-y) → 40 < j*((z+w)-(y+v)) := by
  intro j x y z u v w a b _ d _ f g h
  linarith [mul_le_mul_of_nonneg_left d a,mul_nonneg a b]

end F39
