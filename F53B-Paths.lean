module
public import PaperAudit.Relations
public section
set_option autoImplicit false
namespace F53B
open Relation
section
variable {V W Y : Type} [AddCommGroup V] [AddCommGroup W] [AddCommGroup Y]
variable (J : W →+ V) (H : Y →+ V)

def move (x z : V) : Prop := (∃ y, z = x + H y) ∨ (∃ w, z = x + J w)

theorem reach (x z : V) :
    ReflTransGen (move J H) x z ↔ ∃ y w, z = x + H y + J w := by
  constructor
  · intro h
    induction h with
    | refl => exact ⟨0, 0, by simp⟩
    | tail _ step ih =>
      obtain ⟨a,b,rfl⟩ := ih
      rcases step with ⟨y,rfl⟩ | ⟨w,rfl⟩
      · exact ⟨a+y,b,by rw [map_add]; abel⟩
      · exact ⟨a,b+w,by rw [map_add]; abel⟩
  · rintro ⟨a,b,rfl⟩
    have h : ReflTransGen (move J H) x (x + H a) :=
      .single (.inl ⟨a,rfl⟩)
    exact h.tail (.inr ⟨b,rfl⟩)

theorem connected (P : V →+ W) (pj : ∀ w, P (J w) = w) (ph : ∀ y, P (H y) = 0) :
    (∀ z, ReflTransGen (move J H) 0 z) ↔ (∀ z, P z = 0 ↔ ∃ y, H y = z) := by
  rw [← correction P J H pj ph]
  constructor
  · intro h z
    obtain ⟨y,w,hz⟩ := (reach J H 0 z).mp (h z)
    refine ⟨y, ?_⟩
    rw [hz, zero_add, map_add, ph, pj, zero_add, add_sub_cancel_right]
  · intro h z
    obtain ⟨y,hy⟩ := h z
    exact (reach J H 0 z).mpr ⟨y,P z,by rw [zero_add, hy, sub_add_cancel]⟩
end
section
variable {G : Type} [AddCommGroup G]
def common (S : AddSubgroup G) (a b : G) := ∃ c, a+c ∈ S ∧ b+c ∈ S

theorem chain (S : AddSubgroup G) (a b : G) (h : ReflTransGen (common S) a b) :
    b-a ∈ S := by
  induction h with
  | refl => simp
  | @tail x y _ step ih =>
    obtain ⟨c,hx,hy⟩ := step
    have hxy : y-x ∈ S := by simpa only [add_sub_add_right_eq_sub] using S.sub_mem hy hx
    simpa only [sub_add_sub_cancel] using S.add_mem hxy ih

theorem closeWord (S : AddSubgroup G) (x w y : G) (hx : x ∈ S) (hy : y ∈ S)
    (hw : ReflTransGen (common S) y w) : x-w ∈ S := by
  have sw := S.add_mem (chain S y w hw) hy
  rw [sub_add_cancel] at sw
  exact S.sub_mem hx sw
end
end F53B
