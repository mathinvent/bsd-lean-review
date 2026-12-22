import Std

/- Finite arithmetic for the eight good split-prime cases on y² = x³ − x.
   Compile with lean -c and leanc -O3. Run ./good p for one prime.
   All residues use Nat. This checks the finite witnesses computationally. -/

abbrev Pt := Nat × Nat
abbrev L := Option Pt

def pw (a e q : Nat) : Nat := Id.run do
  let mut z := 1
  let mut u := a%q
  let mut t := e
  for _ in [0:80] do
    if t == 0 then break
    if t%2 == 1 then z := z*u%q
    t := t/2
    u := u*u%q
  return z

def plus (q : Nat) (X Y : L) : L :=
  match X,Y with
  | none,_ => Y
  | _,none => X
  | some (x,y), some (u,v) =>
    if x == u && (y+v)%q == 0 then none else
    let s := if x == u then (3*x*x+q-1)*pw (2*y) (q-2) q % q
      else (v+q-y)*pw (u+q-x) (q-2) q % q
    let z := (s*s+2*q-u-x)%q
    some (z,(s*(x+q-z)+q-y)%q)

def times (q n : Nat) (X : L) : L := Id.run do
  let mut a : L := none
  for _ in [0:n] do a := plus q a X
  return a

def jac (q k : Nat) (P : Pt) : Pt := ((q-P.1)%q,P.2*k%q)

def smallPrime (l : Nat) : Bool := Id.run do
  if l < 2 then return false
  for a in [2:l] do
    if a*a > l then break
    if l%a == 0 then return false
  return true

def onCurve (q : Nat) (P : Pt) : Bool :=
  P.1 < q && P.2 < q && P.2*P.2%q == (P.1^3+q-P.1)%q

def phase (l r a : Nat) : Nat := Id.run do
  let t := pw a ((l-1)/4) l
  for j in [0:4] do
    if r^j%l == t then return j
  return 4

-- start = 0 uses the three negative lines. start = 3 uses the positive
-- lines and adds the origin T to every resulting point.
def labels (q : Nat) (P : Array Pt) (start : Nat) (origin : L) : IO (Array (Pt × Nat)) := do
  let mut z : Array (L × Nat) := #[(origin,0)]
  for j in [0:3] do
    let l := #[5,37,41][j]!
    let r := #[2,6,9][j]!
    let mut Y : Array (L × Nat) := #[]
    let top := if j == 0 then (if start == 0 then 2 else 3) else l
    for a in [1:top] do
      let X := times q a (some P[start+j]!)
      let t := phase l r a
      unless t < 4 do throw <| IO.userError "quartic phase"
      for (v,e) in z do
        let some S := plus q X v | throw <| IO.userError "label at infinity"
        Y := Y.push (some S,(e+t)%4)
    z := Y
  return z.map fun (pt,e) => (pt.get!,e)

def products (q v : Nat) (A : Array Nat) : Nat × Nat := Id.run do
  let mut x := 1
  let mut y := 1
  for a in A do
    x := x*((a*v%q+q-1)%q)%q
    y := y*((a+q-v)%q)%q
  return (x,y)

def audit (p r k q N root u v : Nat) (extra : List Nat) (P : Array Pt) : IO Unit := do
  let H := 15170*p
  -- These bounds also put every exponent passed to pw below 2^80.
  unless p < 128 && smallPrime p && r < p && (r*r+1)%p == 0 &&
         q > 2 && q < 2^66 && N == p^4 && (q-1)%N == 0 do
    throw <| IO.userError "parameter"
  unless q == (1+H*u)^2+(H*v)^2 && (u+v)%2 == 0 && k < q &&
         (1+H*u+H*v*k)%q == 0 && (k*k+1)%q == 0 do
    throw <| IO.userError "embedding"
  unless pw root (q-1) q == 1 do throw <| IO.userError "root"
  let mut d := q-1
  for l in [2,5,37,41,p] ++ extra do
    unless smallPrime l && d%l == 0 && Nat.gcd q (pw root ((q-1)/l) q + q-1) == 1 do
      throw <| IO.userError "Lucas"
    for _ in [0:66] do
      if d%l != 0 then break
      d := d/l
  unless d == 1 do throw <| IO.userError "factorization"
  unless P.size == 7 do throw <| IO.userError "basis length"
  for j in [0:7] do
    let l := #[5,37,41,5,37,41,p][j]!
    let rho := #[3,31,32,2,6,9,r][j]!
    let A := P[j]!
    unless onCurve q A && (times q l (some A)).isNone do throw <| IO.userError "basis"
    unless times q rho (some A) == some (jac q k A) do throw <| IO.userError "eigenline"
  let T := (k,(q+1-k)%q)
  unless onCurve q T && plus q (some T) (some T) == some (0,0) do
    throw <| IO.userError "dyadic generator"
  let mut X : Array (Array Nat) := #[#[],#[],#[],#[]]
  for (pt,j) in (← labels q P 0 none) do
    X := X.modify j fun a => a.push (pt.1^2%q)
  let B ← labels q P 3 (some T)
  unless X.all (fun a => a.size == 360) && B.size == 2880 do throw <| IO.userError "labels"
  let mut totals : Array (Nat × Nat) := Array.replicate p (1,1)
  for c in [1:p] do
    let Z := times q c (some P[6]!)
    let inv := pw c (p-2) p
    for (b,j) in B do
      let some S := plus q (some b) Z | throw <| IO.userError "sum at infinity"
      let w := S.1*S.1%q
      for h in [0:4] do
        let (x,y) := products q w X[h]!
        let idx := r^((j+4-h)%4)*inv%p
        unless idx != 0 do throw <| IO.userError "weight"
        totals := totals.modify idx fun (a,b) => (a*x%q,b*y%q)
  let mut out := 1
  for i in [1:p] do
    let (x,y) := totals[i]!
    -- Over the verified field, a zero individual factor would make
    -- its entire numerator or denominator product vanish.
    unless x != 0 && y != 0 do throw <| IO.userError "zero factor"
    let z := x*pw y (q-2) q%q
    out := out*pw z (4*pw i (p^3) N) q%q
  let W := pw out ((q-1)/N) q
  let test := pw W p q
  unless W != 1 && test == 1 do throw <| IO.userError "order test"
  IO.println s!"{p} {q} {W} {test}"

