module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.C3ProfPack565_0
public import WitsBounds.C3ProfPack565_1
public import WitsBounds.C3ProfPack565_2
public import WitsBounds.C3ProfPack565_3
public import WitsBounds.C3ProfPack565_4
public import WitsBounds.C3ProfPack565_5
public import WitsBounds.C3ProfPack565_6
public import WitsBounds.C3ProfPack565_7

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval565_0 : Run views knots 565 0 4913 := (merge (merge (merge stamp565_0 stamp565_564) (merge stamp565_1184 stamp565_1809)) (merge (merge stamp565_2339 stamp565_2895) (merge stamp565_3634 stamp565_4467)))
theorem interval565_5225 : Run views knots 565 5225 5436 := stamp565_5225
theorem distance565 : Included views knots 565 := included (cons interval565_0 (cons interval565_5225 nil)) (by decide +kernel)
theorem interval566_0 : Run views knots 566 0 4912 := (merge (merge (merge stamp566_0 stamp566_562) (merge stamp566_1181 stamp566_1806)) (merge (merge stamp566_2327 stamp566_2880) (merge stamp566_3609 stamp566_4442)))
theorem interval566_5225 : Run views knots 566 5225 5435 := stamp566_5225
theorem distance566 : Included views knots 566 := included (cons interval566_0 (cons interval566_5225 nil)) (by decide +kernel)
theorem interval567_0 : Run views knots 567 0 4911 := (merge (merge (merge stamp567_0 stamp567_561) (merge stamp567_1179 stamp567_1803)) (merge (merge stamp567_2311 stamp567_2855) (merge stamp567_3567 stamp567_4400)))
theorem interval567_5224 : Run views knots 567 5224 5434 := stamp567_5224
theorem distance567 : Included views knots 567 := included (cons interval567_0 (cons interval567_5224 nil)) (by decide +kernel)
theorem interval568_0 : Run views knots 568 0 4910 := (merge (merge (merge stamp568_0 stamp568_560) (merge stamp568_1178 stamp568_1800)) (merge (merge stamp568_2302 stamp568_2836) (merge stamp568_3541 stamp568_4374)))
theorem interval568_5224 : Run views knots 568 5224 5433 := stamp568_5224
theorem distance568 : Included views knots 568 := included (cons interval568_0 (cons interval568_5224 nil)) (by decide +kernel)
theorem interval569_0 : Run views knots 569 0 4909 := (merge (merge (merge stamp569_0 stamp569_558) (merge stamp569_1175 stamp569_1794)) (merge (merge stamp569_2294 stamp569_2831) (merge stamp569_3529 stamp569_4362)))
theorem interval569_5224 : Run views knots 569 5224 5432 := stamp569_5224
theorem distance569 : Included views knots 569 := included (cons interval569_0 (cons interval569_5224 nil)) (by decide +kernel)
theorem interval570_0 : Run views knots 570 0 4908 := (merge (merge (merge stamp570_0 stamp570_556) (merge stamp570_1172 stamp570_1781)) (merge (merge stamp570_2281 stamp570_2807) (merge stamp570_3496 stamp570_4329)))
theorem interval570_5224 : Run views knots 570 5224 5431 := stamp570_5224
theorem distance570 : Included views knots 570 := included (cons interval570_0 (cons interval570_5224 nil)) (by decide +kernel)
theorem interval571_0 : Run views knots 571 0 4907 := (merge (merge (merge stamp571_0 stamp571_554) (merge stamp571_1169 stamp571_1767)) (merge (merge stamp571_2267 stamp571_2788) (merge stamp571_3468 stamp571_4301)))
theorem interval571_5224 : Run views knots 571 5224 5430 := stamp571_5224
theorem distance571 : Included views knots 571 := included (cons interval571_0 (cons interval571_5224 nil)) (by decide +kernel)
theorem interval572_0 : Run views knots 572 0 4906 := (merge (merge (merge stamp572_0 stamp572_551) (merge stamp572_1165 stamp572_1758)) (merge (merge stamp572_2258 stamp572_2762) (merge stamp572_3429 stamp572_4262)))
theorem interval572_5224 : Run views knots 572 5224 5429 := stamp572_5224
theorem distance572 : Included views knots 572 := included (cons interval572_0 (cons interval572_5224 nil)) (by decide +kernel)
theorem interval573_0 : Run views knots 573 0 4905 := (merge (merge (merge stamp573_0 stamp573_551) (merge stamp573_1165 stamp573_1752)) (merge (merge stamp573_2252 stamp573_2752) (merge stamp573_3403 stamp573_4236)))
theorem interval573_5224 : Run views knots 573 5224 5428 := stamp573_5224
theorem distance573 : Included views knots 573 := included (cons interval573_0 (cons interval573_5224 nil)) (by decide +kernel)
theorem interval574_0 : Run views knots 574 0 4904 := (merge (merge (merge stamp574_0 stamp574_550) (merge stamp574_1165 stamp574_1740)) (merge (merge stamp574_2243 stamp574_2746) (merge stamp574_3390 stamp574_4223)))
theorem interval574_5224 : Run views knots 574 5224 5427 := stamp574_5224
theorem distance574 : Included views knots 574 := included (cons interval574_0 (cons interval574_5224 nil)) (by decide +kernel)
theorem gaps565 : Range (Included views knots) 565 575 := (merge (merge (merge (one (P:=Included views knots) (a:=565) distance565) (one (P:=Included views knots) (a:=566) distance566)) (merge (one (P:=Included views knots) (a:=567) distance567) (merge (one (P:=Included views knots) (a:=568) distance568) (one (P:=Included views knots) (a:=569) distance569)))) (merge (merge (one (P:=Included views knots) (a:=570) distance570) (one (P:=Included views knots) (a:=571) distance571)) (merge (one (P:=Included views knots) (a:=572) distance572) (merge (one (P:=Included views knots) (a:=573) distance573) (one (P:=Included views knots) (a:=574) distance574)))))
end
end ContactsV3.Hats.Check
