module
set_option autoImplicit false
set_option maxRecDepth 4096
set_option maxHeartbeats 100000
namespace F31

public def heightFact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * heightFact n

public def heightBeta (p : Nat) : Int :=
  let n := (p-1)/2
  let k := (p+1)/4
  let c := heightFact n / (heightFact k * heightFact (n-k))
  ((c : Int) * (-7585 : Int)^k) % (p : Int)

public def heightDet3 (a b c d e f g h i : Int) : Int :=
  a*(e*i-f*h) - b*(d*i-f*g) + c*(d*h-e*g)

-- First-row cofactor expansion, input in row-major order.
public def heightDet4 (a b c d e f g h i j k l m n o r : Int) : Int :=
  a * heightDet3 f g h j k l n o r - b * heightDet3 e g h i k l m o r
  + c * heightDet3 e f h i j l m n r - d * heightDet3 e f g i j k m n o

-- Both inputs are in basis order followed by sums 21,31,32,41,42,43.
-- Output: [β,A,B,det(H+βLLᵀ),det(H-βLLᵀ)], [A+βB,A-βB],
-- and the six residuals of additivity of L. All entries are reduced modulo p.
public def signedHeightRow (p : Nat) (Q L : List Int) : List Int × List Int × List Int :=
  match Q, L with
  | [q1,q2,q3,q4,q21,q31,q32,q41,q42,q43],
    [l1,l2,l3,l4,l21,l31,l32,l41,l42,l43] =>
    let m : Int := p
    let det := fun (t : Int) =>
      let a := 2*q1 + t*l1*l1
      let b := q21-q2-q1 + t*l2*l1
      let c := q31-q3-q1 + t*l3*l1
      let d := q41-q4-q1 + t*l4*l1
      let e := 2*q2 + t*l2*l2
      let f := q32-q3-q2 + t*l3*l2
      let g := q42-q4-q2 + t*l4*l2
      let h := 2*q3 + t*l3*l3
      let i := q43-q4-q3 + t*l4*l3
      let j := 2*q4 + t*l4*l4
      heightDet4 a b c d  b e f g  c f h i  d g i j % m
    let β := heightBeta p
    let A := det 0
    let B := (det 1 - A) % m
    ([β, A, B, det β, det (-β)], [(A+β*B)%m, (A-β*B)%m],
      [(l21-l2-l1)%m, (l31-l3-l1)%m, (l32-l3-l2)%m,
       (l41-l4-l1)%m, (l42-l4-l2)%m, (l43-l4-l3)%m])
  | _, _ => ([], [], [])

end F31
public section
set_option autoImplicit false
namespace F31

theorem determinant419 : F31.signedHeightRow 419
    [355, 257, 158, 374, 162, 416, 72, 241, 183, 291]
    [263, 387, 131, 409, 231, 394, 99, 253, 377, 121] =
    ([251, 92, 139, 204, 399], [204, 399], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [251, 92, 139, 204, 399] := by
  decide +kernel

theorem determinant431 : F31.signedHeightRow 431
    [378, 17, 2, 77, 23, 189, 407, 43, 90, 312]
    [103, 265, 311, 328, 368, 414, 145, 0, 162, 208] =
    ([419, 86, 359, 88, 84], [88, 84], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [419, 86, 359, 88, 84] := by
  decide +kernel

theorem determinant439 : F31.signedHeightRow 439
    [370, 436, 131, 137, 438, 146, 130, 77, 218, 222]
    [158, 340, 169, 314, 59, 327, 70, 33, 215, 44] =
    ([418, 1, 49, 289, 152], [289, 152], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [418, 1, 49, 289, 152] := by
  decide +kernel

theorem determinant443 : F31.signedHeightRow 443
    [39, 98, 364, 205, 49, 354, 135, 324, 372, 369]
    [94, 47, 7, 403, 141, 101, 54, 54, 7, 410] =
    ([354, 167, 336, 387, 390], [387, 390], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [354, 167, 336, 387, 390] := by
  decide +kernel

theorem determinant463 : F31.signedHeightRow 463
    [59, 33, 204, 98, 167, 34, 44, 218, 329, 337]
    [349, 268, 338, 408, 154, 224, 143, 294, 213, 283] =
    ([322, 30, 100, 283, 240], [283, 240], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [322, 30, 100, 283, 240] := by
  decide +kernel

end F31
