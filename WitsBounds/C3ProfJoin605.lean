module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.C3ProfPack605_0
public import WitsBounds.C3ProfPack605_1
public import WitsBounds.C3ProfPack605_2
public import WitsBounds.C3ProfPack605_3
public import WitsBounds.C3ProfPack605_4
public import WitsBounds.C3ProfPack605_5
public import WitsBounds.C3ProfPack605_6
public import WitsBounds.C3ProfPack605_7
public import WitsBounds.C3ProfPack605_8

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval605_0 : Run views knots 605 0 4873 := (merge (merge (merge stamp605_0 stamp605_492) (merge stamp605_981 stamp605_1459)) (merge (merge stamp605_1923 stamp605_2423) (merge stamp605_2903 (merge stamp605_3451 stamp605_4230))))
theorem interval605_5221 : Run views knots 605 5221 5396 := stamp605_5221
theorem distance605 : Included views knots 605 := included (cons interval605_0 (cons interval605_5221 nil)) (by decide +kernel)
theorem interval606_0 : Run views knots 606 0 4872 := (merge (merge (merge stamp606_0 stamp606_491) (merge stamp606_977 stamp606_1447)) (merge (merge stamp606_1924 stamp606_2424) (merge stamp606_2907 (merge stamp606_3452 stamp606_4225))))
theorem interval606_5221 : Run views knots 606 5221 5395 := stamp606_5221
theorem distance606 : Included views knots 606 := included (cons interval606_0 (cons interval606_5221 nil)) (by decide +kernel)
theorem interval607_0 : Run views knots 607 0 4871 := (merge (merge (merge stamp607_0 stamp607_492) (merge stamp607_971 stamp607_1431)) (merge (merge stamp607_1920 stamp607_2420) (merge stamp607_2908 (merge stamp607_3436 stamp607_4200))))
theorem interval607_5221 : Run views knots 607 5221 5394 := stamp607_5221
theorem distance607 : Included views knots 607 := included (cons interval607_0 (cons interval607_5221 nil)) (by decide +kernel)
theorem interval608_0 : Run views knots 608 0 4870 := (merge (merge (merge stamp608_0 stamp608_490) (merge stamp608_962 stamp608_1418)) (merge (merge stamp608_1917 stamp608_2417) (merge stamp608_2915 (merge stamp608_3438 stamp608_4195))))
theorem interval608_5221 : Run views knots 608 5221 5393 := stamp608_5221
theorem distance608 : Included views knots 608 := included (cons interval608_0 (cons interval608_5221 nil)) (by decide +kernel)
theorem interval609_0 : Run views knots 609 0 4869 := (merge (merge (merge stamp609_0 stamp609_489) (merge stamp609_955 stamp609_1411)) (merge (merge stamp609_1911 stamp609_2411) (merge stamp609_2911 (merge stamp609_3437 stamp609_4193))))
theorem interval609_5221 : Run views knots 609 5221 5392 := stamp609_5221
theorem distance609 : Included views knots 609 := included (cons interval609_0 (cons interval609_5221 nil)) (by decide +kernel)
theorem interval610_0 : Run views knots 610 0 4868 := (merge (merge (merge stamp610_0 stamp610_486) (merge stamp610_940 stamp610_1396)) (merge (merge stamp610_1896 stamp610_2396) (merge stamp610_2896 (merge stamp610_3414 stamp610_4159))))
theorem interval610_5221 : Run views knots 610 5221 5391 := stamp610_5221
theorem distance610 : Included views knots 610 := included (cons interval610_0 (cons interval610_5221 nil)) (by decide +kernel)
theorem interval611_0 : Run views knots 611 0 4867 := (merge (merge (merge stamp611_0 stamp611_484) (merge stamp611_936 stamp611_1394)) (merge (merge stamp611_1894 stamp611_2394) (merge stamp611_2894 (merge stamp611_3409 stamp611_4148))))
theorem interval611_5221 : Run views knots 611 5221 5390 := stamp611_5221
theorem distance611 : Included views knots 611 := included (cons interval611_0 (cons interval611_5221 nil)) (by decide +kernel)
theorem interval612_0 : Run views knots 612 0 4866 := (merge (merge (merge stamp612_0 stamp612_481) (merge stamp612_930 stamp612_1395)) (merge (merge stamp612_1895 stamp612_2395) (merge stamp612_2895 (merge stamp612_3408 stamp612_4142))))
theorem interval612_5221 : Run views knots 612 5221 5389 := stamp612_5221
theorem distance612 : Included views knots 612 := included (cons interval612_0 (cons interval612_5221 nil)) (by decide +kernel)
theorem interval613_0 : Run views knots 613 0 4865 := (merge (merge (merge stamp613_0 stamp613_482) (merge stamp613_933 stamp613_1408)) (merge (merge stamp613_1908 stamp613_2408) (merge stamp613_2908 (merge stamp613_3418 stamp613_4151))))
theorem interval613_5220 : Run views knots 613 5220 5388 := stamp613_5220
theorem distance613 : Included views knots 613 := included (cons interval613_0 (cons interval613_5220 nil)) (by decide +kernel)
theorem interval614_0 : Run views knots 614 0 4864 := (merge (merge (merge stamp614_0 stamp614_483) (merge stamp614_935 stamp614_1419)) (merge (merge stamp614_1919 stamp614_2419) (merge stamp614_2919 (merge stamp614_3428 stamp614_4161))))
theorem interval614_5220 : Run views knots 614 5220 5387 := stamp614_5220
theorem distance614 : Included views knots 614 := included (cons interval614_0 (cons interval614_5220 nil)) (by decide +kernel)
theorem gaps605 : Range (Included views knots) 605 615 := (merge (merge (merge (one (P:=Included views knots) (a:=605) distance605) (one (P:=Included views knots) (a:=606) distance606)) (merge (one (P:=Included views knots) (a:=607) distance607) (merge (one (P:=Included views knots) (a:=608) distance608) (one (P:=Included views knots) (a:=609) distance609)))) (merge (merge (one (P:=Included views knots) (a:=610) distance610) (one (P:=Included views knots) (a:=611) distance611)) (merge (one (P:=Included views knots) (a:=612) distance612) (merge (one (P:=Included views knots) (a:=613) distance613) (one (P:=Included views knots) (a:=614) distance614)))))
end
end ContactsV3.Hats.Check
