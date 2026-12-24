module
public import PaperAudit.Local32
public section
set_option autoImplicit false
open Filter Topology
namespace F33

theorem localParity : ∀ (K : Type) [Field K] (x y U V : K),
    (1-x+y)*U = 1 → (1+x+y)*V = 1 →
    (1+y)*(U-V) = x*(U+V) := by
  intro K _ x y U V h k
  linear_combination h-k

theorem splitProjector : ∀ (K : Type) [Field K] (y w U V H : K),
    (1+y)*w = 1 →
    (1+y)*(w*(U+V)+w*(U-V))-2*H = 2*(U-H) := by
  intro K _ y w U V H h
  linear_combination 2*U*h

theorem eulerCancellation : ∀ (x y z : ℚ),
    (1+x*z)*(1-x*z+y*z^2) = 1+(y-x^2)*z^2 + x*y*z^3 := by
  intros
  ring

theorem traceRecovery : ∀ (p a U V c r s : ℚ),
    (p+1)*(U-V) = a*(U+V) →
    (p+1)*(c*(U-V)+r)-a*(c*(U+V)+s) = (p+1)*r-a*s := by
  intro p a U V c r s h
  linear_combination c*h

theorem thresholdSubstitution : ∀ (B q k L v : ℕ), B < q →
    (L = 0 → q ≤ k) → (L ≠ 0 → k ≤ B ∧ v = L) →
    (if B < k then 0 else v) = L := by
  intro B q k L v h hz hn
  by_cases e : L = 0
  · rw [ite_eq_left (lt_of_lt_of_le h (hz e)),e]
  · rw [ite_eq_right (not_lt_of_ge (hn e).1),(hn e).2]

theorem absoluteLimit : ∀ (b d : ℕ → ℝ) (R W : ℝ), R ≠ 0 →
    Filter.Tendsto b Filter.atTop (nhds (96*R*W)) → Filter.Tendsto d Filter.atTop (nhds R) →
    Filter.Tendsto (fun n => b n / (96*d n)) Filter.atTop (nhds W) := by
  intro b d R W h hb hd
  have hn : (96:ℝ)*R ≠ 0 := mul_ne_zero (by norm_num) h
  have k := hb.div (tendsto_const_nhds.mul hd) hn
  rwa [mul_div_cancel_left₀ W hn] at k

theorem perturbFour : ∀ (K : Type) [CommRing K] (a b c d e f g h : K),
    a*b*c*d-e*f*g*h = (a-e)*b*c*d+e*(b-f)*c*d+e*f*(c-g)*d+e*f*g*(d-h) := by
  intros
  ring

theorem regulatorPrecision : ∀ (v n : ℕ), 1+n ≤ v →
    4+2*n ≤ 4*v-2*n ∧ 7+2*n ≤ (4*v-2*n)+3 := by
  intros
  omega

theorem adjugateOne : ∀ p a b : ℤ,
    (1-p)*((1-p)*a + 4*p*b) - 2*p*(-2*a+2*(1-p)*b) = (1+p)^2*a := by
  intros
  ring

theorem adjugateTwo : ∀ p a b : ℤ,
    2*((1-p)*a + 4*p*b) + (1-p)*(-2*a+2*(1-p)*b) = 2*(1+p)^2*b := by
  intros
  ring

theorem commutatorCoordinate : ∀ (K : Type) [CommRing K] (a b z t : K),
    (z+t-(a-b))-(t+z-(b-a)) = -2*(a-b) := by
  intros
  ring

theorem proportionalForms : ∀ (K : Type) [Field K] (A : Type) (g f : A → K) (o : A),
    g o ≠ 0 → (∀ x, f x*g o = g x*f o) →
    ∃ c : K, ∀ x, f x = c*g x := by
  intro K _ A g f o h w
  refine ⟨f o/g o,fun x => ?_⟩
  rw [div_mul_eq_mul_div,eq_div_iff h,mul_comm (f o)]
  exact w x

theorem filterStep : ∀ (a h x : ℚ), a ≠ 1 →
    ((h+a*x)-a*(h+x))/(1-a) = h := by
  intro a h x ha
  field_simp [sub_ne_zero.mpr (Ne.symm ha)]
  ring
theorem nearestTrace : ∀ A B a b : ℤ, 0 < B →
    -B < 2*(A-a*B) → 2*(A-a*B) < B →
    -B < 2*(A-b*B) → 2*(A-b*B) < B → a=b := by
  intro A B a b hp ha ha' hb hb'
  have h : a*B = b*B := by
    rcases lt_trichotomy a b with h|h|h
    · have := mul_le_mul_of_nonneg_right (show a+1 ≤ b by omega) hp.le
      rw [add_mul,one_mul] at this
      omega
    · rw [h]
    · have := mul_le_mul_of_nonneg_right (show b+1 ≤ a by omega) hp.le
      rw [add_mul,one_mul] at this
      omega
  exact mul_right_cancel₀ (ne_of_gt hp) h

