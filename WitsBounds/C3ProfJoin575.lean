module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.C3ProfPack575_0
public import WitsBounds.C3ProfPack575_1
public import WitsBounds.C3ProfPack575_2
public import WitsBounds.C3ProfPack575_3
public import WitsBounds.C3ProfPack575_4
public import WitsBounds.C3ProfPack575_5
public import WitsBounds.C3ProfPack575_6
public import WitsBounds.C3ProfPack575_7

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval575_0 : Run views knots 575 0 4903 := (merge (merge (merge stamp575_0 stamp575_549) (merge stamp575_1162 stamp575_1729)) (merge (merge stamp575_2243 stamp575_2771) (merge stamp575_3415 stamp575_4248)))
theorem interval575_5224 : Run views knots 575 5224 5426 := stamp575_5224
theorem distance575 : Included views knots 575 := included (cons interval575_0 (cons interval575_5224 nil)) (by decide +kernel)
theorem interval576_0 : Run views knots 576 0 4902 := (merge (merge (merge stamp576_0 stamp576_549) (merge stamp576_1161 stamp576_1722)) (merge (merge stamp576_2235 stamp576_2772) (merge stamp576_3402 stamp576_4235)))
theorem interval576_5223 : Run views knots 576 5223 5425 := stamp576_5223
theorem distance576 : Included views knots 576 := included (cons interval576_0 (cons interval576_5223 nil)) (by decide +kernel)
theorem interval577_0 : Run views knots 577 0 4901 := (merge (merge (merge stamp577_0 stamp577_548) (merge stamp577_1160 stamp577_1714)) (merge (merge stamp577_2215 stamp577_2757) (merge stamp577_3372 stamp577_4205)))
theorem interval577_5223 : Run views knots 577 5223 5424 := stamp577_5223
theorem distance577 : Included views knots 577 := included (cons interval577_0 (cons interval577_5223 nil)) (by decide +kernel)
theorem interval578_0 : Run views knots 578 0 4900 := (merge (merge (merge stamp578_0 stamp578_547) (merge stamp578_1156 stamp578_1697)) (merge (merge stamp578_2197 stamp578_2728) (merge stamp578_3313 stamp578_4143)))
theorem interval578_5223 : Run views knots 578 5223 5423 := stamp578_5223
theorem distance578 : Included views knots 578 := included (cons interval578_0 (cons interval578_5223 nil)) (by decide +kernel)
theorem interval579_0 : Run views knots 579 0 4899 := (merge (merge (merge stamp579_0 stamp579_546) (merge stamp579_1150 stamp579_1684)) (merge (merge stamp579_2184 stamp579_2712) (merge stamp579_3299 stamp579_4116)))
theorem interval579_5223 : Run views knots 579 5223 5422 := stamp579_5223
theorem distance579 : Included views knots 579 := included (cons interval579_0 (cons interval579_5223 nil)) (by decide +kernel)
theorem interval580_0 : Run views knots 580 0 4898 := (merge (merge (merge stamp580_0 stamp580_543) (merge stamp580_1141 stamp580_1668)) (merge (merge stamp580_2168 stamp580_2684) (merge stamp580_3273 stamp580_4081)))
theorem interval580_5223 : Run views knots 580 5223 5421 := stamp580_5223
theorem distance580 : Included views knots 580 := included (cons interval580_0 (cons interval580_5223 nil)) (by decide +kernel)
theorem interval581_0 : Run views knots 581 0 4897 := (merge (merge (merge stamp581_0 stamp581_541) (merge stamp581_1125 stamp581_1649)) (merge (merge stamp581_2149 stamp581_2651) (merge stamp581_3231 (merge stamp581_4022 stamp581_4890))))
theorem interval581_5223 : Run views knots 581 5223 5420 := stamp581_5223
theorem distance581 : Included views knots 581 := included (cons interval581_0 (cons interval581_5223 nil)) (by decide +kernel)
theorem interval582_0 : Run views knots 582 0 4896 := (merge (merge (merge stamp582_0 stamp582_537) (merge stamp582_1109 stamp582_1628)) (merge (merge stamp582_2128 stamp582_2628) (merge stamp582_3211 (merge stamp582_3991 stamp582_4799))))
theorem interval582_5223 : Run views knots 582 5223 5419 := stamp582_5223
theorem distance582 : Included views knots 582 := included (cons interval582_0 (cons interval582_5223 nil)) (by decide +kernel)
theorem interval583_0 : Run views knots 583 0 4895 := (merge (merge (merge stamp583_0 stamp583_533) (merge stamp583_1096 stamp583_1610)) (merge (merge stamp583_2110 stamp583_2610) (merge stamp583_3176 (merge stamp583_3942 stamp583_4709))))
theorem interval583_5223 : Run views knots 583 5223 5418 := stamp583_5223
theorem distance583 : Included views knots 583 := included (cons interval583_0 (cons interval583_5223 nil)) (by decide +kernel)
theorem interval584_0 : Run views knots 584 0 4894 := (merge (merge (merge stamp584_0 stamp584_532) (merge stamp584_1087 stamp584_1596)) (merge (merge stamp584_2096 stamp584_2596) (merge stamp584_3145 (merge stamp584_3898 stamp584_4661))))
theorem interval584_5223 : Run views knots 584 5223 5417 := stamp584_5223
theorem distance584 : Included views knots 584 := included (cons interval584_0 (cons interval584_5223 nil)) (by decide +kernel)
theorem gaps575 : Range (Included views knots) 575 585 := (merge (merge (merge (one (P:=Included views knots) (a:=575) distance575) (one (P:=Included views knots) (a:=576) distance576)) (merge (one (P:=Included views knots) (a:=577) distance577) (merge (one (P:=Included views knots) (a:=578) distance578) (one (P:=Included views knots) (a:=579) distance579)))) (merge (merge (one (P:=Included views knots) (a:=580) distance580) (one (P:=Included views knots) (a:=581) distance581)) (merge (one (P:=Included views knots) (a:=582) distance582) (merge (one (P:=Included views knots) (a:=583) distance583) (one (P:=Included views knots) (a:=584) distance584)))))
end
end ContactsV3.Hats.Check
