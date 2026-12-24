module
public import PaperAudit.Guard46
public import PaperAudit.Reciprocal46
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace F47

theorem pairMismatch : ∀ (x y a b t : ℝ), 0 < t →
    |a| ≤ 2*|b-a| →
    |x-a| ≤ |a|/16 + 1/t → |y-b| ≤ |a|/16 + 1/t →
    |x/(1+|x|+t*|y-x|)| ≤ 8/t := by
  intro x y a b t ht gap dx dy
  have g : |b-a| ≤ |y-b| + |y-x| + |x-a| := by
    calc
      _ = |(b-y)+(y-x)+(x-a)| := by ring_nf
      _ ≤ _ := by
        rw [abs_sub_comm y b]
        exact (abs_add_le _ _).trans (add_le_add (abs_add_le _ _) le_rfl)
  have h : |x| ≤ |x-a| + |a| := by
    simpa using abs_add_le (x-a) a
  have d : 0 < 1+|x|+t*|y-x| := by positivity
  rw [abs_div, abs_of_pos d, div_le_div_iff₀ d ht]
  have z : |x| ≤ 8*|y-x| + 8/t := by
    rw [show 8/t = 8*(1/t) by ring]
    linarith [abs_nonneg (y-x),show 0 < 1/t by positivity]
  have q := mul_le_mul_of_nonneg_right z ht.le
  rw [add_mul, div_mul_cancel₀ _ ht.ne'] at q
  nlinarith [abs_nonneg x]

theorem pairEqual : ∀ (x z b e : ℝ), 0 ≤ b → |x-z| ≤ e → b ≤ e →
    |x/(1+|x|+b) - z/(1+|z|)| ≤ 3*e := by
  intro x z b e hb hx he
  have p : 0 < 1+|x|+b := by positivity
  have q : 0 < 1+|z| := by positivity
  have ep : 0 ≤ e := hb.trans he
  have hd : |(1+|z|)-(1+|x|+b)| ≤ 2*e := by
    rw [abs_le]
    have hz := abs_le.mp (abs_abs_sub_abs_le x z)
    constructor <;> linarith
  rw [div_sub_div _ _ p.ne' q.ne', abs_div, abs_of_pos (mul_pos p q), div_le_iff₀ (mul_pos p q)]
  calc
    _ = |(x-z)*(1+|z|) + z*((1+|z|)-(1+|x|+b))| := by ring_nf
    _ ≤ _ := abs_add_le _ _
    _ ≤ e*(1+|z|) + |z| *(2*e) := by
      rw [abs_mul, abs_mul, abs_of_pos q]
      exact add_le_add (mul_le_mul_of_nonneg_right hx q.le)
        (mul_le_mul_of_nonneg_left hd (abs_nonneg z))
    _ ≤ 3*e*((1+|x|+b)*(1+|z|)) := by
      have a1 : 1+|z| ≤ (1+|x|+b)*(1+|z|) := by
        exact le_mul_of_one_le_left q.le (by linarith [abs_nonneg x])
      nlinarith [mul_le_mul_of_nonneg_left a1 ep]

theorem pairScale : ∀ (w s : ℝ), 0 < s →
    (w/s)/(1+|w/s|) = w/(s+|w|) := by
  intro w s hs
  rw [abs_div,abs_of_pos hs]
  rw [one_add_div hs.ne',div_div_div_cancel_right₀ hs.ne']

theorem pairCover : ∀ (G : Type) [AddCommGroup G] (N : ℕ → ℕ) (A : ℕ → Finset G),
    (∀ g : G, ∃ d : ℕ, 0 < d ∧ d • g = 0) →
    (∀ d : ℕ, 0 < d → ∀ᶠ j in atTop, d ∣ N j) →
    (∀ j g, N j • g = 0 ↔ g ∈ A j) → ∀ T : Finset G, ∀ᶠ j in atTop, T ⊆ A j := by
  intro G _ N A tor muls spec T
  classical
  apply (Filter.eventually_all_finset T).mpr
  intro g _
  obtain ⟨d,hd,hg⟩ := tor g
  filter_upwards [muls d hd] with j hj
  obtain ⟨u,hu⟩ := hj
  apply (spec j g).mp
  rw [hu,mul_comm,mul_smul,hg,smul_zero]

theorem pairEndpoint : ∀ (G : Type) (A : ℕ → Finset G) (U : ℕ → ℝ)
    (W : ℝ) (r a : ℕ),
    (∀ j, 0 < (A j).card) →
    (∀ T : Finset G, ∀ᶠ j in atTop, T ⊆ A j) →
    (r ≠ a → ∀ᶠ j in atTop, |U j| ≤ 1/4) →
    (r = a → ∀ e : ℝ, 0 < e → ∀ᶠ j in atTop,
      |U j - W / (((A j).card:ℝ)+|W|)| ≤ e) →
    ((∀ e : ℝ, 0 < e → ∃ᶠ j in atTop, 1/2-e ≤ U j) ∧
     (∀ e : ℝ, 0 < e → ∃ᶠ j in atTop, U j ≤ 1/2+e) ↔
     r = a ∧ ∃ T : Finset G, (∀ g, g ∈ T) ∧ W = T.card) := by
  intro G A U W r a hp hc hm he
  classical
  constructor
  · rintro ⟨lo,hi⟩
    have eq : r = a := by
      by_contra ne
      obtain ⟨j,l,m⟩ := ((lo (1/8) (by norm_num)).and_eventually (hm ne)).exists
      linarith [(abs_le.mp m).2]
    have fin : Finite G := by
      by_contra inf
      let : Infinite G := ⟨inf⟩
      obtain ⟨n,hn⟩ := exists_nat_gt (4*|W|)
      obtain ⟨T,ht⟩ := Infinite.exists_subset_card_eq G n
      obtain ⟨j,⟨l,h⟩,sub⟩ := (((lo (1/8) (by norm_num)).and_eventually
        (he eq (1/8) (by norm_num))).and_eventually (hc T)).exists
      have sz : (n:ℝ) ≤ (A j).card := by
        exact_mod_cast (ht ▸ Finset.card_le_card sub : n ≤ (A j).card)
      have pos : (0:ℝ) < (A j).card := by exact_mod_cast hp j
      have bd : (1:ℝ)/4 ≤ W / (((A j).card:ℝ)+|W|) := by linarith [(abs_le.mp h).2]
      have b := (le_div_iff₀ (by positivity : (0:ℝ) < (A j).card+|W|)).mp bd
      linarith [le_abs_self W, abs_nonneg W]
    let : Fintype G := Fintype.ofFinite G
    let T : Finset G := Finset.univ
    have full : ∀ᶠ j in atTop, A j = T := by
      filter_upwards [hc T] with j hj
      exact Finset.Subset.antisymm (Finset.subset_univ _) hj
    have lim : W/((T.card:ℝ)+|W|) = 1/2 := by
      rcases lt_trichotomy (W/((T.card:ℝ)+|W|)) (1/2) with h|h|h
      · let e := (1/2-W/((T.card:ℝ)+|W|))/3
        have pe : 0 < e := by unfold e;linarith
        obtain ⟨j,⟨l,hj⟩,hj'⟩ := (((lo e pe).and_eventually full).and_eventually (he eq e pe)).exists
        rw [hj] at hj'
        unfold e at *
        linarith [(abs_le.mp hj').2]
      · exact h
      · let e := (W/((T.card:ℝ)+|W|)-1/2)/3
        have pe : 0 < e := by unfold e;linarith
        obtain ⟨j,⟨u,hj⟩,hj'⟩ := (((hi e pe).and_eventually full).and_eventually (he eq e pe)).exists
        rw [hj] at hj'
        unfold e at *
        linarith [(abs_le.mp hj').1]
    refine ⟨eq,T,fun g => Finset.mem_univ g,?_⟩
    obtain ⟨j,hj⟩ := full.exists
    have pt : (0:ℝ) < T.card := by rw [← hj]; exact_mod_cast hp j
    have w := (div_eq_iff (by positivity : (0:ℝ) < T.card+|W|).ne').mp lim
    have pw : 0 < W := by linarith [abs_nonneg W]
    rw [abs_of_pos pw] at w
    linarith
  · rintro ⟨eq,T,allT,hW⟩
    have full : ∀ᶠ j in atTop, A j = T := by
      filter_upwards [hc T] with j hj
      exact Finset.Subset.antisymm (fun g _ => allT g) hj
    have both : ∀ e : ℝ, 0 < e → ∀ᶠ j in atTop, |U j - 1/2| ≤ e := by
      intro e pe
      filter_upwards [full,he eq e pe] with j hj h
      have pt : (0:ℝ) < T.card := by rw [← hj]; exact_mod_cast hp j
      rw [hj,hW,abs_of_pos pt, show (T.card:ℝ)/(T.card+T.card)=1/2 by
        rw [div_eq_iff (by positivity : (0:ℝ) < T.card+T.card).ne'];ring] at h
      exact h
    constructor
    · intro e pe
      exact (both e pe).frequently.mono (fun j hj => by linarith [(abs_le.mp hj).1])
    · intro e pe
      exact (both e pe).frequently.mono (fun j hj => by linarith [(abs_le.mp hj).2])


theorem pairMain : ∀ (G : Type) [AddCommGroup G] (N : ℕ → ℕ) (A : ℕ → Finset G)
    (x y t : ℕ → ℝ) (W : ℝ) (r a : ℕ),
    (∀ g : G, ∃ d : ℕ, 0 < d ∧ d • g = 0) →
    (∀ d : ℕ, 0 < d → ∀ᶠ j in atTop, d ∣ N j) →
    (∀ j g, N j • g = 0 ↔ g ∈ A j) →
    (∀ j, 0 ≤ t j) →
    (r ≠ a → ∀ᶠ j in atTop, 32 ≤ t j ∧ ∃ u v : ℝ,
       |u| ≤ 2*|v-u| ∧ |x j-u| ≤ |u|/16 + 1/t j ∧ |y j-v| ≤ |u|/16 + 1/t j) →
    (r = a → ∀ e : ℝ, 0 < e → ∀ᶠ j in atTop,
       |x j-W/(A j).card| ≤ e ∧ t j*|y j-x j| ≤ e) →
    ((∀ e : ℝ, 0 < e → ∃ᶠ j in atTop,
      1/2-e ≤ x j / (1 + |x j| + t j*|y j-x j|)) ∧
     (∀ e : ℝ, 0 < e → ∃ᶠ j in atTop,
      x j / (1 + |x j| + t j*|y j-x j|) ≤ 1/2+e) ↔
     r = a ∧ ∃ T : Finset G, (∀ g, g ∈ T) ∧ W = T.card) := by
  intro G _ N A x y t W r a tor co spec ht miss same
  have pos : ∀ j, 0 < (A j).card := fun j =>
    Finset.card_pos.mpr ⟨0,(spec j 0).mp (smul_zero _)⟩
  apply pairEndpoint G A (fun j => x j / (1 + |x j| + t j*|y j-x j|))
    W r a pos (pairCover G N A tor co spec)
  · intro ne
    filter_upwards [miss ne] with j hj
    obtain ⟨h,u,v,d,hx,hy⟩ := hj
    have tp : 0 < t j := by linarith
    exact (pairMismatch _ _ _ _ _ tp d hx hy).trans ((div_le_iff₀ tp).mpr (by linarith))
  · intro eq e he
    filter_upwards [same eq (e/3) (by linarith)] with j hj
    have hp : (0:ℝ) < (A j).card := by exact_mod_cast pos j
    have h := pairEqual _ _ _ _ (mul_nonneg (ht j) (abs_nonneg _)) hj.1 hj.2
    rw [pairScale _ _ hp, show 3*(e/3)=e by ring] at h
    exact h

theorem pairMarked : ∀ (w s : ℝ), 0 < w → w ≤ 10001/10000 →
    3571^2 ≤ s → w/(s+|w|) < 1/10^7 := by
  intro w s hw h hs
  rw [abs_of_pos hw, div_lt_iff₀ (by linarith : 0 < s+w)]
  linarith

theorem pairParity : ∀ a b v : ℕ, a=b → 2*a+2*b=2*(v-2) → 4 ≤ v → 2 ∣ v := by
  intros
  omega

theorem pairBlock : ∀ (x p j M A e : ℝ),
    0 < M → 0 < p → p ≤ j → j ≤ 2*p → 0 ≤ A → 0 ≤ e →
    |x| ≤ A/(p^2*M)+e → j^2*|x| ≤ 4*A/M+j^2*e := by
  intro x p j M A e hm hp hj hi ha _ h
  have h2 : j^2 ≤ 4*p^2 := by nlinarith
  have h3 : j^2*(A/(p^2*M)) ≤ 4*A/M := by
    rw [← mul_div_assoc,div_le_div_iff₀ (by positivity) hm]
    nlinarith [mul_le_mul_of_nonneg_right h2 (mul_nonneg ha hm.le)]
  exact (mul_le_mul_of_nonneg_left h (sq_nonneg j)).trans (by rw [mul_add];linarith)


theorem pairStrict : ∀ (x y t : ℝ), 4096^2 ≤ t → 1 < y → y < x →
    (x-1)*t^2 < 11/10000 → 6/10^8 < (x-y)*t^2 →
    1/2 - 1/(1000*t) < x/(1+|x|+t*|y-x|) ∧ x/(1+|x|+t*|y-x|) < 1/2 := by
  intro x y t ht hy hx h1 h2
  have tp : 0 < t := by linarith
  have pos : 0 < 1+x+t*(x-y) := by nlinarith
  rw [abs_of_pos (by linarith : 0 < x),abs_of_neg (by linarith : y-x < 0),neg_sub]
  constructor
  · rw [lt_div_iff₀ pos,sub_mul,sub_lt_comm,div_mul_eq_mul_div,div_mul_eq_mul_div,lt_div_iff₀ (by positivity : 0 < 1000*t)]
    nlinarith [mul_lt_mul_of_pos_right (show x-y < x-1 by linarith) (sq_pos_of_pos tp)]
  · rw [div_lt_iff₀ pos]
    have he : x-1 < t*(x-y) := by
      apply lt_of_mul_lt_mul_right _ (sq_nonneg t)
      nlinarith [mul_lt_mul_of_pos_left h2 tp]
    linarith

theorem pairFinite : ∀ (x y t : ℝ), 225 ≤ t → |x-1| *t^2 ≤ 21/20 →
    |y-1| *t^2 ≤ 21/20 →
    1/2 - 1/t < x/(1+|x|+t*|y-x|) ∧ x/(1+|x|+t*|y-x|) < 1/2+1/t^2 := by
  intro x y t ht hx hy
  have hp : 0 < t := by linarith
  have ha : |x-1| *t < 1/100 := by
    apply lt_of_mul_lt_mul_right _ hp.le
    nlinarith
  have xp : 1/2 < x := by
    nlinarith [mul_le_mul_of_nonneg_right (neg_le_abs (x-1)) hp.le]
  have e : |y-x| *t^2 ≤ 21/10 := by
    have h : |y-x| ≤ |y-1|+|x-1| := abs_sub_le _ _ _ |>.trans (by rw [abs_sub_comm (1:ℝ) x])
    nlinarith [mul_le_mul_of_nonneg_right h (sq_nonneg t)]
  have hb : 0 ≤ t*|y-x| := mul_nonneg hp.le (abs_nonneg _)
  have pos : 0 < 1+x+t*|y-x| := by linarith
  rw [abs_of_pos (by linarith : 0 < x)]
  constructor
  · rw [lt_div_iff₀ pos,sub_mul,sub_lt_comm,div_mul_eq_mul_div,div_mul_eq_mul_div,lt_div_iff₀ hp]
    nlinarith [mul_le_mul_of_nonneg_right (neg_le_abs (x-1)) hp.le]
  · rw [div_lt_iff₀ pos,add_mul,← sub_lt_iff_lt_add',div_mul_eq_mul_div,div_mul_eq_mul_div,
      lt_div_iff₀ (sq_pos_of_pos hp)]
    nlinarith [mul_le_mul_of_nonneg_right (le_abs_self (x-1)) (sq_nonneg t),
      mul_nonneg hb (sq_nonneg t)]

end F47
