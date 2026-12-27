module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.C3ProfPack505_0
public import WitsBounds.C3ProfPack505_1
public import WitsBounds.C3ProfPack505_2
public import WitsBounds.C3ProfPack505_3
public import WitsBounds.C3ProfPack505_4
public import WitsBounds.C3ProfPack505_5
public import WitsBounds.C3ProfPack505_6
public import WitsBounds.C3ProfPack505_7

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval505_0 : Run views knots 505 0 4973 := (merge (merge (merge stamp505_0 stamp505_512) (merge stamp505_1124 stamp505_1744)) (merge (merge stamp505_2266 stamp505_2797) (merge stamp505_3422 stamp505_4252)))
theorem interval505_5122 : Run views knots 505 5122 5496 := stamp505_5122
theorem distance505 : Included views knots 505 := included (cons interval505_0 (cons interval505_5122 nil)) (by decide +kernel)
theorem interval506_0 : Run views knots 506 0 4972 := (merge (merge (merge stamp506_0 stamp506_514) (merge stamp506_1135 stamp506_1760)) (merge (merge stamp506_2300 stamp506_2847) (merge stamp506_3488 stamp506_4321)))
theorem interval506_5122 : Run views knots 506 5122 5495 := stamp506_5122
theorem distance506 : Included views knots 506 := included (cons interval506_0 (cons interval506_5122 nil)) (by decide +kernel)
theorem interval507_0 : Run views knots 507 0 4971 := (merge (merge (merge stamp507_0 stamp507_515) (merge stamp507_1135 stamp507_1760)) (merge (merge stamp507_2331 stamp507_2916) (merge stamp507_3589 stamp507_4422)))
theorem interval507_5122 : Run views knots 507 5122 5494 := stamp507_5122
theorem distance507 : Included views knots 507 := included (cons interval507_0 (cons interval507_5122 nil)) (by decide +kernel)
theorem interval508_0 : Run views knots 508 0 4970 := (merge (merge (merge stamp508_0 stamp508_517) (merge stamp508_1138 stamp508_1763)) (merge (merge stamp508_2368 stamp508_2986) (merge stamp508_3695 stamp508_4528)))
theorem interval508_5122 : Run views knots 508 5122 5493 := stamp508_5122
theorem distance508 : Included views knots 508 := included (cons interval508_0 (cons interval508_5122 nil)) (by decide +kernel)
theorem interval509_0 : Run views knots 509 0 4969 := (merge (merge (merge stamp509_0 stamp509_518) (merge stamp509_1140 stamp509_1765)) (merge (merge stamp509_2388 stamp509_3011) (merge stamp509_3732 stamp509_4565)))
theorem interval509_5122 : Run views knots 509 5122 5492 := stamp509_5122
theorem distance509 : Included views knots 509 := included (cons interval509_0 (cons interval509_5122 nil)) (by decide +kernel)
theorem interval510_0 : Run views knots 510 0 4968 := (merge (merge (merge stamp510_0 stamp510_519) (merge stamp510_1144 stamp510_1769)) (merge (merge stamp510_2394 stamp510_3019) (merge stamp510_3752 stamp510_4583)))
theorem interval510_5122 : Run views knots 510 5122 5491 := stamp510_5122
theorem distance510 : Included views knots 510 := included (cons interval510_0 (cons interval510_5122 nil)) (by decide +kernel)
theorem interval511_0 : Run views knots 511 0 4967 := (merge (merge (merge stamp511_0 stamp511_520) (merge stamp511_1145 stamp511_1770)) (merge (merge stamp511_2395 stamp511_3020) (merge stamp511_3764 stamp511_4592)))
theorem interval511_5122 : Run views knots 511 5122 5490 := stamp511_5122
theorem distance511 : Included views knots 511 := included (cons interval511_0 (cons interval511_5122 nil)) (by decide +kernel)
theorem interval512_0 : Run views knots 512 0 4966 := (merge (merge (merge stamp512_0 stamp512_525) (merge stamp512_1150 stamp512_1775)) (merge (merge stamp512_2400 stamp512_3025) (merge stamp512_3775 stamp512_4597)))
theorem interval512_5122 : Run views knots 512 5122 5489 := stamp512_5122
theorem distance512 : Included views knots 512 := included (cons interval512_0 (cons interval512_5122 nil)) (by decide +kernel)
theorem interval513_0 : Run views knots 513 0 4965 := (merge (merge (merge stamp513_0 stamp513_530) (merge stamp513_1155 stamp513_1780)) (merge (merge stamp513_2405 stamp513_3030) (merge stamp513_3784 stamp513_4603)))
theorem interval513_5122 : Run views knots 513 5122 5488 := stamp513_5122
theorem distance513 : Included views knots 513 := included (cons interval513_0 (cons interval513_5122 nil)) (by decide +kernel)
theorem interval514_0 : Run views knots 514 0 4964 := (merge (merge (merge stamp514_0 stamp514_531) (merge stamp514_1156 stamp514_1781)) (merge (merge stamp514_2406 stamp514_3031) (merge stamp514_3790 stamp514_4607)))
theorem interval514_5122 : Run views knots 514 5122 5487 := stamp514_5122
theorem distance514 : Included views knots 514 := included (cons interval514_0 (cons interval514_5122 nil)) (by decide +kernel)
theorem gaps505 : Range (Included views knots) 505 515 := (merge (merge (merge (one (P:=Included views knots) (a:=505) distance505) (one (P:=Included views knots) (a:=506) distance506)) (merge (one (P:=Included views knots) (a:=507) distance507) (merge (one (P:=Included views knots) (a:=508) distance508) (one (P:=Included views knots) (a:=509) distance509)))) (merge (merge (one (P:=Included views knots) (a:=510) distance510) (one (P:=Included views knots) (a:=511) distance511)) (merge (one (P:=Included views knots) (a:=512) distance512) (merge (one (P:=Included views knots) (a:=513) distance513) (one (P:=Included views knots) (a:=514) distance514)))))
end
end ContactsV3.Hats.Check
