module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.C3ProfPack585_0
public import WitsBounds.C3ProfPack585_1
public import WitsBounds.C3ProfPack585_2
public import WitsBounds.C3ProfPack585_3
public import WitsBounds.C3ProfPack585_4
public import WitsBounds.C3ProfPack585_5
public import WitsBounds.C3ProfPack585_6
public import WitsBounds.C3ProfPack585_7
public import WitsBounds.C3ProfPack585_8

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval585_0 : Run views knots 585 0 4893 := (merge (merge (merge stamp585_0 stamp585_531) (merge stamp585_1074 stamp585_1577)) (merge (merge stamp585_2077 stamp585_2577) (merge stamp585_3125 (merge stamp585_3870 stamp585_4637))))
theorem interval585_5223 : Run views knots 585 5223 5416 := stamp585_5223
theorem distance585 : Included views knots 585 := included (cons interval585_0 (cons interval585_5223 nil)) (by decide +kernel)
theorem interval586_0 : Run views knots 586 0 4892 := (merge (merge (merge stamp586_0 stamp586_529) (merge stamp586_1055 stamp586_1556)) (merge (merge stamp586_2056 stamp586_2556) (merge stamp586_3096 (merge stamp586_3826 stamp586_4617))))
theorem interval586_5223 : Run views knots 586 5223 5415 := stamp586_5223
theorem distance586 : Included views knots 586 := included (cons interval586_0 (cons interval586_5223 nil)) (by decide +kernel)
theorem interval587_0 : Run views knots 587 0 4891 := (merge (merge (merge stamp587_0 stamp587_526) (merge stamp587_1043 stamp587_1543)) (merge (merge stamp587_2043 stamp587_2543) (merge stamp587_3087 (merge stamp587_3806 stamp587_4608))))
theorem interval587_5222 : Run views knots 587 5222 5414 := stamp587_5222
theorem distance587 : Included views knots 587 := included (cons interval587_0 (cons interval587_5222 nil)) (by decide +kernel)
theorem interval588_0 : Run views knots 588 0 4890 := (merge (merge (merge stamp588_0 stamp588_526) (merge stamp588_1036 stamp588_1536)) (merge (merge stamp588_2036 stamp588_2536) (merge stamp588_3064 (merge stamp588_3767 stamp588_4589))))
theorem interval588_5222 : Run views knots 588 5222 5413 := stamp588_5222
theorem distance588 : Included views knots 588 := included (cons interval588_0 (cons interval588_5222 nil)) (by decide +kernel)
theorem interval589_0 : Run views knots 589 0 4889 := (merge (merge (merge stamp589_0 stamp589_526) (merge stamp589_1032 stamp589_1532)) (merge (merge stamp589_2032 stamp589_2532) (merge stamp589_3058 (merge stamp589_3746 stamp589_4575))))
theorem interval589_5222 : Run views knots 589 5222 5412 := stamp589_5222
theorem distance589 : Included views knots 589 := included (cons interval589_0 (cons interval589_5222 nil)) (by decide +kernel)
theorem interval590_0 : Run views knots 590 0 4888 := (merge (merge (merge stamp590_0 stamp590_524) (merge stamp590_1024 stamp590_1524)) (merge (merge stamp590_2024 stamp590_2524) (merge stamp590_3041 (merge stamp590_3724 stamp590_4557))))
theorem interval590_5222 : Run views knots 590 5222 5411 := stamp590_5222
theorem distance590 : Included views knots 590 := included (cons interval590_0 (cons interval590_5222 nil)) (by decide +kernel)
theorem interval591_0 : Run views knots 591 0 4887 := (merge (merge (merge stamp591_0 stamp591_520) (merge stamp591_1020 stamp591_1520)) (merge (merge stamp591_2020 stamp591_2520) (merge stamp591_3026 (merge stamp591_3702 stamp591_4535))))
theorem interval591_5222 : Run views knots 591 5222 5410 := stamp591_5222
theorem distance591 : Included views knots 591 := included (cons interval591_0 (cons interval591_5222 nil)) (by decide +kernel)
theorem interval592_0 : Run views knots 592 0 4886 := (merge (merge (merge stamp592_0 stamp592_517) (merge stamp592_1017 stamp592_1517)) (merge (merge stamp592_2017 stamp592_2514) (merge stamp592_3018 (merge stamp592_3679 stamp592_4512))))
theorem interval592_5222 : Run views knots 592 5222 5409 := stamp592_5222
theorem distance592 : Included views knots 592 := included (cons interval592_0 (cons interval592_5222 nil)) (by decide +kernel)
theorem interval593_0 : Run views knots 593 0 4885 := (merge (merge (merge stamp593_0 stamp593_516) (merge stamp593_1015 stamp593_1515)) (merge (merge stamp593_2015 stamp593_2499) (merge stamp593_2999 (merge stamp593_3646 stamp593_4479))))
theorem interval593_5222 : Run views knots 593 5222 5408 := stamp593_5222
theorem distance593 : Included views knots 593 := included (cons interval593_0 (cons interval593_5222 nil)) (by decide +kernel)
theorem interval594_0 : Run views knots 594 0 4884 := (merge (merge (merge stamp594_0 stamp594_513) (merge stamp594_1013 stamp594_1513)) (merge (merge stamp594_2013 stamp594_2469) (merge stamp594_2969 (merge stamp594_3592 stamp594_4425))))
theorem interval594_5222 : Run views knots 594 5222 5407 := stamp594_5222
theorem distance594 : Included views knots 594 := included (cons interval594_0 (cons interval594_5222 nil)) (by decide +kernel)
theorem gaps585 : Range (Included views knots) 585 595 := (merge (merge (merge (one (P:=Included views knots) (a:=585) distance585) (one (P:=Included views knots) (a:=586) distance586)) (merge (one (P:=Included views knots) (a:=587) distance587) (merge (one (P:=Included views knots) (a:=588) distance588) (one (P:=Included views knots) (a:=589) distance589)))) (merge (merge (one (P:=Included views knots) (a:=590) distance590) (one (P:=Included views knots) (a:=591) distance591)) (merge (one (P:=Included views knots) (a:=592) distance592) (merge (one (P:=Included views knots) (a:=593) distance593) (one (P:=Included views knots) (a:=594) distance594)))))
end
end ContactsV3.Hats.Check
