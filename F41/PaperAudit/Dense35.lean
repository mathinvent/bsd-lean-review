module
public import PaperAudit.Stability34
public section
open Filter Topology
set_option autoImplicit false
namespace F35

theorem overlap : ∀ (S : Finset ℕ) (H h : ℕ),
    (∀ x ∈ S, x < H) → H + h < 2*S.card →
    ∃ x ∈ S, x+h ∈ S := by
  intro S H h sub size
  let T := S.image (fun x => x+h)
  have ct : T.card = S.card := Finset.card_image_of_injective S
    (fun _ _ e => Nat.add_right_cancel e)
  have u : S ∪ T ⊆ Finset.range (H+h) := by
    intro x hx
    rw [Finset.mem_range]
    rcases Finset.mem_union.mp hx with a|b
    · exact lt_of_lt_of_le (sub x a) (Nat.le_add_right _ _)
    · obtain ⟨y,hy,rfl⟩ := Finset.mem_image.mp b
      exact Nat.add_lt_add_right (sub y hy) h
  have v := Finset.card_le_card u
  rw [Finset.card_range] at v
  have c := Finset.card_union_add_card_inter S T
  have i : 0 < (S ∩ T).card := by omega
  obtain ⟨x,hx⟩ := Finset.card_pos.mp i
  obtain ⟨a,b⟩ := Finset.mem_inter.mp hx
  obtain ⟨y,hy,rfl⟩ := Finset.mem_image.mp b
  exact ⟨y,hy,a⟩

theorem translatedLift : ∀ (S : Finset ℕ) (H h : ℕ) (M r : ℤ)
    (x : ℝ) (a : ℕ → ℤ), (∀ i ∈ S, i < H) → H+h < 2*S.card →
    (∀ i ∈ S, M ∣ a i - i*r) →
    (∀ i ∈ S, |(a i : ℝ)-i*x| < (M : ℝ)/6) →
    ∃ b : ℤ, M ∣ b - h*r ∧ |(b : ℝ)-h*x| < (M : ℝ)/3 := by
  intro S H h M r x a sub size cong err
  obtain ⟨i,hi,hj⟩ := overlap S H h sub size
  refine ⟨a (i+h)-a i,?_,?_⟩
  · have v := dvd_sub (cong (i+h) hj) (cong i hi)
    push_cast at v
    convert v using 1
    ring
  · have u := abs_lt.mp (err i hi)
    have v := abs_lt.mp (err (i+h) hj)
    push_cast at v ⊢
    rw [abs_lt]
    constructor <;> linarith

theorem noCarry : ∀ (M a b c : ℤ) (x y : ℝ),
    0 < M → M ∣ a-b-c →
    |(a : ℝ)-(x+y)| < (M : ℝ)/3 →
    |(b : ℝ)-x| < (M : ℝ)/3 →
    |(c : ℝ)-y| < (M : ℝ)/3 → a=b+c := by
  intro M a b c x y hp hd u v w
  have t : |((a-b-c : ℤ) : ℝ)| < (M : ℝ) := by
    push_cast
    simp only [abs_lt] at *
    constructor <;> linarith
  have ht : |a-b-c| < M := by exact_mod_cast t
  have z := F34.rigidDifference _ _ hp hd ht
  omega

theorem progression : ∀ (M r : ℤ) (x : ℝ) (K : ℕ),
    0 < M → 1 ≤ K →
    (∀ h : ℕ, h ≤ K → ∃ b : ℤ, M ∣ b - h*r ∧ |(b : ℝ)-h*x| < (M : ℝ)/3) →
    ∃ b : ℤ, M ∣ b-r ∧ ∀ h : ℕ, h ≤ K →
      |(h : ℝ)*((b : ℝ)-x)| < (M : ℝ)/3 := by
  intro M r x K hp hk lift
  obtain ⟨b,hb,eb⟩ := lift 1 hk
  simp only [Nat.cast_one, one_mul] at hb eb
  refine ⟨b,hb,?_⟩
  intro h hh
  induction h with
  | zero =>
    simp only [Nat.cast_zero,zero_mul,abs_zero]
    positivity
  | succ h ih =>
    obtain ⟨a,ha,ea⟩ := lift (h+1) hh
    have e : M ∣ a - (h : ℤ)*b - b := by
      have q := dvd_sub ha (dvd_mul_of_dvd_right hb ((h : ℤ)+1))
      push_cast at q
      convert q using 1
      ring
    have z := ih (by omega)
    rw [mul_sub] at z
    push_cast at ea
    have q := noCarry M a (h*b) b (h*x) x hp e
      (by rw [add_mul,one_mul] at ea; exact ea) (by push_cast; exact z) eb
    rw [q] at ea
    push_cast at ea ⊢
    rw [show ((h:ℝ)+1)*(b-x) = h*(b:ℝ)+b-((h:ℝ)+1)*x by ring]
    exact ea

