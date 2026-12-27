module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.C3ProfPack845_0
public import WitsBounds.C3ProfPack845_1
public import WitsBounds.C3ProfPack845_2
public import WitsBounds.C3ProfPack845_3

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval845_0 : Run views knots 845 0 45 := stamp845_0
theorem interval845_196 : Run views knots 845 196 1005 := (merge stamp845_196 stamp845_724)
theorem interval845_4232 : Run views knots 845 4232 4633 := stamp845_4232
theorem distance845 : Included views knots 845 := included (cons interval845_0 (cons interval845_196 (cons interval845_4232 nil))) (by decide +kernel)
theorem interval846_0 : Run views knots 846 0 44 := stamp846_0
theorem interval846_196 : Run views knots 846 196 988 := (merge stamp846_196 stamp846_763)
theorem interval846_4263 : Run views knots 846 4263 4632 := stamp846_4263
theorem distance846 : Included views knots 846 := included (cons interval846_0 (cons interval846_196 (cons interval846_4263 nil))) (by decide +kernel)
theorem interval847_0 : Run views knots 847 0 43 := stamp847_0
theorem interval847_196 : Run views knots 847 196 973 := (merge stamp847_196 stamp847_830)
theorem interval847_4290 : Run views knots 847 4290 4631 := stamp847_4290
theorem distance847 : Included views knots 847 := included (cons interval847_0 (cons interval847_196 (cons interval847_4290 nil))) (by decide +kernel)
theorem interval848_0 : Run views knots 848 0 42 := stamp848_0
theorem interval848_196 : Run views knots 848 196 954 := (merge stamp848_196 stamp848_863)
theorem interval848_4300 : Run views knots 848 4300 4307 := stamp848_4300
theorem interval848_4308 : Run views knots 848 4308 4630 := stamp848_4308
theorem distance848 : Included views knots 848 := included (cons interval848_0 (cons interval848_196 (cons interval848_4300 (cons interval848_4308 nil)))) (by decide +kernel)
theorem interval849_0 : Run views knots 849 0 41 := stamp849_0
theorem interval849_196 : Run views knots 849 196 936 := (merge stamp849_196 stamp849_904)
theorem interval849_4340 : Run views knots 849 4340 4354 := stamp849_4340
theorem interval849_4360 : Run views knots 849 4360 4629 := stamp849_4360
theorem distance849 : Included views knots 849 := included (cons interval849_0 (cons interval849_196 (cons interval849_4340 (cons interval849_4360 nil)))) (by decide +kernel)
theorem interval850_0 : Run views knots 850 0 40 := stamp850_0
theorem interval850_196 : Run views knots 850 196 917 := stamp850_196
theorem interval850_4376 : Run views knots 850 4376 4628 := stamp850_4376
theorem distance850 : Included views knots 850 := included (cons interval850_0 (cons interval850_196 (cons interval850_4376 nil))) (by decide +kernel)
theorem interval851_0 : Run views knots 851 0 39 := stamp851_0
theorem interval851_196 : Run views knots 851 196 900 := stamp851_196
theorem interval851_4387 : Run views knots 851 4387 4627 := stamp851_4387
theorem distance851 : Included views knots 851 := included (cons interval851_0 (cons interval851_196 (cons interval851_4387 nil))) (by decide +kernel)
theorem interval852_0 : Run views knots 852 0 38 := stamp852_0
theorem interval852_196 : Run views knots 852 196 885 := stamp852_196
theorem interval852_4394 : Run views knots 852 4394 4626 := stamp852_4394
theorem distance852 : Included views knots 852 := included (cons interval852_0 (cons interval852_196 (cons interval852_4394 nil))) (by decide +kernel)
theorem interval853_0 : Run views knots 853 0 37 := stamp853_0
theorem interval853_196 : Run views knots 853 196 866 := stamp853_196
theorem interval853_4402 : Run views knots 853 4402 4625 := stamp853_4402
theorem distance853 : Included views knots 853 := included (cons interval853_0 (cons interval853_196 (cons interval853_4402 nil))) (by decide +kernel)
theorem interval854_0 : Run views knots 854 0 36 := stamp854_0
theorem interval854_196 : Run views knots 854 196 850 := stamp854_196
theorem interval854_4407 : Run views knots 854 4407 4624 := stamp854_4407
theorem distance854 : Included views knots 854 := included (cons interval854_0 (cons interval854_196 (cons interval854_4407 nil))) (by decide +kernel)
theorem gaps845 : Range (Included views knots) 845 855 := (merge (merge (merge (one (P:=Included views knots) (a:=845) distance845) (one (P:=Included views knots) (a:=846) distance846)) (merge (one (P:=Included views knots) (a:=847) distance847) (merge (one (P:=Included views knots) (a:=848) distance848) (one (P:=Included views knots) (a:=849) distance849)))) (merge (merge (one (P:=Included views knots) (a:=850) distance850) (one (P:=Included views knots) (a:=851) distance851)) (merge (one (P:=Included views knots) (a:=852) distance852) (merge (one (P:=Included views knots) (a:=853) distance853) (one (P:=Included views knots) (a:=854) distance854)))))
end
end ContactsV3.Hats.Check
