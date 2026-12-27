module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem distance995 : Included views knots 995 := included nil (by decide +kernel)
theorem distance996 : Included views knots 996 := included nil (by decide +kernel)
theorem distance997 : Included views knots 997 := included nil (by decide +kernel)
theorem distance998 : Included views knots 998 := included nil (by decide +kernel)
theorem distance999 : Included views knots 999 := included nil (by decide +kernel)
theorem gaps995 : Range (Included views knots) 995 1000 := (merge (merge (one (P:=Included views knots) (a:=995) distance995) (one (P:=Included views knots) (a:=996) distance996)) (merge (one (P:=Included views knots) (a:=997) distance997) (merge (one (P:=Included views knots) (a:=998) distance998) (one (P:=Included views knots) (a:=999) distance999))))
end
end ContactsV3.Hats.Check
