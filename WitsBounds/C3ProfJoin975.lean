module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem distance975 : Included views knots 975 := included nil (by decide +kernel)
theorem distance976 : Included views knots 976 := included nil (by decide +kernel)
theorem distance977 : Included views knots 977 := included nil (by decide +kernel)
theorem distance978 : Included views knots 978 := included nil (by decide +kernel)
theorem distance979 : Included views knots 979 := included nil (by decide +kernel)
theorem distance980 : Included views knots 980 := included nil (by decide +kernel)
theorem distance981 : Included views knots 981 := included nil (by decide +kernel)
theorem distance982 : Included views knots 982 := included nil (by decide +kernel)
theorem distance983 : Included views knots 983 := included nil (by decide +kernel)
theorem distance984 : Included views knots 984 := included nil (by decide +kernel)
theorem gaps975 : Range (Included views knots) 975 985 := (merge (merge (merge (one (P:=Included views knots) (a:=975) distance975) (one (P:=Included views knots) (a:=976) distance976)) (merge (one (P:=Included views knots) (a:=977) distance977) (merge (one (P:=Included views knots) (a:=978) distance978) (one (P:=Included views knots) (a:=979) distance979)))) (merge (merge (one (P:=Included views knots) (a:=980) distance980) (one (P:=Included views knots) (a:=981) distance981)) (merge (one (P:=Included views knots) (a:=982) distance982) (merge (one (P:=Included views knots) (a:=983) distance983) (one (P:=Included views knots) (a:=984) distance984)))))
end
end ContactsV3.Hats.Check
