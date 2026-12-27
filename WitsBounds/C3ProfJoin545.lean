module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.C3ProfPack545_0
public import WitsBounds.C3ProfPack545_1
public import WitsBounds.C3ProfPack545_2
public import WitsBounds.C3ProfPack545_3
public import WitsBounds.C3ProfPack545_4
public import WitsBounds.C3ProfPack545_5
public import WitsBounds.C3ProfPack545_6
public import WitsBounds.C3ProfPack545_7

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval545_0 : Run views knots 545 0 4933 := (merge (merge (merge stamp545_0 stamp545_565) (merge stamp545_1190 stamp545_1815)) (merge (merge stamp545_2440 stamp545_3067) (merge stamp545_3900 stamp545_4662)))
theorem interval545_5214 : Run views knots 545 5214 5456 := stamp545_5214
theorem distance545 : Included views knots 545 := included (cons interval545_0 (cons interval545_5214 nil)) (by decide +kernel)
theorem interval546_0 : Run views knots 546 0 4932 := (merge (merge (merge stamp546_0 stamp546_565) (merge stamp546_1190 stamp546_1815)) (merge (merge stamp546_2440 stamp546_3066) (merge stamp546_3899 stamp546_4662)))
theorem interval546_5215 : Run views knots 546 5215 5218 := stamp546_5215
theorem interval546_5224 : Run views knots 546 5224 5455 := stamp546_5224
theorem distance546 : Included views knots 546 := included (cons interval546_0 (cons interval546_5215 (cons interval546_5224 nil))) (by decide +kernel)
theorem interval547_0 : Run views knots 547 0 4931 := (merge (merge (merge stamp547_0 stamp547_565) (merge stamp547_1190 stamp547_1815)) (merge (merge stamp547_2440 stamp547_3068) (merge stamp547_3896 stamp547_4660)))
theorem interval547_5225 : Run views knots 547 5225 5454 := stamp547_5225
theorem distance547 : Included views knots 547 := included (cons interval547_0 (cons interval547_5225 nil)) (by decide +kernel)
theorem interval548_0 : Run views knots 548 0 4930 := (merge (merge (merge stamp548_0 stamp548_565) (merge stamp548_1190 stamp548_1815)) (merge (merge stamp548_2440 stamp548_3065) (merge stamp548_3892 stamp548_4656)))
theorem interval548_5225 : Run views knots 548 5225 5453 := stamp548_5225
theorem distance548 : Included views knots 548 := included (cons interval548_0 (cons interval548_5225 nil)) (by decide +kernel)
theorem interval549_0 : Run views knots 549 0 4929 := (merge (merge (merge stamp549_0 stamp549_564) (merge stamp549_1189 stamp549_1814)) (merge (merge stamp549_2439 stamp549_3064) (merge stamp549_3893 stamp549_4657)))
theorem interval549_5226 : Run views knots 549 5226 5452 := stamp549_5226
theorem distance549 : Included views knots 549 := included (cons interval549_0 (cons interval549_5226 nil)) (by decide +kernel)
theorem interval550_0 : Run views knots 550 0 4928 := (merge (merge (merge stamp550_0 stamp550_566) (merge stamp550_1191 stamp550_1816)) (merge (merge stamp550_2441 stamp550_3066) (merge stamp550_3893 stamp550_4656)))
theorem interval550_5226 : Run views knots 550 5226 5451 := stamp550_5226
theorem distance550 : Included views knots 550 := included (cons interval550_0 (cons interval550_5226 nil)) (by decide +kernel)
theorem interval551_0 : Run views knots 551 0 4927 := (merge (merge (merge stamp551_0 stamp551_567) (merge stamp551_1192 stamp551_1817)) (merge (merge stamp551_2442 stamp551_3067) (merge stamp551_3892 stamp551_4656)))
theorem interval551_5226 : Run views knots 551 5226 5450 := stamp551_5226
theorem distance551 : Included views knots 551 := included (cons interval551_0 (cons interval551_5226 nil)) (by decide +kernel)
theorem interval552_0 : Run views knots 552 0 4926 := (merge (merge (merge stamp552_0 stamp552_567) (merge stamp552_1192 stamp552_1817)) (merge (merge stamp552_2442 stamp552_3067) (merge stamp552_3893 stamp552_4657)))
theorem interval552_5226 : Run views knots 552 5226 5449 := stamp552_5226
theorem distance552 : Included views knots 552 := included (cons interval552_0 (cons interval552_5226 nil)) (by decide +kernel)
theorem interval553_0 : Run views knots 553 0 4925 := (merge (merge (merge stamp553_0 stamp553_568) (merge stamp553_1193 stamp553_1818)) (merge (merge stamp553_2443 stamp553_3068) (merge stamp553_3895 stamp553_4658)))
theorem interval553_5226 : Run views knots 553 5226 5448 := stamp553_5226
theorem distance553 : Included views knots 553 := included (cons interval553_0 (cons interval553_5226 nil)) (by decide +kernel)
theorem interval554_0 : Run views knots 554 0 4924 := (merge (merge (merge stamp554_0 stamp554_569) (merge stamp554_1194 stamp554_1819)) (merge (merge stamp554_2444 stamp554_3069) (merge stamp554_3893 stamp554_4655)))
theorem interval554_5225 : Run views knots 554 5225 5447 := stamp554_5225
theorem distance554 : Included views knots 554 := included (cons interval554_0 (cons interval554_5225 nil)) (by decide +kernel)
theorem gaps545 : Range (Included views knots) 545 555 := (merge (merge (merge (one (P:=Included views knots) (a:=545) distance545) (one (P:=Included views knots) (a:=546) distance546)) (merge (one (P:=Included views knots) (a:=547) distance547) (merge (one (P:=Included views knots) (a:=548) distance548) (one (P:=Included views knots) (a:=549) distance549)))) (merge (merge (one (P:=Included views knots) (a:=550) distance550) (one (P:=Included views knots) (a:=551) distance551)) (merge (one (P:=Included views knots) (a:=552) distance552) (merge (one (P:=Included views knots) (a:=553) distance553) (one (P:=Included views knots) (a:=554) distance554)))))
end
end ContactsV3.Hats.Check
