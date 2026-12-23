module
public import PaperAudit.Curvature
public section
set_option autoImplicit false
namespace F29

theorem markedResultant : ∀ q a k n : ℤ, q ∣ n*(a*n+k) →
    q ∣ (n+1)*(a*(n+1)+k) → q ∣ a^2-k^2 := by
  intro q a k n h₀ h₁
  let d := (n+1)*(a*(n+1)+k) - n*(a*n+k)
  have hd : q ∣ d := dvd_sub h₁ h₀
  rw [show a^2-k^2 = (4*a)*(n*(a*n+k)) + (2*a-d)*d by unfold d; ring]
  exact dvd_add (dvd_mul_of_dvd_right h₀ _) (dvd_mul_of_dvd_right hd _)

theorem markedZeroShift : ∀ q a n : ℤ, 0 < q → (∃ u v : ℤ, u*a+v*q=1) →
    q ∣ n*(a*n+0) → q ∣ (n+1)*(a*(n+1)+0) → q=1 := by
  rintro q a n hq ⟨u,v,hu⟩ h₀ h₁
  have hd := markedResultant q a 0 n h₀ h₁
  obtain ⟨w,hw⟩ := hd
  norm_num at hw
  have h : q ∣ 1 := by
    refine ⟨w*u^2+v*(2*u*a+v*q), ?_⟩
    calc
      1 = (u*a+v*q)^2 := by rw [hu]; norm_num
      _ = u^2*a^2+q*v*(2*u*a+v*q) := by ring
      _ = _ := by rw [hw]; ring
  have := Int.le_of_dvd (by decide : (0:ℤ)<1) h
  omega

theorem markedSmallNumerators : ∀ q a k n : ℤ, 100 < q → (∃ u v : ℤ, u*a+v*q=1) →
    |a| ≤ 10 → |k| ≤ 1 → q ∣ n*(a*n+k) → q ∣ (n+1)*(a*(n+1)+k) →
    (a=1 ∨ a= -1) ∧ (k=a ∨ k= -a) := by
  intro q a k n hq hc ha hk h₀ h₁
  have hkn : k ≠ 0 := by
    intro e
    subst k
    have := markedZeroShift q a n (by omega) hc h₀ h₁
    omega
  obtain ⟨kl,ku⟩ := abs_le.mp hk
  obtain ⟨al,au⟩ := abs_le.mp ha
  have hd := markedResultant q a k n h₀ h₁
  have hk' : k=1 ∨ k= -1 := by omega
  have sk : k^2=1 := by rcases hk' with rfl|rfl <;> norm_num
  rw [sk] at hd
  have ha' : a=1 ∨ a= -1 := by
    by_cases hz : a=0
    · subst a
      have h : q ∣ 1 := by simpa using (dvd_neg.mpr hd)
      have := Int.le_of_dvd (by decide : (0:ℤ)<1) h
      omega
    by_contra! h
    have hpos : 0 < a^2-1 := by
      rcases (show a ≤ -2 ∨ 2 ≤ a by omega) with hh|hh <;> nlinarith
    have := Int.le_of_dvd hpos hd
    nlinarith
  exact ⟨ha', by omega⟩

theorem markedHalfPeriod : ∀ t n : ℤ, 2*t ∣ n*(n-1) → 2*t ∣ n*(n+1) → t ∣ n := by
  intro t n h₀ h₁
  have hd : 2*t ∣ 2*n := by
    rw [show 2*n = n*(n+1)-n*(n-1) by ring]
    exact dvd_sub h₁ h₀
  obtain ⟨w,hw⟩ := hd
  exact ⟨w, by linarith⟩

