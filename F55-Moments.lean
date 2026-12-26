module
public section
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 12000000
namespace F27

def sums (d : List Nat) (k : Nat) : Nat :=
  (d.zipIdx).foldl (fun acc t =>
    let j := t.2
    let c := match k with
    | 0 => 1
    | 1 => j
    | 2 => j*(j-1)/2
    | 3 => j*(j-1)*(j-2)/6
    | _ => j*(j-1)*(j-2)*(j-3)/24
    acc + t.1*c) 0

def moments (p : Nat) (d : List Nat) : List Nat :=
  [0,1,2,3,4].map (fun k => sums d k % p)
end F27
