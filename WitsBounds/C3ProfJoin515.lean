module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.C3ProfPack515_0
public import WitsBounds.C3ProfPack515_1
public import WitsBounds.C3ProfPack515_2
public import WitsBounds.C3ProfPack515_3
public import WitsBounds.C3ProfPack515_4
public import WitsBounds.C3ProfPack515_5
public import WitsBounds.C3ProfPack515_6
public import WitsBounds.C3ProfPack515_7

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval515_0 : Run views knots 515 0 4963 := (merge (merge (merge stamp515_0 stamp515_533) (merge stamp515_1158 stamp515_1783)) (merge (merge stamp515_2408 stamp515_3033) (merge stamp515_3803 stamp515_4615)))
theorem interval515_5122 : Run views knots 515 5122 5486 := stamp515_5122
theorem distance515 : Included views knots 515 := included (cons interval515_0 (cons interval515_5122 nil)) (by decide +kernel)
theorem interval516_0 : Run views knots 516 0 4962 := (merge (merge (merge stamp516_0 stamp516_535) (merge stamp516_1160 stamp516_1785)) (merge (merge stamp516_2410 stamp516_3035) (merge stamp516_3807 stamp516_4618)))
theorem interval516_5122 : Run views knots 516 5122 5485 := stamp516_5122
theorem distance516 : Included views knots 516 := included (cons interval516_0 (cons interval516_5122 nil)) (by decide +kernel)
theorem interval517_0 : Run views knots 517 0 4961 := (merge (merge (merge stamp517_0 stamp517_537) (merge stamp517_1162 stamp517_1787)) (merge (merge stamp517_2412 stamp517_3037) (merge stamp517_3812 stamp517_4619)))
theorem interval517_5122 : Run views knots 517 5122 5484 := stamp517_5122
theorem distance517 : Included views knots 517 := included (cons interval517_0 (cons interval517_5122 nil)) (by decide +kernel)
theorem interval518_0 : Run views knots 518 0 4960 := (merge (merge (merge stamp518_0 stamp518_539) (merge stamp518_1164 stamp518_1789)) (merge (merge stamp518_2414 stamp518_3039) (merge stamp518_3821 stamp518_4623)))
theorem interval518_5122 : Run views knots 518 5122 5483 := stamp518_5122
theorem distance518 : Included views knots 518 := included (cons interval518_0 (cons interval518_5122 nil)) (by decide +kernel)
theorem interval519_0 : Run views knots 519 0 4959 := (merge (merge (merge stamp519_0 stamp519_541) (merge stamp519_1166 stamp519_1791)) (merge (merge stamp519_2416 stamp519_3041) (merge stamp519_3832 stamp519_4626)))
theorem interval519_5122 : Run views knots 519 5122 5482 := stamp519_5122
theorem distance519 : Included views knots 519 := included (cons interval519_0 (cons interval519_5122 nil)) (by decide +kernel)
theorem interval520_0 : Run views knots 520 0 4958 := (merge (merge (merge stamp520_0 stamp520_541) (merge stamp520_1166 stamp520_1791)) (merge (merge stamp520_2416 stamp520_3041) (merge stamp520_3834 stamp520_4626)))
theorem interval520_5122 : Run views knots 520 5122 5481 := stamp520_5122
theorem distance520 : Included views knots 520 := included (cons interval520_0 (cons interval520_5122 nil)) (by decide +kernel)
theorem interval521_0 : Run views knots 521 0 4957 := (merge (merge (merge stamp521_0 stamp521_541) (merge stamp521_1166 stamp521_1791)) (merge (merge stamp521_2416 stamp521_3041) (merge stamp521_3836 stamp521_4627)))
theorem interval521_5122 : Run views knots 521 5122 5480 := stamp521_5122
theorem distance521 : Included views knots 521 := included (cons interval521_0 (cons interval521_5122 nil)) (by decide +kernel)
theorem interval522_0 : Run views knots 522 0 4956 := (merge (merge (merge stamp522_0 stamp522_544) (merge stamp522_1169 stamp522_1794)) (merge (merge stamp522_2419 stamp522_3044) (merge stamp522_3844 stamp522_4632)))
theorem interval522_5122 : Run views knots 522 5122 5193 := stamp522_5122
theorem interval522_5194 : Run views knots 522 5194 5479 := stamp522_5194
theorem distance522 : Included views knots 522 := included (cons interval522_0 (cons interval522_5122 (cons interval522_5194 nil))) (by decide +kernel)
theorem interval523_0 : Run views knots 523 0 4955 := (merge (merge (merge stamp523_0 stamp523_544) (merge stamp523_1169 stamp523_1794)) (merge (merge stamp523_2419 stamp523_3044) (merge stamp523_3854 stamp523_4638)))
theorem interval523_5122 : Run views knots 523 5122 5191 := stamp523_5122
theorem interval523_5196 : Run views knots 523 5196 5478 := stamp523_5196
theorem distance523 : Included views knots 523 := included (cons interval523_0 (cons interval523_5122 (cons interval523_5196 nil))) (by decide +kernel)
theorem interval524_0 : Run views knots 524 0 4954 := (merge (merge (merge stamp524_0 stamp524_546) (merge stamp524_1171 stamp524_1796)) (merge (merge stamp524_2421 stamp524_3046) (merge stamp524_3858 stamp524_4640)))
theorem interval524_5122 : Run views knots 524 5122 5188 := stamp524_5122
theorem interval524_5197 : Run views knots 524 5197 5477 := stamp524_5197
theorem distance524 : Included views knots 524 := included (cons interval524_0 (cons interval524_5122 (cons interval524_5197 nil))) (by decide +kernel)
theorem gaps515 : Range (Included views knots) 515 525 := (merge (merge (merge (one (P:=Included views knots) (a:=515) distance515) (one (P:=Included views knots) (a:=516) distance516)) (merge (one (P:=Included views knots) (a:=517) distance517) (merge (one (P:=Included views knots) (a:=518) distance518) (one (P:=Included views knots) (a:=519) distance519)))) (merge (merge (one (P:=Included views knots) (a:=520) distance520) (one (P:=Included views knots) (a:=521) distance521)) (merge (one (P:=Included views knots) (a:=522) distance522) (merge (one (P:=Included views knots) (a:=523) distance523) (one (P:=Included views knots) (a:=524) distance524)))))
end
end ContactsV3.Hats.Check
