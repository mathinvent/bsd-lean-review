module
public import Mathlib.Tactic.Primality
public import Mathlib.Tactic.NormNum
public section
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 12000
namespace F23

theorem certificate5 : Nat.Prime 23012890001 ∧
 Nat.Prime 5 ∧
 1+(151700:ℕ)^2 = 23012890001 ∧
 (151700:ℕ) % 6068 = 0 ∧
 ((151700:ℕ)^2+1) % 23012890001 = 0 ∧
 (23012890001-1:ℕ) % 5^4 = 0 ∧
 (13016648120:ℕ)^5 % 23012890001 = 1 ∧
 (13016648120:ℕ) % 23012890001 ≠ 1 ∧
 (11194630722:ℕ)^5 % 23012890001 = 1 ∧
 (11194630722:ℕ) % 23012890001 ≠ 1 := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · primality (cert := .witnesses [.lucas { root := 11, primeFactors := [2,5,37,41] }])
  · norm_num
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · rw [← Mathlib.Tactic.Primality.powMod_def]; decide +kernel
  · decide +kernel
  · rw [← Mathlib.Tactic.Primality.powMod_def]; decide +kernel
  · decide +kernel

theorem certificate37 : Nat.Prime 1260185856401 ∧
 Nat.Prime 37 ∧
 1+(1122580:ℕ)^2 = 1260185856401 ∧
 (1122580:ℕ) % 30340 = 0 ∧
 ((1122580:ℕ)^2+1) % 1260185856401 = 0 ∧
 (1260185856401-1:ℕ) % 37^4 = 0 ∧
 (1207061014260:ℕ)^37 % 1260185856401 = 1 ∧
 (1207061014260:ℕ) % 1260185856401 ≠ 1 ∧
 (527032273226:ℕ)^37 % 1260185856401 = 1 ∧
 (527032273226:ℕ) % 1260185856401 ≠ 1 := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · primality (cert := .witnesses [.lucas { root := 3, primeFactors := [2,5,37,41] }])
  · norm_num
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · rw [← Mathlib.Tactic.Primality.powMod_def]; decide +kernel
  · decide +kernel
  · rw [← Mathlib.Tactic.Primality.powMod_def]; decide +kernel
  · decide +kernel

theorem certificate41 : Nat.Prime 13926480512401 ∧
 Nat.Prime 41 ∧
 1+(3731820:ℕ)^2 = 13926480512401 ∧
 (3731820:ℕ) % 30340 = 0 ∧
 ((3731820:ℕ)^2+1) % 13926480512401 = 0 ∧
 (13926480512401-1:ℕ) % 41^4 = 0 ∧
 (1576716120138:ℕ)^41 % 13926480512401 = 1 ∧
 (1576716120138:ℕ) % 13926480512401 ≠ 1 ∧
 (12689379422928:ℕ)^41 % 13926480512401 = 1 ∧
 (12689379422928:ℕ) % 13926480512401 ≠ 1 := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · primality (cert := .witnesses [.lucas { root := 11, primeFactors := [2,3,5,37,41] }])
  · norm_num
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · rw [← Mathlib.Tactic.Primality.powMod_def]; decide +kernel
  · decide +kernel
  · rw [← Mathlib.Tactic.Primality.powMod_def]; decide +kernel
  · decide +kernel

theorem certificate13 : Nat.Prime 420653536825601 ∧
 Nat.Prime 13 ∧
 (1+15170*13*0)^2+(15170*13*104)^2 = (420653536825601:ℕ) ∧
 ((1+15170*13*0+15170*13*104*20509840):ℕ) % 420653536825601 = 0 ∧
 ((5:ℕ)^2+1) % 13 = 0 ∧
 (0+104:ℕ) % 2 = 0 ∧
 ((20509840:ℕ)^2+1) % 420653536825601 = 0 ∧
 (420653536825601-1:ℕ) % 13^4 = 0 ∧
 (81723817600501:ℕ)^13 % 420653536825601 = 1 ∧
 (81723817600501:ℕ) % 420653536825601 ≠ 1 := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · primality (cert := .witnesses [.lucas { root := 3, primeFactors := [2,5,13,37,41] }])
  · norm_num
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · rw [← Mathlib.Tactic.Primality.powMod_def]; decide +kernel
  · decide +kernel

