module
public import PaperAudit.Grid35
public section
set_option autoImplicit false
set_option maxHeartbeats 1200000
namespace F36

theorem span : ∀ (A : Finset ℕ) (z : ℕ → ℤ), A.Nonempty →
    ∃ i ∈ A, ∃ j ∈ A, ((A.image z).card : ℝ) ≤ (z i : ℝ) - z j + 1 := by
  intro A z h
  let V := A.image z
  have ne : V.Nonempty := h.image _
  let u := V.max' ne
  let l := V.min' ne
  have sub : V ⊆ Finset.Icc l u := by
    intro x hx
    exact Finset.mem_Icc.mpr ⟨V.min'_le _ hx,V.le_max' _ hx⟩
  have t := Finset.card_le_card sub
  rw [Int.card_Icc] at t
  have k : l ≤ u := V.min'_le _ (V.max'_mem ne)
  obtain ⟨i,hi,ei⟩ := Finset.mem_image.mp (V.max'_mem ne)
  obtain ⟨j,hj,ej⟩ := Finset.mem_image.mp (V.min'_mem ne)
  change z i = u at ei
  change z j = l at ej
  refine ⟨i,hi,j,hj,?_⟩
  have q : (V.card : ℤ) ≤ z i - z j + 1 := by omega
  exact_mod_cast q

theorem fiber : ∀ (A : Finset ℕ) (z : ℕ → ℤ) (G T D : ℝ),
    0 < G → 0 ≤ T → 0 ≤ D →
    Set.InjOn z ↑A →
    (∀ i ∈ A, ∀ j ∈ A, G*((z i : ℝ)-z j) ≤ 2*T+D) →
    (A.card : ℝ)*G ≤ 2*T+D+G := by
  intro A z G T D gp tp dp inj cmp
  rcases A.eq_empty_or_nonempty with e|h
  · rw [e, Finset.card_empty]
    push_cast
    linarith
  obtain ⟨i,hi,j,hj,w⟩ := span A z h
  rw [Finset.card_image_of_injOn inj] at w
  linarith [mul_le_mul_of_nonneg_left w gp.le,cmp i hi j hj]

theorem rangeGap : ∀ (A : Finset ℕ) (z : ℕ → ℤ) (G T u c L : ℝ),
    (∀ i ∈ A, |G*(z i : ℝ) - i*u - c| ≤ T) →
    ∀ i ∈ A, ∀ j ∈ A, |(i:ℝ)-j| ≤ L →
      G*((z i:ℝ)-z j) ≤ 2*T+L*|u| := by
  intro A z G T u c L h i hi j hj k
  have t := mul_le_mul_of_nonneg_right k (abs_nonneg u)
  rw [← abs_mul] at t
  linarith [(abs_le.mp (h i hi)).2, (abs_le.mp (h j hj)).1, (abs_le.mp t).2]

theorem blockDistinct : ∀ (b S i j : ℕ), 0 < S → i/S=b → j/S=b →
    (S:ℤ) ∣ (i:ℤ)-j → i=j := by
  intro b S i j sp hi hj d
  have l := Nat.div_mul_le_self i S
  have r := Nat.div_mul_le_self j S
  have a := Nat.lt_div_mul_add (a:=i) sp
  have c := Nat.lt_div_mul_add (a:=j) sp
  rw [hi] at l a
  rw [hj] at r c
  have e := F34.rigidDifference S ((i:ℤ)-j) (by omega) d (abs_lt.mpr (by omega))
  omega

theorem blockCap : ∀ (A : Finset ℕ) (z : ℕ → ℤ) (S : ℕ) (G T u c : ℝ),
    0 < S → 0 < G → 0 ≤ T →
    (∀ i ∈ A, ∀ j ∈ A, z i = z j → (S:ℤ) ∣ (i:ℤ)-j) →
    (∀ i ∈ A, |G*(z i : ℝ) - i*u - c| ≤ T) →
    ∀ b : ℕ, ((A.filter (fun i => i/S=b)).card : ℝ)*G ≤ 2*T+S*|u|+G := by
  intro A z S G T u c sp gp tp divs err b
  apply fiber _ z _ _ _ gp tp (by positivity)
  · intro i hi j hj e
    obtain ⟨ai,bi⟩ := Finset.mem_filter.mp hi
    obtain ⟨aj,bj⟩ := Finset.mem_filter.mp hj
    exact blockDistinct b S i j sp bi bj (divs i ai j aj e)
  intro i hi j hj
  obtain ⟨ai,bi⟩ := Finset.mem_filter.mp hi
  obtain ⟨aj,bj⟩ := Finset.mem_filter.mp hj
  apply rangeGap A z G T u c S err i ai j aj
  have l := Nat.div_mul_le_self i S
  have r := Nat.div_mul_le_self j S
  have a := Nat.lt_div_mul_add (a:=i) sp
  have v := Nat.lt_div_mul_add (a:=j) sp
  rw [bi] at l a
  rw [bj] at r v
  have t : |(i:ℤ)-j| ≤ (S:ℤ) := abs_le.mpr (by omega)
  exact_mod_cast t

theorem sharpCap : ∀ (S n : ℕ) (G u : ℝ), 1193 ≤ S →
    (S%6=1 ∨ S%6=5) → S ≠ 1195 → 1 ≤ G → |u| ≤ 1/1000000 →
    (n:ℝ)*G ≤ 2*(S*G/6)+S*|u|+G → 1201*n ≤ 401*S := by
  intro S n G u s res ex gp up t
  have h : (n:ℝ) ≤ S*(1/3+2/1000000)+1 := by
    apply le_of_mul_le_mul_right _ (show 0 < G by linarith)
    have y : |u| ≤ (2/1000000)*G := by linarith
    linarith [mul_le_mul_of_nonneg_left y (Nat.cast_nonneg S : (0:ℝ) ≤ S)]
  by_cases b : S < 10000
  · have w : (S:ℝ) < 10000 := by exact_mod_cast b
    have j : 3*(n:ℝ) < S+4 := by linarith
    have k : 3*n < S+4 := by exact_mod_cast j
    exact F35.gridWidth S n s res ex (by omega)
  · have y : 10000 ≤ (S:ℝ) := by exact_mod_cast (le_of_not_gt b)
    have j := F35.broadGrid S n y h
    exact_mod_cast j

theorem pack : ∀ (A : Finset ℕ) (S B a b : ℕ), 0 < S →
    (∀ i ∈ A, i < B*S) →
    (∀ t : ℕ, a*(A.filter (fun i => i/S=t)).card ≤ b*S) →
    a*A.card ≤ b*(B*S) := by
  intro A S B a b sp sub cap
  let f := fun i : ℕ => i/S
  let n := (Finset.range B).sup (fun t => (A.filter (fun i => f i=t)).card)
  have h : a*n ≤ b*S := by
    by_cases k : B=0
    · simp [n,k]
    have hB : (Finset.range B).Nonempty := ⟨0,Finset.mem_range.mpr (by omega)⟩
    obtain ⟨v,_,e⟩ := Finset.exists_mem_eq_sup (Finset.range B) hB
      (fun t => (A.filter (fun i => f i=t)).card)
    unfold n
    rw [e]
    exact cap v
  have q := Finset.card_le_mul_card_image_of_maps_to (s:=A) (t:=Finset.range B) (f:=f)
    (fun i hi => Finset.mem_range.mpr ((Nat.div_lt_iff_lt_mul sp).mpr (sub i hi))) n
    (fun t ht => Finset.le_sup (f:=fun x => (A.filter (fun i => f i=x)).card) ht)
  rw [Finset.card_range] at q
  calc
    a*A.card ≤ a*(n*B) := Nat.mul_le_mul_left _ q
    _ = a*n*B := by ring
    _ ≤ b*S*B := Nat.mul_le_mul_right B h
    _ = b*(B*S) := by ring


theorem projected : ∀ (A : Finset ℕ) (a : ℕ → ℤ) (S G : ℕ) (x T c : ℝ),
    (∀ i ∈ A, (S : ℤ) ∣ a i) → (∀ i ∈ A, (G:ℤ) ∣ a i-i) →
    (∀ i ∈ A, |(a i:ℝ)-i*x-c| ≤ T) →
    ∃ z : ℕ → ℤ, (∀ i ∈ A, ∀ j ∈ A, z i = z j → (S:ℤ) ∣ (i:ℤ)-j) ∧
      (∀ i ∈ A, |(G:ℝ)*(z i : ℝ) - i*(x-1) - c| ≤ T) := by
  intro A a S G x T c ds dg err
  let z := fun i : ℕ => (a i-i)/(G:ℤ)
  have e : ∀ i ∈ A, (G:ℤ)*z i = a i-i := fun i hi => Int.mul_ediv_cancel' (dg i hi)
  refine ⟨z,?_,?_⟩
  · intro i hi j hj eq
    have w := e i hi
    rw [eq,e j hj] at w
    rw [show (i:ℤ)-j = a i-a j by omega]
    exact dvd_sub (ds i hi) (ds j hj)
  · intro i hi
    have t : (G:ℝ)*(z i : ℝ) = (a i:ℝ)-i := by exact_mod_cast e i hi
    rw [t,show (a i:ℝ)-i-i*(x-1)-c=a i-i*x-c by ring]
    exact err i hi


theorem variableCap : ∀ (A : Finset ℕ) (z : ℕ → ℤ) (S B : ℕ) (G T u c : ℝ),
    0 < S → 0 < G → 0 ≤ T → (∀ i ∈ A, i < B*S) →
    (∀ i ∈ A, ∀ j ∈ A, z i = z j → (S:ℤ) ∣ (i:ℤ)-j) →
    (∀ i ∈ A, |G*(z i : ℝ) - i*u - c| ≤ T) →
    (A.card : ℝ)*G ≤ B*(2*T+S*|u|+G) := by
  intro A z S B G T u c sp gp tp sub ds err
  let f := fun i : ℕ => i/S
  have m : ∀ i ∈ A, f i ∈ Finset.range B :=
    fun i hi => Finset.mem_range.mpr ((Nat.div_lt_iff_lt_mul sp).mpr (sub i hi))
  have k := Finset.sum_fiberwise_of_maps_to m (fun _ => G)
  calc
    (A.card:ℝ)*G = ∑ _i ∈ A, G := by simp
    _ = ∑ b ∈ Finset.range B, ∑ i ∈ A with f i = b, G := k.symm
    _ ≤ ∑ _b ∈ Finset.range B, (2*T+S*|u|+G) := by
      apply Finset.sum_le_sum
      intro b _
      simpa [f] using blockCap A z S G T u c sp gp tp ds err b
    _ = _ := by simp; ring

theorem driftCap : ∀ (A : Finset ℕ) (z : ℕ → ℤ) (H : ℕ) (G T u c : ℝ),
    0 < G → 0 ≤ T → 0 < |u| → (∀ i ∈ A, i < H) →
    (∀ i ∈ A, |G*(z i:ℝ)-i*u-c| ≤ T) →
    (A.card:ℝ)*|u| *G ≤ (2*T+|u|)*(2*T+H*|u|+G) := by
  intro A z H G T u c gp tp up sub err
  have rng : ((A.image z).card : ℝ)*G ≤ 2*T+H*|u|+G := by
    rcases A.eq_empty_or_nonempty with e|ne
    · rw [e,Finset.image_empty,Finset.card_empty,Nat.cast_zero,zero_mul]
      positivity
    obtain ⟨i,hi,j,hj,w⟩ := span A z ne
    have l := sub i hi
    have r := sub j hj
    have v : |(i:ℝ)-j| ≤ (H:ℝ) := by
      exact_mod_cast (show |(i:ℤ)-j| ≤ (H:ℤ) from abs_le.mpr (by omega))
    linarith [mul_le_mul_of_nonneg_left w gp.le, rangeGap A z G T u c H err i hi j hj v]
  have f : ∀ b : ℤ, ((A.filter (fun i => z i=b)).card : ℝ)*|u| ≤ 2*T+|u| := by
    intro b
    have e := fiber (A.filter (fun i => z i=b)) (fun i => (i:ℤ)) |u| T 0 up tp
      le_rfl (fun i _ j _ h => by exact_mod_cast (show (i:ℤ) = j from h))
    rw [add_zero] at e
    apply e
    intro i hi j hj
    obtain ⟨ai,bi⟩ := Finset.mem_filter.mp hi
    obtain ⟨aj,bj⟩ := Finset.mem_filter.mp hj
    have l := abs_le.mp (err i ai)
    have r := abs_le.mp (err j aj)
    rw [bi] at l
    rw [bj] at r
    have v : |((i:ℝ)-j)*u| ≤ 2*T := by rw [abs_le]; constructor <;> linarith
    rw [abs_mul] at v
    push_cast
    linarith [mul_le_mul_of_nonneg_right (le_abs_self ((i:ℝ)-j)) up.le]
  have q : (A.card:ℝ)*|u| ≤ ((A.image z).card:ℝ)*(2*T+|u|) := by
    have m : ∀ i ∈ A, z i ∈ A.image z := fun i hi => Finset.mem_image_of_mem z hi
    have k := Finset.sum_fiberwise_of_maps_to m (fun _ => |u|)
    calc
      (A.card:ℝ)*|u| = ∑ _i ∈ A, |u| := by simp
      _ = ∑ b ∈ A.image z, ∑ i ∈ A with z i=b, |u| := k.symm
      _ ≤ ∑ _b ∈ A.image z, (2*T+|u|) := by
        apply Finset.sum_le_sum
        intro b _
        simpa using f b
      _ = _ := by simp; ring
  linarith [mul_le_mul_of_nonneg_right q gp.le,
    mul_le_mul_of_nonneg_left rng (show 0 ≤ 2*T+|u| by positivity)]

theorem driftNumerical : ∀ (n H G d : ℝ),
    1 ≤ G → 0 < d → d ≤ 1/1000000 → 1000*G ≤ H*d →
    n*d*G ≤ (2*(G/6)+d)*(2*(G/6)+H*d+G) → 1201*n ≤ 401*H := by
  intro n H G d gp dp m h t
  have a : 2*(G/6)+d ≤ (333335/1000000)*G := by linarith
  have b : 2*(G/6)+H*d+G ≤ (10014/10000)*(H*d) := by linarith
  have y := mul_le_mul a b (show 0 ≤ 2*(G/6)+H*d+G by linarith)
    (show 0 ≤ 333335/1000000*G by linarith)
  have k : 0 < d*G := mul_pos dp (by linarith)
  apply le_of_mul_le_mul_right _ k
  linarith [mul_le_mul_of_nonneg_right h (show 0 ≤ G by linarith),sq_nonneg G]

theorem density : ∀ (A : Finset ℕ) (a : ℕ → ℤ) (S G B : ℕ) (x : ℝ),
    (S=1 ∨ (1193 ≤ S ∧ (S%6=1 ∨ S%6=5) ∧ S ≠ 1195)) → 1 ≤ G →
    |x-1| ≤ 1/1000000 → (∀ i ∈ A, i < B*S) →
    (∀ i ∈ A, (S:ℤ) ∣ a i) → (∀ i ∈ A, (G:ℤ) ∣ a i-i) →
    (∀ i ∈ A, |(a i:ℝ)-i*x| ≤ (S:ℝ)*G/6) →
    401*(B*S) < 1201*A.card → S=1 ∧ (B:ℝ)*|x-1| < 1000*G := by
  intro A a S G B x s g near sub ds dg err den
  have gp : (1:ℝ) ≤ G := by exact_mod_cast g
  obtain ⟨z,d,e⟩ := projected A a S G x ((S:ℝ)*G/6) 0 ds dg
    (fun i hi => by simpa using err i hi)
  simp only [sub_zero] at e
  rcases s with eq|⟨l,r,ex⟩
  · subst S
    simp only [Nat.mul_one, Nat.cast_one,one_mul] at den sub e
    refine ⟨rfl,?_⟩
    by_contra! neg
    have up : 0 < |x-1| := by
      by_contra! hn
      have t := mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg B : (0:ℝ) ≤ B) hn
      linarith
    have k := driftCap A z B G (G/6) (x-1) 0 (by linarith) (by positivity) up sub
      (fun i hi => by simpa using e i hi)
    have q := driftNumerical A.card B G |x-1| gp up near neg k
    have b : 1201*A.card ≤ 401*B := by exact_mod_cast q
    omega
  · have cf := pack A S B 1201 401 (by omega) sub (fun t =>
      sharpCap S _ G (x-1) l r ex gp near
        (blockCap A z S G ((S:ℝ)*G/6) (x-1) 0 (by omega) (by linarith) (by positivity) d
          (fun i hi => by simpa using e i hi) t))
    omega

theorem densityLimit : ∀ (A : ℕ → Finset ℕ) (a : ℕ → ℕ → ℤ)
    (S G K : ℕ → ℕ) (x : ℕ → ℝ) (W : ℝ),
    Filter.Tendsto x Filter.atTop (nhds W) →
    Filter.Tendsto (fun j => 100/(K j:ℝ)) Filter.atTop (nhds 0) →
    (∀ j, S j=1 ∨ (1193 ≤ S j ∧ (S j%6=1 ∨ S j%6=5) ∧ S j ≠ 1195)) →
    (∀ j, 1 ≤ G j) → (∀ j, 1 ≤ K j) → (∀ j, |x j-1| ≤ 1/1000000) →
    (∀ j, ∀ i ∈ A j, i < 10*K j*G j*S j) →
    (∀ j, ∀ i ∈ A j, (S j:ℤ) ∣ a j i) → (∀ j, ∀ i ∈ A j, (G j:ℤ) ∣ a j i-i) →
    (∀ j, ∀ i ∈ A j, |(a j i:ℝ)-i*x j| ≤ (S j:ℝ)*G j/6) →
    (∀ j, 401*(10*K j*G j*S j) < 1201*(A j).card) → (∀ j, S j=1) ∧ W=1 := by
  intro A a S G K x W tx tk s g k ne sub ds dg e den
  have q := fun j => density (A j) (a j) (S j) (G j) (10*K j*G j) (x j) (s j)
    (g j) (ne j) (sub j) (ds j) (dg j) (e j) (den j)
  refine ⟨fun j => (q j).1,?_⟩
  have h : |W-1| ≤ 0 := by
    apply le_of_tendsto_of_tendsto (tx.sub_const 1).abs tk
    filter_upwards with j
    have b := (q j).2
    push_cast at b
    have gp : (0:ℝ) < G j := by exact_mod_cast g j
    have kp : (0:ℝ) < K j := by exact_mod_cast k j
    apply (le_div_iff₀ kp).mpr
    apply le_of_mul_le_mul_right _ gp
    linarith
  exact sub_eq_zero.mp (abs_eq_zero.mp (le_antisymm h (abs_nonneg _)))

end F36
