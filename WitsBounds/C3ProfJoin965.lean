module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem distance965 : Included views knots 965 := included nil (by decide +kernel)
theorem distance966 : Included views knots 966 := included nil (by decide +kernel)
theorem distance967 : Included views knots 967 := included nil (by decide +kernel)
theorem distance968 : Included views knots 968 := included nil (by decide +kernel)
theorem distance969 : Included views knots 969 := included nil (by decide +kernel)
theorem distance970 : Included views knots 970 := included nil (by decide +kernel)
theorem distance971 : Included views knots 971 := included nil (by decide +kernel)
theorem distance972 : Included views knots 972 := included nil (by decide +kernel)
theorem distance973 : Included views knots 973 := included nil (by decide +kernel)
theorem distance974 : Included views knots 974 := included nil (by decide +kernel)
theorem gaps965 : Range (Included views knots) 965 975 := (merge (merge (merge (one (P:=Included views knots) (a:=965) distance965) (one (P:=Included views knots) (a:=966) distance966)) (merge (one (P:=Included views knots) (a:=967) distance967) (merge (one (P:=Included views knots) (a:=968) distance968) (one (P:=Included views knots) (a:=969) distance969)))) (merge (merge (one (P:=Included views knots) (a:=970) distance970) (one (P:=Included views knots) (a:=971) distance971)) (merge (one (P:=Included views knots) (a:=972) distance972) (merge (one (P:=Included views knots) (a:=973) distance973) (one (P:=Included views knots) (a:=974) distance974)))))
end
end ContactsV3.Hats.Check
