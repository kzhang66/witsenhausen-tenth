module
public import WitsBounds.C3ProfLook
public import WitsBounds.C3FastWords
public import WitsBounds.C3FastLeaf
public import WitsBounds.RawOps
@[expose] public section
/-! AI-assisted. `batchF` is `batchQ` for the fixed tables, in the form which the kernel evaluates quickly. -/
namespace ContactsV3.Hats.Check
open Fast
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
#raw batchS stop views knots
def batchF (d n i z : ℕ) : Bool := batchS.raw views (knots d) d n i z
theorem batchF_ok (d i n z : ℕ) (h : batchF d n i z = true) : Run views knots d i (i+n) := by
  refine batchQ_ok views knots d i n z ?_
  rw [← batchS_eq,← congrFun (congrFun (congrFun (congrFun (congrFun (congrFun batchS.raw_eq views) (knots d)) d) n) i) z]
  exact h
end
end ContactsV3.Hats.Check
