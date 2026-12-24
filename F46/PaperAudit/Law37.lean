module
public import PaperAudit.Sine37
public import PaperAudit.Window37
public section
open scoped ComplexConjugate
set_option autoImplicit false
set_option maxHeartbeats 3000000
namespace F37

@[expose] noncomputable def walk (m n : ℕ) (z : ℂ) (a : Fin n → Fin m) : ℂ :=
  ∏ i, z^(a i).val

@[expose] noncomputable def pair (m n : ℕ) (z : ℂ) (a b : Fin n → Fin m) : ℂ :=
  walk m n z a * conj (walk m n z b)

@[expose] noncomputable def mean (m n : ℕ) (z : ℂ) (f : ℂ → ℝ) : ℝ :=
  (∑ a, ∑ b, f (pair m n z a b)) / ((m:ℝ)^n)^2

@[expose] noncomputable def pos (z : ℂ) : ℝ := max ((z.re-1/2)*(1+z.re)) 0
@[expose] noncomputable def mass (z : ℂ) : ℝ := pos z + 2*max (-((z.re-1/2)*(1+z.re))) 0
@[expose] noncomputable def amp (m : ℕ) (z : ℂ) : ℝ :=
  ‖∑ i ∈ Finset.range m, z^i‖ / m

theorem pairUnit : ∀ (m n : ℕ) (z : ℂ) (a b : Fin n → Fin m), ‖z‖=1 →
    ‖F37.pair m n z a b‖ = 1 := by
  intro m n z a b e
  simp [pair,walk,norm_prod,norm_pow,e]

theorem point : ∀ z : ℂ, ‖z‖=1 →
    (if 1/2 < z.re then F37.mass z else 0) = F37.pos z ∧
    3*F37.pos z-F37.mass z = z.re + (z^2).re ∧
    1+(z^3).re ≤ 6*F37.mass z ∧ F37.mass z ≤ 9/8 := by
  intro z hz
  have p := Complex.abs_re_le_norm z
  rw [hz,abs_le] at p
  obtain ⟨a,b,c,_⟩ := F36.mass z.re p.1 p.2
  have e : z.re^2+z.im^2=1 := by
    simpa [Complex.normSq_apply,sq] using
      (Complex.normSq_eq_norm_sq z).trans (by rw [hz]; norm_num)
  have e2 : (z^2).re=2*z.re^2-1 := by
    simp only [sq,Complex.mul_re]
    linarith
  have e3 : (z^3).re=4*z.re^3-3*z.re := by
    simp only [pow_succ,pow_zero,one_mul,Complex.mul_re,Complex.mul_im]
    linear_combination -3*z.re*e
  rw [e2,e3]
  refine ⟨a,b,c,?_⟩
  unfold mass pos
  by_cases h : 0 ≤ (z.re-1/2)*(1+z.re)
  · rw [max_eq_left h,max_eq_right (neg_nonpos.mpr h)]
    nlinarith [p.1,p.2]
  · rw [max_eq_right (le_of_not_ge h),max_eq_left (by linarith)]
    nlinarith [sq_nonneg (z.re+1/4)]

theorem totalWalk : ∀ (m n h : ℕ) (z : ℂ),
    (∑ a, F37.walk m n z a ^ h) = (∑ i ∈ Finset.range m, (z^h)^i)^n := by
  intro m n h z
  have e := Fintype.prod_sum (fun (_ : Fin n) (j : Fin m) => (z^h)^j.val)
  simp only [Finset.prod_const,Finset.card_univ,Fintype.card_fin] at e
  rw [← Fin.sum_univ_eq_sum_range (fun i => (z^h)^i) m,e]
  apply Finset.sum_congr rfl
  intro a _
  unfold walk
  rw [← Finset.prod_pow]
  apply Finset.prod_congr rfl
  intro i _
  rw [← pow_mul, ← pow_mul, Nat.mul_comm]

theorem wave : ∀ (m n h : ℕ) (z : ℂ),
    F37.mean m n z (fun w => (w^h).re) = F37.amp m (z^h) ^ (2*n) := by
  intro m n h z
  have e : (∑ a, ∑ b, (pair m n z a b)^h) =
      (∑ a, (walk m n z a)^h) * conj (∑ a, (walk m n z a)^h) := by
    simp only [map_sum,Finset.sum_mul_sum,pair,mul_pow,map_pow]
  rw [Complex.mul_conj,totalWalk,Complex.normSq_eq_norm_sq,norm_pow] at e
  unfold mean amp
  simp only [← Complex.re_sum,e,Complex.ofReal_re,div_pow]
  ring

