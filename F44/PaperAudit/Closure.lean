module
public import PaperAudit.Slopes
public section
set_option autoImplicit false
namespace F27

theorem orderFour : ∀ (s g v : ℕ), 4+s ≤ g → g ≤ v → v=4 → s=0 ∧ g=4 := by
  intro s g v h1 h2 h3
  omega

theorem ordinaryPropagation : ∀ (p a d n : ℕ), Nat.Prime p → ¬p ∣ a → ¬p ∣ d → ¬p ∣ a^n*d := by
  intro p a d n hp ha hd h
  rcases hp.dvd_mul.mp h with h|h
  · exact ha (hp.prime.dvd_of_dvd_pow h)
  · exact hd h

theorem clearDenominator : ∀ (D p : ℕ), 2*(4*D*p^2)^2*(2*D*p) = 64*D^3*p^5 := by
  intro D p
  ring

theorem integralRecovery : ∀ (x : ℝ) (a b : ℤ), |x-a| < 1/4000 → |x-b| < 1/10^11 → a=b := by
  intro x a b ha hb
  obtain ⟨h1,h2⟩ := abs_lt.mp ha
  obtain ⟨h3,h4⟩ := abs_lt.mp hb
  apply sub_eq_zero.mp
  apply F26.tinyInt <;> push_cast <;> linarith

theorem scaledPrecision : 8*(64*7585^3:ℚ)*211*5/10^21+
    64*7585^3*(6*157898+1)*(8*3*10^6+16*211*10^9)/2^200 < 1/4000 := by
  norm_num

theorem signedImprovement : ∀ (k M : ℕ) (s : ℝ), 222 ≤ k → M ≤ 10^208 →
    223^(2*M) ≤ 10^208 → 93/100*k-55/100*M-1 ≤ s → 180<s := by
  intro k M s hk _ h hs
  have hM : M ≤ 45 := by
    by_contra! t
    have z : (223:ℕ)^90 ≤ 223^(2*M) := Nat.pow_le_pow_right (by norm_num) (by omega)
    exact (by norm_num : ¬(223:ℕ)^90 ≤ 10^208) (z.trans h)
  have u : (M:ℝ) ≤ 45 := by exact_mod_cast hM
  have v : (222:ℝ) ≤ k := by exact_mod_cast hk
  linarith

theorem traceCorrection : ∀ (q a N : ℤ), N=q+1-a →
    N*(2*q+2-N)=q^2+1-(a^2-2*q) := by
  intro q a N h
  rw [h]
  ring

theorem proxyGap : ∀ (y : ℝ) (v : ℕ → ℝ) (z : ℕ → ℤ) (S : ℕ → Prop),
    |y-1|<1/100 → (∀ n, |2^n*y-v n|<1/2^24) →
    (∀ n, |v n-z n| < 1/3-1/2^24) →
    (∀ p, S p → Nat.Prime p ∧ p ≠ 2 ∧ ∃ n, (p:ℤ) ∣ z n) →
    y=1 ∧ (∀ n, z n=2^n) ∧ ∀ p, ¬S p := by
  intro y v z S hy hv hz hs
  have err (n : ℕ) : |(↑(2:ℕ):ℝ)^n*y-z n| < 1/((↑(2:ℕ):ℝ)+1) := by
    obtain ⟨a,b⟩ := abs_lt.mp (hv n)
    obtain ⟨c,d⟩ := abs_lt.mp (hz n)
    push_cast
    apply abs_lt.mpr
    constructor <;> linarith
  have t := lateInteger 2 y z (le_refl _) err
  have one : y=1 := by
    rw [t] at hy ⊢
    obtain ⟨a,b⟩ := abs_lt.mp hy
    have u : z 0-1=0 := by
      apply F26.tinyInt <;> push_cast <;> linarith
    rw [sub_eq_zero.mp u]
    norm_num
  have allz (n : ℕ) : z n=2^n := by
    obtain ⟨a,b⟩ := abs_lt.mp (err n)
    rw [one] at a b
    push_cast at a b
    apply sub_eq_zero.mp
    apply F26.tinyInt <;> push_cast <;> linarith
  refine ⟨one, allz, ?_⟩
  intro p h
  obtain ⟨hp,hp2,n,d⟩ := hs p h
  exact F26.supportExclusion p n _ hp hp2 (allz n) d

theorem evenCount : ∀ (l N : ℕ), 0 < N → N < 2*l → N%2=0 → l%2=1 → ¬ l ∣ N := by
  intro l N a b c d h
  obtain ⟨t,rfl⟩ := h
  have u : t < 2 := by
    by_contra! h
    nlinarith
  rcases (show t = 0 ∨ t = 1 by omega) with h|h <;> rw [h] at a c <;> simp_all

end F27
