module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.C3ProfPack825_0
public import WitsBounds.C3ProfPack825_1
public import WitsBounds.C3ProfPack825_2
public import WitsBounds.C3ProfPack825_3
public import WitsBounds.C3ProfPack825_4
public import WitsBounds.C3ProfPack825_5
public import WitsBounds.C3ProfPack825_6
public import WitsBounds.C3ProfPack825_7

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval825_0 : Run views knots 825 0 65 := stamp825_0
theorem interval825_196 : Run views knots 825 196 1417 := (merge (merge (merge stamp825_196 stamp825_327) (merge stamp825_384 stamp825_424)) (merge (merge stamp825_453 stamp825_485) (merge stamp825_531 stamp825_1010)))
theorem interval825_3792 : Run views knots 825 3792 4653 := (merge stamp825_3792 stamp825_4571)
theorem distance825 : Included views knots 825 := included (cons interval825_0 (cons interval825_196 (cons interval825_3792 nil))) (by decide +kernel)
theorem interval826_0 : Run views knots 826 0 64 := stamp826_0
theorem interval826_196 : Run views knots 826 196 1394 := (merge (merge (merge stamp826_196 stamp826_329) (merge stamp826_382 stamp826_419)) (merge (merge stamp826_440 stamp826_460) (merge stamp826_503 stamp826_961)))
theorem interval826_3808 : Run views knots 826 3808 4652 := (merge stamp826_3808 stamp826_4572)
theorem distance826 : Included views knots 826 := included (cons interval826_0 (cons interval826_196 (cons interval826_3808 nil))) (by decide +kernel)
theorem interval827_0 : Run views knots 827 0 63 := stamp827_0
theorem interval827_196 : Run views knots 827 196 1372 := (merge (merge stamp827_196 (merge stamp827_328 stamp827_375)) (merge (merge stamp827_416 stamp827_445) (merge stamp827_511 stamp827_1106)))
theorem interval827_3829 : Run views knots 827 3829 4651 := (merge stamp827_3829 stamp827_4572)
theorem distance827 : Included views knots 827 := included (cons interval827_0 (cons interval827_196 (cons interval827_3829 nil))) (by decide +kernel)
theorem interval828_0 : Run views knots 828 0 62 := stamp828_0
theorem interval828_196 : Run views knots 828 196 1349 := (merge (merge stamp828_196 (merge stamp828_326 stamp828_377)) (merge stamp828_413 (merge stamp828_451 stamp828_638)))
theorem interval828_3851 : Run views knots 828 3851 4650 := (merge stamp828_3851 stamp828_4572)
theorem distance828 : Included views knots 828 := included (cons interval828_0 (cons interval828_196 (cons interval828_3851 nil))) (by decide +kernel)
theorem interval829_0 : Run views knots 829 0 61 := stamp829_0
theorem interval829_196 : Run views knots 829 196 1327 := (merge (merge stamp829_196 (merge stamp829_324 stamp829_368)) (merge stamp829_402 (merge stamp829_445 stamp829_691)))
theorem interval829_3872 : Run views knots 829 3872 4649 := (merge stamp829_3872 stamp829_4573)
theorem distance829 : Included views knots 829 := included (cons interval829_0 (cons interval829_196 (cons interval829_3872 nil))) (by decide +kernel)
theorem interval830_0 : Run views knots 830 0 60 := stamp830_0
theorem interval830_196 : Run views knots 830 196 1306 := (merge (merge stamp830_196 (merge stamp830_323 stamp830_365)) (merge stamp830_402 (merge stamp830_442 stamp830_827)))
theorem interval830_3890 : Run views knots 830 3890 4648 := (merge stamp830_3890 stamp830_4580)
theorem distance830 : Included views knots 830 := included (cons interval830_0 (cons interval830_196 (cons interval830_3890 nil))) (by decide +kernel)
theorem interval831_0 : Run views knots 831 0 59 := stamp831_0
theorem interval831_196 : Run views knots 831 196 1283 := (merge (merge stamp831_196 stamp831_324) (merge stamp831_364 (merge stamp831_404 stamp831_557)))
theorem interval831_3910 : Run views knots 831 3910 4647 := (merge stamp831_3910 stamp831_4581)
theorem distance831 : Included views knots 831 := included (cons interval831_0 (cons interval831_196 (cons interval831_3910 nil))) (by decide +kernel)
theorem interval832_0 : Run views knots 832 0 58 := stamp832_0
theorem interval832_196 : Run views knots 832 196 1263 := (merge (merge stamp832_196 stamp832_318) (merge stamp832_351 (merge stamp832_391 stamp832_563)))
theorem interval832_3929 : Run views knots 832 3929 4646 := (merge stamp832_3929 stamp832_4581)
theorem distance832 : Included views knots 832 := included (cons interval832_0 (cons interval832_196 (cons interval832_3929 nil))) (by decide +kernel)
theorem interval833_0 : Run views knots 833 0 57 := stamp833_0
theorem interval833_196 : Run views knots 833 196 1240 := (merge (merge stamp833_196 stamp833_321) (merge stamp833_362 (merge stamp833_423 stamp833_1006)))
theorem interval833_3950 : Run views knots 833 3950 4645 := (merge stamp833_3950 stamp833_4583)
theorem distance833 : Included views knots 833 := included (cons interval833_0 (cons interval833_196 (cons interval833_3950 nil))) (by decide +kernel)
theorem interval834_0 : Run views knots 834 0 56 := stamp834_0
theorem interval834_196 : Run views knots 834 196 1223 := (merge (merge stamp834_196 stamp834_320) (merge stamp834_361 stamp834_474))
theorem interval834_3964 : Run views knots 834 3964 4644 := (merge stamp834_3964 stamp834_4585)
theorem distance834 : Included views knots 834 := included (cons interval834_0 (cons interval834_196 (cons interval834_3964 nil))) (by decide +kernel)
theorem gaps825 : Range (Included views knots) 825 835 := (merge (merge (merge (one (P:=Included views knots) (a:=825) distance825) (one (P:=Included views knots) (a:=826) distance826)) (merge (one (P:=Included views knots) (a:=827) distance827) (merge (one (P:=Included views knots) (a:=828) distance828) (one (P:=Included views knots) (a:=829) distance829)))) (merge (merge (one (P:=Included views knots) (a:=830) distance830) (one (P:=Included views knots) (a:=831) distance831)) (merge (one (P:=Included views knots) (a:=832) distance832) (merge (one (P:=Included views knots) (a:=833) distance833) (one (P:=Included views knots) (a:=834) distance834)))))
end
end ContactsV3.Hats.Check
