module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem distance985 : Included views knots 985 := included nil (by decide +kernel)
theorem distance986 : Included views knots 986 := included nil (by decide +kernel)
theorem distance987 : Included views knots 987 := included nil (by decide +kernel)
theorem distance988 : Included views knots 988 := included nil (by decide +kernel)
theorem distance989 : Included views knots 989 := included nil (by decide +kernel)
theorem distance990 : Included views knots 990 := included nil (by decide +kernel)
theorem distance991 : Included views knots 991 := included nil (by decide +kernel)
theorem distance992 : Included views knots 992 := included nil (by decide +kernel)
theorem distance993 : Included views knots 993 := included nil (by decide +kernel)
theorem distance994 : Included views knots 994 := included nil (by decide +kernel)
theorem gaps985 : Range (Included views knots) 985 995 := (merge (merge (merge (one (P:=Included views knots) (a:=985) distance985) (one (P:=Included views knots) (a:=986) distance986)) (merge (one (P:=Included views knots) (a:=987) distance987) (merge (one (P:=Included views knots) (a:=988) distance988) (one (P:=Included views knots) (a:=989) distance989)))) (merge (merge (one (P:=Included views knots) (a:=990) distance990) (one (P:=Included views knots) (a:=991) distance991)) (merge (one (P:=Included views knots) (a:=992) distance992) (merge (one (P:=Included views knots) (a:=993) distance993) (one (P:=Included views knots) (a:=994) distance994)))))
end
end ContactsV3.Hats.Check