theorem markedOddHalf : ∀ t n : ℤ, (∃ u : ℤ, t=2*u+1) →
    (2*t ∣ n*(n-1) ∧ 2*t ∣ n*(n+1) ↔ t ∣ n) := by
  rintro t n ⟨u,hu⟩
  constructor
  · exact fun h => markedHalfPeriod t n h.1 h.2
  rintro ⟨b,rfl⟩
  have hb : ∃ w : ℤ, b*(b-1)=2*w := by
    have hj : (∃ j : ℤ, b=2*j) ∨ (∃ j : ℤ, b=2*j+1) := by
      by_cases hh : b%2=0
      · exact Or.inl ⟨b/2, by omega⟩
      · exact Or.inr ⟨b/2, by omega⟩
    rcases hj
      with ⟨j,rfl⟩ | ⟨j,rfl⟩
    · exact ⟨j*(2*j-1), by ring⟩
    · exact ⟨j*(2*j+1), by ring⟩
  obtain ⟨w,hw⟩ := hb
  have h : 2*t ∣ t*b*(t*b-1) := by
    refine ⟨u*b^2+w, ?_⟩
    rw [hu]
    linear_combination (2*u+1)*hw
  refine ⟨h, ?_⟩
  rw [show t*b*(t*b+1) = t*b*(t*b-1) + 2*t*b by ring]
  exact dvd_add h (dvd_mul_right _ _)

theorem markedEvenHalf : ∀ t n : ℤ, (∃ u : ℤ, t=2*u) →
    (2*t ∣ n*(n-1) ∧ 2*t ∣ n*(n+1) ↔ 2*t ∣ n) := by
  rintro t n ⟨u,hu⟩
  constructor
  · rintro ⟨h₀,h₁⟩
    obtain ⟨b,hb⟩ := markedHalfPeriod t n h₀ h₁
    have hd : 2*t ∣ n^2 := ⟨u*b^2, by rw [hb,hu]; ring⟩
    have hh := dvd_sub hd h₀
    rwa [show n^2-n*(n-1)=n by ring] at hh
  · exact fun h => ⟨dvd_mul_of_dvd_left h _, dvd_mul_of_dvd_left h _⟩

theorem markedSignedPair : ∀ q a k n : ℤ, (a=1 ∨ a= -1) → (k=a ∨ k= -a) →
    ((q ∣ n*(a*n+k) ∧ q ∣ (n+1)*(a*(n+1)+k)) ↔
       ((k= -a ∧ q ∣ n*(n-1) ∧ q ∣ n*(n+1)) ∨
        (k=a ∧ q ∣ (n+1)*(n+1-1) ∧ q ∣ (n+1)*(n+1+1)))) := by
  intro q a k n ha hk
  have he : n+1-1=n := by ring
  have hf : (n+1)*n=n*(n+1) := by ring
  have hg : n+1+1=n+2 := by ring
  have hi : n*(-n+1)= -(n*(n-1)) := by ring
  have hj : n*(-n+ -1)= -(n*(n+1)) := by ring
  have hl : (n+1)*(-(n+1)+1)= -(n*(n+1)) := by ring
  have hm : (n+1)*(-1+ -n+ -1)= -((n+1)*(n+2)) := by ring
  rcases ha with rfl|rfl <;> rcases hk with rfl|rfl <;>
    norm_num [he,hf,hg,hi,hj,hl,hm,sub_eq_add_neg]

theorem markedRationalHit : ∀ (z q u : ℤ) (ε : ℝ), (0:ℝ)<q → ε < 1/(q:ℝ) →
    |(z:ℝ)/q-u| ≤ ε → z=q*u := by
  intro z q u ε hq he hh
  have hx := lt_of_le_of_lt hh he
  rw [div_sub' hq.ne', abs_div, abs_of_pos hq, div_lt_div_iff_of_pos_right hq] at hx
  apply sub_eq_zero.mp
  apply F26.tinyInt <;> push_cast <;> linarith [(abs_lt.mp hx).1, (abs_lt.mp hx).2]

theorem markedDriftBound : ∀ q d δ η : ℝ, 0<q → d ≤ q → d ≤ 2 → |δ| ≤ 2*η →
    d/q*(2*η + q*|δ|) ≤ 6*η := by
  intro q d δ η hq hqd hd hδ
  rw [show d/q*(2*η+q*|δ|) = d/q*(2*η) + d*|δ| by field_simp]
  have h := mul_le_mul_of_nonneg_left ((div_le_one hq).mpr hqd)
    (show 0 ≤ 2*η by linarith [abs_nonneg δ])
  nlinarith [mul_le_mul_of_nonneg_right hd (abs_nonneg δ)]

