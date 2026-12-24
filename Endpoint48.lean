module
public import PaperAudit.Pair47
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace F48

theorem ep48Cover : ∀ (G : Type) [AddCommGroup G] (A : ℕ → Finset G),
    (∀ g : G, ∃ d : ℕ, 0 < d ∧ d • g = 0) →
    (∀ (n : ℕ), 0 < n → ∀ g, n • g = 0 → g ∈ A n) →
    ∀ T : Finset G, ∃ d : ℕ, 0 < d ∧ ∀ n : ℕ, 0 < n → d ∣ n → T ⊆ A n := by
  intro G _ A tor spec T
  classical
  induction T using Finset.induction_on with
  | empty => exact ⟨1, by decide, fun n _ _ => Finset.empty_subset _⟩
  | @insert x S _ ih =>
    obtain ⟨d,hd,hx⟩ := tor x
    obtain ⟨b,hb,hs⟩ := ih
    refine ⟨d*b,Nat.mul_pos hd hb,?_⟩
    intro n pn hn g hg
    rcases Finset.mem_insert.mp hg with h|h
    · subst g
      apply spec n pn
      obtain ⟨v,rfl⟩ := hn
      rw [mul_assoc,mul_comm d,mul_smul,hx,smul_zero]
    · exact hs n pn (dvd_trans (dvd_mul_left b d) hn) h

theorem ep48Upper : ∀ (G : Type) (A : ℕ → Finset G) (U : ℕ → ℝ) (W : ℝ), 0 < W →
    (∀ T : Finset G, ∃ d : ℕ, 0 < d ∧ ∀ n : ℕ, 0 < n → d ∣ n → T ⊆ A n) →
    (∀ e : ℝ, 0 < e → ∀ᶠ n in atTop, |U n - W / (((A n).card:ℝ)+W)| ≤ e) →
    (∀ d : ℕ, 0 < d → ∀ e : ℝ, 0 < e →
      ∃ᶠ n in atTop, d ∣ n ∧ 1/2-e ≤ U n) →
    ∀ T : Finset G, (T.card:ℝ) ≤ W := by
  intro G A U W hw cover approx lo T
  obtain ⟨d,hd,full⟩ := cover T
  by_contra! lt
  have h : W / ((T.card:ℝ)+W) < 1/2 := by
    rw [div_lt_iff₀ (by positivity : 0 < (T.card:ℝ)+W)]
    linarith
  let e := (1/2-W/((T.card:ℝ)+W))/3
  have pe : 0 < e := by unfold e;linarith
  obtain ⟨n,⟨⟨div,low⟩,err⟩,pn⟩ := (((lo d hd e pe).and_eventually (approx e pe)).and_eventually (eventually_gt_atTop 0)).exists
  have b : (T.card:ℝ) ≤ (A n).card := by exact_mod_cast Finset.card_le_card (full n pn div)
  have z : W / (((A n).card:ℝ)+W) ≤ W/((T.card:ℝ)+W) :=
    div_le_div_of_nonneg_left hw.le (by positivity) (by linarith)
  unfold e at *
  linarith [(abs_le.mp err).2]

