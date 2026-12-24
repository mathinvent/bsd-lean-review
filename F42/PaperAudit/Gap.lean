module
public import PaperAudit.Relative
public section
set_option autoImplicit false
namespace F30

theorem gapBudget : 132*(2:ℕ)^1400 < 5905*10^420 ∧ 5905*(10:ℕ)^420 < 132*2^1401 ∧
    11*(2:ℕ)^1404 < 5905*10^420 ∧ 5905*(10:ℕ)^420 < 11*2^1405 := by
  decide +kernel

theorem gapWindow : ∀ K h δ ε : ℝ, 200 ≤ K → ε = 1/(8*(K+2)) →
    h < 132/(59050*K) → |δ| < 11/(59050*K) →
    h < ε/50 ∧ |δ| < ε/500 ∧ ε < 1/1000 := by
  intro K h δ ε hK he hx hy
  subst ε
  have hp : 0 < K := by linarith
  refine ⟨hx.trans ?_, hy.trans ?_, ?_⟩ <;> field_simp <;> linarith

theorem gapSlope : ∀ x y m a b ε : ℝ,
    |x*m^2+y*m-a| ≤ ε → |x*(m+1)^2+y*(m+1)-b| ≤ ε →
    |(2*m+1)*x+y-(b-a)| ≤ 2*ε := by
  intro x y m a b ε h₀ h₁
  obtain ⟨hl,hu⟩ := abs_le.mp h₀
  obtain ⟨kl,ku⟩ := abs_le.mp h₁
  apply abs_le.mpr
  constructor <;> linarith

theorem gapFlank : ∀ ε h D V N : ℝ, 0 < ε → 0 < h →
    h*D ≤ ε → V ≤ 2*ε*D → (N-1)*(ε/2) ≤ 2*ε →
    V ≤ 2*ε^2/h ∧ N ≤ 5 := by
  intro ε h D V N he hh hd hv hn
  constructor
  · apply (le_div_iff₀ hh).mpr
    linarith [mul_le_mul_of_nonneg_right hv hh.le,
      mul_le_mul_of_nonneg_left hd he.le]
  · apply le_of_mul_le_mul_right _ he
    linarith

theorem gapDensity : ∀ ε h : ℝ, 0 < h → h ≤ ε/50 → ε ≤ 1/1000 →
    2*h*(1+ε/(2*h)+10*(1+2*ε+2*ε^2/h)) =
      ε+22*h+40*h*ε+40*ε^2 ∧
    ε+22*h+40*h*ε+40*ε^2 < 3*ε/2 := by
  intro ε h hh hx he
  have hp : 0 < ε := by linarith
  constructor
  · field_simp; ring
  · linarith [mul_le_mul_of_nonneg_right he hh.le,
      mul_le_mul_of_nonneg_right he hp.le]

theorem gapLinearPair : ∀ (a b : ℤ) (m δ ε : ℝ), 2*ε+|δ| < 1 →
    |m*δ-a| ≤ ε → |(m+1)*δ-b| ≤ ε → a=b := by
  intro a b m δ ε h ha hb
  obtain ⟨hl,hu⟩ := abs_le.mp ha
  obtain ⟨kl,ku⟩ := abs_le.mp hb
  apply sub_eq_zero.mp
  apply F26.tinyInt <;> push_cast <;> linarith [le_abs_self δ, neg_le_abs δ]

