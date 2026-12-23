module
set_option autoImplicit false
set_option maxRecDepth 4096
set_option maxHeartbeats 100000
namespace F30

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

end F30
public section
set_option autoImplicit false
namespace F30

theorem determinant331 : F30.signedHeightRow 331
    [250, 287, 65, 66, 307, 0, 133, 154, 49, 106]
    [302, 313, 223, 186, 284, 194, 205, 157, 168, 78] =
    ([252, 118, 27, 302, 265], [302, 265], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [252, 118, 27, 302, 265] := by
  decide +kernel

theorem determinant347 : F30.signedHeightRow 347
    [47, 8, 209, 106, 135, 241, 104, 17, 51, 141]
    [161, 230, 212, 207, 44, 26, 95, 21, 90, 72] =
    ([311, 222, 99, 128, 316], [128, 316], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [311, 222, 99, 128, 316] := by
  decide +kernel

theorem determinant359 : F30.signedHeightRow 359
    [313, 150, 6, 189, 238, 205, 82, 106, 319, 31]
    [349, 348, 235, 111, 338, 225, 224, 101, 100, 346] =
    ([64, 65, 343, 118, 12], [118, 12], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [64, 65, 343, 118, 12] := by
  decide +kernel

theorem determinant367 : F30.signedHeightRow 367
    [220, 115, 39, 7, 317, 293, 174, 339, 299, 294]
    [212, 64, 93, 148, 276, 305, 157, 360, 212, 241] =
    ([153, 79, 313, 258, 267], [258, 267], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [153, 79, 313, 258, 267] := by
  decide +kernel

theorem determinant379 : F30.signedHeightRow 379
    [56, 40, 370, 137, 86, 85, 349, 270, 50, 295]
    [41, 103, 190, 353, 144, 231, 293, 15, 77, 164] =
    ([334, 157, 334, 287, 27], [287, 27], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [334, 157, 334, 287, 27] := by
  decide +kernel

theorem determinant383 : F30.signedHeightRow 383
    [6, 193, 219, 231, 130, 162, 262, 82, 184, 41]
    [75, 247, 4, 302, 322, 79, 251, 377, 166, 306] =
    ([10, 206, 110, 157, 255], [157, 255], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [10, 206, 110, 157, 255] := by
  decide +kernel

end F30
