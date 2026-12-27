module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem distance925 : Included views knots 925 := included nil (by decide +kernel)
theorem distance926 : Included views knots 926 := included nil (by decide +kernel)
theorem distance927 : Included views knots 927 := included nil (by decide +kernel)
theorem distance928 : Included views knots 928 := included nil (by decide +kernel)
theorem distance929 : Included views knots 929 := included nil (by decide +kernel)
theorem distance930 : Included views knots 930 := included nil (by decide +kernel)
theorem distance931 : Included views knots 931 := included nil (by decide +kernel)
theorem distance932 : Included views knots 932 := included nil (by decide +kernel)
theorem distance933 : Included views knots 933 := included nil (by decide +kernel)
theorem distance934 : Included views knots 934 := included nil (by decide +kernel)
theorem gaps925 : Range (Included views knots) 925 935 := (merge (merge (merge (one (P:=Included views knots) (a:=925) distance925) (one (P:=Included views knots) (a:=926) distance926)) (merge (one (P:=Included views knots) (a:=927) distance927) (merge (one (P:=Included views knots) (a:=928) distance928) (one (P:=Included views knots) (a:=929) distance929)))) (merge (merge (one (P:=Included views knots) (a:=930) distance930) (one (P:=Included views knots) (a:=931) distance931)) (merge (one (P:=Included views knots) (a:=932) distance932) (merge (one (P:=Included views knots) (a:=933) distance933) (one (P:=Included views knots) (a:=934) distance934)))))
end
end ContactsV3.Hats.Check
