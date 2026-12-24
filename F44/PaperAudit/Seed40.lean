module
public import PaperAudit.Moments
public section
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 45000000
namespace F40

@[expose] def nextJet (t a : Nat) (v : List Nat) : List Nat :=
  List.zipWith (fun x y => (t*x+y)%7) v (a::v)

@[expose] def jet (t n : Nat) (v : List Nat) : List Nat :=
  v.foldr (F40.nextJet t) (List.replicate n 0)

@[expose] def seed1 : List Nat := [0, 3, 3]
theorem seed1at1 : F40.jet 1 1 F40.seed1 = [6] := by
  decide +kernel

theorem seed1at2 : F40.jet 2 1 F40.seed1 = [4] := by
  decide +kernel

theorem seed1at4 : F40.jet 4 1 F40.seed1 = [4] := by
  decide +kernel

@[expose] def seed2 : List Nat := [0, 2, 2, 5, 2, 5, 5, 5, 2, 5, 2, 2, 0, 6, 6, 3, 5, 5, 3, 6, 6]
theorem seed2at1 : F40.jet 1 5 F40.seed2 = [0, 0, 0, 0, 2] := by
  decide +kernel

theorem seed2at2 : F40.jet 2 2 F40.seed2 = [0, 6] := by
  decide +kernel

theorem seed2at4 : F40.jet 4 2 F40.seed2 = [0, 4] := by
  decide +kernel

@[expose] def seed3 : List Nat := [0, 5, 6, 1, 1, 5, 6, 3, 2, 3, 1, 2, 3, 2, 5, 1, 5, 3, 1, 6, 6, 2, 2, 3, 5, 6, 5, 0, 4, 2, 3, 2, 5, 3, 2, 0, 6, 0, 0, 6, 0, 2, 3, 5, 2, 3, 2, 4, 0, 5, 6, 5, 3, 2, 2, 6, 6, 1, 3, 5, 1, 5, 2, 3, 2, 1, 3, 2, 3, 6, 5, 1, 1, 6, 5, 0, 3, 2, 4, 4, 3, 6, 4, 4, 6, 2, 2, 0, 0, 4, 4, 1, 5, 2, 4, 0, 0, 4, 2, 3, 4, 1, 2, 1, 6, 2, 4, 2, 2, 4, 5, 3, 5, 4, 2, 2, 4, 2, 6, 1, 2, 1, 4, 3, 2, 4, 0, 0, 4, 2, 5, 1, 4, 4, 0, 0, 2, 2, 6, 4, 4, 6, 3, 4, 4, 2, 3]
theorem seed3at1 : F40.jet 1 11 F40.seed3 = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2] := by
  decide +kernel

theorem seed3at2 : F40.jet 2 7 F40.seed3 = [0, 0, 0, 0, 0, 0, 3] := by
  decide +kernel

theorem seed3at4 : F40.jet 4 7 F40.seed3 = [0, 0, 0, 0, 0, 0, 3] := by
  decide +kernel

end F40