theorem denseBlock : ∀ (M H K : ℕ) (S : Finset ℕ) (r : ℤ) (x : ℝ)
    (a : ℕ → ℤ), 1 ≤ M → 1 ≤ K → (∀ i ∈ S, i < H) →
    H+K*M < 2*S.card → (∀ i ∈ S, (M : ℤ) ∣ a i - i*r) →
    (∀ i ∈ S, |(a i : ℝ)-i*x| < (M : ℝ)/6) →
    |x-1| < 1/2 → (M : ℤ) ∣ 1-r ∧ |x-1| < 1/(3*(K:ℝ)) := by
  intro M H K S r x a mp kp sub size cong err near
  have pos : 0 < (M : ℤ) := by omega
  have hk : 1 ≤ K*M := Nat.mul_pos kp mp
  obtain ⟨b,hb,eb⟩ := progression M r x (K*M) pos hk
    (fun h hh => translatedLift S H h M r x a sub (by omega) cong err)
  have e := eb (K*M) le_rfl
  rw [abs_mul,abs_of_nonneg (Nat.cast_nonneg _)] at e
  push_cast at e
  have pm : 0 < (M : ℝ) := by positivity
  have pk : 1 ≤ (K : ℝ) := by exact_mod_cast kp
  have u : |(b:ℝ)-x| < 1/(3*(K:ℝ)) := by
    apply (lt_div_iff₀ (by linarith : 0 < 3*(K:ℝ))).mpr
    apply lt_of_mul_lt_mul_left _ pm.le
    linarith
  have v : |(b:ℝ)-x| < 1/3 := lt_of_lt_of_le u (by
    apply one_div_le_one_div_of_le (by norm_num)
    linarith)
  have w : |(b:ℝ)-1| < 1 := by linarith [abs_sub_le (b:ℝ) x 1]
  have w' : |b-1| < (1:ℤ) := by exact_mod_cast w
  have eq : b = 1 := by have := abs_lt.mp w'; omega
  rw [eq] at hb u
  rw [abs_sub_comm]
  exact ⟨hb,by simpa using u⟩

theorem blockLimit : ∀ (M H K : ℕ → ℕ) (S : ℕ → Finset ℕ)
    (r : ℕ → ℤ) (x : ℕ → ℝ) (a : ℕ → ℕ → ℤ) (W : ℝ),
    Filter.Tendsto x Filter.atTop (nhds W) →
    Filter.Tendsto (fun j => 1/(3*(K j:ℝ))) Filter.atTop (nhds 0) →
    (∀ j, 1 ≤ M j) → (∀ j, 1 ≤ K j) →
    (∀ j, ∀ i ∈ S j, i < H j) → (∀ j, H j+K j*M j < 2*(S j).card) →
    (∀ j, ∀ i ∈ S j, (M j : ℤ) ∣ a j i - i*r j) →
    (∀ j, ∀ i ∈ S j, |(a j i : ℝ)-i*x j| < (M j : ℝ)/6) →
    (∀ j, |x j-1| < 1/2) →
    (∀ j, (M j : ℤ) ∣ 1-r j) ∧ W = 1 := by
  intro M H K S r x a W hx he mp kp sub size cong err near
  have c := fun j => denseBlock (M j) (H j) (K j) (S j) (r j) (x j) (a j)
    (mp j) (kp j) (sub j) (size j) (cong j) (err j) (near j)
  refine ⟨fun j => (c j).1,?_⟩
  have e : |W-1| ≤ 0 :=
    le_of_tendsto_of_tendsto (hx.sub_const 1).abs he (Filter.Eventually.of_forall
      (fun j => (c j).2.le))
  exact sub_eq_zero.mp (abs_eq_zero.mp (le_antisymm e (abs_nonneg _)))

end F35