theorem markedDensityBounds : ∀ P q d : ℝ, 12<P → 2*P ≤ q → d ≤ 2 →
    4*(1/(8*P))+d/q ≤ 3/(2*P) ∧
    3/(2*P) < 2/(P+4) ∧ 6*(1/(8*P)) < 2/(P+4) := by
  intro P q d hp hq hd
  have hp' : 0<P := by linarith
  have hq' : 0<q := by linarith
  have he : d/q ≤ 1/P := by
    apply (div_le_div_iff₀ hq' hp').mpr
    nlinarith
  refine ⟨?_, ?_, ?_⟩
  · apply (add_le_add le_rfl he).trans
    field_simp
    linarith
  · field_simp
    linarith
  · field_simp
    linarith

theorem markedPairClassification : ∀ t a k : ℤ, 100 < 2*t → (∃ u v : ℤ, u*a+v*(2*t)=1) →
    |a| ≤ 10 → |k| ≤ 1 → ∀ n : ℤ,
    (2*t ∣ n*(a*n+k) ∧ 2*t ∣ (n+1)*(a*(n+1)+k) ↔
     (a=1 ∨ a= -1) ∧
     ((k= -a ∧ (if t%2=0 then 2*t else t) ∣ n) ∨
      (k=a ∧ (if t%2=0 then 2*t else t) ∣ n+1))) := by
  intro t a k ht hc ha hk n
  have hperiod : ∀ m : ℤ, (2*t ∣ m*(m-1) ∧ 2*t ∣ m*(m+1) ↔
      (if t%2=0 then 2*t else t) ∣ m) := by
    intro m
    split
    · exact markedEvenHalf t m ⟨t/2, by omega⟩
    · exact markedOddHalf t m ⟨t/2, by omega⟩
  constructor
  · rintro ⟨h₀,h₁⟩
    obtain ⟨hu,hv⟩ := markedSmallNumerators _ _ _ _ ht hc ha hk h₀ h₁
    have h := (markedSignedPair (2*t) a k n hu hv).mp ⟨h₀,h₁⟩
    rw [hperiod, hperiod] at h
    exact ⟨hu,h⟩
  · rintro ⟨hu,h⟩
    have hv : k=a ∨ k= -a := by rcases h with h|h <;> tauto
    rw [markedSignedPair _ _ _ _ hu hv, hperiod, hperiod]
    exact h

