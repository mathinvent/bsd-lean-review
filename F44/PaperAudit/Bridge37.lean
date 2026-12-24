module
public import PaperAudit.Limit37
public import PaperAudit.Bridges36
public section
open Filter Topology
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 5000000
namespace F37

@[expose] def bins : List ℤ :=
[-3465, -1670, -1213, -1177, -1252, -1349, -1445, -1536, -1621, -1698, -1769, -1831, -1886, -1932, -1969, -1996, -2014, -2022, -2020, -2008, -1986, -1955, -1915, -1866, -1809, -1745, -1675, -1598, -1516, -1429, -1339, -1245, -1148, -1049, -948, -846, -744, -642, -541, -442, -345, -250, -158, -69, 16, 98, 176, 249, 318, 382, 442, 496, 544, 586, 623, 652, 674, 689, 697, 697, 690, 676, 656, 630, 599, 564, 525, 484, 440, 395, 349, 303, 259, 216, 176, 140, 107, 80, 57, 39]

@[expose] def term (i : ℕ) : ℤ :=
  (F37.bins[i]?.getD 0)*(((i:ℤ)+1)^4 - (i:ℤ)^4)

theorem binSums : F37.bins.length = 80 ∧
    ((List.range 48).map (fun i => min 0 (F37.term i))).sum = -3088101335 ∧
    ((List.range' 48 32).map F37.term).sum = 13352096991 ∧
    (F37.bins.drop 48).all (fun x => decide (0 ≤ x)) = true := by
  decide +kernel

theorem highMoment : ∀ (l p n u v : ℝ), 0 < l → 13352096991/16384000 ≤ p →
    n ≤ 3088101335/16384000 → l*p ≤ u → v ≤ l*n →
    625*l < u-v := by
  intro l p n u v e a b c d
  linarith [mul_le_mul_of_nonneg_left a e.le,mul_le_mul_of_nonneg_left b e.le]

theorem fourthTerm : ∀ (A p n : ℝ), 6800 ≤ A → 13352096991/16384000 ≤ p →
    n ≤ 3088101335/16384000 → 1419000 < A*(p-n)/3 := by
  intro A p n a b c
  have h : 10263995656/16384000 ≤ p-n := by linarith
  linarith [mul_le_mul a h (by norm_num) (by linarith)]

theorem cosineCost : ∀ (u I J r : ℝ), 0 ≤ u → u ≤ 10 → 0 ≤ I →
    J ≤ 7/20*I → I-1/2*(u/5)^2*J ≤ r → 3/10*I ≤ r := by
  intro u I J r a b c d e
  have h : 0 ≤ 1/2*(u/5)^2 := by positivity
  have g : 1/2*(u/5)^2 ≤ 2 := by nlinarith
  linarith [mul_le_mul_of_nonneg_left d h,mul_le_mul_of_nonneg_right g c]

theorem stripCost : ∀ (p n t I U : ℝ), 13352096991/16384000 ≤ p →
    n ≤ 3088101335/16384000 → t ≤ 54/100 → 1/3 ≤ I →
    I*(3/10*p-n)-t ≤ U → 18 < U := by
  intro p n t I U a b c d e
  have k : 55.9 ≤ 3/10*p-n := by linarith
  linarith [mul_le_mul d k (by norm_num) (by linarith)]

theorem supportFloor : ∀ (p s : ℕ), 1439 ≤ p → p^2 ∣ s → 0 < s → 2070721 ≤ s := by
  intro p s a b c
  exact le_trans (Nat.pow_le_pow_left a 2) (Nat.le_of_dvd c b)

theorem selmerFloor : ∀ (b s N : ℕ), 4 ≤ s → 2 ∣ s → b*s ≤ N → N < 6*b → s=4 := by
  intro b s N a d h u
  by_contra t
  have z : 6 ≤ s := by omega
  exact (not_lt_of_ge (le_trans (by rw [Nat.mul_comm]; exact Nat.mul_le_mul_left b z) h)) u

theorem sparseHit : ∀ (t : ℕ → ℝ) (f : ℕ → ℕ) (x : ℝ), Tendsto f atTop atTop →
    Tendsto (t ∘ f) atTop (𝓝 0) → (Tendsto t atTop atTop ∨ Tendsto t atTop (𝓝 x)) → x=0 := by
  intro t f x a b c
  rcases c with h|h
  · have k := ((h.comp a).eventually (eventually_ge_atTop 1)).and
      (b.eventually (gt_mem_nhds (show (0:ℝ) < 1 by norm_num)))
    obtain ⟨_,g,j⟩ := k.exists
    exact False.elim (not_lt_of_ge g j)
  exact tendsto_nhds_unique (h.comp a) b

theorem scaleMean : (63/64:ℝ)/(8*(1-63/64))=63/8 ∧ Real.pi/16 < 1/5 := by
  constructor
  · norm_num
  linarith [Real.pi_lt_d2]

end F37
