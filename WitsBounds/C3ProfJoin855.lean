module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.C3ProfPack855_0
public import WitsBounds.C3ProfPack855_1
public import WitsBounds.C3ProfPack855_2

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval855_0 : Run views knots 855 0 35 := stamp855_0
theorem interval855_196 : Run views knots 855 196 832 := stamp855_196
theorem interval855_4416 : Run views knots 855 4416 4623 := stamp855_4416
theorem distance855 : Included views knots 855 := included (cons interval855_0 (cons interval855_196 (cons interval855_4416 nil))) (by decide +kernel)
theorem interval856_0 : Run views knots 856 0 34 := stamp856_0
theorem interval856_196 : Run views knots 856 196 815 := stamp856_196
theorem interval856_4450 : Run views knots 856 4450 4622 := stamp856_4450
theorem distance856 : Included views knots 856 := included (cons interval856_0 (cons interval856_196 (cons interval856_4450 nil))) (by decide +kernel)
theorem interval857_0 : Run views knots 857 0 33 := stamp857_0
theorem interval857_196 : Run views knots 857 196 795 := stamp857_196
theorem interval857_4456 : Run views knots 857 4456 4621 := stamp857_4456
theorem distance857 : Included views knots 857 := included (cons interval857_0 (cons interval857_196 (cons interval857_4456 nil))) (by decide +kernel)
theorem interval858_0 : Run views knots 858 0 32 := stamp858_0
theorem interval858_196 : Run views knots 858 196 783 := stamp858_196
theorem interval858_4456 : Run views knots 858 4456 4620 := stamp858_4456
theorem distance858 : Included views knots 858 := included (cons interval858_0 (cons interval858_196 (cons interval858_4456 nil))) (by decide +kernel)
theorem interval859_0 : Run views knots 859 0 31 := stamp859_0
theorem interval859_196 : Run views knots 859 196 765 := stamp859_196
theorem interval859_4457 : Run views knots 859 4457 4619 := stamp859_4457
theorem distance859 : Included views knots 859 := included (cons interval859_0 (cons interval859_196 (cons interval859_4457 nil))) (by decide +kernel)
theorem interval860_0 : Run views knots 860 0 30 := stamp860_0
theorem interval860_196 : Run views knots 860 196 748 := stamp860_196
theorem interval860_4459 : Run views knots 860 4459 4618 := stamp860_4459
theorem distance860 : Included views knots 860 := included (cons interval860_0 (cons interval860_196 (cons interval860_4459 nil))) (by decide +kernel)
theorem interval861_0 : Run views knots 861 0 29 := stamp861_0
theorem interval861_196 : Run views knots 861 196 731 := stamp861_196
theorem interval861_4461 : Run views knots 861 4461 4462 := stamp861_4461
theorem interval861_4465 : Run views knots 861 4465 4617 := stamp861_4465
theorem distance861 : Included views knots 861 := included (cons interval861_0 (cons interval861_196 (cons interval861_4461 (cons interval861_4465 nil)))) (by decide +kernel)
theorem interval862_0 : Run views knots 862 0 28 := stamp862_0
theorem interval862_196 : Run views knots 862 196 716 := stamp862_196
theorem interval862_4470 : Run views knots 862 4470 4616 := stamp862_4470
theorem distance862 : Included views knots 862 := included (cons interval862_0 (cons interval862_196 (cons interval862_4470 nil))) (by decide +kernel)
theorem interval863_0 : Run views knots 863 0 27 := stamp863_0
theorem interval863_196 : Run views knots 863 196 702 := stamp863_196
theorem interval863_4475 : Run views knots 863 4475 4615 := stamp863_4475
theorem distance863 : Included views knots 863 := included (cons interval863_0 (cons interval863_196 (cons interval863_4475 nil))) (by decide +kernel)
theorem interval864_0 : Run views knots 864 0 26 := stamp864_0
theorem interval864_196 : Run views knots 864 196 686 := stamp864_196
theorem interval864_4478 : Run views knots 864 4478 4614 := stamp864_4478
theorem distance864 : Included views knots 864 := included (cons interval864_0 (cons interval864_196 (cons interval864_4478 nil))) (by decide +kernel)
theorem gaps855 : Range (Included views knots) 855 865 := (merge (merge (merge (one (P:=Included views knots) (a:=855) distance855) (one (P:=Included views knots) (a:=856) distance856)) (merge (one (P:=Included views knots) (a:=857) distance857) (merge (one (P:=Included views knots) (a:=858) distance858) (one (P:=Included views knots) (a:=859) distance859)))) (merge (merge (one (P:=Included views knots) (a:=860) distance860) (one (P:=Included views knots) (a:=861) distance861)) (merge (one (P:=Included views knots) (a:=862) distance862) (merge (one (P:=Included views knots) (a:=863) distance863) (one (P:=Included views knots) (a:=864) distance864)))))
end
end ContactsV3.Hats.Check
