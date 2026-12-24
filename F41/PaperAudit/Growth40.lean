module
public import PaperAudit.Sparse39
public import PaperAudit.Limits39
public section
set_option autoImplicit false
set_option maxHeartbeats 4000000
namespace F40

theorem liftFactor : ∀ x : ℤ, (x-1)^6 - (1+x+x^2+x^3+x^4+x^5+x^6) =
    7*(-x^5+2*x^4-3*x^3+2*x^2-x) := by
  intro x
  ring

theorem strictLift : ∀ n w : ℕ, 0 < n → w < 6*n →
    42*n+w < 49*n-1 ∧ 42*n+w < 294*n := by
  intros
  omega

theorem twoStep : ∀ x c w : ℤ, 8*w=x+c → 8*(w+6*x)=49*x+c := by
  intros
  omega

theorem oddGrowth : ∀ (x w v : ℤ), 8*w=x+31 → 8*v=x-1 →
    8*(w-4)=x-1 ∧ 8*(w+2*v-4)=3*x-3 := by
  intros
  omega

theorem evenGrowth : ∀ (x w v : ℤ), 8*w=x+25 → 8*v=x+1 →
    8*(w-4)=x-7 ∧ 8*(w+2*v-4)=3*x-5 := by
  intros
  omega

theorem lengthInd : ∀ x t b : ℕ, 16*t + 7 ≤ x → 8*b ≤ 3*x →
    16*(t+b)+7 ≤ 7*x := by
  intros
  omega

theorem lengthDrop : ∀ n t : ℕ, 16*t + 7 ≤ 49*n → t < 6*n := by
  intros
  omega

theorem transferSeven : ∀ (A B : Type) [AddCommGroup A] [AddCommGroup B]
    (R : B →+ A) (C : A →+ B) (U : A ≃+ A),
    Function.Injective R → Function.Surjective C → (∀ x, R (C x) = (7:ℕ) • U x) →
    (∀ x,C x=0 ↔ (7:ℕ) • x=0) ∧ (∀ x,(∃ y, R y=x) ↔ ∃ y, (7:ℕ) • y=x) := by
  intro A B _ _ R C U hi hs h
  constructor
  · intro x
    rw [← hi.eq_iff, map_zero, h, ← map_nsmul]
    constructor
    · intro hx
      exact U.injective (hx.trans (map_zero U).symm)
    · intro hx
      rw [hx, map_zero]
  · intro x
    constructor
    · rintro ⟨y,rfl⟩
      obtain ⟨z,rfl⟩ := hs y
      exact ⟨U z, (h z).symm⟩
    · rintro ⟨y,rfl⟩
      obtain ⟨z,rfl⟩ := U.surjective y
      exact ⟨C z, h z⟩

theorem thirdLevel : 8*2=3*7-5 ∧ 8*18=3*49-3 ∧ 18-2=16 ∧ 8*6=49-1 := by
  decide +kernel

theorem classConstant : (2:ℚ)/1782+408/1680 < 1/4 ∧
    (0.51:ℚ)*21.34-1.02*1.83+0.65+0.25 < 9.95 := by
  norm_num

theorem tightBound : ∀ (a n l : ℝ), 7.48 ≤ l → 0 < n →
    2*a*l ≤ n*(0.51*l+9.95) → 40*a < 37*n := by
  intro a n l h k t
  by_contra! i
  nlinarith [mul_nonneg k.le (sub_nonneg.mpr h),
    mul_nonneg (sub_nonneg.mpr i) (show 0 ≤ l by linarith)]

end F40