def main (args : List String) : IO Unit := do
  match args with
  | ["13"] => audit 13 5 20509840 420653536825601 28561 3 0 104 [] #[
      (186258991539160, 180396630141797),
      (148721915280258, 20331743304056),
      (197690292180580, 120231345158124),
      (359573556775580, 303383027371478),
      (159226826826852, 287923373122176),
      (417496885977768, 210824612885653),
      (380680257546020, 3100074308223)]
  | ["17"] => audit 17 4 43841300 1922059585690001 83521 6 0 170 [] #[
      (14993174102687, 902015016153679),
      (1001554877580526, 1536272039265566),
      (260332511095399, 893589530451902),
      (1789319280840125, 1390541540547616),
      (809173285896918, 426157053630171),
      (1609766877127327, 368436995254283),
      (1865603273007543, 1902173321088532)]
  | ["29"] => audit 29 12 153095640 23438274987009601 707281 14 0 348 [3] #[
      (10606019732589474, 12709713183242390),
      (17813307649926596, 4326498307860446),
      (12802661041648487, 22441902719945478),
      (17639911308965629, 17717576028953458),
      (15687955629865913, 714317088510587),
      (13511753711107160, 15408843268682444),
      (12952510116743924, 2649574309854840)]
  | ["53"] => audit 53 23 170450120 29053243408014401 7890481 3 0 212 [] #[
      (22973846707359119, 22038083396899019),
      (24111244456034667, 27322419647747262),
      (891482811865632, 16386186816046285),
      (27591994700878426, 26758605371563783),
      (7510456587370057, 5453038436494020),
      (19634000239420381, 19406002250897907),
      (21052665561600395, 6701112435561288)]
  | ["61"] => audit 61 11 225790280 50981250542478401 13845841 3 0 244 [] #[
      (7485747459388432, 33776306458865386),
      (40077432218737820, 9241972636711661),
      (43651796046496452, 34318611586956907),
      (18174546054998704, 3923225437661764),
      (17214004306747089, 23970612259229823),
      (30960620867806966, 9715156238681997),
      (32092561345964356, 3444455920326736)]
  | ["73"] => audit 73 27 4275584060268984782 5356766222528951281 28398241 11 2044 436 [3, 518101] #[
      (3652568953206929313, 3416538274496888034),
      (4081234770574858557, 204422007525559627),
      (2828994650226088684, 1667936077984267705),
      (640816323645628499, 4448786434270821173),
      (3313398877226542018, 1445179103625899755),
      (362902613992086159, 549532156843078012),
      (2695238629893108220, 1658020937944586404)]
  | ["89"] => audit 89 34 480646280 231020846477838401 62742241 6 0 356 [] #[
      (23923188259805465, 176132397095602043),
      (91579952845713580, 27886502423783823),
      (98918977498770333, 113653243519682003),
      (32925940384943360, 216084661697555458),
      (168129069018727721, 206171344185140245),
      (218001352697600039, 135790137921794420),
      (156133438567893079, 197283688448641269)]
  | ["97"] => audit 97 22 5994850260 35938229639822067601 88529281 22 0 4074 [3, 7] #[
      (21552811223519788369, 27998880744188146991),
      (25829724364930530059, 28512733407520120160),
      (13425879255871347389, 7396291813246460403),
      (19599856756334790538, 10337358132186087989),
      (127003273647479924, 1650882142669458012),
      (5412706711289798055, 17654875500051629680),
      (6498134059373356626, 2625074417731693870)]
  | _ => throw <| IO.userError "pass one prime (13, 17, 29, 53, 61, 73, 89, 97)"
