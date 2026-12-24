module
public import PaperAudit.Sine37
public section
set_option autoImplicit false
set_option maxHeartbeats 2500000
set_option exponentiation.threshold 2200
namespace F37

theorem scales : (1000000000000000000:ℝ) ≤ 10^844 ∧ (10^423:ℝ)^2 = 100 * 10^844 ∧
    (11:ℝ)/(5905*10^420)*10^423 < 1.86282811176968671 ∧
    (1.862:ℝ)/10^423 < 11/(5905*10^420) ∧
    (7.6727648041259:ℝ)*10^1687 = 0.76727648041259*(10^844)^2 ∧ (8:ℝ)*10^1687 = 0.8*(10^844)^2 := by
  norm_num

theorem scaledLoss : ∀ B C d : ℝ, 1000000000000000000 ≤ B → C^2=100*B → 0 < C →
    0 ≤ d → d*C ≤ 1.86282811176968671 → (Real.pi*d)^2/6 ≤ 0.057081327077150968/B := by
  intro B C d b c p h q
  apply (le_div_iff₀ (by linarith : 0 < B)).mpr
  have f : Real.pi*d*C ≤ 3.14159265358979324*1.86282811176968671 := by
    rw [mul_assoc]
    exact mul_le_mul (show Real.pi ≤ 3.14159265358979324 by linarith [Real.pi_lt_d20]) q (by positivity) (by norm_num)
  have u := pow_le_pow_left₀ (by positivity : 0 ≤ Real.pi*d*C) f 2
  rw [mul_pow,c] at u
  linarith

theorem fromLoss : ∀ (B a u g : ℝ) (K : ℕ), 1000000000000000000 ≤ B → 0 ≤ a →
    u*(1+a/1000000000000000000) ≤ a → 0 ≤ u → 1-u/B ≤ g →
    Real.exp (-(20*a)*K/B) ≤ g^(20*K) := by
  intro B a u g K b h e w l
  have bp : 0 < B := by linarith
  have r : Real.exp (-(a/B)) ≤ g := by
    rw [Real.exp_neg]
    apply le_trans _ l
    apply (inv_le_iff_one_le_mul₀ (Real.exp_pos _)).mpr
    have s : (1:ℝ) ≤ (a/B+1)*(1-u/B) := by
      field_simp
      nlinarith [mul_le_mul_of_nonneg_right e bp.le,
        mul_le_mul_of_nonneg_left b (show 0 ≤ u*a by positivity)]
    have x : 0 ≤ 1-u/B := by
      by_contra! ng
      have := mul_neg_of_pos_of_neg (show 0 < a/B+1 by positivity) ng
      linarith
    nlinarith [mul_le_mul_of_nonneg_right (Real.add_one_le_exp (a/B)) x]
  have q := pow_le_pow_left₀ (Real.exp_pos _).le r (20*K)
  rw [← Real.exp_natCast_mul] at q
  push_cast at q
  convert q using 2
  ring

