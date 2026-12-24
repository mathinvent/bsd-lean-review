module
public import PaperAudit.Cyclic42
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option exponentiation.threshold 6500
namespace F43

theorem signedApproximants : ∀ (A B : ℕ → ℝ) (s : ℕ → ℕ) (x y L : ℝ),
    Tendsto A atTop (𝓝 x) → Tendsto B atTop (𝓝 y) → 0 < L → y < 2*L →
    (∀ m, 1 ≤ s m) → Monotone s →
    (∀ n, ∃ m ≥ n, A m < 0 ∧ L * (s m : ℝ) < B m) →
    (∀ n, ∃ m ≥ n, 0 < A m ∧ B m < L * (s m : ℝ)) →
    x = 0 ∧ y = L ∧ ∀ m, s m = 1 := by
  intro A B s x y L hx hy hL bound pos mono heven hodd
  have triv : ∀ m, s m = 1 := by
    intro i
    obtain ⟨N,h⟩ := eventually_atTop.1 (hy.eventually (gt_mem_nhds bound))
    obtain ⟨m,hm,_,b⟩ := heven (max N i)
    have bm := b.trans (h m (le_trans (le_max_left N i) hm))
    have sm := mono (le_trans (le_max_right N i) hm)
    by_contra hs
    have hi := pos i
    have ge : (2:ℕ) ≤ s m := by omega
    have ge' : (2:ℝ) ≤ (s m : ℝ) := by exact_mod_cast ge
    linarith [mul_le_mul_of_nonneg_left ge' hL.le]
  refine ⟨le_antisymm ?_ ?_,le_antisymm ?_ ?_,triv⟩
  · by_contra! H
    obtain ⟨N,h⟩ := eventually_atTop.1 (hx.eventually (lt_mem_nhds H))
    obtain ⟨m,hm,a,_⟩ := heven N
    exact lt_asymm a (h m hm)
  · by_contra! H
    obtain ⟨N,h⟩ := eventually_atTop.1 (hx.eventually (gt_mem_nhds H))
    obtain ⟨m,hm,a,_⟩ := hodd N
    exact lt_asymm a (h m hm)
  · by_contra! H
    obtain ⟨N,h⟩ := eventually_atTop.1 (hy.eventually (lt_mem_nhds H))
    obtain ⟨m,hm,_,b⟩ := hodd N
    rw [triv m,Nat.cast_one,mul_one] at b
    exact lt_asymm b (h m hm)
  · by_contra! H
    obtain ⟨N,h⟩ := eventually_atTop.1 (hy.eventually (gt_mem_nhds H))
    obtain ⟨m,hm,_,b⟩ := heven N
    rw [triv m,Nat.cast_one,mul_one] at b
    exact lt_asymm b (h m hm)

theorem binWeight : ∀ (h b w v : ℝ),
    b ≤ h → 0 ≤ w → ((b ≤ 0 ∧ w ≤ v) ∨ (0 ≤ b ∧ v ≤ w)) →
    b*v ≤ h*w := by
  intro h b w v lo pos branch
  apply le_trans _ (mul_le_mul_of_nonneg_right lo pos)
  rcases branch with ⟨nb,wv⟩|⟨pb,vw⟩
  · exact mul_le_mul_of_nonpos_left wv nb
  · exact mul_le_mul_of_nonneg_left vw pb

theorem protectOrientation : ∀ (A x B t e M : ℝ),
    t = 1 ∨ t = -1 → e ≤ t*(A-x) → t*(A-x) ≤ M → |B-A| < e/2 →
    0 < t*(B-x) ∧ t*(B-x) < 2*M := by
  intro A x B t e M sign lo hi bound
  obtain ⟨l,u⟩ := abs_lt.mp bound
  rcases sign with h|h <;> subst t <;> constructor <;> linarith

theorem binMass : (52:ℕ)*1536000 < 80138291 := by decide

theorem interpolationBudget : (1803:ℕ)*10^1287 < 143^600 ∧
    (1803:ℕ)*32^600 < 10^910 := by decide +kernel

theorem radiusBudget : (7000:ℕ)^8*40320*3 + 56000*64 < 64*10^37 := by decide +kernel

theorem orderedCut : ∀ (d : ℝ),
    1/2 - 2*(13/44) + (1/11-d) = -d ∧
    -1/8 + (1/11-d)*(11/8) = -(11*d/8) := by
  intro d
  constructor <;> ring

end F43
