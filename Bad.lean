import Std

/- Direct finite products for E₀ : y² = x³ − x. Compile with lean -c and
   leanc -O3. Pass exactly one of 5, 37, 41. All residue arithmetic uses Nat.
   This is an executable check of finite identities, not a proof of BSD. -/

abbrev Point := Nat × Nat
abbrev Weighted := Point × Nat
abbrev Line := Nat × Nat × Point

def pw (a e q : Nat) : Nat := Id.run do
  let mut b := a % q
  let mut z := 1
  for i in [0:e.log2 + 1] do
    -- The loop counter indexes bits, starting at the units bit.
    if e.testBit i then z := z*b % q
    b := b*b % q
  return z

def plus (q : Nat) (A B : Option Point) : Option Point :=
  match A, B with
  | none, _ => B
  | _, none => A
  | some (x,y), some (u,v) =>
    if x == u && (y+v)%q == 0 then none else
    let s := if x == u then (3*x*x+q-1)*pw (2*y) (q-2) q % q
             else (y+q-v)*pw (x+q-u) (q-2) q % q
    let z := (s*s+2*q-x-u)%q
    some (z,(s*(x+q-z)+q-y)%q)

def onCurve (q : Nat) (P : Point) : Bool :=
  P.1 < q && P.2 < q && P.2*P.2%q == (P.1^3+q-P.1)%q

-- The line's rho is the image of i. At 5 the auxiliary twist reverses
-- the quartic contribution and the single 5-line contributes only a⁻¹.
def lineRow (p r k q : Nat) (data : Line) : IO (Array Weighted) := do
  let (l,rho,P) := data
  unless onCurve q P && 0 < rho && rho < l && (rho*rho+1)%l == 0 do
    throw <| IO.userError "invalid generator or eigenvalue"
  let mut R : Option Point := none
  let mut row : Array Weighted := #[]
  for a in [1:l] do
    R := plus q R (some P)
    let some U := R | throw <| IO.userError "premature zero"
    if a == rho then
      unless U == ((q-P.1)%q,k*P.2%q) do throw <| IO.userError "CM action"
    let t := pw a ((l-1)/4) l
    let mut j := 0
    for _ in [0:4] do
      if pw rho j l == t then break
      j := j+1
    unless j < 4 do throw <| IO.userError "quartic phase"
    let twist := if p == 5 then (if l == 5 then 1 else pw r (4-j) p)
                 else pw r j p
    let w := if l == p && rho == r then twist * pw a (p-2) p % p else twist
    unless w > 0 && w < p do throw <| IO.userError "weight"
    row := row.push (U,w)
  unless (plus q R (some P)).isNone do throw <| IO.userError "order"
  return row

def combine (p q : Nat) (X Y : Array Weighted) : IO (Array Weighted) := do
  let mut Z : Array Weighted := #[]
  for (A,a) in X do
    for (B,b) in Y do
      let some C := plus q (some A) (some B) | throw <| IO.userError "sum at infinity"
      Z := Z.push (C,a*b%p)
  return Z

@[inline] def cubeMod (q u : Nat) : Nat := (u*u%q)*u%q

-- With f = ψ₄/(4y), b = ψ₃³, ψ₅ = 32y⁴f − b and ψ₇ = ψ₅ b − 128y⁴f³.
@[inline] def psi7 (q x : Nat) : Nat :=
  let u := x*x%q
  let v := u*u%q
  let y2 := (x*u+q-x)%q
  let y4 := y2*y2%q
  let f := (u*v+1+10*q-5*(u+v))%q
  let b := cubeMod q ((3*v+7*q-6*u-1)%q)
  let c := (32*y4*f+q-b)%q
  (c*b+q-(128*y4*cubeMod q f)%q)%q

