module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.C3ProfPack495_0
public import WitsBounds.C3ProfPack495_1
public import WitsBounds.C3ProfPack495_2
public import WitsBounds.C3ProfPack495_3
public import WitsBounds.C3ProfPack495_4
public import WitsBounds.C3ProfPack495_5
public import WitsBounds.C3ProfPack495_6
public import WitsBounds.C3ProfPack495_7
public import WitsBounds.C3ProfPack495_8

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval495_0 : Run views knots 495 0 4983 := (merge (merge (merge stamp495_0 stamp495_472) (merge stamp495_962 stamp495_1462)) (merge (merge stamp495_1962 stamp495_2462) (merge stamp495_2979 (merge stamp495_3604 stamp495_4380))))
theorem interval495_5122 : Run views knots 495 5122 5506 := stamp495_5122
theorem distance495 : Included views knots 495 := included (cons interval495_0 (cons interval495_5122 nil)) (by decide +kernel)
theorem interval496_0 : Run views knots 496 0 4982 := (merge (merge (merge stamp496_0 stamp496_477) (merge stamp496_968 stamp496_1468)) (merge (merge stamp496_1968 stamp496_2468) (merge stamp496_3010 (merge stamp496_3635 stamp496_4428))))
theorem interval496_5122 : Run views knots 496 5122 5505 := stamp496_5122
theorem distance496 : Included views knots 496 := included (cons interval496_0 (cons interval496_5122 nil)) (by decide +kernel)
theorem interval497_0 : Run views knots 497 0 4981 := (merge (merge (merge stamp497_0 stamp497_481) (merge stamp497_976 stamp497_1478)) (merge (merge stamp497_1978 stamp497_2478) (merge stamp497_3033 (merge stamp497_3658 stamp497_4472))))
theorem interval497_5122 : Run views knots 497 5122 5504 := stamp497_5122
theorem distance497 : Included views knots 497 := included (cons interval497_0 (cons interval497_5122 nil)) (by decide +kernel)
theorem interval498_0 : Run views knots 498 0 4980 := (merge (merge (merge stamp498_0 stamp498_484) (merge stamp498_1001 stamp498_1513)) (merge (merge stamp498_2013 stamp498_2513) (merge stamp498_3083 (merge stamp498_3721 stamp498_4554))))
theorem interval498_5122 : Run views knots 498 5122 5503 := stamp498_5122
theorem distance498 : Included views knots 498 := included (cons interval498_0 (cons interval498_5122 nil)) (by decide +kernel)
theorem interval499_0 : Run views knots 499 0 4979 := (merge (merge (merge stamp499_0 stamp499_487) (merge stamp499_1028 stamp499_1549)) (merge (merge stamp499_2049 stamp499_2549) (merge stamp499_3123 (merge stamp499_3792 stamp499_4612))))
theorem interval499_5122 : Run views knots 499 5122 5502 := stamp499_5122
theorem distance499 : Included views knots 499 := included (cons interval499_0 (cons interval499_5122 nil)) (by decide +kernel)
theorem interval500_0 : Run views knots 500 0 4978 := (merge (merge (merge stamp500_0 stamp500_490) (merge stamp500_1045 stamp500_1578)) (merge (merge stamp500_2078 stamp500_2578) (merge stamp500_3157 (merge stamp500_3849 stamp500_4642))))
theorem interval500_5122 : Run views knots 500 5122 5501 := stamp500_5122
theorem distance500 : Included views knots 500 := included (cons interval500_0 (cons interval500_5122 nil)) (by decide +kernel)
theorem interval501_0 : Run views knots 501 0 4977 := (merge (merge (merge stamp501_0 stamp501_493) (merge stamp501_1057 stamp501_1611)) (merge (merge stamp501_2111 stamp501_2611) (merge stamp501_3205 (merge stamp501_3920 stamp501_4682))))
theorem interval501_5122 : Run views knots 501 5122 5500 := stamp501_5122
theorem distance501 : Included views knots 501 := included (cons interval501_0 (cons interval501_5122 nil)) (by decide +kernel)
theorem interval502_0 : Run views knots 502 0 4976 := (merge (merge (merge stamp502_0 stamp502_499) (merge stamp502_1068 stamp502_1644)) (merge (merge stamp502_2147 stamp502_2647) (merge stamp502_3256 (merge stamp502_4005 stamp502_4771))))
theorem interval502_5122 : Run views knots 502 5122 5499 := stamp502_5122
theorem distance502 : Included views knots 502 := included (cons interval502_0 (cons interval502_5122 nil)) (by decide +kernel)
theorem interval503_0 : Run views knots 503 0 4975 := (merge (merge (merge stamp503_0 stamp503_504) (merge stamp503_1082 stamp503_1682)) (merge (merge stamp503_2184 stamp503_2684) (merge stamp503_3309 (merge stamp503_4081 stamp503_4935))))
theorem interval503_5122 : Run views knots 503 5122 5498 := stamp503_5122
theorem distance503 : Included views knots 503 := included (cons interval503_0 (cons interval503_5122 nil)) (by decide +kernel)
theorem interval504_0 : Run views knots 504 0 4974 := (merge (merge (merge stamp504_0 stamp504_509) (merge stamp504_1101 stamp504_1715)) (merge (merge stamp504_2226 stamp504_2740) (merge stamp504_3365 stamp504_4172)))
theorem interval504_5122 : Run views knots 504 5122 5497 := stamp504_5122
theorem distance504 : Included views knots 504 := included (cons interval504_0 (cons interval504_5122 nil)) (by decide +kernel)
theorem gaps495 : Range (Included views knots) 495 505 := (merge (merge (merge (one (P:=Included views knots) (a:=495) distance495) (one (P:=Included views knots) (a:=496) distance496)) (merge (one (P:=Included views knots) (a:=497) distance497) (merge (one (P:=Included views knots) (a:=498) distance498) (one (P:=Included views knots) (a:=499) distance499)))) (merge (merge (one (P:=Included views knots) (a:=500) distance500) (one (P:=Included views knots) (a:=501) distance501)) (merge (one (P:=Included views knots) (a:=502) distance502) (merge (one (P:=Included views knots) (a:=503) distance503) (one (P:=Included views knots) (a:=504) distance504)))))
end
end ContactsV3.Hats.Check
