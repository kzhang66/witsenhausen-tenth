module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem distance905 : Included views knots 905 := included nil (by decide +kernel)
theorem distance906 : Included views knots 906 := included nil (by decide +kernel)
theorem distance907 : Included views knots 907 := included nil (by decide +kernel)
theorem distance908 : Included views knots 908 := included nil (by decide +kernel)
theorem distance909 : Included views knots 909 := included nil (by decide +kernel)
theorem distance910 : Included views knots 910 := included nil (by decide +kernel)
theorem distance911 : Included views knots 911 := included nil (by decide +kernel)
theorem distance912 : Included views knots 912 := included nil (by decide +kernel)
theorem distance913 : Included views knots 913 := included nil (by decide +kernel)
theorem distance914 : Included views knots 914 := included nil (by decide +kernel)
theorem gaps905 : Range (Included views knots) 905 915 := (merge (merge (merge (one (P:=Included views knots) (a:=905) distance905) (one (P:=Included views knots) (a:=906) distance906)) (merge (one (P:=Included views knots) (a:=907) distance907) (merge (one (P:=Included views knots) (a:=908) distance908) (one (P:=Included views knots) (a:=909) distance909)))) (merge (merge (one (P:=Included views knots) (a:=910) distance910) (one (P:=Included views knots) (a:=911) distance911)) (merge (one (P:=Included views knots) (a:=912) distance912) (merge (one (P:=Included views knots) (a:=913) distance913) (one (P:=Included views knots) (a:=914) distance914)))))
end
end ContactsV3.Hats.Check