theorem gapGrid : ∀ ε q l A : ℝ, 0 < q → 0 ≤ ε → 1 ≤ A →
    l ≤ q*ε → q*ε < l+1 →
    2*ε-2*(A/q) ≤ max 0 (2*l+1-A)/q ∧
    max 0 (2*l+1-A)/q ≤ 2*ε := by
  intro ε q l A hq he ha hl hu
  constructor
  · rw [le_div_iff₀ hq, sub_mul, mul_assoc 2 (A/q), div_mul_cancel₀ _ hq.ne']
    exact le_trans (by linarith) (le_max_right 0 (2*l+1-A))
  · rw [div_le_iff₀ hq]
    exact max_le (by nlinarith) (by linarith)

theorem gapSharp : ∀ ε q : ℝ, 0 < q → 0 ≤ ε →
    max 0 (2*(q*ε)+1-1)/q = 2*ε := by
  intro ε q hq he
  rw [add_sub_cancel_right, max_eq_right (by positivity)]
  field_simp

theorem gapLinearThreshold : ∀ ε δ d : ℝ, 0 < ε → |δ| ≤ ε/500 →
    2*ε-2*|δ| ≤ d → 3*ε/2 < d := by
  intro ε δ d he hd hl
  linarith

theorem gapInteger : ∀ (b z : ℤ) (T x : ℝ), 0 < (b:ℝ) → (b:ℝ) ≤ T →
    |x| < 1/T → (b:ℝ)*x = (z:ℝ) → x=0 ∧ z=0 := by
  intro b z T x hb ht hx hz
  have hp : 0 < T := hb.trans_le ht
  have hu : |(z:ℝ)| < 1 := by
    rw [← hz, abs_mul, abs_of_pos hb, mul_comm]
    exact (mul_le_mul_of_nonneg_left ht (abs_nonneg x)).trans_lt
      ((lt_div_iff₀ hp).mp hx)
  have hz0 := F26.tinyInt z (abs_lt.mp hu).1 (abs_lt.mp hu).2
  rw [hz0, Int.cast_zero] at hz
  exact ⟨(mul_eq_zero.mp hz).resolve_left hb.ne', hz0⟩

theorem gapDenominator : ∀ (b H z : ℤ) (T y : ℝ), 0 < (b:ℝ) → (b:ℝ) ≤ T →
    |y-1| < 1/T → (b:ℝ)*y = (H:ℝ)*z → y=1 ∧ H ∣ b := by
  intro b H z T y hb ht hy he
  have h : (b:ℝ)*(y-1) = ((H*z-b:ℤ):ℝ) := by
    push_cast
    rw [mul_sub, he, mul_one]
  obtain ⟨h₁,h₂⟩ := gapInteger b (H*z-b) T (y-1) hb ht hy h
  exact ⟨sub_eq_zero.mp h₁, z, (sub_eq_zero.mp h₂).symm⟩

theorem orbitShiftInjective : ∀ (R : Type) [CommRing R] (a h k : R) (p : R → R),
    a*h=1 → (∀ r, r*h = p r*(a+k*r)) → Function.Injective p := by
  intro R _ a h k p hu hp r s he
  have hr := hp r
  rw [he] at hr
  apply sub_eq_zero.mp
  linear_combination (a+k*s)*hr - (a+k*r)*(hp s) - (r-s)*hu

theorem orbitShiftSquare : ∀ (R : Type) [CommRing R] (a h k r m : R),
    a*h=1 → k=0 → m*(a+k*r)=h → m=h^2 := by
  intro R _ a h k r m hu hk hm
  rw [hk, zero_mul, add_zero] at hm
  linear_combination h*hm - m*hu

theorem orbitShiftDeterminant : ∀ (R : Type) [CommRing R] (a b h k L r s z : R),
    r*h-(a+k*r)*s=L*z →
    (a+k*r)*(h-k*s)-(b+z)*(L*k)=a*h-b*(L*k) := by
  intro R _ a b h k L r s z hz
  linear_combination k*hz

theorem orbitLevel : ∀ d : ℕ, 8*d^2*(128*d)=1024*d^3 := by
  intro d
  ring

theorem orbitValence : ∀ d u v E : ℝ, 0<d → 0≤u → 1≤v^2 →
    4*(d*u*v^2) ≤ 1024*d^3*(1+1/2)*E/2 →
    u ≤ 192*d^2*E := by
  intro d u v E hd hu hv h
  apply le_of_mul_le_mul_left _ hd
  linarith [mul_le_mul_of_nonneg_left hv (mul_nonneg hd.le hu)]

theorem signCoefficient : ∀ D T N β C R c κ a H : ℝ,
    0<N → 0<β → 0<C → 0<R → 0<c → 0<κ → 0<a^2 →
    D*κ*a^2*N*c^2 = 2*β*H →
    D*T^2/((2*β/N)*C*R) = T^2*H/(c^2*κ*C*a^2*R) := by
  intro D T N β C R c κ a H hn hb hc hr hce hk ha h
  have ha' : a ≠ 0 := by
    intro hz
    rw [hz] at ha
    norm_num at ha
  apply (div_eq_div_iff (by positivity) (by positivity)).mpr
  apply mul_right_cancel₀ hn.ne'
  rw [show T^2*H*(2*β/N*C*R)*N = (2*β*H)*(T^2*C*R) by field_simp]
  rw [← h]
  ring

theorem signPhaseSeparation : ∀ t x ξ ρ h W : ℝ, 0<h → |t|≤2 →
    (x+t)*h=t*W → |x-ξ|≤ρ → 2*ρ≤|t+ξ| → ρ*h≤2*|W| := by
  intro t x ξ ρ h W hh ht he hx hs
  have ht' : |t+ξ| ≤ |x+t| + |x-ξ| := by
    rw [show t+ξ=(x+t)-(x-ξ) by ring]
    exact abs_sub _ _
  have hl : ρ ≤ |x+t| := by linarith
  calc
    ρ*h ≤ |x+t| *h := mul_le_mul_of_nonneg_right hl hh.le
    _ = |(x+t)*h| := by rw [abs_mul, abs_of_pos hh]
    _ = |t| *|W| := by rw [he, abs_mul]
    _ ≤ 2*|W| := mul_le_mul_of_nonneg_right ht (abs_nonneg W)

end F30
