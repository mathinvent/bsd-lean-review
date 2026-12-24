module
public import PaperAudit.Pair47
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace F48

theorem bandEliminate : ∀ (x y u v w : ℝ), 0 ≤ w →
    |4*u-v| ≤ 30001/10000*w →
    |x-u| ≤ |x|/10^6 + 1/10^13 →
    |y-v| ≤ |y|/10^6 + 1/10^13 →
    |x| ≤ 10001/10000*w + 1/10^10 + |y-x|/2 := by
  intro x y u v w hw h hx hy
  have hyx : |y| ≤ |x| + |y-x| := by
    simpa only [show x+(y-x) = y by ring] using abs_add_le x (y-x)
  have hb : 3*|x| ≤ |4*u-v| + 4*|x-u| + |y-v| + |y-x| := by
    calc
      _ = |(4*u-v)+4*(x-u)+(-(y-v))+(y-x)| := by
        rw [show (4*u-v)+4*(x-u)+(-(y-v))+(y-x) = 3*x by ring,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<3)]
      _ ≤ _ := by
        apply (abs_add_le _ _).trans
        have r := abs_add_le (4*u-v+4*(x-u)) (-(y-v))
        have q := abs_add_le (4*u-v) (4*(x-u))
        rw [abs_neg] at r
        rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ)<4)] at q
        linarith
  linarith [abs_nonneg (y-x)]

theorem bandBound : ∀ (x y b t : ℝ), 0 ≤ b → 0 ≤ t →
    |x| ≤ b + |y-x|/2 → 0 < t →
    |x/(1+|x|+t*|y-x|)| ≤ max (b/(1+b)) (1/(2*t)) := by
  intro x y b t hb ht h hp
  let m := max (b/(1+b)) (1/(2*t))
  have m0 : 0 ≤ m := le_trans (by positivity : 0 ≤ b/(1+b)) (le_max_left _ _)
  have m1 : m ≤ 1 ∨ 1 ≤ m := le_total _ _
  have pos : 0 < 1+|x|+t*|y-x| := by positivity
  rw [abs_div,abs_of_pos pos,div_le_iff₀ pos]
  change |x| ≤ m * (1+|x|+t*|y-x|)
  have ml : b ≤ m*(1+b) := (div_le_iff₀ (by positivity : 0 < 1+b)).mp (le_max_left _ _)
  have mr : 1 ≤ m*(2*t) := (div_le_iff₀ (by positivity : 0 < 2*t)).mp (le_max_right _ _)
  rcases m1 with h1|h1
  · nlinarith [mul_le_mul_of_nonneg_left h (sub_nonneg.mpr h1),
      mul_le_mul_of_nonneg_right mr (abs_nonneg (y-x)),mul_nonneg m0 (abs_nonneg (y-x))]
  · nlinarith [mul_le_mul_of_nonneg_right h1 pos.le,mul_nonneg ht (abs_nonneg (y-x))]

theorem bandCut : ∀ (w t : ℝ), 0 ≤ w → w ≤ 1/3571 → 4096^2 ≤ t →
    max ((10001/10000*w+1/10^10)/(1+(10001/10000*w+1/10^10))) (1/(2*t)) < 1/3500 := by
  intro w t hw hu ht
  have tp : 0 < t := by linarith
  apply max_lt
  · rw [div_lt_iff₀ (by positivity)]
    linarith
  · rw [div_lt_iff₀ (by positivity)]
    linarith

theorem bandProject : ∀ x y z a b c e : ℝ, 0 ≤ e →
    |x-(a+b+c)| ≤ e → |y-(4*a+b+c/4)| ≤ e → |z-(16*a+b+c/16)| ≤ e →
    |(4*x-y)/3-(b+5*c/4)| ≤ 2*e ∧
    |(2*(4*y-z)-(4*x-y))/3-(b-5*c/8)| ≤ 6*e ∧
    |(y-x)/3-(a-c/4)| ≤ e ∧
    |(z-3*y+2*x)/6-(a+7*c/32)| ≤ 3*e := by
  intro x y z a b c e he hx hy hz
  rw [abs_le] at hx hy hz
  simp only [abs_le]
  repeat' first | constructor | linarith

