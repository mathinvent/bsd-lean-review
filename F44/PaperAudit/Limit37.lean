module
public import PaperAudit.Law37
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 2200000
namespace F37

theorem decay : ∀ (a b c D Q : ℝ) (K : ℕ), 1/6 ≤ D →
    3*D*(Q-1/3) = a^(20*K)+b^(20*K) → 0 ≤ a → 0 ≤ b →
    a ≤ 1-c → b ≤ 1-c → Q ≤ 1/3 + 4*Real.exp (-(20*c)*K) := by
  intro a b c D Q K l e ap bp x y
  have ex := Real.add_one_le_exp (-c)
  have p := pow_le_pow_left₀ ap (show a ≤ Real.exp (-c) by linarith) (20*K)
  have q := pow_le_pow_left₀ bp (show b ≤ Real.exp (-c) by linarith) (20*K)
  have f : Real.exp (-(20*c)*K) = Real.exp (-c)^(20*K) := by
    rw [← Real.exp_natCast_mul]
    congr 1
    push_cast
    ring
  rw [f]
  by_contra! h
  have hn : 0 ≤ Q-1/3 := by linarith [show 0 ≤ Real.exp (-c)^(20*K) by positivity]
  linarith [mul_le_mul_of_nonneg_right l hn]

theorem centralDecay : ∀ (m K : ℕ) (d : ℝ), 1021 ≤ m → 0 ≤ d → d ≤ 1/2000 →
    F37.mean m (10*K) (F37.turn m d) F37.pos / F37.mean m (10*K) (F37.turn m d) F37.mass
      ≤ 1/3 + 4*Real.exp (-32.8*d^2*K) := by
  intro m K d h hd l
  have r : (1021:ℝ) ≤ m := by exact_mod_cast h
  obtain ⟨s,_,e⟩ := lawCentral m K d r hd l
  have a := (centralRange m d r hd (by linarith)).2
  have b := (centralRange m (2*d) r (by positivity) (by linarith)).2
  rw [show (-32.8:ℝ)*d^2= -(20*(1.64*d^2)) by ring]
  exact decay _ _ _ _ _ K s e a.1 b.1 a.2 (by nlinarith [b.2])

theorem inverse : ∀ (Q c : ℝ) (K : ℕ), 1/3+Real.exp (-Real.sqrt K) < Q →
    Q ≤ 1/3 + 4*Real.exp (-(20*c)*K) → 20*c*K < Real.sqrt K + 2 := by
  intro Q c K u v
  have l : (4:ℝ) < Real.exp (1+1) := by
    rw [Real.exp_add]
    nlinarith [Real.exp_one_gt_two]
  have e := mul_lt_mul_of_pos_right l (Real.exp_pos (-(20*c)*K))
  rw [← Real.exp_add] at e
  have a : Real.exp (-Real.sqrt K) < Real.exp (1+1 + -(20*c)*K) := by linarith
  linarith [Real.exp_lt_exp.mp a]

theorem otherExcluded : ∀ (a b D Q : ℝ) (K : ℕ), 1 ≤ K → 1/6 ≤ D →
    3*D*(Q-1/3) = a^(20*K)+b^(20*K) →
    0 ≤ a → 0 ≤ b → a ≤ 0.51 → b ≤ 0.51 →
    Q ≤ 1/3+Real.exp (-Real.sqrt K) := by
  intro a b D Q K h l e ha hb x y
  by_contra! r
  have t := inverse _ _ _ r (decay _ _ (1/4) _ _ _ l e ha hb (by linarith) (by linarith))
  have k : (1:ℝ) ≤ K := by exact_mod_cast h
  nlinarith [Real.sq_sqrt (Nat.cast_nonneg (α:=ℝ) K),sq_nonneg (Real.sqrt K-1)]

theorem limitValue : ∀ (d : ℕ → ℝ) (K : ℕ → ℕ) (a : ℝ), Tendsto d atTop (𝓝 a) →
    Tendsto (fun j => Real.sqrt (K j)) atTop atTop →
    (∀ j, 32.8*(d j)^2*K j < Real.sqrt (K j)+2) → a=0 := by
  intro d K a h k u
  by_contra ne
  have ap : 0 < a^2 := by positivity
  have t := (h.pow 2).eventually (lt_mem_nhds (show a^2/2 < a^2 by linarith))
  obtain ⟨j, l, m, v⟩ := (t.and ((k.eventually (eventually_gt_atTop 2)).and
    (k.eventually (eventually_gt_atTop (1/a^2))))).exists
  have w := (div_lt_iff₀ ap).mp v
  have p := mul_lt_mul_of_pos_right w (show 0 < Real.sqrt (K j) by linarith)
  have r : a^2/2 < (d j)^2 := l
  have s := mul_le_mul_of_nonneg_right r.le (Nat.cast_nonneg (α:=ℝ) (K j))
  have b := Real.sq_sqrt (Nat.cast_nonneg (α:=ℝ) (K j))
  linarith [u j,congrArg (fun z => z*a^2) b]

theorem boundary : ∀ (B C k d s : ℝ), 10000 ≤ B → C^2=100*B →
    d*C=1.862 → k=0.8*B^2 → s^2=k → s+2 ≤ 32.8*d^2*k := by
  intro B C k d s l c v e f
  have u : s ≤ 0.9*B := by nlinarith
  have i := congrArg (fun x => x^2) v
  simp only [mul_pow,c] at i
  rw [e]
  linarith [congrArg (fun x => x*B) i]

set_option exponentiation.threshold 2200

theorem failure : ∀ (m K : ℕ), 1021 ≤ m → (K:ℝ) = 8*10^1687 →
    let d : ℝ := 1.862/10^423
    F37.mean m (10*K) (F37.turn m d) F37.pos / F37.mean m (10*K) (F37.turn m d) F37.mass
      ≤ 1/3 + Real.exp (-Real.sqrt K) := by
  intro m K h v d
  have g := centralDecay m K d h (by unfold d; norm_num) (by unfold d; norm_num)
  have b := boundary (10^844) (10^423) K d (Real.sqrt K)
    (by norm_num) (by norm_num) (by unfold d; norm_num) (by rw [v]; norm_num)
    (Real.sq_sqrt (by positivity))
  by_contra! r
  rw [show (-32.8:ℝ)*d^2= -(20*(1.64*d^2)) by ring] at g
  have i := inverse _ _ _ r g
  linarith only [i,b]

theorem shiftBound : ∀ m v : ℝ, 0 < m → 0.999 ≤ v → v ≤ m/2 →
    |Real.sin (Real.pi*v)| / (m*Real.sin (Real.pi*v/m)) ≤ 0.51 := by
  intro m v p a b
  have c : 0 ≤ Real.pi*v/m := by
    have : 0 < v := by linarith
    positivity
  have t : Real.pi*v/m ≤ Real.pi/2 := by
    rw [div_le_iff₀ p]
    linarith [mul_le_mul_of_nonneg_left b Real.pi_pos.le]
  have e := Real.mul_le_sin c t
  have s : 2*v ≤ m*Real.sin (Real.pi*v/m) := by
    have z := mul_le_mul_of_nonneg_left e p.le
    rwa [show m*(2/Real.pi*(Real.pi*v/m))=2*v by field_simp] at z
  apply (div_le_iff₀ (by linarith : 0 < m*Real.sin (Real.pi*v/m))).mpr
  linarith [Real.abs_sin_le_one (Real.pi*v)]

end F37
