module
public import PaperAudit.Minimum43
public import PaperAudit.Pencil43
public section
open Filter Topology
set_option autoImplicit false
set_option exponentiation.threshold 6500
set_option maxHeartbeats 5000000
namespace F44

theorem oddRoot : ∀ (k : Type) [Field k] (m : ℕ) (x : k),
    (2:k) ≠ 0 → Odd m → x = (-1 : k)^m * x → x = 0 := by
  intro k _ m x two odd h
  rw [odd.neg_one_pow, neg_one_mul] at h
  exact (mul_eq_zero.mp (show (2:k) * x = 0 by linear_combination h)).resolve_left two

theorem gaussLine : ∀ (k : Type) [Field k] (I : Type) (S : Finset I)
    (χ : I → k) (u : k), (∑ j ∈ S, χ j) = -1 →
    (u-1) + (∑ j ∈ S, -χ j) = u := by
  intro k _ I S χ u h
  rw [Finset.sum_neg_distrib, h]
  ring

theorem shearLaw : ∀ (k : Type) [Field k] (a b x y : k),
    (x+b*y)+a*y=x+(a+b)*y := by
  intros
  ring

theorem shearPairing : ∀ (k : Type) [Field k] (a x y z w r s t u : k),
    (t*(y+a*w)-u*(x+a*z))-((r+a*t)*w-(s+a*u)*z) =
    (t*y-u*x)-(r*w-s*z) := by
  intros
  ring

theorem adjustLocal : ∀ (G L : Type) [AddCommGroup G] [AddCommGroup L]
    (loc : G →+ L) (ordinary new : AddSubgroup L)
    (_surj : ∀ x ∈ ordinary, ∃ g : G, loc g = x)
    (_span : ∀ v : L, ∃ x ∈ ordinary, v-x ∈ new),
    ∀ v : L, ∃ g : G, v-loc g ∈ new := by
  intro G L _ _ loc ordinary new surj span v
  obtain ⟨x,hx,h⟩ := span v
  obtain ⟨g,rfl⟩ := surj x hx
  exact ⟨g,h⟩

theorem alternatingBlock : ∀ (k W : Type) [Field k] [AddCommGroup W]
    (H : W → W → k) (i : W → W),
    (2:k) ≠ 0 → (∀ x y, H x y = H y x) →
    (∀ x y, H (i x) (i y) = H x y) → (∀ x, i (i x) = -x) →
    (∀ x y, H x (-y) = -H x y) →
    (∀ x y, H x (i y) = -H y (i x)) ∧ (∀ x, H x (i x) = 0) := by
  intro k W _ _ H i two sym iso sq neg
  have h : ∀ x y, H x (i y) = -H y (i x) := by
    intro x y
    calc
      H x (i y) = H (i x) (i (i y)) := (iso x (i y)).symm
      _ = -H y (i x) := by rw [sq,neg,sym (i x) y]
  refine ⟨h,fun x => ?_⟩
  exact (mul_eq_zero.mp (show (2:k)*H x (i x)=0 by linear_combination h x x)).resolve_left two

theorem noSecondLayer : ∀ (G : Type) [AddCommGroup G] (f : G →+ G),
    (∀ x : G, ∃ n : ℕ, f^[n] x = 0) →
    (∀ x : G, f (f x) = 0 → f x = 0) →
    ∀ x : G, f x = 0 := by
  intro G _ f nil step x
  obtain ⟨n,h⟩ := nil x
  induction n generalizing x with
  | zero => change x = 0 at h; rw [h,map_zero]
  | succ n ih =>
    rw [Function.iterate_succ_apply] at h
    exact step x (ih _ h)

theorem sharpBound : ∀ (s m v h ν : ℕ),
    m ≤ s → 2*v=2*m+h → 2*(s-m)+2*ν ≤ h →
    (ν=0 → h=2*(s-m)) → s+ν ≤ v ∧ (v=s ↔ ν=0) := by
  intros
  omega

theorem pairMinimum : ∀ (P X : Type) [Nonempty X] (s : ℕ) (v : P → X → ℕ)
    (nz : P → X → Prop) (t ν : P → X → ℕ),
    2 ≤ s → (∀ i j, t i j ≤ 2) →
    (∀ i j, nz i j → 2+s ≤ v i j+t i j) →
    (∀ i j, t i j=2 → nz i j → s+ν i j ≤ v i j) →
    (∀ i j, t i j=2 → ν i j=0 → nz i j ∧ v i j=s) →
    (∃ i, ∀ j, t i j=2 ∧ ν i j=0) →
    IsLeast {w | ∃ i j, nz i j ∧ v i j=w} s ∧
    IsLeast {w | ∃ i, ∀ j, nz i j ∧ v i j ≤ w} s ∧
    (∀ i j, nz i j ∧ v i j=s ↔ t i j=2 ∧ ν i j=0) := by
  intro P X ne s v nz t ν _ht rank low gap good attain
  obtain ⟨i,hi⟩ := attain
  obtain ⟨j⟩ := ne
  have hit := fun k => good i k (hi k).1 (hi k).2
  have lo : ∀ a b, nz a b → s ≤ v a b := by
    intro a b z
    have hh := low a b z
    have r := rank a b
    omega
  refine ⟨⟨⟨i,j,hit j⟩,?_⟩,⟨⟨i,fun k => ⟨(hit k).1,(hit k).2.le⟩⟩,?_⟩,?_⟩
  · rintro w ⟨a,b,z,rfl⟩
    exact lo a b z
  · rintro w ⟨a,ha⟩
    exact (lo a j (ha j).1).trans (ha j).2
  · intro a b
    constructor
    · rintro ⟨z,e⟩
      have h := low a b z
      have r := rank a b
      have rt : t a b=2 := by omega
      have := gap a b rt z
      exact ⟨rt,by omega⟩
    · exact fun h => good a b h.1 h.2

theorem arbitraryPairs : ∀ (P X : Type) [Nonempty X] (s a : ℕ)
    (v : P → X → ℕ) (nz : P → X → Prop),
    s=4+a → (∀ i j, nz i j → s ≤ v i j) →
    (∃ i, ∀ j, nz i j ∧ v i j=s) →
    ((∃ i j, nz i j ∧ v i j=4) ↔ a=0) ∧
    ((∃ i, ∀ j, nz i j ∧ v i j=4) ↔ a=0) := by
  intro P X ne s a v nz eq low hit
  obtain ⟨j⟩ := ne
  have forward : (∃ i j, nz i j ∧ v i j=4) → a=0 := by
    rintro ⟨i,k,z,h⟩
    have := low i k z
    omega
  have back : a=0 → ∃ i, ∀ k, nz i k ∧ v i k=4 := by
    intro z
    rw [show s=4 by omega] at hit
    exact hit
  exact ⟨⟨forward, fun h => let ⟨i,hi⟩ := back h; ⟨i,j,hi j⟩⟩,
    ⟨fun ⟨i,hi⟩ => forward ⟨i,j,hi j⟩, back⟩⟩

end F44
