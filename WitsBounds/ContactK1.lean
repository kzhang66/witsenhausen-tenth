module

public import WitsBounds.TiltedRisk

@[expose] public section

namespace ContactK1
noncomputable section
def endpoint : ℝ := (261518240949/5000000000000)
/-- The numerical floor in the price table is a comparison constant here. -/
def pathValue : ℝ :=
  ((-5107833281566799875814815788)+7199995875825600000000000000-16666666666666666666667)/(4*10^28)
theorem arithmetic : endpoint < pathValue := by norm_num [endpoint,pathValue]
theorem rounded_debit :
    (5:ℝ)/(1200*100^2) ≤ 16666666666666666666667/(4*10^28) := by norm_num
end
end ContactK1