theorem ep48Main : ∀ (G : Type) (A : ℕ → Finset G) (U : ℕ → ℝ) (W : ℝ) (r a : ℕ),
    (∀ T : Finset G, ∃ d : ℕ, 0 < d ∧ ∀ n : ℕ, 0 < n → d ∣ n → T ⊆ A n) →
    (¬(r=a ∧ 0<W) → ∀ᶠ n in atTop, U n ≤ 1/4) →
    (r=a → 0<W → ∀ e : ℝ, 0 < e → ∀ᶠ n in atTop,
      |U n - W / (((A n).card:ℝ)+W)| ≤ e) →
    ((∀ d : ℕ, 0 < d → ∀ e : ℝ, 0 < e →
       ∃ᶠ n in atTop, d ∣ n ∧ 1/2-e ≤ U n) ∧
     (∀ e : ℝ, 0 < e → ∃ᶠ n in atTop, U n ≤ 1/2+e) ↔
     r = a ∧ 0 < W ∧ ∃ T : Finset G, (∀ g, g ∈ T) ∧ W = T.card) := by
  intro G A U W r a cover bad good
  classical
  constructor
  · rintro ⟨lo,hi⟩
    have ok : r=a ∧ 0<W := by
      by_contra no
      obtain ⟨n,⟨_,h⟩,b⟩ := ((lo 1 (by decide) (1/8) (by norm_num)).and_eventually (bad no)).exists
      linarith
    have approx := good ok.1 ok.2
    have hw := ok.2
    have bound := ep48Upper G A U W hw cover approx lo
    have fin : Finite G := by
      by_contra inf
      let : Infinite G := ⟨inf⟩
      obtain ⟨n,hn⟩ := exists_nat_gt W
      obtain ⟨T,ht⟩ := Infinite.exists_subset_card_eq G n
      have h := bound T
      rw [ht] at h
      exact (not_le.mpr hn) h
    let : Fintype G := Fintype.ofFinite G
    let T : Finset G := Finset.univ
    refine ⟨ok.1,hw,T,fun g => Finset.mem_univ g, le_antisymm ?_ (bound T)⟩
    by_contra! lt
    have h : 1/2 < W / ((T.card:ℝ)+W) := by
      rw [lt_div_iff₀ (by positivity : 0 < (T.card:ℝ)+W)]
      linarith
    let e := (W/((T.card:ℝ)+W)-1/2)/3
    have pe : 0 < e := by unfold e;linarith
    obtain ⟨n,up,err⟩ := ((hi e pe).and_eventually (approx e pe)).exists
    have b : ((A n).card:ℝ) ≤ T.card := by
      exact_mod_cast Finset.card_le_card (show A n ⊆ T from Finset.subset_univ _)
    have z : W/((T.card:ℝ)+W) ≤ W / (((A n).card:ℝ)+W) :=
      div_le_div_of_nonneg_left hw.le (by positivity) (by linarith)
    unfold e at *
    linarith [(abs_le.mp err).1]
  · rintro ⟨eq,hw,T,allT,wt⟩
    have minor : ∀ n, 1/2 ≤ W / (((A n).card:ℝ)+W) := by
      intro n
      have b : ((A n).card:ℝ) ≤ T.card := by
        exact_mod_cast Finset.card_le_card (show A n ⊆ T from fun g _ => allT g)
      rw [le_div_iff₀ (by positivity : 0 < ((A n).card:ℝ)+W)]
      linarith
    have hit : ∀ d : ℕ, 0 < d → ∃ᶠ n in atTop, d ∣ n := by
      intro d hd
      apply frequently_atTop.2
      intro N
      exact ⟨N*d,Nat.le_mul_of_pos_right N hd,dvd_mul_left d N⟩
    constructor
    · intro d hd e pe
      apply (((hit d hd).and_eventually (good eq hw e pe)).and_eventually (eventually_gt_atTop 0)).mono
      rintro n ⟨⟨a1,a2⟩,pn⟩
      exact ⟨a1,by linarith [minor n,(abs_le.mp a2).1]⟩
    · intro e pe
      obtain ⟨d,hd,full⟩ := cover T
      apply (((hit d hd).and_eventually (good eq hw e pe)).and_eventually (eventually_gt_atTop 0)).mono
      rintro n ⟨⟨a1,a2⟩,pn⟩
      have h : A n = T := Finset.Subset.antisymm (fun g _ => allT g) (full n pn a1)
      rw [h,← wt, show W/(W+W)=1/2 by
        rw [div_eq_iff (by positivity : 0 < W+W).ne'];ring] at a2
      linarith [(abs_le.mp a2).2]

end F48
