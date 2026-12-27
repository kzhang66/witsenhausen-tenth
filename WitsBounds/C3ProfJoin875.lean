module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.C3ProfPack875_0
public import WitsBounds.C3ProfPack875_1
public import WitsBounds.C3ProfPack875_2

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval875_0 : Run views knots 875 0 15 := stamp875_0
theorem interval875_197 : Run views knots 875 197 523 := stamp875_197
theorem interval875_4511 : Run views knots 875 4511 4603 := stamp875_4511
theorem distance875 : Included views knots 875 := included (cons interval875_0 (cons interval875_197 (cons interval875_4511 nil))) (by decide +kernel)
theorem interval876_0 : Run views knots 876 0 14 := stamp876_0
theorem interval876_197 : Run views knots 876 197 508 := stamp876_197
theorem interval876_4512 : Run views knots 876 4512 4602 := stamp876_4512
theorem distance876 : Included views knots 876 := included (cons interval876_0 (cons interval876_197 (cons interval876_4512 nil))) (by decide +kernel)
theorem interval877_0 : Run views knots 877 0 13 := stamp877_0
theorem interval877_197 : Run views knots 877 197 497 := stamp877_197
theorem interval877_4513 : Run views knots 877 4513 4601 := stamp877_4513
theorem distance877 : Included views knots 877 := included (cons interval877_0 (cons interval877_197 (cons interval877_4513 nil))) (by decide +kernel)
theorem interval878_0 : Run views knots 878 0 12 := stamp878_0
theorem interval878_197 : Run views knots 878 197 482 := stamp878_197
theorem interval878_4513 : Run views knots 878 4513 4600 := stamp878_4513
theorem distance878 : Included views knots 878 := included (cons interval878_0 (cons interval878_197 (cons interval878_4513 nil))) (by decide +kernel)
theorem interval879_0 : Run views knots 879 0 11 := stamp879_0
theorem interval879_197 : Run views knots 879 197 468 := stamp879_197
theorem interval879_4514 : Run views knots 879 4514 4599 := stamp879_4514
theorem distance879 : Included views knots 879 := included (cons interval879_0 (cons interval879_197 (cons interval879_4514 nil))) (by decide +kernel)
theorem interval880_0 : Run views knots 880 0 10 := stamp880_0
theorem interval880_197 : Run views knots 880 197 452 := stamp880_197
theorem interval880_4515 : Run views knots 880 4515 4598 := stamp880_4515
theorem distance880 : Included views knots 880 := included (cons interval880_0 (cons interval880_197 (cons interval880_4515 nil))) (by decide +kernel)
theorem interval881_0 : Run views knots 881 0 9 := stamp881_0
theorem interval881_197 : Run views knots 881 197 438 := stamp881_197
theorem interval881_4516 : Run views knots 881 4516 4597 := stamp881_4516
theorem distance881 : Included views knots 881 := included (cons interval881_0 (cons interval881_197 (cons interval881_4516 nil))) (by decide +kernel)
theorem interval882_0 : Run views knots 882 0 8 := stamp882_0
theorem interval882_197 : Run views knots 882 197 424 := stamp882_197
theorem interval882_4518 : Run views knots 882 4518 4596 := stamp882_4518
theorem distance882 : Included views knots 882 := included (cons interval882_0 (cons interval882_197 (cons interval882_4518 nil))) (by decide +kernel)
theorem interval883_0 : Run views knots 883 0 7 := stamp883_0
theorem interval883_197 : Run views knots 883 197 412 := stamp883_197
theorem interval883_4519 : Run views knots 883 4519 4595 := stamp883_4519
theorem distance883 : Included views knots 883 := included (cons interval883_0 (cons interval883_197 (cons interval883_4519 nil))) (by decide +kernel)
theorem interval884_0 : Run views knots 884 0 6 := stamp884_0
theorem interval884_197 : Run views knots 884 197 399 := stamp884_197
theorem interval884_4521 : Run views knots 884 4521 4594 := stamp884_4521
theorem distance884 : Included views knots 884 := included (cons interval884_0 (cons interval884_197 (cons interval884_4521 nil))) (by decide +kernel)
theorem gaps875 : Range (Included views knots) 875 885 := (merge (merge (merge (one (P:=Included views knots) (a:=875) distance875) (one (P:=Included views knots) (a:=876) distance876)) (merge (one (P:=Included views knots) (a:=877) distance877) (merge (one (P:=Included views knots) (a:=878) distance878) (one (P:=Included views knots) (a:=879) distance879)))) (merge (merge (one (P:=Included views knots) (a:=880) distance880) (one (P:=Included views knots) (a:=881) distance881)) (merge (one (P:=Included views knots) (a:=882) distance882) (merge (one (P:=Included views knots) (a:=883) distance883) (one (P:=Included views knots) (a:=884) distance884)))))
end
end ContactsV3.Hats.Check
