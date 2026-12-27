module

public import WitsBounds.TailGrid

@[expose] public section

namespace Four
set_option maxRecDepth 8192
set_option maxHeartbeats 5000000
theorem tail1 : 114243071312 / (10:ℝ)^20 ≤ tailExpr (1/100) (1251/50) := by
  have e := tail_rule 1 1251 50 114243071312 (by decide) (by decide +kernel)
  norm_num at e ⊢
  exact e
end Four
