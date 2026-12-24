module
public import PaperAudit.Threshold41
public import PaperAudit.Series41
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace F42

theorem smoothNorm : (21:ℕ)^2+1=442 := by decide

theorem smoothUnit : ∀ p : ℕ, 2143 ≤ p → ¬p ∣ 442 := by
  intro p h d
  have := Nat.le_of_dvd (by decide : 0<442) d
  omega

theorem commutingTrace : ∀ (K : Type) [Field K] (a b c x y : K),
    a ≠ 0 → a*x=(b-c)*y → b=c → x=0 := by
  intro K _ a b c x y t h e
  rw [e,sub_self,zero_mul] at h
  exact (mul_eq_zero.mp h).resolve_left t

theorem orbitSum : ∀ (K : Type) [Field K] (x u y : K), x-u ≠ 0 → x+u ≠ 0 →
    -2*y/(x-u)+2*y/(x+u) = -4*u*y/(x^2-u^2) := by
  intro K _ x u y h k
  rw [sq_sub_sq]
  field_simp
  ring

theorem doubleNorm : ∀ (K : Type) [CommRing K] (z D : K),
    (z+D)^2+4*z*(z-D)=5*z^2-2*D*z+D^2 := by intros; ring

theorem foldRoot : ∀ (K : Type) [Field K] (z D : K), z ≠ 0 → 5*z^2-2*D*z+D^2=0 →
    5*(z+D^2/z)^2-12*D*(z+D^2/z)+20*D^2=0 := by
  intro K _ z D h k
  field_simp
  linear_combination (z^2-2*D*z+5*D^2)*k

theorem rootTransfer : ∀ (K : Type) [Field K] (z D : K), z ≠ 0 → 5*z^2-2*D*z+D^2=0 →
    -4*(z-D^2/z)*(26*D-15*(z+D^2/z))=256*D^2 := by
  intro K _ z D h k
  have u : D^2/z=2*D-5*z := (div_eq_iff h).mpr (by linear_combination k)
  rw [u]
  linear_combination (-288)*k

theorem residuePower : ∀ (K : Type) [CommRing K] (r w D b u x : K),
    r^4=w-2*D → u^4=1 → b=u*x*r → b^4=x^4*(w-2*D) := by
  intro K _ r w D b u x h v a
  rw [a,mul_pow,mul_pow,h,v,one_mul]

theorem momentMinor : ∀ (K : Type) [CommRing K] (a b x y : K),
    (a+b)*(a*x^2+b*y^2)-(a*x+b*y)^2=a*b*(x-y)^2 := by
  intros
  ring

theorem hankelControl : ∃ a b x y : ℤ, a+b=0 ∧ a*b*(x-y)^2≠0 := by
  exact ⟨1,-1,1,2,by decide⟩

end F42
