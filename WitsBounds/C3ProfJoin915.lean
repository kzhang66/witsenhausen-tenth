module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem distance915 : Included views knots 915 := included nil (by decide +kernel)
theorem distance916 : Included views knots 916 := included nil (by decide +kernel)
theorem distance917 : Included views knots 917 := included nil (by decide +kernel)
theorem distance918 : Included views knots 918 := included nil (by decide +kernel)
theorem distance919 : Included views knots 919 := included nil (by decide +kernel)
theorem distance920 : Included views knots 920 := included nil (by decide +kernel)
theorem distance921 : Included views knots 921 := included nil (by decide +kernel)
theorem distance922 : Included views knots 922 := included nil (by decide +kernel)
theorem distance923 : Included views knots 923 := included nil (by decide +kernel)
theorem distance924 : Included views knots 924 := included nil (by decide +kernel)
theorem gaps915 : Range (Included views knots) 915 925 := (merge (merge (merge (one (P:=Included views knots) (a:=915) distance915) (one (P:=Included views knots) (a:=916) distance916)) (merge (one (P:=Included views knots) (a:=917) distance917) (merge (one (P:=Included views knots) (a:=918) distance918) (one (P:=Included views knots) (a:=919) distance919)))) (merge (merge (one (P:=Included views knots) (a:=920) distance920) (one (P:=Included views knots) (a:=921) distance921)) (merge (one (P:=Included views knots) (a:=922) distance922) (merge (one (P:=Included views knots) (a:=923) distance923) (one (P:=Included views knots) (a:=924) distance924)))))
end
end ContactsV3.Hats.Check
