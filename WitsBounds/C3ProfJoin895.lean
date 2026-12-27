module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem distance895 : Included views knots 895 := included nil (by decide +kernel)
theorem distance896 : Included views knots 896 := included nil (by decide +kernel)
theorem distance897 : Included views knots 897 := included nil (by decide +kernel)
theorem distance898 : Included views knots 898 := included nil (by decide +kernel)
theorem distance899 : Included views knots 899 := included nil (by decide +kernel)
theorem distance900 : Included views knots 900 := included nil (by decide +kernel)
theorem distance901 : Included views knots 901 := included nil (by decide +kernel)
theorem distance902 : Included views knots 902 := included nil (by decide +kernel)
theorem distance903 : Included views knots 903 := included nil (by decide +kernel)
theorem distance904 : Included views knots 904 := included nil (by decide +kernel)
theorem gaps895 : Range (Included views knots) 895 905 := (merge (merge (merge (one (P:=Included views knots) (a:=895) distance895) (one (P:=Included views knots) (a:=896) distance896)) (merge (one (P:=Included views knots) (a:=897) distance897) (merge (one (P:=Included views knots) (a:=898) distance898) (one (P:=Included views knots) (a:=899) distance899)))) (merge (merge (one (P:=Included views knots) (a:=900) distance900) (one (P:=Included views knots) (a:=901) distance901)) (merge (one (P:=Included views knots) (a:=902) distance902) (merge (one (P:=Included views knots) (a:=903) distance903) (one (P:=Included views knots) (a:=904) distance904)))))
end
end ContactsV3.Hats.Check
