module
public import PaperAudit.Pair47
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 7000000
namespace F48

theorem witAnnihilate : ∀ (G : Type) [AddCommGroup G] (T : Finset G)
    (x : G), (∀ y ∈ T, y+x ∈ T) → T.card • x = 0 := by
  intro G _ T x stable
  classical
  have inj : Set.InjOn (fun y : G => y+x) (↑T : Set G) := by
    intro a _ b _ eq
    exact add_right_cancel eq
  have same : T.image (fun y => y+x) = T := by
    apply Finset.eq_of_subset_of_card_le
    · intro y h
      obtain ⟨z,hz,rfl⟩ := Finset.mem_image.mp h
      exact stable z hz
    · rw [Finset.card_image_of_injOn inj]
  have h := Finset.sum_image (f := fun y : G => y) inj
  rw [same] at h
  change (∑ y ∈ T, y) = ∑ y ∈ T, (y+x) at h
  rw [Finset.sum_add_distrib,Finset.sum_const] at h
  exact add_left_cancel (h.symm.trans (add_zero _).symm)

theorem witLift : ∀ (G : Type) [AddCommGroup G] (b : ℕ),
    (∀ p : ℕ, p.Prime → ∀ x : G, (b*p) • x = 0 → b • x = 0) →
    ∀ n : ℕ, 0 < n → ∀ x : G, (b*n) • x = 0 → b • x = 0 := by
  intro G _ b step n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro hn x h
    by_cases he : n=1
    · simpa [he] using h
    obtain ⟨p,hp,hd⟩ := Nat.exists_prime_and_dvd he
    obtain ⟨m,rfl⟩ := hd
    have hm : 0 < m := Nat.pos_of_ne_zero (by intro h0; simp [h0] at hn)
    have lt : m < p*m := by nlinarith [hp.two_le]
    apply ih m lt hm x
    rw [mul_smul]
    apply step p hp (m • x)
    rw [← mul_smul, Nat.mul_assoc]
    exact h

theorem witRank : ∀ (b p r s c : ℕ), 0 < b → 1 < p → s ≤ r → 0 < c →
    (b*p)^r*c = (b*p)^s*b → r=s ∧ c=b := by
  intro b p r s c hb hp hsr hc H
  have ht : b < b*p := by nlinarith
  have hpos : 0 < b*p := by omega
  have rs : r=s := by
    by_contra hn
    have lo : (b*p)^s*b < (b*p)^(s+1) := by
      rw [pow_succ]
      exact Nat.mul_lt_mul_of_pos_left ht (pow_pos hpos s)
    have hi : (b*p)^(s+1) ≤ (b*p)^r := Nat.pow_le_pow_right hpos (by omega)
    have hc' : (b*p)^r ≤ (b*p)^r*c := Nat.le_mul_of_pos_right _ hc
    omega
  subst r
  exact ⟨rfl,Nat.eq_of_mul_eq_mul_left (pow_pos hpos s) H⟩

theorem witKernels : ∀ (G : Type) [AddCommGroup G] (A : ℕ → Finset G)
    (r s b : ℕ), 0 < b → s ≤ r →
    (∀ n : ℕ, 0 < n → ∀ g : G, g ∈ A n ↔ n • g = 0) →
    (∀ g : G, ∃ n : ℕ, 0 < n ∧ n • g = 0) →
    ((∀ p : ℕ, p.Prime → (b*p)^r*(A (b*p)).card = (b*p)^s*b) ↔
     r=s ∧ ∃ T : Finset G, (∀ g, g ∈ T) ∧ T.card=b) := by
  intro G _ A r s b hb hs spec tor
  constructor
  · intro checks
    have facts : ∀ p : ℕ, p.Prime → r=s ∧ (A (b*p)).card=b := by
      intro p hp
      have zero : (0:G) ∈ A (b*p) := (spec _ (Nat.mul_pos hb hp.pos) _).mpr (smul_zero _)
      exact witRank b p r s _ hb hp.one_lt hs (Finset.card_pos.mpr ⟨0,zero⟩) (checks p hp)
    have peel : ∀ p : ℕ, p.Prime → ∀ x : G, (b*p) • x = 0 → b • x = 0 := by
      intro p hp x hx
      have sz := (facts p hp).2
      have h := witAnnihilate G (A (b*p)) x (by
        intro y hy
        have sp := spec (b*p) (Nat.mul_pos hb hp.pos)
        rw [sp,smul_add,(sp y).mp hy,hx,add_zero])
      rwa [sz] at h
    obtain ⟨hr,ht⟩ := facts 2 Nat.prime_two
    refine ⟨hr,A (b*2),?_,ht⟩
    intro g
    obtain ⟨n,hn,hg⟩ := tor g
    have hz : b • g = 0 := witLift G b peel n hn g (by rw [mul_smul,hg,smul_zero])
    rw [spec _ (by omega : 0 < b*2), Nat.mul_comm, mul_smul,hz,smul_zero]
  · rintro ⟨rfl,T,allT,sz⟩ p hp
    have eq : A (b*p) = T := by
      ext x
      have kill := witAnnihilate G T x (fun y _ => allT (y+x))
      rw [sz] at kill
      simp only [spec _ (Nat.mul_pos hb hp.pos), allT, iff_true]
      rw [Nat.mul_comm,mul_smul,kill,smul_zero]
    rw [eq,sz]

