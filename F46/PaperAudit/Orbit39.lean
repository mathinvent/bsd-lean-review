module
import Mathlib.Tactic.NormNum.Prime
public import PaperAudit.Fields38
public section
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace F39

@[expose] def tracePoly (y : ℤ) :=
  -13*y^7-13*y^6+75*y^5+70*y^4-118*y^3-97*y^2+59*y+25

@[expose] def primitive (y : ℤ) := y^4-y^3-4*y^2+4*y+1
@[expose] def factor (y : ℤ) := 2*y^3+y^2+2*y+10

theorem reduction : ∀ y : ℤ, F39.tracePoly y =
    (-13*y^3-26*y^2-3*y+15)*F39.primitive y + F39.factor y := by
  intro y
  unfold tracePoly primitive factor
  ring

theorem traceThree : F39.tracePoly (-1) = -18 := by
  decide +kernel

theorem traceFive : ∀ y : ℤ, F39.tracePoly y =
    (-13*y^5+62*y^3+8*y^2-64*y-25)*(y^2+y-1)+20*y := by
  intro y
  unfold tracePoly
  ring

theorem primeCheck : Nat.Prime 27329 ∧ (27329:ℕ)%15=14 ∧ (27329:ℕ)^2=746874241 := by
  refine ⟨by norm_num, by decide, by decide⟩

theorem orbitFactors : ∀ y : ℤ, ((y-8007)*(y+1787)*(y+2093)*(y+4126)-F39.primitive y)%27329=0 := by
  intro y
  unfold primitive
  ring_nf
  omega

theorem selectedFactor : F39.factor 8007 % 27329=15383 ∧ F39.factor (-1787) % 27329=1157 ∧
    F39.factor (-2093) % 27329=10842 ∧ F39.factor (-4126) % 27329=0 := by
  decide +kernel

theorem normIdentity : (18:ℕ)^2 * 400^2 * 27329^2 = 38717960653440000 ∧
    38717960653440000 = (2:ℕ)^10*15^4*27329^2 ∧
    324 = (3:ℕ)^4*2^2 ∧ 160000 = (5:ℕ)^4*2^8 ∧ 153664 = (7:ℕ)^4*2^6 := by
  decide +kernel

theorem normSplit : ∀ (a c : ℕ), 15^4*2^10*a=38717960653440000 →
    c=15^4*a → a=27329^2 ∧ c=37810508450625 := by
  intros
  omega

theorem coprimeSplit : Nat.Coprime 15 746874241 ∧ Nat.Coprime 15 32 ∧
    31-1=(2:ℕ)*15 ∧ (3:ℕ)^15%31=30 ∧ (3:ℕ)^10%31≠1 ∧ (3:ℕ)^6%31≠1 := by
  decide +kernel

theorem normMatrix : (0
    +(10)*(2)*(14)*(27)
    -(10)*(2)*(38)*(13)
    -(10)*(-14)*(10)*(27)
    +(10)*(-14)*(38)*(3)
    +(10)*(-55)*(10)*(13)
    -(10)*(-55)*(14)*(3)
    -(-2)*(2)*(14)*(27)
    +(-2)*(2)*(38)*(13)
    +(-2)*(-14)*(1)*(27)
    -(-2)*(-14)*(38)*(2)
    -(-2)*(-55)*(1)*(13)
    +(-2)*(-55)*(14)*(2)
    +(-3)*(2)*(10)*(27)
    -(-3)*(2)*(38)*(3)
    -(-3)*(2)*(1)*(27)
    +(-3)*(2)*(38)*(2)
    +(-3)*(-55)*(1)*(3)
    -(-3)*(-55)*(10)*(2)
    -(-13)*(2)*(10)*(13)
    +(-13)*(2)*(14)*(3)
    +(-13)*(2)*(1)*(13)
    -(-13)*(2)*(14)*(2)
    -(-13)*(-14)*(1)*(3)
    +(-13)*(-14)*(10)*(2) : ℤ) = -27329 := by
  decide +kernel

end F39
