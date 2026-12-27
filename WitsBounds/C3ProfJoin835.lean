module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.C3ProfPack835_0
public import WitsBounds.C3ProfPack835_1
public import WitsBounds.C3ProfPack835_2
public import WitsBounds.C3ProfPack835_3

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval835_0 : Run views knots 835 0 55 := stamp835_0
theorem interval835_196 : Run views knots 835 196 1203 := (merge (merge stamp835_196 stamp835_332) (merge stamp835_390 stamp835_900))
theorem interval835_3987 : Run views knots 835 3987 4643 := (merge stamp835_3987 stamp835_4588)
theorem distance835 : Included views knots 835 := included (cons interval835_0 (cons interval835_196 (cons interval835_3987 nil))) (by decide +kernel)
theorem interval836_0 : Run views knots 836 0 54 := stamp836_0
theorem interval836_196 : Run views knots 836 196 1183 := (merge stamp836_196 (merge stamp836_371 stamp836_836))
theorem interval836_4009 : Run views knots 836 4009 4642 := stamp836_4009
theorem distance836 : Included views knots 836 := included (cons interval836_0 (cons interval836_196 (cons interval836_4009 nil))) (by decide +kernel)
theorem interval837_0 : Run views knots 837 0 53 := stamp837_0
theorem interval837_196 : Run views knots 837 196 1162 := (merge stamp837_196 (merge stamp837_406 stamp837_1128))
theorem interval837_4027 : Run views knots 837 4027 4641 := stamp837_4027
theorem distance837 : Included views knots 837 := included (cons interval837_0 (cons interval837_196 (cons interval837_4027 nil))) (by decide +kernel)
theorem interval838_0 : Run views knots 838 0 52 := stamp838_0
theorem interval838_196 : Run views knots 838 196 1141 := (merge stamp838_196 stamp838_434)
theorem interval838_4047 : Run views knots 838 4047 4640 := stamp838_4047
theorem distance838 : Included views knots 838 := included (cons interval838_0 (cons interval838_196 (cons interval838_4047 nil))) (by decide +kernel)
theorem interval839_0 : Run views knots 839 0 51 := stamp839_0
theorem interval839_196 : Run views knots 839 196 1122 := (merge stamp839_196 stamp839_475)
theorem interval839_4068 : Run views knots 839 4068 4639 := stamp839_4068
theorem distance839 : Included views knots 839 := included (cons interval839_0 (cons interval839_196 (cons interval839_4068 nil))) (by decide +kernel)
theorem interval840_0 : Run views knots 840 0 50 := stamp840_0
theorem interval840_196 : Run views knots 840 196 1102 := (merge stamp840_196 stamp840_512)
theorem interval840_4092 : Run views knots 840 4092 4638 := stamp840_4092
theorem distance840 : Included views knots 840 := included (cons interval840_0 (cons interval840_196 (cons interval840_4092 nil))) (by decide +kernel)
theorem interval841_0 : Run views knots 841 0 49 := stamp841_0
theorem interval841_196 : Run views knots 841 196 1082 := (merge stamp841_196 stamp841_556)
theorem interval841_4106 : Run views knots 841 4106 4637 := stamp841_4106
theorem distance841 : Included views knots 841 := included (cons interval841_0 (cons interval841_196 (cons interval841_4106 nil))) (by decide +kernel)
theorem interval842_0 : Run views knots 842 0 48 := stamp842_0
theorem interval842_196 : Run views knots 842 196 1064 := (merge stamp842_196 stamp842_598)
theorem interval842_4130 : Run views knots 842 4130 4636 := stamp842_4130
theorem distance842 : Included views knots 842 := included (cons interval842_0 (cons interval842_196 (cons interval842_4130 nil))) (by decide +kernel)
theorem interval843_0 : Run views knots 843 0 47 := stamp843_0
theorem interval843_196 : Run views knots 843 196 1044 := (merge stamp843_196 stamp843_647)
theorem interval843_4158 : Run views knots 843 4158 4635 := stamp843_4158
theorem distance843 : Included views knots 843 := included (cons interval843_0 (cons interval843_196 (cons interval843_4158 nil))) (by decide +kernel)
theorem interval844_0 : Run views knots 844 0 46 := stamp844_0
theorem interval844_196 : Run views knots 844 196 1026 := (merge stamp844_196 stamp844_672)
theorem interval844_4178 : Run views knots 844 4178 4634 := stamp844_4178
theorem distance844 : Included views knots 844 := included (cons interval844_0 (cons interval844_196 (cons interval844_4178 nil))) (by decide +kernel)
theorem gaps835 : Range (Included views knots) 835 845 := (merge (merge (merge (one (P:=Included views knots) (a:=835) distance835) (one (P:=Included views knots) (a:=836) distance836)) (merge (one (P:=Included views knots) (a:=837) distance837) (merge (one (P:=Included views knots) (a:=838) distance838) (one (P:=Included views knots) (a:=839) distance839)))) (merge (merge (one (P:=Included views knots) (a:=840) distance840) (one (P:=Included views knots) (a:=841) distance841)) (merge (one (P:=Included views knots) (a:=842) distance842) (merge (one (P:=Included views knots) (a:=843) distance843) (one (P:=Included views knots) (a:=844) distance844)))))
end
end ContactsV3.Hats.Check
