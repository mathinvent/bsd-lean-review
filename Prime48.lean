module
public import PaperAudit.Witness48
public import Mathlib.GroupTheory.Perm.Cycle.Type
public section
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace F48

theorem ppSupport : ∀ (G : Type) [AddCommGroup G] (A : ℕ → Finset G)
    (n p : ℕ), 0 < n → p.Prime →
    (∀ m : ℕ, 0 < m → ∀ g : G, g ∈ A m ↔ m • g = 0) →
    p ∣ (A n).card → p ∣ n := by
  intro G _ A n p hn hp spec dv
  let H : AddSubgroup G := (nsmulAddMonoidHom n).ker
  have he : ∀ g : G, g ∈ A n ↔ g ∈ (H : Set G) := spec n hn
  let : Fintype H := Fintype.ofFinset (A n) he
  let : Fact p.Prime := ⟨hp⟩
  have eq : Fintype.card H = (A n).card := Fintype.card_ofFinset (A n) he
  obtain ⟨x,hx⟩ := exists_prime_addOrderOf_dvd_card (G := H) p (eq.symm ▸ dv)
  rw [← hx]
  apply addOrderOf_dvd_iff_nsmul_eq_zero.mpr
  apply Subtype.ext
  exact (show n • (x : G) = 0 from x.property)

theorem ppSplit : ∀ (G : Type) [AddCommGroup G] (A : ℕ → Finset G)
    (m n : ℕ), 0 < m → 0 < n → m.Coprime n →
    (∀ k : ℕ, 0 < k → ∀ g : G, g ∈ A k ↔ k • g = 0) →
    (A (m*n)).card = (A m).card * (A n).card := by
  intro G _ A m n hm hn cop spec
  have bez : ∀ x : G, n.gcdA m • (n • x) + n.gcdB m • (m • x) = x := by
    intro x
    have h := Nat.gcd_eq_gcd_ab n m
    rw [cop.symm.gcd_eq_one, Nat.cast_one, mul_comm (n : ℤ), mul_comm (m : ℤ)] at h
    have t := congrArg (fun a : ℤ => a • x) h
    simpa only [one_smul, add_smul, mul_smul, natCast_zsmul] using t.symm
  have kill : ∀ a b : ℕ, ∀ x : G, a • x = 0 → (a*b) • x = 0 := by
    intro a b x e
    rw [mul_comm,mul_smul,e,smul_zero]
  rw [← Finset.card_product]
  symm
  apply Finset.card_bij (fun z _ => z.1 + z.2)
  · intro z hz
    obtain ⟨h,k⟩ := Finset.mem_product.mp hz
    rw [spec _ (Nat.mul_pos hm hn),smul_add,kill m n _ ((spec m hm _).mp h),
      mul_comm,kill n m _ ((spec n hn _).mp k),zero_add]
  · intro a ha b hb eq
    obtain ⟨a1,a2⟩ := Finset.mem_product.mp ha
    obtain ⟨b1,b2⟩ := Finset.mem_product.mp hb
    have h : n • a.1 = n • b.1 := by
      have t := congrArg (fun x : G => n • x) eq
      simpa only [smul_add,(spec n hn _).mp a2,(spec n hn _).mp b2,add_zero] using t
    have u : a.1 = b.1 := by
      have t := bez a.1
      rw [h,(spec m hm _).mp a1,← (spec m hm _).mp b1] at t
      exact t.symm.trans (bez _)
    rw [u] at eq
    exact Prod.ext u (add_left_cancel eq)
  · intro x hx
    have k := (spec _ (Nat.mul_pos hm hn) _).mp hx
    refine ⟨(n.gcdA m • (n • x),n.gcdB m • (m • x)),Finset.mem_product.mpr ⟨?_,?_⟩,bez x⟩
    · change n.gcdA m • (n • x) ∈ A m
      rw [spec m hm, smul_comm, ← mul_smul, k, smul_zero]
    · change n.gcdB m • (m • x) ∈ A n
      rw [spec n hn, smul_comm, ← mul_smul, mul_comm, k, smul_zero]

