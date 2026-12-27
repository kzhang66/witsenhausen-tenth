module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.C3ProfPack885_0
public import WitsBounds.C3ProfPack885_1

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval885_0 : Run views knots 885 0 5 := stamp885_0
theorem interval885_197 : Run views knots 885 197 385 := stamp885_197
theorem interval885_4522 : Run views knots 885 4522 4553 := stamp885_4522
theorem interval885_4555 : Run views knots 885 4555 4593 := stamp885_4555
theorem distance885 : Included views knots 885 := included (cons interval885_0 (cons interval885_197 (cons interval885_4522 (cons interval885_4555 nil)))) (by decide +kernel)
theorem interval886_0 : Run views knots 886 0 4 := stamp886_0
theorem interval886_197 : Run views knots 886 197 370 := stamp886_197
theorem interval886_4524 : Run views knots 886 4524 4542 := stamp886_4524
theorem interval886_4544 : Run views knots 886 4544 4549 := stamp886_4544
theorem interval886_4550 : Run views knots 886 4550 4552 := stamp886_4550
theorem interval886_4557 : Run views knots 886 4557 4592 := stamp886_4557
theorem distance886 : Included views knots 886 := included (cons interval886_0 (cons interval886_197 (cons interval886_4524 (cons interval886_4544 (cons interval886_4550 (cons interval886_4557 nil)))))) (by decide +kernel)
theorem interval887_0 : Run views knots 887 0 3 := stamp887_0
theorem interval887_197 : Run views knots 887 197 352 := stamp887_197
theorem interval887_4528 : Run views knots 887 4528 4531 := stamp887_4528
theorem interval887_4533 : Run views knots 887 4533 4540 := stamp887_4533
theorem interval887_4544 : Run views knots 887 4544 4548 := stamp887_4544
theorem interval887_4558 : Run views knots 887 4558 4591 := stamp887_4558
theorem distance887 : Included views knots 887 := included (cons interval887_0 (cons interval887_197 (cons interval887_4528 (cons interval887_4533 (cons interval887_4544 (cons interval887_4558 nil)))))) (by decide +kernel)
theorem interval888_0 : Run views knots 888 0 2 := stamp888_0
theorem interval888_199 : Run views knots 888 199 341 := stamp888_199
theorem interval888_4544 : Run views knots 888 4544 4547 := stamp888_4544
theorem interval888_4559 : Run views knots 888 4559 4590 := stamp888_4559
theorem distance888 : Included views knots 888 := included (cons interval888_0 (cons interval888_199 (cons interval888_4544 (cons interval888_4559 nil)))) (by decide +kernel)
theorem interval889_0 : Run views knots 889 0 1 := stamp889_0
theorem interval889_209 : Run views knots 889 209 329 := stamp889_209
theorem interval889_4561 : Run views knots 889 4561 4587 := stamp889_4561
theorem interval889_4588 : Run views knots 889 4588 4589 := stamp889_4588
theorem distance889 : Included views knots 889 := included (cons interval889_0 (cons interval889_209 (cons interval889_4561 (cons interval889_4588 nil)))) (by decide +kernel)
theorem distance890 : Included views knots 890 := included nil (by decide +kernel)
theorem distance891 : Included views knots 891 := included nil (by decide +kernel)
theorem distance892 : Included views knots 892 := included nil (by decide +kernel)
theorem distance893 : Included views knots 893 := included nil (by decide +kernel)
theorem distance894 : Included views knots 894 := included nil (by decide +kernel)
theorem gaps885 : Range (Included views knots) 885 895 := (merge (merge (merge (one (P:=Included views knots) (a:=885) distance885) (one (P:=Included views knots) (a:=886) distance886)) (merge (one (P:=Included views knots) (a:=887) distance887) (merge (one (P:=Included views knots) (a:=888) distance888) (one (P:=Included views knots) (a:=889) distance889)))) (merge (merge (one (P:=Included views knots) (a:=890) distance890) (one (P:=Included views knots) (a:=891) distance891)) (merge (one (P:=Included views knots) (a:=892) distance892) (merge (one (P:=Included views knots) (a:=893) distance893) (one (P:=Included views knots) (a:=894) distance894)))))
end
end ContactsV3.Hats.Check
