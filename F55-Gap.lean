module
public import PaperAudit.Levels
public section
set_option autoImplicit false

namespace F55

theorem captureCriterion {α ι : Type} [Nonempty ι] (K : ℕ → Finset α)
    (a : ℕ → ℝ) (t : ℕ → ι → ℝ) (u : ι → ℝ)
    (mon : Monotone K) (exh : ∀ x, ∃ n, x ∈ K n)
    (scale : ∀ n : ℕ, (n:ℝ) ≤ a n)
    (app : ∃ b : ℕ, ∀ n ≥ b, ∀ j, |t n j-a n*u j| < 1/4) :
    Late (fun n => (K n).card) a t ↔
    ∃ s : Finset α, (∀ x, x ∈ s) ∧ ∀ j, u j = s.card := by
  have mc : Monotone (fun n => (K n).card) := fun _ _ h => Finset.card_le_card (mon h)
  rw [massLimit _ a t u mc scale app]
  constructor
  · rintro ⟨m,⟨b,hb⟩,hu⟩
    refine ⟨K b,stableExhaustion K mon exh b ?_,?_⟩
    · exact fun n hn => (hb n hn).trans (hb b le_rfl).symm
    · intro j
      rw [hu,show (K b).card=m from hb b le_rfl]
  · rintro ⟨s,hs,hu⟩
    obtain ⟨b,hb⟩ := finiteCapture K mon exh s
    refine ⟨s.card,⟨b,?_⟩,hu⟩
    intro n hn
    have eq : K n = s := Finset.Subset.antisymm (fun x _ => hs x) (hb.trans (mon hn))
    exact congrArg Finset.card eq

theorem outerMass (p : ℝ) (hp : 2 ≤ p) :
    (p-1)/p^4 ≤ 1/16 := by
  have pos : 0 < p^4 := by positivity
  apply (div_le_iff₀ pos).mpr
  have h : 0 ≤ (p-2)*(p^3+2*p^2+4*p-8) := by
    apply mul_nonneg (by linarith)
    linarith [show 0 ≤ p^3 by positivity, sq_nonneg p]
  linarith

theorem deficient (bad full rest : ℝ) (p : 0 < full)
    (b : 0 ≤ bad) (r : 0 ≤ rest) (small : bad ≤ full/16) :
    bad / (bad + full + rest) ≤ 1/17 := by
  apply (div_le_iff₀ (by positivity : 0 < bad+full+rest)).mpr
  linarith

theorem signedShortfall (p c y : ℝ) (mass : c < p)
    (upper : y ≤ (1-p)-p) : y < 1-2*c := by linarith

theorem signedEquality (p c y : ℝ) (mass : c < p)
    (score : y = 1-p) (bound : p ≤ 1) : 0 ≤ y ∧ y < 1-c := by
  constructor <;> linarith

theorem tilt (h m s : ℝ) (pos : 0 < h)
    (freq : 1/h ≤ m) (lower : m*h^2 ≤ s) : h ≤ s := by
  have aux := (div_le_iff₀ pos).mp freq
  nlinarith [mul_le_mul_of_nonneg_right aux pos.le]

theorem tripleBound (l j k t : ℕ) (first : (k+1)*l + t*j ≤ k*j) :
    (k+1)*l ≤ (k-t)*j := by
  rw [Nat.sub_mul]
  omega

theorem survive (d h f : ℕ) (known : h ≤ d) (upper : d ≤ f)
    (few : f ≤ 4) (branch : h = 3 ∨ h = 4)
    (parity : h = 3 → ∃ n : ℕ, d-h = 2*n) : d = h := by
  rcases branch with b|b
  · obtain ⟨n,hn⟩ := parity b
    omega
  · omega

theorem separator (Q m s t c : ℕ) (field : 2 ≤ Q) (dim : 2 ≤ t)
    (avg : s*Q < m) (codim : t ≤ c + (s-1))
    (poly : 0 < c → c*(Q-1)+1 ≤ m-s) : 2*Q-1 ≤ m := by
  by_cases many : 2 ≤ s
  · have := Nat.mul_le_mul_right Q many
    omega
  · have hc : 2 ≤ c := by omega
    have := Nat.mul_le_mul_right (Q-1) hc
    have h := poly (by omega)
    omega

theorem signedDerivative (a b u : ℝ) (ha : 0 < a) (hb : 0 < b)
    (bound : b ≤ 5*a) (small : u ≤ 1/1000) : 0 < a-u*b := by
  nlinarith

end F55