theorem bandNest : ∀ (x y a c t u k : ℝ),
    4096 ≤ k → 0 < t → 0 < u → k*u ≤ (k-1)*t → 1/4 ≤ c →
    |x-(a+c*t)| *k^2 ≤ 6*t → |y-(a+c*u)| *k^2 ≤ 6*u →
    a < y ∧ y < x := by
  intro x y a c t u k hk ht hu hs hc hx hy
  have kp : 0 < k := by linarith
  have ut : u < t := by
    apply lt_of_mul_lt_mul_left _ kp.le
    nlinarith
  have lx := mul_le_mul_of_nonneg_right (neg_le_abs (x-(a+c*t))) (sq_nonneg k)
  have ly := mul_le_mul_of_nonneg_right (neg_le_abs (y-(a+c*u))) (sq_nonneg k)
  have uy := mul_le_mul_of_nonneg_right (le_abs_self (y-(a+c*u))) (sq_nonneg k)
  have m : 12*t < c*(t-u)*k^2 := by
    have v : t ≤ (t-u)*k := by linarith
    have w : 12*t < c*k*t := by
      have : 12 < c*k := by nlinarith
      exact (mul_lt_mul_of_pos_right this ht).trans_eq (by ring)
    nlinarith [mul_le_mul_of_nonneg_left v (show 0 ≤ c*k by nlinarith)]
  constructor
  · apply lt_of_mul_lt_mul_right _ (sq_nonneg k)
    have l : 6 < c*k^2 := by nlinarith [mul_le_mul_of_nonneg_right hc (sq_nonneg k)]
    nlinarith [mul_lt_mul_of_pos_right l hu]
  · apply lt_of_mul_lt_mul_right _ (sq_nonneg k)
    linarith

theorem bandEarlier : ∀ (a b c d A B C D s t : ℝ),
    a ≤ A → B ≤ b → c ≤ C → D ≤ d →
    1 ≤ s → s ≤ t → (t = 1 ∨ 2 ≤ t) → D < 2 →
    A < 0 → 0 < B → C < t → t < D →
    a < 0 ∧ 0 < b ∧ c < s ∧ s < d := by
  intro a b c d A B C D s t ha hb hc hd hs ht e hD hA hB hC h
  have : t = 1 := e.resolve_right (by linarith)
  exact ⟨by linarith,by linarith,by linarith,by linarith⟩


theorem bandHit : ∀ (x d m q b t : ℝ),
    4096^2 ≤ t → 0 ≤ m → 0 ≤ b → b ≤ 7 →
    |x-1-q| *t ≤ b/500 → |x-1-d| *t^2 ≤ m*t^2+2 →
    |q-3*t*m| *t ≤ 4 →
    |d-3*t*m| *t ≤ m*t+5 := by
  intro x d m q b t ht hm hb he h1 h2 h3
  have tp : 0 < t := by linarith
  have p : |x-1-d| *t ≤ m*t+1/10 := by
    apply le_of_mul_le_mul_right _ tp
    nlinarith
  have a : |d-3*t*m| ≤ |x-1-d| + |x-1-q| + |q-3*t*m| := by
    calc
      _ = |(-(x-1-d))+(x-1-q)+(q-3*t*m)| := by ring_nf
      _ ≤ _ := by
        apply (abs_add_le _ _).trans
        have l := abs_add_le (-(x-1-d)) (x-1-q)
        rw [abs_neg] at l
        linarith
  nlinarith [mul_le_mul_of_nonneg_right a tp.le]

theorem bandTwo : ∀ (d m n k t : ℝ),
    4096 ≤ k → (k+1)^2 ≤ t → 0 ≤ m → m ≤ n →
    |d-3*k^2*m| *k^2 ≤ m*k^2+5 →
    |d-3*t*n| *t ≤ n*t+5 →
    m*k^3 ≤ 2 ∧ |d| *k ≤ 10 := by
  intro d m n k t hk ht hm hn hu hv
  have kp : 0 < k := by linarith
  have ks : k^2 ≤ t := by nlinarith
  have tp : 0 < t := lt_of_lt_of_le (sq_pos_of_pos kp) ks
  have v : |d-3*t*n| *k^2 ≤ n*k^2+5 := by
    apply le_of_mul_le_mul_right _ tp
    nlinarith [mul_le_mul_of_nonneg_right hv (sq_nonneg k)]
  have a : 3*(k+1)^2*m-m ≤ 3*t*n-n := by
    have nn : 0 ≤ n := by linarith
    nlinarith [mul_le_mul_of_nonneg_right ht nn,
      mul_le_mul_of_nonneg_left hn (show 0 ≤ 3*(k+1)^2-1 by nlinarith)]
  have b : m*k^3 ≤ 2 := by
    nlinarith [mul_le_mul_of_nonneg_right a (sq_nonneg k),
      mul_le_mul_of_nonneg_right (neg_le_abs (d-3*t*n)) (sq_nonneg k),
      mul_le_mul_of_nonneg_right (le_abs_self (d-3*k^2*m)) (sq_nonneg k),
      mul_nonneg hm (sq_nonneg k), mul_nonneg hm (pow_nonneg kp.le 3)]
  have c : |d| ≤ |d-3*k^2*m| + 3*k^2*m := by
    have h := abs_add_le (d-3*k^2*m) (3*k^2*m)
    rwa [sub_add_cancel,abs_of_nonneg (by positivity : 0 ≤ 3*k^2*m)] at h
  refine ⟨b,?_⟩
  apply le_of_mul_le_mul_right _ kp
  nlinarith [mul_le_mul_of_nonneg_right c (sq_nonneg k),
    mul_le_mul_of_nonneg_right b kp.le,
    mul_le_mul_of_nonneg_left (show 1 ≤ k by linarith) (mul_nonneg hm (sq_nonneg k))]
end F48