theorem gaussianStep : ∀ (x y b c : ℚ), y ≠ 1 →
    (x-1)*b = (y-1)*c →
    (x*y-1)*b/(y-1) = b + y*c := by
  intro x y b c hy h
  rw [div_eq_iff (sub_ne_zero.mpr hy)]
  linear_combination y*h

theorem cyclotomicFactor : ∀ (p a : ℤ),
    a*(a-2)-p+1 = (a-1)^2-p := by
  intros
  ring

theorem supportCriterion : ∀ (K : Type) [Field K] (p a b : K),
    (2:K) ≠ 0 → 1+p ≠ 0 →
    ((1-p)*a+4*p*b = 0 ∧ -2*a+2*(1-p)*b = 0 ↔ a=0 ∧ b=0) := by
  intro K _ p a b ht hp
  constructor
  · rintro ⟨x,y⟩
    constructor
    · apply mul_left_cancel₀ (pow_ne_zero 2 hp)
      rw [mul_zero]
      linear_combination (1-p)*x - 2*p*y
    · apply mul_left_cancel₀ (mul_ne_zero ht (pow_ne_zero 2 hp))
      rw [mul_zero]
      linear_combination 2*x + (1-p)*y
  · rintro ⟨rfl,rfl⟩
    simp
theorem globalAdjustment : ∀ (V R : Type) [AddCommGroup V] [Zero R]
    (A B : AddSubgroup V) (pair : V → V → R)
    (orth : AddSubgroup V → AddSubgroup V),
    (∀ C v, v ∈ orth C ↔ ∀ w ∈ C, pair v w = 0) →
    orth A = A → orth B = B →
    orth (A ⊔ B) = orth A ⊓ orth B →
    orth (orth (A ⊔ B)) = A ⊔ B →
    ∀ d : V, (∃ g ∈ A, d - g ∈ B) ↔
      ∀ w ∈ A, w ∈ B → pair d w = 0 := by
  intro V R _ _ A B pair orth he ha hb hs hclosed d
  have h : orth (A ⊓ B) = A ⊔ B := by
    calc
      _ = orth (orth (A ⊔ B)) := by rw [hs,ha,hb]
      _ = _ := hclosed
  have ht : (∃ g ∈ A, d - g ∈ B) ↔ d ∈ A ⊔ B := by
    rw [AddSubgroup.mem_sup]
    constructor
    · rintro ⟨g,hg,hb'⟩
      exact ⟨g,hg,d-g,hb',by abel⟩
    · rintro ⟨g,hg,b,hb',rfl⟩
      exact ⟨g,hg,by simpa using hb'⟩
  rw [ht,← h,he]
  simp only [AddSubgroup.mem_inf,and_imp]

theorem liftedKernel : ∀ (G V W : Type) [AddCommGroup G] [AddCommGroup V]
    [AddCommGroup W] (f : G →+ V) (i : V →+ W) (T : W →+ W)
    (L : AddSubgroup W) (g : G) (b : W),
    T b = i (f g) →
    (∀ x, T x = 0 ↔ ∃ y, i y = x) →
    ((∃ z ∈ L, T z = i (f g)) ↔ (∃ y, b - i y ∈ L)) := by
  intro G V W _ _ _ f i T L g b hb h
  constructor
  · rintro ⟨z,hz,hz'⟩
    obtain ⟨y,hy⟩ := (h (b-z)).mp (by rw [map_sub,hb,hz',sub_self])
    exact ⟨y,by rw [hy,sub_sub_cancel]; exact hz⟩
  · rintro ⟨y,hy⟩
    refine ⟨_,hy,?_⟩
    rw [map_sub,hb,(h (i y)).mpr ⟨y,rfl⟩,sub_zero]

theorem localNormImage : ∀ (X Y : Type) [AddCommGroup X] [AddCommGroup Y]
    (n : X →+ Y) (g : X →+ X) (d : Y →+ X) (p : ℕ),
    (∀ x, g x = x ↔ ∃ y, d y = x) →
    (∀ y, n (d y) = p • y) →
    ∀ x, (∃ a, n a = 0 ∧ g a-a = g x-x) ↔ ∃ y, p • y = n x := by
  intro X Y _ _ n g d p fixed nd x
  constructor
  · rintro ⟨a,ha,e⟩
    obtain ⟨y,hy⟩ := (fixed (x-a)).mp (by rw [map_sub]; rw [show g x = g a - a + x from sub_eq_iff_eq_add.mp e.symm]; abel)
    exact ⟨y,by rw [← nd,hy,map_sub,ha,sub_zero]⟩
  · rintro ⟨y,hy⟩
    refine ⟨x-d y,by rw [map_sub,nd,hy,sub_self],?_⟩
    rw [map_sub,(fixed (d y)).mpr ⟨y,rfl⟩]
    abel
end F33