def audit (p r k g : Nat) (lines : Array Line) (expected : Nat × Nat × Nat) : IO Unit := do
  let q := 1+k*k
  let m := p^4
  unless k%(4*7585*p) == 0 && (q-1)%m == 0 && pw g (q-1) q == 1 do
    throw <| IO.userError "modulus"
  -- Complete factorization of q−1 with Lucas order tests.
  let mut d := q-1
  for l in [2,3,5,37,41] do
    if d%l == 0 then
      unless Nat.gcd q (pw g ((q-1)/l) q + q-1) == 1 do throw <| IO.userError "Lucas"
      for _ in [0:q.log2+1] do
        if d%l != 0 then break
        d := d/l
  unless d == 1 do throw <| IO.userError "factorization"
  let T := (k,q+1-k)
  unless onCurve q T && plus q (some T) (some T) == some (0,0) do
    throw <| IO.userError "dyadic generator"
  let mut X : Array Weighted := #[]
  let mut Y : Array Weighted := #[(T,1)]
  for data in lines do
    let (l,rho,_) := data
    let row ← lineRow p r k q data
    if 2*rho > l then
      if X.isEmpty then X := row else X ← combine p q X row
    else
      Y ← combine p q Y row
  let terms := X.size * Y.size
  unless terms == (if p == 5 then 8294400 else 33177600) do throw <| IO.userError "orbit size"
  let mut xx := Array.replicate p 1
  let mut ps := Array.replicate p 1
  let mut b := Array.replicate (Y.size+1) 1
  for ((x,y),a) in X do
    -- b[j] is the product of the first j chord denominators.
    for j in [0:Y.size] do
      let t := b[j]! * (x+q-Y[j]!.1.1) % q
      b := b.set! (j+1) t
    unless b[Y.size]! != 0 do throw <| IO.userError "zero denominator"
    let mut inv := pw b[Y.size]! (q-2) q
    for i in [0:Y.size] do
      let j := Y.size-1-i
      let ((u,v),c) := Y[j]!
      let slope := (inv*b[j]!%q)*(y+q-v)%q
      inv := inv*(x+q-u)%q
      let z := (slope*slope+2*q-x-u)%q
      let w := a*c%p
      xx := xx.modify w fun t => t*z%q
      ps := ps.modify w fun t => t*psi7 q z%q
    unless inv == 1 do throw <| IO.userError "batch inversion"
  if p == 5 then
    unless xx == #[1,7542836826,22641705013,7983308227,7328493970] &&
           ps == #[1,12580040921,12262409316,17135210355,12842036125] do
      throw <| IO.userError "raw products"
  let mut wx := 1
  let mut wp := 1
  for j in [1:p] do
    unless xx[j]! != 0 && ps[j]! != 0 do throw <| IO.userError "zero factor"
    let e := pw j (p^3) m
    wx := wx * pw xx[j]! e q % q
    wp := wp * pw ps[j]! e q % q
  let W := pw wx ((q-1)/m) q
  let Psi := pw wp ((q-1)/m) q
  let V := pw Psi (q-1-12) q
  unless (W,Psi,V) == expected do throw <| IO.userError "product mismatch"
  for z in [W,Psi,V] do
    unless z != 1 && pw z p q == 1 do throw <| IO.userError "order test"
  unless pw Psi 4 q == pw W (49+pw 7 (p^3) m) q do throw <| IO.userError "comparison"
  IO.println s!"{p} terms {terms} W {W} Psi {Psi} NormWeight {V} orders {p} {p} {p}"

def main (args : List String) : IO Unit := do
  match args with
  | ["5"] => audit 5 2 151700 11 #[
      (37,31,16251458431,11443779895), (37,6,12398861949,3504863787),
      (41,32,21807532085,14483475552), (41,9,18455041812,11437255796),
      (5,2,2378997880,5340133997)] (16724978291,13016648120,11194630722)
  | ["37"] => audit 37 6 1122580 3 #[
      (5,3,1164653354147,541793578574), (37,31,1168299004167,951122766928),
      (41,32,427156558218,171453822102), (5,2,304764812414,671784582091),
      (37,6,157579505093,606840822544), (41,9,238862166069,842233744183)] (47282350673,1207061014260,527032273226)
  | ["41"] => audit 41 9 3731820 11 #[
      (5,3,3220162646506,9917347706378), (37,31,5631754662226,3135858484639),
      (41,32,3440296711038,3157108557064), (5,2,4073519900698,7239900408002),
      (37,6,11550875059527,1716334918846), (41,9,8487436242966,12053803854769)] (10111078412019,1576716120138,12689379422928)
  | _ => throw <| IO.userError "pass exactly one prime (5, 37, 41)"
