module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.C3ProfPack625_0
public import WitsBounds.C3ProfPack625_1
public import WitsBounds.C3ProfPack625_2
public import WitsBounds.C3ProfPack625_3
public import WitsBounds.C3ProfPack625_4
public import WitsBounds.C3ProfPack625_5
public import WitsBounds.C3ProfPack625_6
public import WitsBounds.C3ProfPack625_7
public import WitsBounds.C3ProfPack625_8

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval625_0 : Run views knots 625 0 4853 := (merge (merge (merge stamp625_0 stamp625_475) (merge stamp625_975 stamp625_1475)) (merge (merge stamp625_1970 stamp625_2388) (merge stamp625_2919 (merge stamp625_3541 stamp625_4268))))
theorem interval625_5220 : Run views knots 625 5220 5376 := stamp625_5220
theorem distance625 : Included views knots 625 := included (cons interval625_0 (cons interval625_5220 nil)) (by decide +kernel)
theorem interval626_0 : Run views knots 626 0 4852 := (merge (merge (merge stamp626_0 stamp626_477) (merge stamp626_977 stamp626_1477)) (merge (merge stamp626_1964 stamp626_2380) (merge stamp626_2922 (merge stamp626_3545 stamp626_4268))))
theorem interval626_5220 : Run views knots 626 5220 5375 := stamp626_5220
theorem distance626 : Included views knots 626 := included (cons interval626_0 (cons interval626_5220 nil)) (by decide +kernel)
theorem interval627_0 : Run views knots 627 0 4851 := (merge (merge (merge stamp627_0 stamp627_478) (merge stamp627_978 stamp627_1478)) (merge (merge stamp627_1955 stamp627_2371) (merge stamp627_2931 (merge stamp627_3555 stamp627_4278))))
theorem interval627_5219 : Run views knots 627 5219 5374 := stamp627_5219
theorem distance627 : Included views knots 627 := included (cons interval627_0 (cons interval627_5219 nil)) (by decide +kernel)
theorem interval628_0 : Run views knots 628 0 4850 := (merge (merge (merge stamp628_0 stamp628_479) (merge stamp628_979 stamp628_1479)) (merge (merge stamp628_1946 stamp628_2362) (merge stamp628_2931 (merge stamp628_3556 stamp628_4275))))
theorem interval628_5219 : Run views knots 628 5219 5373 := stamp628_5219
theorem distance628 : Included views knots 628 := included (cons interval628_0 (cons interval628_5219 nil)) (by decide +kernel)
theorem interval629_0 : Run views knots 629 0 4849 := (merge (merge (merge stamp629_0 stamp629_479) (merge stamp629_979 stamp629_1479)) (merge (merge stamp629_1938 stamp629_2354) (merge stamp629_2923 (merge stamp629_3548 stamp629_4261))))
theorem interval629_5219 : Run views knots 629 5219 5372 := stamp629_5219
theorem distance629 : Included views knots 629 := included (cons interval629_0 (cons interval629_5219 nil)) (by decide +kernel)
theorem interval630_0 : Run views knots 630 0 4848 := (merge (merge (merge stamp630_0 stamp630_481) (merge stamp630_981 stamp630_1481)) (merge (merge stamp630_1931 stamp630_2347) (merge stamp630_2910 (merge stamp630_3535 stamp630_4242))))
theorem interval630_5219 : Run views knots 630 5219 5371 := stamp630_5219
theorem distance630 : Included views knots 630 := included (cons interval630_0 (cons interval630_5219 nil)) (by decide +kernel)
theorem interval631_0 : Run views knots 631 0 4847 := (merge (merge (merge stamp631_0 stamp631_479) (merge stamp631_979 stamp631_1479)) (merge (merge stamp631_1920 stamp631_2336) (merge stamp631_2882 (merge stamp631_3507 stamp631_4202))))
theorem interval631_5219 : Run views knots 631 5219 5370 := stamp631_5219
theorem distance631 : Included views knots 631 := included (cons interval631_0 (cons interval631_5219 nil)) (by decide +kernel)
theorem interval632_0 : Run views knots 632 0 4846 := (merge (merge (merge stamp632_0 stamp632_477) (merge stamp632_977 stamp632_1477)) (merge (merge stamp632_1909 stamp632_2325) (merge stamp632_2844 (merge stamp632_3469 stamp632_4150))))
theorem interval632_5219 : Run views knots 632 5219 5369 := stamp632_5219
theorem distance632 : Included views knots 632 := included (cons interval632_0 (cons interval632_5219 nil)) (by decide +kernel)
theorem interval633_0 : Run views knots 633 0 4845 := (merge (merge (merge stamp633_0 stamp633_476) (merge stamp633_976 stamp633_1475)) (merge (merge stamp633_1899 stamp633_2315) (merge stamp633_2825 (merge stamp633_3450 stamp633_4122))))
theorem interval633_5219 : Run views knots 633 5219 5368 := stamp633_5219
theorem distance633 : Included views knots 633 := included (cons interval633_0 (cons interval633_5219 nil)) (by decide +kernel)
theorem interval634_0 : Run views knots 634 0 4844 := (merge (merge (merge stamp634_0 stamp634_471) (merge stamp634_971 stamp634_1468)) (merge (merge stamp634_1888 stamp634_2304) (merge stamp634_2808 (merge stamp634_3433 stamp634_4093))))
theorem interval634_5219 : Run views knots 634 5219 5367 := stamp634_5219
theorem distance634 : Included views knots 634 := included (cons interval634_0 (cons interval634_5219 nil)) (by decide +kernel)
theorem gaps625 : Range (Included views knots) 625 635 := (merge (merge (merge (one (P:=Included views knots) (a:=625) distance625) (one (P:=Included views knots) (a:=626) distance626)) (merge (one (P:=Included views knots) (a:=627) distance627) (merge (one (P:=Included views knots) (a:=628) distance628) (one (P:=Included views knots) (a:=629) distance629)))) (merge (merge (one (P:=Included views knots) (a:=630) distance630) (one (P:=Included views knots) (a:=631) distance631)) (merge (one (P:=Included views knots) (a:=632) distance632) (merge (one (P:=Included views knots) (a:=633) distance633) (one (P:=Included views knots) (a:=634) distance634)))))
end
end ContactsV3.Hats.Check