theorem markedNumeratorWindow : ∀ (B : ℝ) (q a k : ℤ), 60<B → (0:ℝ)<q → (q:ℝ) ≤ B+6 →
    |(a:ℝ)/q| < 10/B → |(k:ℝ)/q| < 1/B →
    |a| ≤ 10 ∧ |k| ≤ 1 ∧ ((q:ℝ) ≤ B → k=0) := by
  intro B q a k hb hq hmax hx hy
  have hb' : 0<B := by linarith
  rw [abs_div,abs_of_pos hq,div_lt_div_iff₀ hq hb'] at hx hy
  have ha : |(a:ℝ)| < 11 := by
    apply lt_of_mul_lt_mul_right _ (le_of_lt hb')
    linarith
  have hk : |(k:ℝ)| < 2 := by
    apply lt_of_mul_lt_mul_right _ (le_of_lt hb')
    linarith
  have ha' : |a| < 11 := by exact_mod_cast ha
  have hk' : |k| < 2 := by exact_mod_cast hk
  refine ⟨by omega, by omega, ?_⟩
  intro hl
  have h : |(k:ℝ)| < 1 := by
    apply lt_of_mul_lt_mul_right _ (le_of_lt hb')
    linarith
  exact F26.tinyInt _ (abs_lt.mp h).1 (abs_lt.mp h).2

theorem markedSupportSpacing : ∀ t p a k n m u v : ℤ, (a=1 ∨ a= -1) →
    2*t*u=2*t+(2*n+1)*a+k → 2*t*v=2*t+(2*m+1)*a+k →
    p ∣ u → p ∣ v → t*p ∣ m-n := by
  rintro t p a k n m u v ha hu hv ⟨b,rfl⟩ ⟨c,rfl⟩
  rcases ha with rfl|rfl
  · exact ⟨c-b, by linarith⟩
  · exact ⟨b-c, by linarith⟩

theorem markedIntervalSpacing : ∀ (T : ℤ) (f : ℕ → ℤ) (r : ℕ), 0 < T →
    (∀ i < r, f i < f (i+1)) → (∀ i < r, T ∣ f (i+1)-f i) →
    (r:ℤ)*T ≤ f r - f 0 := by
  intro T f r ht hm hd
  induction r with
  | zero => simp
  | succ r ih =>
    have h₀ := ih (fun i hi => hm i (by omega)) (fun i hi => hd i (by omega))
    have h₁ := Int.le_of_dvd (sub_pos.mpr (hm r (by omega))) (hd r (by omega))
    push_cast
    linarith

theorem markedSampleEquivalence : ∀ (a k q n : ℤ) (ε : ℝ), (0:ℝ)<q → 0 ≤ ε → ε < 1/(q:ℝ) →
    ((∃ z : ℤ, |(n:ℝ)^2*((a:ℝ)/q)+n*(1+(k:ℝ)/q)-z| ≤ ε) ↔ q ∣ n*(a*n+k)) := by
  intro a k q n ε hq he he'
  have h : (n:ℝ)^2*((a:ℝ)/q)+n*(1+(k:ℝ)/q) =
      ((n*(a*n+k):ℤ):ℝ)/q+n := by
    push_cast
    field_simp
    ring
  rw [h]
  constructor
  · rintro ⟨z,hz⟩
    refine ⟨z-n, markedRationalHit _ _ _ ε hq he' ?_⟩
    push_cast
    rw [show ((n:ℝ)*(a*n+k))/q-((z:ℝ)-n) = (n:ℝ)*(a*n+k)/q+n-z by ring]
    push_cast at hz
    exact hz
  · rintro ⟨w,hw⟩
    refine ⟨w+n, ?_⟩
    rw [hw]
    push_cast
    rw [mul_div_cancel_left₀ _ hq.ne', sub_self, abs_zero]
    exact he

theorem markedFixedAccuracy : ∀ (t a k n : ℤ) (B ε : ℝ), 60<B → 100 < 2*t →
    (∃ u v : ℤ, u*a+v*(2*t)=1) → ((2*t:ℤ):ℝ) ≤ B+6 →
    |(a:ℝ)/((2*t:ℤ):ℝ)| < 10/B → |(k:ℝ)/((2*t:ℤ):ℝ)| < 1/B →
    0 ≤ ε → ε ≤ 1/(8*(B+2)) →
    (let q : ℝ := ((2*t:ℤ):ℝ)
     let hit := fun i : ℤ => ∃ z : ℤ, |(i:ℝ)^2*((a:ℝ)/q)+i*(1+(k:ℝ)/q)-z| ≤ ε
     hit n ∧ hit (n+1) ↔
       (a=1 ∨ a= -1) ∧
       ((k= -a ∧ (if t%2=0 then 2*t else t) ∣ n) ∨
        (k=a ∧ (if t%2=0 then 2*t else t) ∣ n+1))) := by
  intro t a k n B ε hb ht hc hmax hx hy he he'
  have hq : (0:ℝ)<((2*t:ℤ):ℝ) := by exact_mod_cast (show (0:ℤ)<2*t by omega)
  have hε : ε < 1/((2*t:ℤ):ℝ) := he'.trans_lt
    ((div_lt_div_iff₀ (by linarith) hq).mpr (by linarith))
  obtain ⟨ha,hk,_⟩ := markedNumeratorWindow B _ a k hb hq hmax hx hy
  dsimp only
  rw [markedSampleEquivalence a k _ n ε hq he hε,
    markedSampleEquivalence a k _ (n+1) ε hq he hε]
  exact markedPairClassification t a k ht hc ha hk n

end F29
