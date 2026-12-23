module
public import PaperAudit.Direct
public section
set_option autoImplicit false
namespace F28

theorem energyPrefix : ∀ (e : ℕ → ℝ) (a b : ℝ) (n : ℕ),
    e 0 = a+b → e 1 = 4*a+2*b →
    (∀ i < n, 8*e i - 6*e (i+1) + e (i+2) = 0) →
    a^2/15 + 2*a*b/7 + b^2/3 + (∑ i ∈ Finset.range n, (e i)^2) =
      (87*(e n)^2 - 32*e n*e (n+1) + 3*(e (n+1))^2)/105 := by
  intro e a b n h0 h1
  induction n with
  | zero =>
    intro _
    rw [Finset.range_zero, Finset.sum_empty, h0, h1]
    ring
  | succ n ih =>
    intro h
    have ht : e (n+2) = 6*e (n+1) - 8*e n := by linarith [h n (by omega)]
    rw [Finset.sum_range_succ, ← add_assoc, ih (fun i hi => h i (by omega)), ht]
    ring

theorem energyLattice : ∀ (u v : ℤ), v ≠ 0 →
    (2:ℝ) ≤ 3*(u:ℝ)^2 + 4*(u:ℝ)*v + 3*(v:ℝ)^2 := by
  intro u v hv
  have unit (z : ℤ) (hz : z ≠ 0) : (1:ℝ) ≤ (z:ℝ)^2 := by
    have h : (1:ℝ) ≤ |(z:ℝ)| := by exact_mod_cast Int.one_le_abs hz
    nlinarith [sq_abs (z:ℝ)]
  by_cases hu : u = 0
  · rw [hu, Int.cast_zero]
    linarith [unit v hv]
  · linarith [unit u hu, unit v hv, sq_nonneg ((u:ℝ) + v)]

theorem lastCarryEnergy : ∀ (e : ℕ → ℝ) (c : ℕ → ℤ) (a b : ℝ) (n : ℕ),
    e 0 = a+b → e 1 = 4*a+2*b →
    (∀ i ≤ n, (c i : ℝ) = 8*e i - 6*e (i+1) + e (i+2)) →
    e (n+1) = 0 → e (n+2) = 0 → c n ≠ 0 →
    2/105 ≤ a^2/15 + 2*a*b/7 + b^2/3 + (∑ i ∈ Finset.range (n+1), (e i)^2) := by
  intro e c a b n h0 h1 hr ht hs hc
  have hv : (c n : ℝ) = 8*e n := by rw [hr n le_rfl, ht, hs]; ring
  have hy : 1/64 ≤ (e n)^2 := by
    have bnd : (1:ℝ) ≤ |(c n:ℝ)| := by exact_mod_cast Int.one_le_abs hc
    rw [hv] at bnd
    nlinarith [sq_abs (8*e n)]
  rw [Finset.sum_range_succ]
  by_contra! h
  have hq : 0 ≤ a^2/15 + 2*a*b/7 + b^2/3 := by
    linarith [sq_nonneg (7*a+15*b), sq_nonneg b]
  have hn := Finset.sum_nonneg (s := Finset.range n) (fun i _ => sq_nonneg (e i))
  have small (i : ℕ) (hi : i < n) : -(3/50) < e i ∧ e i < 3/50 := by
    have hb : (e i)^2 ≤ ∑ k ∈ Finset.range n, (e k)^2 :=
      Finset.single_le_sum (f := fun k => (e k)^2) (fun k _ => sq_nonneg (e k))
        (Finset.mem_range.mpr hi)
    constructor <;> nlinarith
  have big (i : ℕ) (hi : i ≤ n) : -(7/50) < e i ∧ e i < 7/50 := by
    rcases hi.eq_or_lt with rfl | lt
    · constructor <;> nlinarith
    · constructor <;> linarith [(small i lt).1, (small i lt).2]
  have hz (i : ℕ) (hi : i+1 < n) : 8*e i - 6*e (i+1) + e (i+2) = 0 := by
    obtain ⟨p,q⟩ := small i (by omega)
    obtain ⟨r,s⟩ := small (i+1) hi
    obtain ⟨t,u⟩ := big (i+2) (by omega)
    have hh := hr i (by omega)
    have he : c i = 0 := by apply F26.tinyInt <;> linarith
    rw [← hh, he, Int.cast_zero]
  cases n with
  | zero =>
    have hpre := energyPrefix e a b 0 h0 h1 (by simp)
    rw [← add_assoc, hpre, ht] at h
    linarith
  | succ k =>
    have hpre := energyPrefix e a b k h0 h1 (fun i hi => hz i (by omega))
    rw [Finset.sum_range_succ, ← add_assoc, ← add_assoc, hpre] at h
    have hu : (c k : ℝ) = 8*e k - 6*e (k+1) := by rw [hr k (by omega), ht, add_zero]
    have bound := energyLattice (c k) (c (k+1)) hc
    rw [hu, hv] at bound
    linarith