theorem certificate17 : Nat.Prime 1922059585690001 ∧
 Nat.Prime 17 ∧
 (1+15170*17*0)^2+(15170*17*170)^2 = (1922059585690001:ℕ) ∧
 ((1+15170*17*0+15170*17*170*43841300):ℕ) % 1922059585690001 = 0 ∧
 ((4:ℕ)^2+1) % 17 = 0 ∧
 (0+170:ℕ) % 2 = 0 ∧
 ((43841300:ℕ)^2+1) % 1922059585690001 = 0 ∧
 (1922059585690001-1:ℕ) % 17^4 = 0 ∧
 (1920968772256491:ℕ)^17 % 1922059585690001 = 1 ∧
 (1920968772256491:ℕ) % 1922059585690001 ≠ 1 := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · primality (cert := .witnesses [.lucas { root := 6, primeFactors := [2,5,17,37,41] }])
  · norm_num
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · rw [← Mathlib.Tactic.Primality.powMod_def]; decide +kernel
  · decide +kernel

theorem certificate29 : Nat.Prime 23438274987009601 ∧
 Nat.Prime 29 ∧
 (1+15170*29*0)^2+(15170*29*348)^2 = (23438274987009601:ℕ) ∧
 ((1+15170*29*0+15170*29*348*153095640):ℕ) % 23438274987009601 = 0 ∧
 ((12:ℕ)^2+1) % 29 = 0 ∧
 (0+348:ℕ) % 2 = 0 ∧
 ((153095640:ℕ)^2+1) % 23438274987009601 = 0 ∧
 (23438274987009601-1:ℕ) % 29^4 = 0 ∧
 (19605519456467180:ℕ)^29 % 23438274987009601 = 1 ∧
 (19605519456467180:ℕ) % 23438274987009601 ≠ 1 := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · primality (cert := .witnesses [.lucas { root := 14, primeFactors := [2,3,5,29,37,41] }])
  · norm_num
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · rw [← Mathlib.Tactic.Primality.powMod_def]; decide +kernel
  · decide +kernel

theorem certificate53 : Nat.Prime 29053243408014401 ∧
 Nat.Prime 53 ∧
 (1+15170*53*0)^2+(15170*53*212)^2 = (29053243408014401:ℕ) ∧
 ((1+15170*53*0+15170*53*212*170450120):ℕ) % 29053243408014401 = 0 ∧
 ((23:ℕ)^2+1) % 53 = 0 ∧
 (0+212:ℕ) % 2 = 0 ∧
 ((170450120:ℕ)^2+1) % 29053243408014401 = 0 ∧
 (29053243408014401-1:ℕ) % 53^4 = 0 ∧
 (7851048127817956:ℕ)^53 % 29053243408014401 = 1 ∧
 (7851048127817956:ℕ) % 29053243408014401 ≠ 1 := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · primality (cert := .witnesses [.lucas { root := 3, primeFactors := [2,5,37,41,53] }])
  · norm_num
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · rw [← Mathlib.Tactic.Primality.powMod_def]; decide +kernel
  · decide +kernel

