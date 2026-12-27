module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.C3ProfPack595_0
public import WitsBounds.C3ProfPack595_1
public import WitsBounds.C3ProfPack595_2
public import WitsBounds.C3ProfPack595_3
public import WitsBounds.C3ProfPack595_4
public import WitsBounds.C3ProfPack595_5
public import WitsBounds.C3ProfPack595_6
public import WitsBounds.C3ProfPack595_7
public import WitsBounds.C3ProfPack595_8

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval595_0 : Run views knots 595 0 4883 := (merge (merge (merge stamp595_0 stamp595_511) (merge stamp595_1011 stamp595_1511)) (merge (merge stamp595_2006 stamp595_2439) (merge stamp595_2933 (merge stamp595_3532 stamp595_4365))))
theorem interval595_5222 : Run views knots 595 5222 5406 := stamp595_5222
theorem distance595 : Included views knots 595 := included (cons interval595_0 (cons interval595_5222 nil)) (by decide +kernel)
theorem interval596_0 : Run views knots 596 0 4882 := (merge (merge (merge stamp596_0 stamp596_511) (merge stamp596_1011 stamp596_1511)) (merge (merge stamp596_1995 stamp596_2413) (merge stamp596_2893 (merge stamp596_3475 stamp596_4293))))
theorem interval596_5222 : Run views knots 596 5222 5405 := stamp596_5222
theorem distance596 : Included views knots 596 := included (cons interval596_0 (cons interval596_5222 nil)) (by decide +kernel)
theorem interval597_0 : Run views knots 597 0 4881 := (merge (merge (merge stamp597_0 stamp597_510) (merge stamp597_1010 stamp597_1510)) (merge (merge stamp597_1981 stamp597_2397) (merge stamp597_2860 (merge stamp597_3427 stamp597_4229))))
theorem interval597_5222 : Run views knots 597 5222 5404 := stamp597_5222
theorem distance597 : Included views knots 597 := included (cons interval597_0 (cons interval597_5222 nil)) (by decide +kernel)
theorem interval598_0 : Run views knots 598 0 4880 := (merge (merge (merge stamp598_0 stamp598_508) (merge stamp598_1008 stamp598_1508)) (merge (merge stamp598_1968 stamp598_2384) (merge stamp598_2832 (merge stamp598_3382 stamp598_4162))))
theorem interval598_5222 : Run views knots 598 5222 5403 := stamp598_5222
theorem distance598 : Included views knots 598 := included (cons interval598_0 (cons interval598_5222 nil)) (by decide +kernel)
theorem interval599_0 : Run views knots 599 0 4879 := (merge (merge (merge stamp599_0 stamp599_507) (merge stamp599_1006 stamp599_1506)) (merge (merge stamp599_1953 stamp599_2372) (merge stamp599_2816 (merge stamp599_3360 stamp599_4128))))
theorem interval599_5222 : Run views knots 599 5222 5402 := stamp599_5222
theorem distance599 : Included views knots 599 := included (cons interval599_0 (cons interval599_5222 nil)) (by decide +kernel)
theorem interval600_0 : Run views knots 600 0 4878 := (merge (merge (merge stamp600_0 stamp600_500) (merge stamp600_997 stamp600_1497)) (merge (merge stamp600_1936 stamp600_2383) (merge stamp600_2828 (merge stamp600_3378 stamp600_4148))))
theorem interval600_5221 : Run views knots 600 5221 5401 := stamp600_5221
theorem distance600 : Included views knots 600 := included (cons interval600_0 (cons interval600_5221 nil)) (by decide +kernel)
theorem interval601_0 : Run views knots 601 0 4877 := (merge (merge (merge stamp601_0 stamp601_499) (merge stamp601_997 stamp601_1497)) (merge (merge stamp601_1927 stamp601_2409) (merge stamp601_2870 (merge stamp601_3426 stamp601_4209))))
theorem interval601_5221 : Run views knots 601 5221 5400 := stamp601_5221
theorem distance601 : Included views knots 601 := included (cons interval601_0 (cons interval601_5221 nil)) (by decide +kernel)
theorem interval602_0 : Run views knots 602 0 4876 := (merge (merge (merge stamp602_0 stamp602_495) (merge stamp602_992 stamp602_1489)) (merge (merge stamp602_1919 stamp602_2413) (merge stamp602_2886 (merge stamp602_3438 stamp602_4220))))
theorem interval602_5221 : Run views knots 602 5221 5399 := stamp602_5221
theorem distance602 : Included views knots 602 := included (cons interval602_0 (cons interval602_5221 nil)) (by decide +kernel)
theorem interval603_0 : Run views knots 603 0 4875 := (merge (merge (merge stamp603_0 stamp603_492) (merge stamp603_989 stamp603_1483)) (merge (merge stamp603_1922 stamp603_2422) (merge stamp603_2899 (merge stamp603_3452 stamp603_4238))))
theorem interval603_5221 : Run views knots 603 5221 5398 := stamp603_5221
theorem distance603 : Included views knots 603 := included (cons interval603_0 (cons interval603_5221 nil)) (by decide +kernel)
theorem interval604_0 : Run views knots 604 0 4874 := (merge (merge (merge stamp604_0 stamp604_494) (merge stamp604_988 stamp604_1473)) (merge (merge stamp604_1929 stamp604_2429) (merge stamp604_2910 (merge stamp604_3462 stamp604_4245))))
theorem interval604_5221 : Run views knots 604 5221 5397 := stamp604_5221
theorem distance604 : Included views knots 604 := included (cons interval604_0 (cons interval604_5221 nil)) (by decide +kernel)
theorem gaps595 : Range (Included views knots) 595 605 := (merge (merge (merge (one (P:=Included views knots) (a:=595) distance595) (one (P:=Included views knots) (a:=596) distance596)) (merge (one (P:=Included views knots) (a:=597) distance597) (merge (one (P:=Included views knots) (a:=598) distance598) (one (P:=Included views knots) (a:=599) distance599)))) (merge (merge (one (P:=Included views knots) (a:=600) distance600) (one (P:=Included views knots) (a:=601) distance601)) (merge (one (P:=Included views knots) (a:=602) distance602) (merge (one (P:=Included views knots) (a:=603) distance603) (one (P:=Included views knots) (a:=604) distance604)))))
end
end ContactsV3.Hats.Check
