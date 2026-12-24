module
public import PaperAudit.Blocks
public section
set_option autoImplicit false
namespace F26

theorem tinyInt : ∀ z : ℤ, -(1:ℝ) < (z:ℝ) → (z:ℝ) < 1 → z=0 := by
  intro z h k
  have a : (-1:ℤ)<z := by exact_mod_cast h
  have b : z < 1 := by exact_mod_cast k
  omega

theorem carryFree : ∀ (a b c : ℤ) (u v w : ℝ),
    w=6*v-8*u → |u-a| < 1/15 → |v-b| < 1/15 → |w-c| < 1/15 →
    c=6*b-8*a := by
  intro a b c u v w hw i j k
  rw [← sub_eq_zero]
  apply tinyInt <;> push_cast <;>
    linarith [(abs_lt.mp i).1,(abs_lt.mp i).2,(abs_lt.mp j).1,(abs_lt.mp j).2,
      (abs_lt.mp k).1,(abs_lt.mp k).2]

theorem initialPair : ∀ (a b : ℤ) (x y : ℝ),
    |x| < 1/100 → |y-1| < 1/100 → |x+y-a| < 1/15 → |4*x+2*y-b| < 1/15 →
    a=1 ∧ b=2 := by
  intro a b x y hx hy h k
  constructor <;> rw [← sub_eq_zero] <;> apply tinyInt <;> push_cast <;>
    linarith [(abs_lt.mp hx).1,(abs_lt.mp hx).2,(abs_lt.mp hy).1,(abs_lt.mp hy).2,
      (abs_lt.mp h).1,(abs_lt.mp h).2,(abs_lt.mp k).1,(abs_lt.mp k).2]

theorem lockPair : ∀ (x y : ℝ) (z : ℕ → ℤ) (n : ℕ),
    |x| < 1/100 → |y-1| < 1/100 →
    (∀ i ≤ n+1, |4^i*x+2^i*y-z i| < 1/15) →
    z n=2^n ∧ z (n+1)=2^(n+1) := by
  intro x y z n hx hy
  induction n with
  | zero =>
    intro h
    have ha := h 0 (by decide)
    have hb := h 1 (by decide)
    norm_num at ha hb ⊢
    exact initialPair _ _ x y hx hy ha hb
  | succ n ih =>
    intro h
    obtain ⟨ha,hb⟩ := ih (fun i hi => h i (by omega))
    refine ⟨hb, ?_⟩
    have hc := carryFree _ _ _ _ _ _ (by simp only [pow_succ]; ring)
      (h n (by omega)) (h (n+1) (by omega)) (h (n+2) le_rfl)
    rw [hc,ha,hb]
    simp only [pow_succ]
    ring

theorem separateModes : ∀ (x y : ℝ) (z : ℕ → ℤ) (n : ℕ),
    |x| < 1/100 → |y-1| < 1/100 →
    (∀ i ≤ n+1, |4^i*x+2^i*y-z i| < 1/15) →
    |4^n*x| < 1/10 ∧ |2^n*(y-1)| < 1/6 := by
  intro x y z n hx hy h
  obtain ⟨ha,hb⟩ := lockPair x y z n hx hy h
  have f := h n (by omega)
  have g := h (n+1) le_rfl
  rw [ha] at f
  rw [hb] at g
  push_cast at f g
  simp only [pow_succ] at g
  constructor <;> apply abs_lt.mpr <;> constructor <;>
    linarith [(abs_lt.mp f).1,(abs_lt.mp f).2,(abs_lt.mp g).1,(abs_lt.mp g).2]

theorem boundedPowers : ∀ (a x : ℝ), 1<a → (∀ n : ℕ, |a^n*x| < 1) → x=0 := by
  intro a x ha h
  by_contra hn
  have hx := abs_pos.mpr hn
  obtain ⟨n,hg⟩ := pow_unbounded_of_one_lt (1/|x|) ha
  have hl := (div_lt_iff₀ hx).mp hg
  have hz := h n
  rw [abs_mul, abs_of_pos (pow_pos (by linarith : 0<a) n)] at hz
  exact (lt_asymm hl hz)

theorem dyadicRecovery : ∀ (x y : ℝ) (z : ℕ → ℤ),
    |x| < 1/100 → |y-1| < 1/100 →
    (∀ i, |4^i*x+2^i*y-z i| < 1/15) →
    x=0 ∧ y=1 ∧ (∀ n, z n=2^n) := by
  intro x y z hx hy h
  have bounds (n : ℕ) := separateModes x y z n hx hy (fun i _ => h i)
  refine ⟨boundedPowers 4 x (by norm_num) (fun n => (bounds n).1.trans (by norm_num)),
    sub_eq_zero.mp (boundedPowers 2 (y-1) (by norm_num)
      (fun n => (bounds n).2.trans (by norm_num))), ?_⟩
  exact fun n => (lockPair x y z n hx hy (fun i _ => h i)).1

theorem supportExclusion : ∀ (p n : ℕ) (u : ℤ), Nat.Prime p → p ≠ 2 → u=2^n → ¬ (p:ℤ) ∣ u := by
  intro p n u hp hn hu hd
  rw [hu] at hd
  have hh : p ∣ 2^n := by exact_mod_cast hd
  have h := hp.prime.dvd_of_dvd_pow hh
  exact hn ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp h)

end F26
