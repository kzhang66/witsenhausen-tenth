module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.C3ProfPack535_0
public import WitsBounds.C3ProfPack535_1
public import WitsBounds.C3ProfPack535_2
public import WitsBounds.C3ProfPack535_3
public import WitsBounds.C3ProfPack535_4
public import WitsBounds.C3ProfPack535_5
public import WitsBounds.C3ProfPack535_6
public import WitsBounds.C3ProfPack535_7

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval535_0 : Run views knots 535 0 4943 := (merge (merge (merge stamp535_0 stamp535_559) (merge stamp535_1184 stamp535_1809)) (merge (merge stamp535_2434 stamp535_3060) (merge stamp535_3893 stamp535_4660)))
theorem interval535_5208 : Run views knots 535 5208 5466 := stamp535_5208
theorem distance535 : Included views knots 535 := included (cons interval535_0 (cons interval535_5208 nil)) (by decide +kernel)
theorem interval536_0 : Run views knots 536 0 4942 := (merge (merge (merge stamp536_0 stamp536_561) (merge stamp536_1186 stamp536_1811)) (merge (merge stamp536_2436 stamp536_3061) (merge stamp536_3894 stamp536_4661)))
theorem interval536_5208 : Run views knots 536 5208 5465 := stamp536_5208
theorem distance536 : Included views knots 536 := included (cons interval536_0 (cons interval536_5208 nil)) (by decide +kernel)
theorem interval537_0 : Run views knots 537 0 4941 := (merge (merge (merge stamp537_0 stamp537_561) (merge stamp537_1186 stamp537_1811)) (merge (merge stamp537_2436 stamp537_3063) (merge stamp537_3896 stamp537_4662)))
theorem interval537_5209 : Run views knots 537 5209 5464 := stamp537_5209
theorem distance537 : Included views knots 537 := included (cons interval537_0 (cons interval537_5209 nil)) (by decide +kernel)
theorem interval538_0 : Run views knots 538 0 4940 := (merge (merge (merge stamp538_0 stamp538_562) (merge stamp538_1187 stamp538_1812)) (merge (merge stamp538_2437 stamp538_3066) (merge stamp538_3899 stamp538_4663)))
theorem interval538_5209 : Run views knots 538 5209 5463 := stamp538_5209
theorem distance538 : Included views knots 538 := included (cons interval538_0 (cons interval538_5209 nil)) (by decide +kernel)
theorem interval539_0 : Run views knots 539 0 4939 := (merge (merge (merge stamp539_0 stamp539_561) (merge stamp539_1186 stamp539_1811)) (merge (merge stamp539_2436 stamp539_3065) (merge stamp539_3898 stamp539_4663)))
theorem interval539_5210 : Run views knots 539 5210 5462 := stamp539_5210
theorem distance539 : Included views knots 539 := included (cons interval539_0 (cons interval539_5210 nil)) (by decide +kernel)
theorem interval540_0 : Run views knots 540 0 4938 := (merge (merge (merge stamp540_0 stamp540_562) (merge stamp540_1187 stamp540_1812)) (merge (merge stamp540_2437 stamp540_3065) (merge stamp540_3898 stamp540_4663)))
theorem interval540_5210 : Run views knots 540 5210 5461 := stamp540_5210
theorem distance540 : Included views knots 540 := included (cons interval540_0 (cons interval540_5210 nil)) (by decide +kernel)
theorem interval541_0 : Run views knots 541 0 4937 := (merge (merge (merge stamp541_0 stamp541_561) (merge stamp541_1186 stamp541_1811)) (merge (merge stamp541_2436 stamp541_3062) (merge stamp541_3895 stamp541_4661)))
theorem interval541_5211 : Run views knots 541 5211 5460 := stamp541_5211
theorem distance541 : Included views knots 541 := included (cons interval541_0 (cons interval541_5211 nil)) (by decide +kernel)
theorem interval542_0 : Run views knots 542 0 4936 := (merge (merge (merge stamp542_0 stamp542_564) (merge stamp542_1189 stamp542_1814)) (merge (merge stamp542_2439 stamp542_3067) (merge stamp542_3900 stamp542_4663)))
theorem interval542_5212 : Run views knots 542 5212 5459 := stamp542_5212
theorem distance542 : Included views knots 542 := included (cons interval542_0 (cons interval542_5212 nil)) (by decide +kernel)
theorem interval543_0 : Run views knots 543 0 4935 := (merge (merge (merge stamp543_0 stamp543_564) (merge stamp543_1189 stamp543_1814)) (merge (merge stamp543_2439 stamp543_3069) (merge stamp543_3902 stamp543_4664)))
theorem interval543_5212 : Run views knots 543 5212 5458 := stamp543_5212
theorem distance543 : Included views knots 543 := included (cons interval543_0 (cons interval543_5212 nil)) (by decide +kernel)
theorem interval544_0 : Run views knots 544 0 4934 := (merge (merge (merge stamp544_0 stamp544_564) (merge stamp544_1189 stamp544_1814)) (merge (merge stamp544_2439 stamp544_3067) (merge stamp544_3900 stamp544_4662)))
theorem interval544_5213 : Run views knots 544 5213 5457 := stamp544_5213
theorem distance544 : Included views knots 544 := included (cons interval544_0 (cons interval544_5213 nil)) (by decide +kernel)
theorem gaps535 : Range (Included views knots) 535 545 := (merge (merge (merge (one (P:=Included views knots) (a:=535) distance535) (one (P:=Included views knots) (a:=536) distance536)) (merge (one (P:=Included views knots) (a:=537) distance537) (merge (one (P:=Included views knots) (a:=538) distance538) (one (P:=Included views knots) (a:=539) distance539)))) (merge (merge (one (P:=Included views knots) (a:=540) distance540) (one (P:=Included views knots) (a:=541) distance541)) (merge (one (P:=Included views knots) (a:=542) distance542) (merge (one (P:=Included views knots) (a:=543) distance543) (one (P:=Included views knots) (a:=544) distance544)))))
end
end ContactsV3.Hats.Check
