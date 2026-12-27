module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.C3ProfPack865_0
public import WitsBounds.C3ProfPack865_1
public import WitsBounds.C3ProfPack865_2

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval865_0 : Run views knots 865 0 25 := stamp865_0
theorem interval865_196 : Run views knots 865 196 674 := stamp865_196
theorem interval865_4481 : Run views knots 865 4481 4613 := stamp865_4481
theorem distance865 : Included views knots 865 := included (cons interval865_0 (cons interval865_196 (cons interval865_4481 nil))) (by decide +kernel)
theorem interval866_0 : Run views knots 866 0 24 := stamp866_0
theorem interval866_196 : Run views knots 866 196 657 := stamp866_196
theorem interval866_4485 : Run views knots 866 4485 4612 := stamp866_4485
theorem distance866 : Included views knots 866 := included (cons interval866_0 (cons interval866_196 (cons interval866_4485 nil))) (by decide +kernel)
theorem interval867_0 : Run views knots 867 0 23 := stamp867_0
theorem interval867_196 : Run views knots 867 196 642 := stamp867_196
theorem interval867_4495 : Run views knots 867 4495 4611 := stamp867_4495
theorem distance867 : Included views knots 867 := included (cons interval867_0 (cons interval867_196 (cons interval867_4495 nil))) (by decide +kernel)
theorem interval868_0 : Run views knots 868 0 22 := stamp868_0
theorem interval868_196 : Run views knots 868 196 626 := stamp868_196
theorem interval868_4500 : Run views knots 868 4500 4610 := stamp868_4500
theorem distance868 : Included views knots 868 := included (cons interval868_0 (cons interval868_196 (cons interval868_4500 nil))) (by decide +kernel)
theorem interval869_0 : Run views knots 869 0 21 := stamp869_0
theorem interval869_196 : Run views knots 869 196 611 := stamp869_196
theorem interval869_4501 : Run views knots 869 4501 4609 := stamp869_4501
theorem distance869 : Included views knots 869 := included (cons interval869_0 (cons interval869_196 (cons interval869_4501 nil))) (by decide +kernel)
theorem interval870_0 : Run views knots 870 0 20 := stamp870_0
theorem interval870_196 : Run views knots 870 196 595 := stamp870_196
theorem interval870_4503 : Run views knots 870 4503 4608 := stamp870_4503
theorem distance870 : Included views knots 870 := included (cons interval870_0 (cons interval870_196 (cons interval870_4503 nil))) (by decide +kernel)
theorem interval871_0 : Run views knots 871 0 19 := stamp871_0
theorem interval871_196 : Run views knots 871 196 584 := stamp871_196
theorem interval871_4505 : Run views knots 871 4505 4607 := stamp871_4505
theorem distance871 : Included views knots 871 := included (cons interval871_0 (cons interval871_196 (cons interval871_4505 nil))) (by decide +kernel)
theorem interval872_0 : Run views knots 872 0 18 := stamp872_0
theorem interval872_196 : Run views knots 872 196 568 := stamp872_196
theorem interval872_4507 : Run views knots 872 4507 4606 := stamp872_4507
theorem distance872 : Included views knots 872 := included (cons interval872_0 (cons interval872_196 (cons interval872_4507 nil))) (by decide +kernel)
theorem interval873_0 : Run views knots 873 0 17 := stamp873_0
theorem interval873_197 : Run views knots 873 197 553 := stamp873_197
theorem interval873_4509 : Run views knots 873 4509 4605 := stamp873_4509
theorem distance873 : Included views knots 873 := included (cons interval873_0 (cons interval873_197 (cons interval873_4509 nil))) (by decide +kernel)
theorem interval874_0 : Run views knots 874 0 16 := stamp874_0
theorem interval874_197 : Run views knots 874 197 536 := stamp874_197
theorem interval874_4509 : Run views knots 874 4509 4604 := stamp874_4509
theorem distance874 : Included views knots 874 := included (cons interval874_0 (cons interval874_197 (cons interval874_4509 nil))) (by decide +kernel)
theorem gaps865 : Range (Included views knots) 865 875 := (merge (merge (merge (one (P:=Included views knots) (a:=865) distance865) (one (P:=Included views knots) (a:=866) distance866)) (merge (one (P:=Included views knots) (a:=867) distance867) (merge (one (P:=Included views knots) (a:=868) distance868) (one (P:=Included views knots) (a:=869) distance869)))) (merge (merge (one (P:=Included views knots) (a:=870) distance870) (one (P:=Included views knots) (a:=871) distance871)) (merge (one (P:=Included views knots) (a:=872) distance872) (merge (one (P:=Included views knots) (a:=873) distance873) (one (P:=Included views knots) (a:=874) distance874)))))
end
end ContactsV3.Hats.Check
