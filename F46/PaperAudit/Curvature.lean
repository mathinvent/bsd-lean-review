module
public import PaperAudit.Direct
public section
set_option autoImplicit false
namespace F28

theorem blockCurvature : ∀ (x y t u v w ε : ℝ), 0 ≤ ε →
    |t^2*x+t*y-u| ≤ ε → |(t+1)^2*x+(t+1)*y-v| ≤ ε →
    |(t+2)^2*x+(t+2)*y-w| ≤ ε →
    |2*x-(u-2*v+w)| ≤ 4*ε := by
  intro x y t u v w ε _ ha hb hc
  obtain ⟨a,b⟩ := abs_le.mp ha
  obtain ⟨c,d⟩ := abs_le.mp hb
  obtain ⟨e,f⟩ := abs_le.mp hc
  apply abs_le.mpr
  constructor <;> linarith

theorem recoverCurvature : ∀ (x y : ℝ), |x| < 1/100 →
    (∀ ε : ℝ, 0 < ε → ∃ (t : ℕ) (u v w : ℤ),
      |(t:ℝ)^2*x+t*y-u| ≤ ε ∧ |((t:ℝ)+1)^2*x+((t:ℝ)+1)*y-v| ≤ ε ∧
      |((t:ℝ)+2)^2*x+((t:ℝ)+2)*y-w| ≤ ε) → x = 0 := by
  intro x y hx hh
  by_contra hn
  have hp := abs_pos.mpr hn
  obtain ⟨t,u,v,w,a,b,c⟩ := hh (|x|/4) (by positivity)
  have h := blockCurvature x y t u v w (|x|/4) (by positivity) a b c
  have hz : u-2*v+w = 0 := by
    apply F26.tinyInt <;> push_cast <;>
      linarith [le_abs_self x,neg_le_abs x,(abs_le.mp h).1,(abs_le.mp h).2]
  have hr : (u:ℝ)-2*v+w = 0 := by exact_mod_cast hz
  rw [hr,sub_zero,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)] at h
  linarith

theorem recoverSpacing : ∀ (y t : ℝ) (u v : ℤ) (p : ℤ), |y-1| < 1/100 →
    |t*y-u| ≤ 1/8 → |(t+1)*y-v| ≤ 1/8 → p ∣ u → p ∣ v → p ∣ 1 := by
  intro y t u v p h a b hu hv
  have h1 : v-u-1=0 := by
    apply F26.tinyInt <;> push_cast <;> linarith [(abs_lt.mp h).1,(abs_lt.mp h).2,
      (abs_le.mp a).1,(abs_le.mp a).2,(abs_le.mp b).1,(abs_le.mp b).2]
  rw [← sub_eq_zero.mp h1]
  exact dvd_sub hv hu

theorem recoverLinear : ∀ (y : ℝ), |y-1| < 1/100 →
    (∀ ε : ℝ, 0 < ε → ∃ (t : ℕ) (u v : ℤ),
      |(t:ℝ)*y-u| ≤ ε ∧ |((t:ℝ)+1)*y-v| ≤ ε) → y = 1 := by
  intro y hy hh
  by_contra hn
  have hp := abs_pos.mpr (sub_ne_zero.mpr hn)
  obtain ⟨t,u,v,a,b⟩ := hh (|y-1|/4) (by positivity)
  obtain ⟨al,au⟩ := abs_le.mp a
  obtain ⟨bl,bu⟩ := abs_le.mp b
  have hz : v-u-1 = 0 := by
    apply F26.tinyInt <;> push_cast <;>
      linarith [(abs_lt.mp hy).1,(abs_lt.mp hy).2]
  have hr : (v:ℝ)-u-1 = 0 := by exact_mod_cast hz
  have : |y-1| ≤ |y-1|/2 := abs_le.mpr (by constructor <;> linarith)
  linarith

end F28
