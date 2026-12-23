module
set_option autoImplicit false
set_option maxRecDepth 4096
set_option maxHeartbeats 100000
namespace F29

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

end F29
public section
set_option autoImplicit false
namespace F29

theorem determinant103 : F29.signedHeightRow 103
    [72, 31, 13, 90, 11, 6, 20, 34, 53, 45]
    [89, 58, 44, 37, 44, 30, 102, 23, 95, 81] =
    ([20, 62, 86, 31, 93], [31, 93], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [20, 62, 86, 31, 93] := by
  decide +kernel

theorem determinant107 : F29.signedHeightRow 107
    [35, 57, 39, 64, 50, 83, 67, 93, 45, 54]
    [54, 80, 77, 52, 27, 24, 50, 106, 25, 22] =
    ([14, 56, 23, 57, 55], [57, 55], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [14, 56, 23, 57, 55] := by
  decide +kernel

theorem determinant127 : F29.signedHeightRow 127
    [55, 43, 10, 8, 98, 124, 27, 23, 96, 80]
    [122, 95, 42, 122, 90, 37, 10, 117, 90, 37] =
    ([118, 88, 51, 10, 39], [10, 39], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [118, 88, 51, 10, 39] := by
  decide +kernel

theorem determinant131 : F29.signedHeightRow 131
    [110, 79, 121, 54, 17, 52, 119, 8, 71, 126]
    [65, 115, 87, 101, 49, 21, 71, 35, 85, 57] =
    ([23, 72, 79, 55, 89], [55, 89], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [23, 72, 79, 55, 89] := by
  decide +kernel

theorem determinant139 : F29.signedHeightRow 139
    [8, 36, 78, 136, 38, 56, 26, 94, 45, 0]
    [1, 40, 42, 25, 41, 43, 82, 26, 65, 67] =
    ([8, 132, 13, 97, 28], [97, 28], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [8, 132, 13, 97, 28] := by
  decide +kernel

theorem determinant151 : F29.signedHeightRow 151
    [78, 135, 77, 72, 133, 20, 125, 4, 125, 88]
    [34, 78, 2, 114, 112, 36, 80, 148, 41, 116] =
    ([76, 92, 19, 26, 7], [26, 7], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [76, 92, 19, 26, 7] := by
  decide +kernel

theorem determinant163 : F29.signedHeightRow 163
    [116, 103, 42, 86, 83, 64, 70, 111, 25, 129]
    [41, 54, 59, 134, 95, 100, 113, 12, 25, 30] =
    ([145, 3, 10, 149, 20], [149, 20], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [145, 3, 10, 149, 20] := by
  decide +kernel

theorem determinant167 : F29.signedHeightRow 167
    [110, 92, 59, 19, 66, 111, 103, 153, 83, 108]
    [131, 0, 105, 152, 131, 69, 105, 116, 152, 90] =
    ([61, 73, 20, 124, 22], [124, 22], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [61, 73, 20, 124, 22] := by
  decide +kernel

theorem determinant179 : F29.signedHeightRow 179
    [139, 22, 42, 167, 5, 70, 73, 148, 56, 167]
    [103, 70, 97, 45, 173, 21, 167, 148, 115, 142] =
    ([145, 159, 63, 165, 153], [165, 153], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [145, 159, 63, 165, 153] := by
  decide +kernel

theorem determinant191 : F29.signedHeightRow 191
    [139, 136, 36, 6, 7, 140, 19, 170, 42, 36]
    [82, 139, 97, 31, 30, 179, 45, 113, 170, 128] =
    ([175, 61, 128, 114, 8], [114, 8], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [175, 61, 128, 114, 8] := by
  decide +kernel

theorem determinant199 : F29.signedHeightRow 199
    [133, 35, 120, 150, 134, 108, 42, 119, 160, 68]
    [13, 160, 101, 170, 173, 114, 62, 183, 131, 72] =
    ([93, 124, 13, 139, 109], [139, 109], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [93, 124, 13, 139, 109] := by
  decide +kernel

theorem determinant211 : F29.signedHeightRow 211
    [136, 113, 26, 183, 199, 55, 128, 16, 1, 9]
    [100, 35, 17, 100, 135, 117, 52, 200, 135, 117] =
    ([5, 14, 80, 203, 36], [203, 36], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [5, 14, 80, 203, 36] := by
  decide +kernel

theorem determinant223 : F29.signedHeightRow 223
    [209, 54, 64, 48, 217, 100, 41, 93, 112, 213]
    [202, 219, 93, 198, 198, 72, 89, 177, 194, 68] =
    ([4, 130, 187, 209, 51], [209, 51], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [4, 130, 187, 209, 51] := by
  decide +kernel

theorem determinant227 : F29.signedHeightRow 227
    [41, 215, 92, 168, 23, 37, 51, 165, 56, 54]
    [48, 66, 53, 98, 114, 101, 119, 146, 164, 151] =
    ([156, 60, 74, 27, 93], [27, 93], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [156, 60, 74, 27, 93] := by
  decide +kernel

theorem determinant239 : F29.signedHeightRow 239
    [211, 136, 85, 10, 130, 25, 166, 238, 183, 104]
    [124, 87, 166, 15, 211, 51, 14, 139, 102, 181] =
    ([202, 228, 28, 148, 69], [148, 69], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [202, 228, 28, 148, 69] := by
  decide +kernel

theorem determinant251 : F29.signedHeightRow 251
    [0, 187, 56, 138, 236, 191, 30, 105, 242, 50]
    [168, 26, 167, 75, 194, 84, 193, 243, 101, 242] =
    ([198, 181, 84, 247, 115], [247, 115], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [198, 181, 84, 247, 115] := by
  decide +kernel

theorem determinant263 : F29.signedHeightRow 263
    [229, 219, 252, 145, 35, 187, 155, 65, 113, 98]
    [43, 97, 55, 130, 140, 98, 152, 173, 227, 185] =
    ([53, 216, 184, 237, 195], [237, 195], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [53, 216, 184, 237, 195] := by
  decide +kernel

theorem determinant271 : F29.signedHeightRow 271
    [51, 201, 13, 7, 206, 89, 77, 20, 66, 129]
    [161, 143, 156, 253, 33, 46, 28, 143, 125, 138] =
    ([268, 82, 138, 210, 225], [210, 225], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [268, 82, 138, 210, 225] := by
  decide +kernel

theorem determinant283 : F29.signedHeightRow 283
    [39, 171, 98, 221, 258, 275, 97, 61, 78, 128]
    [39, 243, 77, 48, 282, 116, 37, 87, 8, 125] =
    ([212, 208, 184, 162, 254], [162, 254], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [212, 208, 184, 162, 254] := by
  decide +kernel

theorem determinant307 : F29.signedHeightRow 307
    [76, 222, 188, 90, 305, 152, 40, 170, 15, 173]
    [139, 246, 62, 256, 78, 201, 1, 88, 195, 11] =
    ([286, 120, 43, 138, 102], [138, 102], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [286, 120, 43, 138, 102] := by
  decide +kernel

theorem determinant311 : F29.signedHeightRow 311
    [81, 151, 222, 110, 172, 148, 212, 164, 221, 23]
    [67, 38, 153, 21, 105, 220, 191, 88, 59, 174] =
    ([156, 233, 26, 246, 220], [246, 220], [0, 0, 0, 0, 0, 0]) ∧
    (0 : Int) ∉ [156, 233, 26, 246, 220] := by
  decide +kernel

end F29