theorem finiteLaw : ∀ (m n : ℕ) (z : ℂ), 0 < m → ‖z‖=1 →
    1/6 ≤ F37.mean m n z F37.mass ∧ F37.mean m n z F37.mass ≤ 9/8 ∧
    3*F37.mean m n z F37.pos - F37.mean m n z F37.mass =
      F37.amp m z^(2*n)+F37.amp m (z^2)^(2*n) := by
  intro m n z mp hz
  have eq := fun a b => point _ (pairUnit m n z a b hz)
  have c : (∑ _a : Fin n → Fin m, ∑ _b : Fin n → Fin m, (1:ℝ)) = ((m:ℝ)^n)^2 := by
    simp [sq]
  have dp : 0 < ((m:ℝ)^n)^2 := by positivity
  refine ⟨?_,?_,?_⟩
  · have e := Finset.sum_le_sum (s:=Finset.univ) (fun a _ =>
      Finset.sum_le_sum (s:=Finset.univ) (fun b _ => (eq a b).2.2.1))
    simp only [Finset.sum_add_distrib,← Finset.mul_sum,c] at e
    have g := wave m n 3 z
    unfold mean at g ⊢
    have h := (le_div_iff₀ dp).mp (le_trans (by unfold amp; positivity : (0:ℝ) ≤ _) g.ge)
    apply (le_div_iff₀ dp).mpr
    linarith
  · have e := Finset.sum_le_sum (s:=Finset.univ) (fun a _ =>
      Finset.sum_le_sum (s:=Finset.univ) (fun b _ => (eq a b).2.2.2))
    unfold mean
    apply (div_le_iff₀ dp).mpr
    refine le_trans e ?_
    simp [sq]
    linarith
  · have e := Finset.sum_congr (s₁:=Finset.univ) rfl (fun a _ =>
      Finset.sum_congr (s₁:=Finset.univ) rfl (fun b _ => (eq a b).2.1))
    simp only [Finset.sum_sub_distrib,Finset.sum_add_distrib,← Finset.mul_sum] at e
    have h := wave m n 1 z
    simp only [pow_one] at h
    rw [← h,← wave]
    unfold mean
    rw [← mul_div_assoc,← sub_div,e,add_div]

@[expose] noncomputable def turn (m : ℕ) (d : ℝ) : ℂ :=
  Complex.exp (↑(2*(Real.pi*d/m))*Complex.I)

theorem twice : ∀ (m : ℕ) (d : ℝ), F37.turn m d ^ 2 = F37.turn m (2*d) := by
  intro m d
  unfold turn
  rw [← Complex.exp_natCast_mul]
  congr 1
  push_cast
  ring

theorem evaluate : ∀ (m : ℕ) (d : ℝ), 1021 ≤ (m:ℝ) → 0 ≤ d → d ≤ 1/1000 →
    F37.amp m (F37.turn m d) = F37.central m d := by
  intro m d hm hd lim
  have mp : 0 < (m:ℝ) := by linarith
  rcases hd.eq_or_lt with hd|hd
  · subst d
    simp [amp,turn,central,mp.ne']
  have p : 0 < Real.pi*d := by positivity
  have j : Real.pi*d < Real.pi := by nlinarith [Real.pi_pos]
  have w : Real.pi*d/m < Real.pi := (div_lt_iff₀ mp).mpr (by nlinarith [Real.pi_pos])
  have a := Real.sin_pos_of_pos_of_lt_pi (div_pos p mp) w
  have b := Real.sin_pos_of_pos_of_lt_pi p j
  have e := seriesSine (Real.pi*d/m) m
  rw [mul_div_cancel₀ _ mp.ne',abs_of_pos a,abs_of_pos b] at e
  unfold amp turn central
  rw [ite_eq_right hd.ne']
  field_simp
  rw [show 2*(Real.pi*d/m)= 2*Real.pi*d/m by ring] at e
  exact e

theorem lawCentral : ∀ (m K : ℕ) (d : ℝ), 1021 ≤ (m:ℝ) → 0 ≤ d → d ≤ 1/2000 →
    let D := F37.mean m (10*K) (F37.turn m d) F37.mass
    let P := F37.mean m (10*K) (F37.turn m d) F37.pos
    1/6 ≤ D ∧ D ≤ 9/8 ∧ 3*D*(P/D-1/3) =
      F37.central m d^(20*K)+F37.central m (2*d)^(20*K) := by
  intro m K d hm h l D P
  have mp : (0:ℝ) < m := by linarith
  obtain ⟨a,b,c⟩ := finiteLaw m (10*K) (turn m d) (by exact_mod_cast mp)
    (by unfold turn; rw [Complex.norm_exp_ofReal_mul_I])
  rw [twice,evaluate m d hm h (by linarith),evaluate m (2*d) hm (by positivity) (by linarith),
    show 2*(10*K)=20*K by omega] at c
  refine ⟨a,b,?_⟩
  change 1/6 ≤ D at a
  have dp : 0 < D := by linarith
  rw [← c]
  change 3*D*(P/D-1/3) = 3*P-D
  field_simp


set_option exponentiation.threshold 2200

theorem strict : ∀ (m K : ℕ) (d : ℝ), 1021 ≤ m → 1 ≤ K →
    (K:ℝ) ≤ 7.6727648041259*10^1687 → 0 ≤ d → d ≤ 11/(5905*10^420) →
    1/3 + Real.exp (-Real.sqrt K) <
    F37.mean m (10*K) (F37.turn m d) F37.pos / F37.mean m (10*K) (F37.turn m d) F37.mass := by
  intro m K d hm hk u a b
  have j : (1021:ℝ) ≤ m := by exact_mod_cast hm
  obtain ⟨l,h,e⟩ := lawCentral m K d j a (b.trans (by norm_num))
  exact strictWindow _ _ _ _ K j a b hk u (lt_of_lt_of_le (by norm_num) l) h e

end F37