theorem finiteEnergyGap : ∀ (e : ℕ → ℝ) (c : ℕ → ℤ) (a b : ℝ) (n : ℕ),
    e 0 = a+b → e 1 = 4*a+2*b →
    (∀ i ≤ n, (c i : ℝ) = 8*e i - 6*e (i+1) + e (i+2)) →
    e (n+1) = 0 → e (n+2) = 0 →
    a^2/15 + 2*a*b/7 + b^2/3 + (∑ i ∈ Finset.range (n+1), (e i)^2) < 2/105 →
    ∀ i ≤ n, e i = 0 := by
  intro e c a b n h0 h1
  induction n with
  | zero =>
    intro hr ht hs h i hi
    have hc : c 0 = 0 := by
      by_contra hn
      exact h.not_ge (lastCarryEnergy e c a b 0 h0 h1 hr ht hs hn)
    have hh := hr 0 le_rfl
    rw [show i = 0 by omega]
    rw [hc, Int.cast_zero, ht, hs] at hh
    linarith
  | succ k ih =>
    intro hr ht hs h i hi
    have hc : c (k+1) = 0 := by
      by_contra hn
      exact h.not_ge (lastCarryEnergy e c a b (k+1) h0 h1 hr ht hs hn)
    have hh := hr (k+1) le_rfl
    rw [hc, Int.cast_zero, ht, hs] at hh
    have he : e (k+1) = 0 := by linarith
    rcases hi.eq_or_lt with rfl | lt
    · exact he
    · rw [Finset.sum_range_succ, he, zero_pow (by decide : 2 ≠ 0), add_zero] at h
      exact ih (fun j hj => hr j (by omega)) he ht h i (by omega)

theorem energyTail : ∀ (e : ℕ → ℝ) (c : ℕ → ℤ),
    (∀ i, (c i : ℝ) = 8*e i - 6*e (i+1) + e (i+2)) →
    Summable (fun i => (e i)^2) → ∃ N, ∀ n ≥ N, e n = 0 := by
  intro e c hr hs
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp
    (hs.tendsto_atTop_zero.eventually (gt_mem_nhds (show (0:ℝ) < 1/400 by norm_num)))
  have small (i : ℕ) (hi : N ≤ i) : -(1/20) < e i ∧ e i < 1/20 := by
    have h : (e i)^2 < 1/400 := hN i hi
    constructor <;> nlinarith
  have recu (i : ℕ) (hi : N ≤ i) : e (i+2) = 6*e (i+1) - 8*e i := by
    obtain ⟨p,q⟩ := small i hi
    obtain ⟨r,s⟩ := small (i+1) (by omega)
    obtain ⟨t,u⟩ := small (i+2) (by omega)
    have hc : c i = 0 := by apply F26.tinyInt <;> rw [hr] <;> linarith
    have hh := hr i
    rw [hc, Int.cast_zero] at hh
    linarith
  have diff (i : ℕ) (hi : N ≤ i) : e (i+1) - 2*e i = 0 := by
    apply F26.boundedPowers 4 _ (by norm_num)
    intro j
    have he : 4^j*(e (i+1)-2*e i) = e (i+j+1)-2*e (i+j) := by
      induction j with
      | zero => simp
      | succ j ih =>
        rw [pow_succ, mul_right_comm, ih]
        linarith! only [recu (i+j) (by omega)]
    rw [he]
    obtain ⟨p,q⟩ := small (i+j) (by omega)
    obtain ⟨r,s⟩ := small (i+j+1) (by omega)
    apply abs_lt.mpr
    constructor <;> linarith
  refine ⟨N, ?_⟩
  intro n hn
  apply F26.boundedPowers 2 _ (by norm_num)
  intro j
  have he : 2^j * e n = e (n+j) := by
    induction j with
    | zero => simp
    | succ j ih =>
      rw [pow_succ, mul_right_comm, ih]
      linarith! [diff (n+j) (by omega)]
  rw [he]
  obtain ⟨p,q⟩ := small (n+j) (by omega)
  apply abs_lt.mpr
  constructor <;> linarith