theorem witIntervals : ∀ (t : ℝ) (u : ℕ → ℝ) (w : ℕ → ℝ), (∀ n, 0 < w n) →
    (∀ e : ℝ, 0 < e → ∃ n, 2*w n < e) → (∀ n, |u n - t| ≤ w n) →
    ((∀ n, |u n| ≤ w n) ↔ t=0) := by
  intro t u w _ small close
  constructor
  · intro h
    by_contra ne
    obtain ⟨n,hn⟩ := small |t| (abs_pos.mpr ne)
    have ha : |t| ≤ |u n| + |u n-t| := by
      simpa using (abs_sub_le (0:ℝ) (u n) t)
    linarith [h n,close n]
  · intro h n
    simpa [h] using close n


theorem witRound : ∀ (u : ℝ) (b c : ℕ), |u-b| ≤ 1/4 → |u-c| ≤ 1/4 → b=c := by
  intro u b c h k
  have x := abs_le.mp h
  have y := abs_le.mp k
  by_contra he
  rcases Nat.lt_or_gt_of_ne he with lo | hi
  · have a : (b:ℝ)+1 ≤ c := by exact_mod_cast lo
    linarith
  · have a : (c:ℝ)+1 ≤ b := by exact_mod_cast hi
    linarith

theorem witFull : ∀ (G : Type) [AddCommGroup G] (A : ℕ → Finset G)
    (r s b : ℕ) (c : ℕ → ℝ) (L H u : ℝ), s ≤ r → 0 < H →
    (∀ n : ℕ, 0 < n → ∀ g : G, g ∈ A n ↔ n • g = 0) →
    (∀ g : G, ∃ n : ℕ, 0 < n ∧ n • g = 0) →
    |u-c s/H| ≤ 1/4 → |u-b| ≤ 1/2 →
    (∀ d : ℕ, 0 < d → c r = L*d → r=s ∧ H=L) →
    (∀ d : ℕ, 0 < d → r=s → c s = H*d → H=L) →
    (((∀ i, i<s → c i=0) ∧ c s=H*b ∧ 0 < b ∧
       ∀ p : ℕ, p.Prime → (b*p)^r*(A (b*p)).card=(b*p)^s*b) ↔
     (∀ i, i<r → c i=0) ∧
       ∃ T : Finset G, (∀ g, g ∈ T) ∧ c r=L*T.card) := by
  intro G _ A r s b c L H u hs pos spec tor approx near short cert
  constructor
  · rintro ⟨hz,hc,hb,checks⟩
    obtain ⟨eq,T,allG,hT⟩ := (witKernels G A r s b hb hs spec tor).mp checks
    exact ⟨by rwa [eq],T,allG,by rw [eq,hc,hT,cert b hb eq hc]⟩
  · rintro ⟨hz,T,allG,hc⟩
    have ht := Finset.card_pos.mpr (show T.Nonempty from ⟨0,allG 0⟩)
    obtain ⟨eq,idH⟩ := short T.card ht hc
    have val : c s/H = (T.card:ℝ) := by
      rw [← eq,hc,← idH,mul_comm,mul_div_cancel_right₀ _ pos.ne']
    rw [val] at approx
    have ib : b=T.card := by
      have x := abs_le.mp approx
      have y := abs_le.mp near
      by_contra h
      rcases Nat.lt_or_gt_of_ne h with lo | hi
      · have j : (b:ℝ)+1 ≤ T.card := by exact_mod_cast lo
        linarith
      · have j : (T.card:ℝ)+1 ≤ b := by exact_mod_cast hi
        linarith
    have hb : 0 < b := by rwa [ib]
    exact ⟨by rwa [← eq],by rw [← eq,idH,hc,ib],hb,
      (witKernels G A r s b hb hs spec tor).mpr ⟨eq,T,allG,ib.symm⟩⟩

end F48
