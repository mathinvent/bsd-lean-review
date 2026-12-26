module
public import PaperAudit.Pair
public section
set_option autoImplicit false
namespace F57
open Finset Filter Topology

theorem removeSlope (r e a j : ℕ) (hj : 0 < j) :
    ((r+e)*j + min j a) - ((r+e)*(j-1) + min (j-1) a)
    = r+e + if j ≤ a then 1 else 0 := by
  rw [Nat.mul_sub, Nat.mul_one]
  have t : r+e ≤ (r+e)*j := by simpa using Nat.mul_le_mul_left (r+e) hj
  split <;> omega

theorem observedLength (a j : ℕ) :
    min j a - j*(if j ≤ a then 1 else 0) = if a < j then a else 0 := by
  split <;> split <;> simp <;> omega

theorem stepMonotone (l m n : ℕ) (le : n ≤ m) :
    l-m ≤ l-n := by omega

theorem optimal (i n u : ℕ) (ge : u ≤ n) :
    i*n - i*u = i*(n-u) ∧ i*u ≤ i*n := by
  exact ⟨(Nat.mul_sub i n u).symm, Nat.mul_le_mul_left i ge⟩

theorem integralJump (p k : ℕ) :
    p^(2*(k+1))-1 = (p^(2*k)-1)*p^2 + (p^2-1) := by
  by_cases h : p = 0
  · subst p; simp
  have hp : 1 ≤ p^(2*k) := Nat.one_le_pow _ _ (by omega)
  rw [Nat.mul_add, Nat.mul_one, pow_add, Nat.sub_mul, one_mul]
  have hq : 1 ≤ p^2 := Nat.one_le_pow _ _ (by omega)
  have hr := Nat.mul_le_mul_right (p^2) hp
  omega

theorem infiniteBlocks (w : ℕ → ℝ) (h : ∀ n, 0 ≤ w n)
    (peak : ∀ N, ∃ m ≥ N, 1 ≤ w m) :
    ∀ N, ∃ x ≥ N, 1 ≤ ∑ i ∈ Ico x (2*x), w i := by
  intro N
  obtain ⟨m,hm,hv⟩ := peak (N+1)
  refine ⟨m, by omega, hv.trans ?_⟩
  exact single_le_sum (f := w) (fun i _ => h i) (by simp; omega)

theorem lowCorank (d s i t : ℕ) (le : s ≤ d) (h : s = i+2*t)
    (lt : d < i+2) : s = i := by omega

theorem maximalEscape (u v e : ℕ → ℝ)
    (he : Tendsto e atTop (𝓝 0))
    (hit : ∀ N, ∃ n ≥ N, 1+(u n)^4*(v n)^2 ≤ 2*(v n)^3+e n) :
    ¬ (∀ᶠ n in atTop, 2*v n ≤ (u n)^4) := by
  intro h
  have t := he.eventually (gt_mem_nhds (show (0:ℝ) < 1/2 by norm_num))
  obtain ⟨N, hN⟩ := eventually_atTop.1 (h.and t)
  obtain ⟨n, hn, hpass⟩ := hit N
  obtain ⟨h₁,h₂⟩ := hN n hn
  exact (not_lt_of_ge h₁) (passBounds _ _ _ (le_of_lt h₂) hpass).2

theorem singleStep (a b c d : ℝ) (h : a^4 < 2*b)
    (ha : c ≤ a^4) (hb : b ≤ d) : c < 2*d := by linarith


/-- Vanishing d-th forward difference, with order zero meaning the zero sequence. -/
@[expose] def flatDiff : ℕ → (ℕ → ℝ) → Prop
  | 0, f => ∀ n, f n = 0
  | d+1, f => flatDiff d (fun n => f (n+1) - f n)

theorem tailGrid (d : ℕ) (m : ℝ) (f : ℕ → ℝ)
    (h : flatDiff d f) (tail : ∃ N, ∀ n ≥ N, ∃ a : ℤ, f n = a*m) :
    ∀ n, ∃ a : ℤ, f n = a*m := by
  induction d generalizing f with
  | zero =>
    change ∀ i, f i = 0 at h
    exact fun n => ⟨0, by simp [h n]⟩
  | succ d ih =>
    obtain ⟨N,H⟩ := tail
    have hd : ∀ n, ∃ a : ℤ, f (n+1)-f n = a*m := by
      apply ih (fun n => f (n+1)-f n) h
      refine ⟨N, ?_⟩
      intro n hn
      obtain ⟨a, ha⟩ := H (n+1) (by omega)
      obtain ⟨b, hb⟩ := H n hn
      exact ⟨a-b, by simp [ha,hb,sub_mul]⟩
    have aux : ∀ k n : ℕ, N ≤ n+k → ∃ a : ℤ, f n = a*m := by
      intro k
      induction k with
      | zero => exact fun n hn => H n (by omega)
      | succ k hk =>
        intro n hn
        obtain ⟨a,ha⟩ := hk (n+1) (by omega)
        obtain ⟨b,hb⟩ := hd n
        refine ⟨a-b, ?_⟩
        rw [Int.cast_sub, sub_mul, ← ha, ← hb]
        ring
    exact fun n => aux N n (by omega)

theorem smallGrid (m x : ℝ) (g : ∃ a : ℤ, x = a*m) (b : |x| < m) :
    x = 0 := by
  obtain ⟨a,rfl⟩ := g
  have hm := lt_of_le_of_lt (abs_nonneg _) b
  rcases lt_trichotomy a 0 with h | h | h
  · have hc : (a : ℝ) ≤ -1 := by exact_mod_cast (show a ≤ -1 by omega)
    have t := mul_le_mul_of_nonneg_right hc hm.le
    linarith [(abs_lt.mp b).1]
  · simp [h]
  · have hc : (1 : ℝ) ≤ a := by exact_mod_cast (show 1 ≤ a by omega)
    have t := mul_le_mul_of_nonneg_right hc hm.le
    linarith [(abs_lt.mp b).2]

theorem pinned (d : ℕ) (m : ℝ) (f : ℕ → ℝ)
    (h : flatDiff d f) (tail : ∃ N, ∀ n ≥ N, ∃ a : ℤ, f n = a*m)
    (b : ∀ i < d, |f i| < m) : ∀ i < d, f i = 0 := by
  exact fun i hi => smallGrid m _ (tailGrid d m f h tail i) (b i hi)

end F57