theorem parabola : ∀ B s : ℝ, 1000000000000000000 ≤ B → 2 ≤ s → s^2 ≤ 0.76727648041259*B^2 →
    1.5 + 1.1416265415430194*s^2/B ≤ s := by
  intro B s b l h
  have a : s ≤ 0.8759431947407264*B := by nlinarith
  rw [← le_sub_iff_add_le',div_le_iff₀ (by linarith : 0 < B)]
  nlinarith [mul_nonneg (sub_nonneg.mpr a) (sub_nonneg.mpr l),
    mul_nonneg (show 0 ≤ 0.0000000000000009*B-2.29 by linarith) (sub_nonneg.mpr l)]

theorem twoPowers : ∀ (B C m d : ℝ) (K : ℕ), 1000000000000000000 ≤ B → C^2=100*B →
    4000 ≤ C → 1021 ≤ m → 0 ≤ d → d*C ≤ 1.86282811176968671 →
    Real.exp (-1.1416265415430194*K/B) ≤ F37.central m d^(20*K) ∧
    Real.exp (-5*K/B) ≤ F37.central m (2*d)^(20*K) := by
  intro B C m d K b c p t h l
  have v : d ≤ 1/2000 := by nlinarith
  have a := scaledLoss B C d b c (by linarith) h l
  have s := (centralRange m d t h (by linarith)).1
  have u := (centralRange m (2*d) t (by positivity) (by linarith)).1
  constructor
  · convert fromLoss B 0.05708132707715097 0.057081327077150968 (central m d) K b (by norm_num)
      (by norm_num) (by norm_num) (by linarith) using 2
    ring
  · have z : 1-0.228325308308603872/B ≤ central m (2*d) := by
      rw [show (0.228325308308603872:ℝ)/B=4*(0.057081327077150968/B) by ring]
      linarith
    convert fromLoss B 0.25 0.228325308308603872 (central m (2*d)) K b (by norm_num)
      (by norm_num) (by norm_num) z using 2
    ring

theorem margin : ∀ (B : ℝ) (K : ℕ) (a b D Q : ℝ),
    1000000000000000000 ≤ B → 1 ≤ K → (K:ℝ) ≤ 0.76727648041259*B^2 →
    Real.exp (-1.1416265415430194*K/B) ≤ a → Real.exp (-5*K/B) ≤ b →
    0 < D → D ≤ 9/8 → 3*D*(Q-1/3) = a+b →
    1/3 + Real.exp (-Real.sqrt K) < Q := by
  intro B K a b D Q L h v ea eb pd hd eq
  have bp : 0 < B := by linarith
  have ep := Real.exp_pos (-Real.sqrt K)
  have goal : 27/8 * Real.exp (-Real.sqrt K) < a+b := by
    have sk := Real.sq_sqrt (show (0:ℝ) ≤ K by positivity)
    have sp := Real.sqrt_nonneg (K:ℝ)
    have kr : (1:ℝ) ≤ K := by exact_mod_cast h
    by_cases l : 4 ≤ (K:ℝ)
    · have p := parabola B (Real.sqrt K) L (by nlinarith) (by rwa [sk])
      rw [sk] at p
      have e := Real.exp_le_exp.mpr (show 1+0.5 + -Real.sqrt K ≤ -1.1416265415430194*K/B by rw [neg_mul, neg_div]; linarith)
      rw [Real.exp_add,Real.exp_add] at e
      have f := Real.add_one_le_exp 0.5
      have g : 27/8 < Real.exp 1 * Real.exp 0.5 := by
        nlinarith [Real.exp_one_gt_d9]
      linarith [mul_lt_mul_of_pos_right g ep,Real.exp_pos (-5*K/B)]
    · have k : 1 ≤ Real.sqrt (K:ℝ) := by nlinarith
      have q := Real.exp_le_exp.mpr (show -Real.sqrt K ≤ -1 by linarith)
      rw [Real.exp_neg 1] at q
      have e : (Real.exp 1)⁻¹ < 1/2 := by
        rw [inv_lt_iff_one_lt_mul₀ (Real.exp_pos _)]
        linarith [Real.exp_one_gt_two]
      have l1 : -0.01 ≤ -1.1416265415430194*K/B := (le_div_iff₀ bp).mpr (by linarith)
      have l2 : -0.01 ≤ -5*K/B := (le_div_iff₀ bp).mpr (by linarith)
      linarith [Real.add_one_le_exp (-1.1416265415430194*K/B),Real.add_one_le_exp (-5*K/B)]
  by_contra! no
  linarith [mul_le_mul_of_nonneg_left no pd.le,mul_le_mul_of_nonneg_right hd ep.le]

theorem strictWindow : ∀ (m d D Q : ℝ) (K : ℕ), 1021 ≤ m →
    0 ≤ d → d ≤ 11/(5905*10^420) → 1 ≤ K → (K:ℝ) ≤ 7.6727648041259*10^1687 →
    0 < D → D ≤ 9/8 → 3*D*(Q-1/3) =
       F37.central m d^(20*K) + F37.central m (2*d)^(20*K) →
    1/3+Real.exp (-Real.sqrt K) < Q := by
  intro m d D Q K mm dd l k u dp dn eq
  obtain ⟨b,c,t,_,f,_⟩ := scales
  have j := twoPowers (10^844) (10^423) m d K b c (by norm_num) mm dd
    (le_trans (mul_le_mul_of_nonneg_right l (by positivity)) t.le)
  rw [f] at u
  exact margin _ K _ _ D Q b k u j.1 j.2 dp dn eq

end F37
