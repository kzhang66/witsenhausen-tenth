module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem distance945 : Included views knots 945 := included nil (by decide +kernel)
theorem distance946 : Included views knots 946 := included nil (by decide +kernel)
theorem distance947 : Included views knots 947 := included nil (by decide +kernel)
theorem distance948 : Included views knots 948 := included nil (by decide +kernel)
theorem distance949 : Included views knots 949 := included nil (by decide +kernel)
theorem distance950 : Included views knots 950 := included nil (by decide +kernel)
theorem distance951 : Included views knots 951 := included nil (by decide +kernel)
theorem distance952 : Included views knots 952 := included nil (by decide +kernel)
theorem distance953 : Included views knots 953 := included nil (by decide +kernel)
theorem distance954 : Included views knots 954 := included nil (by decide +kernel)
theorem gaps945 : Range (Included views knots) 945 955 := (merge (merge (merge (one (P:=Included views knots) (a:=945) distance945) (one (P:=Included views knots) (a:=946) distance946)) (merge (one (P:=Included views knots) (a:=947) distance947) (merge (one (P:=Included views knots) (a:=948) distance948) (one (P:=Included views knots) (a:=949) distance949)))) (merge (merge (one (P:=Included views knots) (a:=950) distance950) (one (P:=Included views knots) (a:=951) distance951)) (merge (one (P:=Included views knots) (a:=952) distance952) (merge (one (P:=Included views knots) (a:=953) distance953) (one (P:=Included views knots) (a:=954) distance954)))))
end
end ContactsV3.Hats.Check
