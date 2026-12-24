module
public import PaperAudit.Pole45
public import PaperAudit.Point45
public import PaperAudit.Jets45
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option exponentiation.threshold 6500
namespace F46

theorem smallDivisorKernel : ∀ (G : Type) [AddCommGroup G] (b t s : ℤ)
    (i j : ℤ), i*t+j*s=1 → (∀ x : G, (b*t) • x=0 → s • x=0) →
    ∀ x : G, (b*t) • x=0 ↔ b • x=0 := by
  intro G _ b t s i j bez ann x
  constructor
  · intro h
    have ht : t • (b • x) = 0 := by rw [smul_comm, ← mul_smul,h]
    have hs : s • (b • x) = 0 := by rw [smul_comm,ann x h,smul_zero]
    calc
      b • x = (i*t+j*s) • (b • x) := by rw [bez,one_smul]
      _ = 0 := by rw [add_smul,mul_smul,mul_smul,ht,hs,smul_zero,smul_zero,add_zero]
  · intro h
    rw [mul_comm,mul_smul,h,smul_zero]

theorem finiteFromCofinal : ∀ (G : Type) [AddCommGroup G] (L : ℕ)
    (M : ℕ → ℕ), (∀ x : G, ∃ d : ℕ, 0 < d ∧ d • x=0) →
    (∀ d : ℕ, 0 < d → ∀ᶠ i in atTop, d ∣ M i) →
    (∃ᶠ i in atTop, ∃ B : Finset G, B.card ≤ L ∧ ∀ x : G, M i • x=0 → x ∈ B) →
    ∀ T : Finset G, T.card ≤ L := by
  intro G _ L M tor cof often T
  classical
  have h : ∀ᶠ i in atTop, ∀ x ∈ T, M i • x=0 := by
    apply (Filter.eventually_all_finset T).mpr
    intro x _
    obtain ⟨d,hd,hx⟩ := tor x
    filter_upwards [cof d hd] with i hi
    obtain ⟨k,hk⟩ := hi
    rw [hk,mul_comm,mul_smul,hx,smul_zero]
  obtain ⟨i,⟨B,hB,c⟩,a⟩ := (often.and_eventually h).exists
  exact (Finset.card_le_card (fun x hx => c x (a x hx))).trans hB

theorem rankHit : ∀ (v e w s : ℝ), 0 < s → 0 ≤ e → e ≤ 1/4 →
    |v-1| ≤ e → |v-w/s| ≤ e →
    (1-2*e)*s ≤ w ∧ w ≤ (1+2*e)*s := by
  intro v e w s hs _ _ hv he
  rw [abs_le] at hv he
  constructor
  · exact (le_div_iff₀ hs).mp (by linarith)
  · exact (div_le_iff₀ hs).mp (by linarith)

theorem twoHitRatio : ∀ (e x y s : ℝ), 0 ≤ e → e ≤ 1/4 → 0 < s →
    (1-2*e)*s ≤ x → y ≤ (1+2*e)*s → y ≤ (1+8*e)*x := by
  intro e x y s h u hs a b
  have eq : (1+2*e) ≤ (1+8*e)*(1-2*e) := by nlinarith
  exact b.trans ((mul_le_mul_of_nonneg_right eq hs.le).trans
    (by rw [mul_assoc];exact mul_le_mul_of_nonneg_left a (by positivity)))

theorem dilationSmall : ∀ (x y u : ℝ) (d : ℕ), 0 < x → x ≤ y → 1 ≤ d →
    y^d ≤ u*x^d → y ≤ u*x := by
  intro x y u d hx h hd hit
  have hp : 1 ≤ y/x := (one_le_div hx).mpr h
  have hw : (y/x)^d ≤ u := by
    rw [div_pow]
    exact (div_le_iff₀ (by positivity)).mpr hit
  exact (div_le_iff₀ hx).mp ((by simpa using pow_le_pow_right₀ hp hd : y/x ≤ (y/x)^d).trans hw)

theorem blockWidth : ∀ (k u v : ℝ), 1 ≤ k → k ≤ u → u ≤ v → v ≤ k+1 →
    v^2 ≤ (1+8/k^3)*u^2 → (v-u)*k^2 ≤ 16 := by
  intro k u v hk hu h g hh
  have kz : 0<k := by linarith
  have a : (v^2-u^2)*k^3 ≤ 8*u^2 := by
    have b := mul_le_mul_of_nonneg_right hh (by positivity : 0≤k^3)
    field_simp at b
    linarith
  have b : u^2 ≤ 4*k^2 := by nlinarith
  have c : 2*k*(v-u) ≤ v^2-u^2 := by nlinarith
  have f := mul_le_mul_of_nonneg_right c (by positivity : 0 ≤ k^3)
  apply le_of_mul_le_mul_right _ (by positivity : 0 < 2*k^2)
  nlinarith

theorem massTelescopes : ∀ x y : ℝ, 1 ≤ x → 0 ≤ y → y^2=x^2+1 →
    1/x^3 ≤ 4*(1/x-1/y) := by
  intro x y hx hy eq
  have xp : 0 < x := by linarith
  have yp : 0 < y := by nlinarith
  have h : y ≤ 3*x/2 := by nlinarith
  have a : y*(x+y) ≤ 4*x^2 := by nlinarith
  have b : (y-x)*(y+x)=1 := by nlinarith
  field_simp
  apply le_of_mul_le_mul_right _ (by positivity : 0 < y+x)
  nlinarith [congrArg (fun z => 4*x^2*z) b]

theorem finiteMass : ∀ (H f : ℕ → ℝ) (C : ℝ) (K : ℕ), 0 ≤ C →
    (∀ i, 0 ≤ f i) → (∀ i ≥ K, H i ≤ C*(f i-f (i+1))) →
    ∀ n : ℕ, (∑ i ∈ Finset.range n, H (K+i)) ≤ C*f K := by
  intro H f C K hc hf hh n
  have aux : ∀ m : ℕ, (∑ i ∈ Finset.range m, H (K+i)) ≤ C*(f K-f (K+m)) := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Finset.sum_range_succ]
      exact (add_le_add ih (hh (K+m) (by omega))).trans (by rw [← Nat.add_assoc]; linarith)
  exact (aux n).trans (mul_le_mul_of_nonneg_left (by linarith [hf (K+n)]) hc)

theorem rankForced : ∀ (r a : ℕ) (H f : ℕ → ℝ) (C : ℝ) (K : ℕ), 0 ≤ C →
    (∀ i, 0 ≤ f i) → (r ≠ a → ∀ i ≥ K, H i ≤ C*(f i-f (i+1))) →
    (∀ b : ℝ, ∃ n : ℕ, b < ∑ i ∈ Finset.range n, H (K+i)) → r=a := by
  intro r a H f C K hc hf miss big
  by_contra ne
  obtain ⟨n,hn⟩ := big (C*f K)
  exact (not_lt_of_ge (finiteMass H f C K hc hf (miss ne) n)) hn

end F46