theorem certificate61 : Nat.Prime 50981250542478401 ∧
 Nat.Prime 61 ∧
 (1+15170*61*0)^2+(15170*61*244)^2 = (50981250542478401:ℕ) ∧
 ((1+15170*61*0+15170*61*244*225790280):ℕ) % 50981250542478401 = 0 ∧
 ((11:ℕ)^2+1) % 61 = 0 ∧
 (0+244:ℕ) % 2 = 0 ∧
 ((225790280:ℕ)^2+1) % 50981250542478401 = 0 ∧
 (50981250542478401-1:ℕ) % 61^4 = 0 ∧
 (49488316005485096:ℕ)^61 % 50981250542478401 = 1 ∧
 (49488316005485096:ℕ) % 50981250542478401 ≠ 1 := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · primality (cert := .witnesses [.lucas { root := 3, primeFactors := [2,5,37,41,61] }])
  · norm_num
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · rw [← Mathlib.Tactic.Primality.powMod_def]; decide +kernel
  · decide +kernel

theorem certificate73 : Nat.Prime 5356766222528951281 ∧
 Nat.Prime 73 ∧
 (1+15170*73*2044)^2+(15170*73*436)^2 = (5356766222528951281:ℕ) ∧
 ((1+15170*73*2044+15170*73*436*4275584060268984782):ℕ) % 5356766222528951281 = 0 ∧
 ((27:ℕ)^2+1) % 73 = 0 ∧
 (2044+436:ℕ) % 2 = 0 ∧
 ((4275584060268984782:ℕ)^2+1) % 5356766222528951281 = 0 ∧
 (5356766222528951281-1:ℕ) % 73^4 = 0 ∧
 (485809083242018836:ℕ)^73 % 5356766222528951281 = 1 ∧
 (485809083242018836:ℕ) % 5356766222528951281 ≠ 1 := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · primality (cert := .witnesses [.lucas { root := 11, primeFactors := [2,3,5,37,41,73,518101] }, .lucas { root := 10, primeFactors := [2,3,5,11,157] }, .lucas { root := 5, primeFactors := [2,3,13] }])
  · norm_num
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · rw [← Mathlib.Tactic.Primality.powMod_def]; decide +kernel
  · decide +kernel

theorem certificate89 : Nat.Prime 231020846477838401 ∧
 Nat.Prime 89 ∧
 (1+15170*89*0)^2+(15170*89*356)^2 = (231020846477838401:ℕ) ∧
 ((1+15170*89*0+15170*89*356*480646280):ℕ) % 231020846477838401 = 0 ∧
 ((34:ℕ)^2+1) % 89 = 0 ∧
 (0+356:ℕ) % 2 = 0 ∧
 ((480646280:ℕ)^2+1) % 231020846477838401 = 0 ∧
 (231020846477838401-1:ℕ) % 89^4 = 0 ∧
 (166671429649016001:ℕ)^89 % 231020846477838401 = 1 ∧
 (166671429649016001:ℕ) % 231020846477838401 ≠ 1 := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · primality (cert := .witnesses [.lucas { root := 6, primeFactors := [2,5,37,41,89] }])
  · norm_num
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · rw [← Mathlib.Tactic.Primality.powMod_def]; decide +kernel
  · decide +kernel

theorem certificate97 : Nat.Prime 35938229639822067601 ∧
 Nat.Prime 97 ∧
 (1+15170*97*0)^2+(15170*97*4074)^2 = (35938229639822067601:ℕ) ∧
 ((1+15170*97*0+15170*97*4074*5994850260):ℕ) % 35938229639822067601 = 0 ∧
 ((22:ℕ)^2+1) % 97 = 0 ∧
 (0+4074:ℕ) % 2 = 0 ∧
 ((5994850260:ℕ)^2+1) % 35938229639822067601 = 0 ∧
 (35938229639822067601-1:ℕ) % 97^4 = 0 ∧
 (21233492956300605683:ℕ)^97 % 35938229639822067601 = 1 ∧
 (21233492956300605683:ℕ) % 35938229639822067601 ≠ 1 := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · primality (cert := .witnesses [.lucas { root := 22, primeFactors := [2,3,5,7,37,41,97] }])
  · norm_num
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · rw [← Mathlib.Tactic.Primality.powMod_def]; decide +kernel
  · decide +kernel

end F23
