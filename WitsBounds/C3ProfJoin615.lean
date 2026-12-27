module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.C3ProfPack615_0
public import WitsBounds.C3ProfPack615_1
public import WitsBounds.C3ProfPack615_2
public import WitsBounds.C3ProfPack615_3
public import WitsBounds.C3ProfPack615_4
public import WitsBounds.C3ProfPack615_5
public import WitsBounds.C3ProfPack615_6
public import WitsBounds.C3ProfPack615_7
public import WitsBounds.C3ProfPack615_8

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval615_0 : Run views knots 615 0 4863 := (merge (merge (merge stamp615_0 stamp615_480) (merge stamp615_935 stamp615_1424)) (merge (merge stamp615_1924 stamp615_2424) (merge stamp615_2924 (merge stamp615_3434 stamp615_4166))))
theorem interval615_5220 : Run views knots 615 5220 5386 := stamp615_5220
theorem distance615 : Included views knots 615 := included (cons interval615_0 (cons interval615_5220 nil)) (by decide +kernel)
theorem interval616_0 : Run views knots 616 0 4862 := (merge (merge (merge stamp616_0 stamp616_484) (merge stamp616_945 stamp616_1439)) (merge (merge stamp616_1939 stamp616_2439) (merge stamp616_2939 (merge stamp616_3449 stamp616_4183))))
theorem interval616_5220 : Run views knots 616 5220 5385 := stamp616_5220
theorem distance616 : Included views knots 616 := included (cons interval616_0 (cons interval616_5220 nil)) (by decide +kernel)
theorem interval617_0 : Run views knots 617 0 4861 := (merge (merge (merge stamp617_0 stamp617_483) (merge stamp617_950 stamp617_1446)) (merge (merge stamp617_1946 stamp617_2446) (merge stamp617_2946 (merge stamp617_3459 stamp617_4189))))
theorem interval617_5220 : Run views knots 617 5220 5384 := stamp617_5220
theorem distance617 : Included views knots 617 := included (cons interval617_0 (cons interval617_5220 nil)) (by decide +kernel)
theorem interval618_0 : Run views knots 618 0 4860 := (merge (merge (merge stamp618_0 stamp618_483) (merge stamp618_959 stamp618_1456)) (merge (merge stamp618_1956 stamp618_2456) (merge stamp618_2956 (merge stamp618_3471 stamp618_4201))))
theorem interval618_5220 : Run views knots 618 5220 5383 := stamp618_5220
theorem distance618 : Included views knots 618 := included (cons interval618_0 (cons interval618_5220 nil)) (by decide +kernel)
theorem interval619_0 : Run views knots 619 0 4859 := (merge (merge (merge stamp619_0 stamp619_484) (merge stamp619_965 stamp619_1464)) (merge (merge stamp619_1964 stamp619_2464) (merge stamp619_2964 (merge stamp619_3483 stamp619_4213))))
theorem interval619_5220 : Run views knots 619 5220 5382 := stamp619_5220
theorem distance619 : Included views knots 619 := included (cons interval619_0 (cons interval619_5220 nil)) (by decide +kernel)
theorem interval620_0 : Run views knots 620 0 4858 := (merge (merge (merge stamp620_0 stamp620_485) (merge stamp620_974 stamp620_1474)) (merge (merge stamp620_1974 stamp620_2474) (merge stamp620_2974 (merge stamp620_3512 stamp620_4247))))
theorem interval620_5220 : Run views knots 620 5220 5381 := stamp620_5220
theorem distance620 : Included views knots 620 := included (cons interval620_0 (cons interval620_5220 nil)) (by decide +kernel)
theorem interval621_0 : Run views knots 621 0 4857 := (merge (merge (merge stamp621_0 stamp621_483) (merge stamp621_977 stamp621_1477)) (merge (merge stamp621_1977 stamp621_2454) (merge stamp621_2963 (merge stamp621_3541 stamp621_4282))))
theorem interval621_5220 : Run views knots 621 5220 5380 := stamp621_5220
theorem distance621 : Included views knots 621 := included (cons interval621_0 (cons interval621_5220 nil)) (by decide +kernel)
theorem interval622_0 : Run views knots 622 0 4856 := (merge (merge (merge stamp622_0 stamp622_480) (merge stamp622_975 stamp622_1475)) (merge (merge stamp622_1975 stamp622_2429) (merge stamp622_2926 (merge stamp622_3520 stamp622_4253))))
theorem interval622_5220 : Run views knots 622 5220 5379 := stamp622_5220
theorem distance622 : Included views knots 622 := included (cons interval622_0 (cons interval622_5220 nil)) (by decide +kernel)
theorem interval623_0 : Run views knots 623 0 4855 := (merge (merge (merge stamp623_0 stamp623_480) (merge stamp623_977 stamp623_1477)) (merge (merge stamp623_1977 stamp623_2411) (merge stamp623_2915 (merge stamp623_3518 stamp623_4247))))
theorem interval623_5220 : Run views knots 623 5220 5378 := stamp623_5220
theorem distance623 : Included views knots 623 := included (cons interval623_0 (cons interval623_5220 nil)) (by decide +kernel)
theorem interval624_0 : Run views knots 624 0 4854 := (merge (merge (merge stamp624_0 stamp624_477) (merge stamp624_975 stamp624_1475)) (merge (merge stamp624_1973 stamp624_2400) (merge stamp624_2915 (merge stamp624_3531 stamp624_4259))))
theorem interval624_5220 : Run views knots 624 5220 5377 := stamp624_5220
theorem distance624 : Included views knots 624 := included (cons interval624_0 (cons interval624_5220 nil)) (by decide +kernel)
theorem gaps615 : Range (Included views knots) 615 625 := (merge (merge (merge (one (P:=Included views knots) (a:=615) distance615) (one (P:=Included views knots) (a:=616) distance616)) (merge (one (P:=Included views knots) (a:=617) distance617) (merge (one (P:=Included views knots) (a:=618) distance618) (one (P:=Included views knots) (a:=619) distance619)))) (merge (merge (one (P:=Included views knots) (a:=620) distance620) (one (P:=Included views knots) (a:=621) distance621)) (merge (one (P:=Included views knots) (a:=622) distance622) (merge (one (P:=Included views knots) (a:=623) distance623) (one (P:=Included views knots) (a:=624) distance624)))))
end
end ContactsV3.Hats.Check
