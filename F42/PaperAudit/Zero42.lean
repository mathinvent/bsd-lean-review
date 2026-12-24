module
public import PaperAudit.Threshold41
public import PaperAudit.Series41
public section
open Filter Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option exponentiation.threshold 6500
namespace F42

theorem discOuter : (5:ℚ)/10^1204+28200*(1/200)^2 < 246*(1/200) := by
  norm_num

theorem discInner : (5:ℚ)/10^1204+28200*(9/(4*10^1206))^2 < 246*(9/(4*10^1206)) := by
  norm_num

theorem outerTail : (28000:ℚ)/(1-1/200)<28200 ∧ (5905-(1:ℚ)/10^1203)/24>246 := by
  norm_num

theorem uniqueReal : ∀ (G : ℝ → ℝ) (u v : ℝ), StrictMonoOn G (Set.Icc (-9/100) (1/4)) →
    u ∈ Set.Icc (-9/100) (1/4) → v ∈ Set.Icc (-9/100) (1/4) →
    G u=0 → G v=0 → u=v := by
  intro G u v h a b p q
  exact h.injOn a b (p.trans q.symm)

theorem axisCondition : ∀ x y : ℝ, 2*x*y=0 → x=0 ∨ y=0 := by
  intros
  simp_all

theorem stripTerm0 : 814*((3^0/(1*3) -3^2/(6*5) +3^4/(120*7) -3^6/(5040*9) +3^8/(362880*11) -3^10/(39916800*13)):ℚ)-189/3 > 30 := by
  norm_num

theorem stripTerm1 : 814*((3^0/(1*5) -3^2/(6*7) +3^4/(120*9) -3^6/(5040*11) +3^8/(362880*13) -3^10/(39916800*15)):ℚ)-189/5 > 1 := by
  norm_num

theorem stripTerm2 : 814*((3^0/(1*7) -3^2/(6*9) +3^4/(120*11) -3^6/(5040*13) +3^8/(362880*15) -3^10/(39916800*17)):ℚ)-189/7 > -5 := by
  norm_num

theorem stripTerm3 : 814*((3^0/(1*9) -3^2/(6*11) +3^4/(120*13) -3^6/(5040*15) +3^8/(362880*17) -3^10/(39916800*19)):ℚ)-189/9 > -7 := by
  norm_num

theorem stripTail : (189:ℚ)*3^8/(11*362880)*130/121 < 1 ∧
    (30:ℚ)-5*81/120-7*729/5040-1-16 > 8 ∧ (3:ℚ)*49/50-6.5/5>0 := by
  norm_num

theorem markedBound : (96:ℚ)*7000/5905<114 := by norm_num

end F42
