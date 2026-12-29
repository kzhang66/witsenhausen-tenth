module

public import WitsBounds.C3ProfLook
public import WitsBounds.C3AreaFull
public import WitsBounds.C3ProfFinish

@[expose] public section

section


/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
open Fast
theorem encode6000 : Represent views checkedRows 6000 :=
  authentic (v:=view6000) (xs:=row6000) (by decide +kernel)
theorem correct6000 : Range (Represent views checkedRows) 6000 6001 := (one (P:=Represent views checkedRows) (a:=6000) encode6000)
#print axioms correct6000
end
end ContactsV3.Hats.Check

end