theorem sharpEnergyGap : ∀ (e : ℕ → ℝ) (c : ℕ → ℤ) (a b : ℝ),
    e 0 = a+b → e 1 = 4*a+2*b →
    (∀ i, (c i : ℝ) = 8*e i - 6*e (i+1) + e (i+2)) →
    Summable (fun i => (e i)^2) →
    a^2/15 + 2*a*b/7 + b^2/3 + (∑' i, (e i)^2) < 2/105 →
    a = 0 ∧ b = 0 ∧ ∀ i, e i = 0 := by
  intro e c a b h0 h1 hr hs h
  obtain ⟨N, ht⟩ := energyTail e c hr hs
  have he (i : ℕ) : e i = 0 := by
    let n := N+i
    have hsum := hs.sum_le_tsum (Finset.range (n+1)) (fun j _ => sq_nonneg (e j))
    exact finiteEnergyGap e c a b n h0 h1 (fun j _ => hr j)
      (ht _ (by unfold n; omega)) (ht _ (by unfold n; omega))
      (lt_of_le_of_lt (add_le_add_right hsum _) h) i (by unfold n; omega)
  exact ⟨by linarith [he 0, he 1], by linarith [he 0, he 1], he⟩

theorem energyAttained : ∃ (e : ℕ → ℝ) (c : ℕ → ℤ) (a b : ℝ),
    e 0 = a+b ∧ e 1 = 4*a+2*b ∧
    (∀ i, (c i : ℝ) = 8*e i - 6*e (i+1) + e (i+2)) ∧
    Summable (fun i => (e i)^2) ∧ c 1 ≠ 0 ∧
    a^2/15 + 2*a*b/7 + b^2/3 + (∑' i, (e i)^2) = 2/105 := by
  let e : ℕ → ℝ := fun i => if i = 0 then -1/32 else if i = 1 then 1/8 else 0
  let c : ℕ → ℤ := fun i => if i = 0 then -1 else if i = 1 then 1 else 0
  have hs : HasSum (fun i => (e i)^2) (∑ i ∈ Finset.range 2, (e i)^2) := by
    apply hasSum_sum_of_ne_finset_zero
    intro i hi
    have hi0 : i ≠ 0 := by simp only [Finset.mem_range] at hi; omega
    have hi1 : i ≠ 1 := by simp only [Finset.mem_range] at hi; omega
    simp [e, hi0, hi1]
  refine ⟨e, c, 3/32, -1/8, by norm_num [e], by norm_num [e], ?_, hs.summable,
    by norm_num [c], ?_⟩
  · intro i
    match i with
    | 0 => norm_num [e, c]
    | 1 => norm_num [e, c]
    | n+2 => norm_num [e, c]
  · rw [hs.tsum_eq]
    norm_num [Finset.sum_range_succ, e]

end F28
