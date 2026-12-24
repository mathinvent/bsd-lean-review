module
public import PaperAudit.Recover38
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 2000000
namespace F38

@[expose] def cost (S : ℕ → ℕ) (n : ℕ) :=
  max (Nat.factorial n ^ 2) (S (Nat.factorial n) ^ 2)

@[expose] def indices (S : ℕ → ℕ) (j : ℕ) :=
  (Finset.range (j+1)).filter (fun n => F38.cost S n ≤ j)

@[expose] def level (S : ℕ → ℕ) (j : ℕ) := (F38.indices S j).sup id

theorem admitted : ∀ (S : ℕ → ℕ) (i j : ℕ), i ≤ j → F38.cost S i ≤ j →
    i ≤ F38.level S j := by
  intro S i j a b
  have h : i ∈ indices S j := Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega),b⟩
  exact Finset.le_sup (f := id) h

theorem nested : ∀ (S : ℕ → ℕ) (i j : ℕ), i ≤ j → F38.level S i ≤ F38.level S j ∧
    Nat.factorial (F38.level S i) ∣ Nat.factorial (F38.level S j) := by
  intro S i j h
  have l : level S i ≤ level S j := by
    apply Finset.sup_le
    intro k hk
    obtain ⟨a,b⟩ := Finset.mem_filter.mp hk
    exact admitted S k j ((Nat.le_of_lt_succ (Finset.mem_range.mp a)).trans h) (b.trans h)
  exact ⟨l,Nat.factorial_dvd_factorial l⟩

theorem cofinalLevels : ∀ (S : ℕ → ℕ) (n : ℕ), 0 < n →
    ∀ᶠ j in atTop, n ∣ Nat.factorial (F38.level S j) := by
  intro S n h
  filter_upwards [eventually_ge_atTop n, eventually_ge_atTop (cost S n)] with j a b
  exact Nat.dvd_factorial h (admitted S n j a b)

theorem costBound : ∀ (S : ℕ → ℕ) (j : ℕ), S 1=1 → 0 < j →
    F38.cost S (F38.level S j) ≤ j := by
  intro S j h z
  have w : (indices S j).Nonempty :=
    ⟨0,by simp [indices,cost,h,Nat.one_le_iff_ne_zero.mpr z.ne']⟩
  obtain ⟨n,hn,e⟩ := Finset.exists_mem_eq_sup (indices S j) w id
  unfold level
  rw [e]
  exact (Finset.mem_filter.mp hn).2

theorem levelSize : ∀ (S A : ℕ → ℕ), S 1=1 → (∀ n, A n ≤ S n) →
    ∀ᶠ j in atTop, (A (Nat.factorial (F38.level S j)):ℝ) ≤ Real.sqrt j := by
  intro S A h l
  filter_upwards [eventually_gt_atTop 0] with j p
  have b := (max_le_iff.mp (costBound S j h p)).2
  have v := (Nat.pow_le_pow_left (l (Nat.factorial (level S j))) 2).trans b
  exact Real.le_sqrt_of_sq_le (by exact_mod_cast v)

theorem chordPair : ∀ (x y D : ℝ),
    (x^3-D*x+y^3-D*y-(x+y)*(x-y)^2)^2 - 4*(x^3-D*x)*(y^3-D*y)
      = (x-y)^2*(x*y+D)^2 := by
  intro x y D
  ring

theorem residuePair : ∀ (a b d : ℤ), (a+b*d)^2-a^2 = d*(2*a*b+b^2*d) := by
  intro a b d
  ring

end F38
