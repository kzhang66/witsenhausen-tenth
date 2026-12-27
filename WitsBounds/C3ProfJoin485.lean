module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.C3ProfPack485_0
public import WitsBounds.C3ProfPack485_1
public import WitsBounds.C3ProfPack485_2
public import WitsBounds.C3ProfPack485_3
public import WitsBounds.C3ProfPack485_4
public import WitsBounds.C3ProfPack485_5
public import WitsBounds.C3ProfPack485_6
public import WitsBounds.C3ProfPack485_7
public import WitsBounds.C3ProfPack485_8
public import WitsBounds.C3ProfPack485_9

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval485_0 : Run views knots 485 0 4993 := (merge (merge (merge stamp485_0 stamp485_433) (merge stamp485_842 (merge stamp485_1254 stamp485_1670))) (merge (merge stamp485_2086 (merge stamp485_2502 stamp485_2942)) (merge stamp485_3454 (merge stamp485_4021 stamp485_4713))))
theorem interval485_5122 : Run views knots 485 5122 5516 := stamp485_5122
theorem distance485 : Included views knots 485 := included (cons interval485_0 (cons interval485_5122 nil)) (by decide +kernel)
theorem interval486_0 : Run views knots 486 0 4992 := (merge (merge (merge stamp486_0 stamp486_437) (merge stamp486_845 (merge stamp486_1259 stamp486_1679))) (merge (merge stamp486_2095 (merge stamp486_2511 stamp486_2932)) (merge stamp486_3432 (merge stamp486_4014 stamp486_4714))))
theorem interval486_5122 : Run views knots 486 5122 5515 := stamp486_5122
theorem distance486 : Included views knots 486 := included (cons interval486_0 (cons interval486_5122 nil)) (by decide +kernel)
theorem interval487_0 : Run views knots 487 0 4991 := (merge (merge (merge stamp487_0 stamp487_441) (merge stamp487_854 (merge stamp487_1281 stamp487_1707))) (merge (merge stamp487_2123 (merge stamp487_2539 stamp487_2979)) (merge stamp487_3479 (merge stamp487_4106 stamp487_4942))))
theorem interval487_5122 : Run views knots 487 5122 5514 := stamp487_5122
theorem distance487 : Included views knots 487 := included (cons interval487_0 (cons interval487_5122 nil)) (by decide +kernel)
theorem interval488_0 : Run views knots 488 0 4990 := (merge (merge (merge stamp488_0 stamp488_445) (merge stamp488_858 (merge stamp488_1331 stamp488_1778))) (merge (merge stamp488_2194 stamp488_2610) (merge stamp488_3066 (merge stamp488_3597 stamp488_4277))))
theorem interval488_5122 : Run views knots 488 5122 5513 := stamp488_5122
theorem distance488 : Included views knots 488 := included (cons interval488_0 (cons interval488_5122 nil)) (by decide +kernel)
theorem interval489_0 : Run views knots 489 0 4989 := (merge (merge (merge stamp489_0 stamp489_448) (merge stamp489_863 (merge stamp489_1349 stamp489_1830))) (merge (merge stamp489_2249 stamp489_2665) (merge stamp489_3154 (merge stamp489_3735 stamp489_4469))))
theorem interval489_5122 : Run views knots 489 5122 5512 := stamp489_5122
theorem distance489 : Included views knots 489 := included (cons interval489_0 (cons interval489_5122 nil)) (by decide +kernel)
theorem interval490_0 : Run views knots 490 0 4988 := (merge (merge (merge stamp490_0 stamp490_452) (merge stamp490_881 (merge stamp490_1372 stamp490_1869))) (merge (merge stamp490_2325 stamp490_2806) (merge stamp490_3314 (merge stamp490_3939 stamp490_4684))))
theorem interval490_5122 : Run views knots 490 5122 5511 := stamp490_5122
theorem distance490 : Included views knots 490 := included (cons interval490_0 (cons interval490_5122 nil)) (by decide +kernel)
theorem interval491_0 : Run views knots 491 0 4987 := (merge (merge (merge stamp491_0 stamp491_455) (merge stamp491_902 (merge stamp491_1396 stamp491_1896))) (merge (merge stamp491_2395 stamp491_2895) (merge stamp491_3440 (merge stamp491_4106 stamp491_4963))))
theorem interval491_5122 : Run views knots 491 5122 5510 := stamp491_5122
theorem distance491 : Included views knots 491 := included (cons interval491_0 (cons interval491_5122 nil)) (by decide +kernel)
theorem interval492_0 : Run views knots 492 0 4986 := (merge (merge (merge stamp492_0 stamp492_459) (merge stamp492_919 stamp492_1419)) (merge (merge stamp492_1919 stamp492_2419) (merge stamp492_2919 (merge stamp492_3491 stamp492_4181))))
theorem interval492_5122 : Run views knots 492 5122 5509 := stamp492_5122
theorem distance492 : Included views knots 492 := included (cons interval492_0 (cons interval492_5122 nil)) (by decide +kernel)
theorem interval493_0 : Run views knots 493 0 4985 := (merge (merge (merge stamp493_0 stamp493_464) (merge stamp493_932 stamp493_1432)) (merge (merge stamp493_1932 stamp493_2432) (merge stamp493_2932 (merge stamp493_3533 stamp493_4258))))
theorem interval493_5122 : Run views knots 493 5122 5508 := stamp493_5122
theorem distance493 : Included views knots 493 := included (cons interval493_0 (cons interval493_5122 nil)) (by decide +kernel)
theorem interval494_0 : Run views knots 494 0 4984 := (merge (merge (merge stamp494_0 stamp494_468) (merge stamp494_947 stamp494_1447)) (merge (merge stamp494_1947 stamp494_2447) (merge stamp494_2947 (merge stamp494_3568 stamp494_4316))))
theorem interval494_5122 : Run views knots 494 5122 5507 := stamp494_5122
theorem distance494 : Included views knots 494 := included (cons interval494_0 (cons interval494_5122 nil)) (by decide +kernel)
theorem gaps485 : Range (Included views knots) 485 495 := (merge (merge (merge (one (P:=Included views knots) (a:=485) distance485) (one (P:=Included views knots) (a:=486) distance486)) (merge (one (P:=Included views knots) (a:=487) distance487) (merge (one (P:=Included views knots) (a:=488) distance488) (one (P:=Included views knots) (a:=489) distance489)))) (merge (merge (one (P:=Included views knots) (a:=490) distance490) (one (P:=Included views knots) (a:=491) distance491)) (merge (one (P:=Included views knots) (a:=492) distance492) (merge (one (P:=Included views knots) (a:=493) distance493) (one (P:=Included views knots) (a:=494) distance494)))))
end
end ContactsV3.Hats.Check
