module

public import WitsBounds.TailK1

@[expose] public section

namespace Four
set_option maxRecDepth 8192
set_option maxHeartbeats 5000000

theorem tail3 : 19890325787066 / (10:ℝ)^20 ≤
    tailExpr (9/100) (11000000000000000/500534188186541) := by
  have e := tail_rule 3 11000000000000000 500534188186541 19890325787066 (by decide) (by decide +kernel)
  norm_num at e ⊢
  exact e

theorem tail4 : 21135457370233 / (10:ℝ)^20 ≤
    tailExpr (16/100) (111805000000000000/5007498135030289) := by
  have e := tail_rule 4 111805000000000000 5007498135030289 21135457370233 (by decide) (by decide +kernel)
  norm_num at e ⊢
  exact e

theorem tail5 : 24279039831679 / (10:ℝ)^20 ≤
    tailExpr (25/100) (22495000000000000/1001747078198103) := by
  have e := tail_rule 5 22495000000000000 1001747078198103 24279039831679 (by decide) (by decide +kernel)
  norm_num at e ⊢
  exact e

theorem one_arithmetic :
    522165826446 / (10:ℝ)^13 < 5221658150225 / (10:ℝ)^14 + tailExpr (1/100) (1251/50) := by
  linarith only [tail1]
end Four