theorem ppLayer : ∀ (G : Type) [AddCommGroup G] (A : ℕ → Finset G)
    (n p : ℕ), 0 < n → p.Prime →
    (∀ k : ℕ, 0 < k → ∀ g : G, g ∈ A k ↔ k • g = 0) →
    (A (p ^ n.factorization p)).card = p ^ (A n).card.factorization p := by
  intro G _ A n p hn hp spec
  have pos : ∀ a : ℕ, 0 < a → (A a).card ≠ 0 := by
    intro a ha
    exact (Finset.card_pos.mpr ⟨0,(spec _ ha 0).mpr (smul_zero a)⟩).ne'
  let m := p ^ n.factorization p
  let t := n / m
  have mt : m*t = n := Nat.ordProj_mul_ordCompl_eq_self n p
  have hm : 0 < m := pow_pos hp.pos _
  have ht : 0 < t := by
    apply Nat.pos_of_ne_zero
    intro he
    rw [he,mul_zero] at mt
    exact hn.ne' mt.symm
  have co : p.Coprime t := Nat.coprime_ordCompl hp hn.ne'
  have eq := ppSplit G A m t hm ht (co.pow_left _) spec
  rw [mt] at eq
  apply Nat.eq_of_factorization_eq (pos m hm) (pow_pos hp.pos _).ne'
  intro q
  rw [hp.factorization_pow]
  by_cases he : p=q
  · subst q
    have nd : ¬p ∣ (A t).card := fun h => (hp.coprime_iff_not_dvd.mp co) (ppSupport G A t p ht hp spec h)
    rw [Finsupp.single_eq_same,eq,Nat.factorization_mul (pos m hm) (pos t ht),
      add_apply,Nat.factorization_eq_zero_of_not_dvd nd,add_zero]
  · rw [Finsupp.single_eq_of_ne (Ne.symm he)]
    by_cases hq : q.Prime
    · apply Nat.factorization_eq_zero_of_not_dvd
      intro d
      exact he (hq.dvd_of_dvd_pow (ppSupport G A m q hm hq spec d) |>
        (Nat.prime_dvd_prime_iff_eq hq hp).mp |>.symm)
    · exact Nat.factorization_eq_zero_of_not_prime _ hq

theorem ppTests : ∀ (G : Type) [AddCommGroup G] (A : ℕ → Finset G)
    (r s b : ℕ), 0 < b → s ≤ r →
    (∀ n : ℕ, 0 < n → ∀ g : G, g ∈ A n ↔ n • g = 0) →
    (∀ g : G, ∃ n : ℕ, 0 < n ∧ n • g = 0) →
    ((∀ p : ℕ, p.Prime →
       (p ^ (b.factorization p + 1))^r * (A (p ^ (b.factorization p + 1))).card =
         p ^ ((b.factorization p + 1)*s + b.factorization p)) ↔
     r=s ∧ ∃ T : Finset G, (∀ g, g ∈ T) ∧ T.card=b) := by
  intro G _ A r s b hb hs spec tor
  have pos : ∀ a : ℕ, 0 < a → 0 < (A a).card := by
    intro a ha
    exact Finset.card_pos.mpr ⟨0,(spec _ ha 0).mpr (smul_zero a)⟩
  rw [← witKernels G A r s b hb hs spec tor]
  have expo : ∀ (p : ℕ), p.Prime → (b*p).factorization p = b.factorization p + 1 := by
    intro p hp
    rw [Nat.factorization_mul hb.ne' hp.ne_zero,add_apply,hp.factorization,
      Finsupp.single_eq_same]
  constructor
  · intro tests
    have facts : ∀ p : ℕ, p.Prime → r=s ∧
        (A (p ^ (b.factorization p+1))).card = p ^ b.factorization p := by
      intro p hp
      have eq := tests p hp
      rw [pow_add p (_*s), pow_mul,pow_succ] at eq
      exact witRank _ _ _ _ _ (pow_pos hp.pos _) hp.one_lt hs
        (pos _ (Nat.mul_pos (pow_pos hp.pos _) hp.pos)) eq
    intro p hp
    have hz := Nat.mul_pos hb hp.pos
    have sz : (A (b*p)).card = b := by
      apply Nat.eq_of_factorization_eq (pos _ hz).ne' hb.ne'
      intro q
      by_cases hq : q.Prime
      · have lay := ppLayer G A (b*p) q hz hq spec
        apply Nat.pow_right_injective hq.one_lt
        change q ^ (A (b*p)).card.factorization q = q ^ b.factorization q
        rw [← lay]
        by_cases eq : p = q
        · subst q
          rw [expo p hp,(facts p hp).2]
        · have dv : ¬q ∣ p := fun d => eq ((Nat.prime_dvd_prime_iff_eq hq hp).mp d).symm
          rw [Nat.factorization_mul hb.ne' hp.ne_zero,add_apply,
            Nat.factorization_eq_zero_of_not_dvd dv, add_zero]
          have same : A (q ^ b.factorization q) = A (q ^ (b.factorization q + 1)) := by
            ext g
            rw [spec _ (pow_pos hq.pos _)]
            constructor
            · intro h
              rw [spec _ (pow_pos hq.pos _),pow_succ,mul_comm,mul_smul,h,smul_zero]
            · intro hg
              have van := witAnnihilate G (A (q ^ (b.factorization q + 1))) g (by
                intro y hy
                have sp := spec (q ^ (b.factorization q + 1)) (pow_pos hq.pos _)
                rw [sp,smul_add,(sp _).mp hy,(sp _).mp hg,zero_add])
              rwa [(facts q hq).2] at van
          rw [same,(facts q hq).2]
      · rw [Nat.factorization_eq_zero_of_not_prime _ hq,Nat.factorization_eq_zero_of_not_prime _ hq]
    rw [sz,(facts p hp).1]
  · intro tests p hp
    have hz := Nat.mul_pos hb hp.pos
    obtain ⟨eq,sz⟩ := witRank _ _ _ _ _ hb hp.one_lt hs (pos _ hz) (tests p hp)
    have lay := ppLayer G A (b*p) p hz hp spec
    rw [sz,expo p hp] at lay
    rw [eq,lay, pow_add p (_*s), pow_mul]

end F48
