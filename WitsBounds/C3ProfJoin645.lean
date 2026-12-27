module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.C3ProfPack645_0
public import WitsBounds.C3ProfPack645_1
public import WitsBounds.C3ProfPack645_2
public import WitsBounds.C3ProfPack645_3
public import WitsBounds.C3ProfPack645_4
public import WitsBounds.C3ProfPack645_5
public import WitsBounds.C3ProfPack645_6
public import WitsBounds.C3ProfPack645_7
public import WitsBounds.C3ProfPack645_8
public import WitsBounds.C3ProfPack645_9

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval645_0 : Run views knots 645 0 4833 := (merge (merge (merge stamp645_0 stamp645_455) (merge stamp645_926 (merge stamp645_1353 stamp645_1760))) (merge (merge stamp645_2119 stamp645_2534) (merge stamp645_3000 (merge stamp645_3616 stamp645_4298))))
theorem interval645_5219 : Run views knots 645 5219 5356 := stamp645_5219
theorem distance645 : Included views knots 645 := included (cons interval645_0 (cons interval645_5219 nil)) (by decide +kernel)
theorem interval646_0 : Run views knots 646 0 4832 := (merge (merge (merge stamp646_0 stamp646_452) (merge stamp646_913 (merge stamp646_1335 stamp646_1735))) (merge (merge stamp646_2093 stamp646_2469) (merge stamp646_2908 (merge stamp646_3493 stamp646_4130))))
theorem interval646_5219 : Run views knots 646 5219 5355 := stamp646_5219
theorem distance646 : Included views knots 646 := included (cons interval646_0 (cons interval646_5219 nil)) (by decide +kernel)
theorem interval647_0 : Run views knots 647 0 4831 := (merge (merge (merge stamp647_0 stamp647_451) (merge stamp647_901 (merge stamp647_1317 stamp647_1709))) (merge (merge stamp647_2066 (merge stamp647_2429 stamp647_2829)) (merge stamp647_3387 (merge stamp647_4012 stamp647_4791))))
theorem interval647_5219 : Run views knots 647 5219 5354 := stamp647_5219
theorem distance647 : Included views knots 647 := included (cons interval647_0 (cons interval647_5219 nil)) (by decide +kernel)
theorem interval648_0 : Run views knots 648 0 4830 := (merge (merge (merge stamp648_0 stamp648_447) (merge stamp648_891 (merge stamp648_1304 stamp648_1688))) (merge (merge stamp648_2045 (merge stamp648_2404 stamp648_2780)) (merge stamp648_3304 (merge stamp648_3929 stamp648_4623))))
theorem interval648_5219 : Run views knots 648 5219 5353 := stamp648_5219
theorem distance648 : Included views knots 648 := included (cons interval648_0 (cons interval648_5219 nil)) (by decide +kernel)
theorem interval649_0 : Run views knots 649 0 4829 := (merge (merge (merge stamp649_0 stamp649_445) (merge stamp649_882 (merge stamp649_1293 stamp649_1669))) (merge (merge stamp649_2026 (merge stamp649_2383 stamp649_2752)) (merge stamp649_3249 (merge stamp649_3874 stamp649_4585))))
theorem interval649_5219 : Run views knots 649 5219 5352 := stamp649_5219
theorem distance649 : Included views knots 649 := included (cons interval649_0 (cons interval649_5219 nil)) (by decide +kernel)
theorem interval650_0 : Run views knots 650 0 4828 := (merge (merge (merge stamp650_0 stamp650_443) (merge stamp650_876 (merge stamp650_1279 stamp650_1651))) (merge (merge stamp650_2007 (merge stamp650_2362 stamp650_2732)) (merge stamp650_3203 (merge stamp650_3828 stamp650_4544))))
theorem interval650_5219 : Run views knots 650 5219 5351 := stamp650_5219
theorem distance650 : Included views knots 650 := included (cons interval650_0 (cons interval650_5219 nil)) (by decide +kernel)
theorem interval651_0 : Run views knots 651 0 4827 := (merge (merge (merge stamp651_0 stamp651_441) (merge stamp651_868 (merge stamp651_1266 stamp651_1633))) (merge (merge stamp651_1981 (merge stamp651_2319 stamp651_2683)) (merge stamp651_3141 (merge stamp651_3751 stamp651_4458))))
theorem interval651_5219 : Run views knots 651 5219 5350 := stamp651_5219
theorem distance651 : Included views knots 651 := included (cons interval651_0 (cons interval651_5219 nil)) (by decide +kernel)
theorem interval652_0 : Run views knots 652 0 4826 := (merge (merge (merge stamp652_0 stamp652_440) (merge stamp652_862 (merge stamp652_1259 stamp652_1623))) (merge (merge stamp652_1959 (merge stamp652_2281 stamp652_2619)) (merge stamp652_3062 (merge stamp652_3649 stamp652_4317))))
theorem interval652_5219 : Run views knots 652 5219 5349 := stamp652_5219
theorem distance652 : Included views knots 652 := included (cons interval652_0 (cons interval652_5219 nil)) (by decide +kernel)
theorem interval653_0 : Run views knots 653 0 4825 := (merge (merge (merge stamp653_0 stamp653_439) (merge stamp653_857 (merge stamp653_1247 stamp653_1607))) (merge (merge stamp653_1935 (merge stamp653_2251 stamp653_2589)) (merge stamp653_3007 (merge stamp653_3579 stamp653_4221))))
theorem interval653_5219 : Run views knots 653 5219 5348 := stamp653_5219
theorem distance653 : Included views knots 653 := included (cons interval653_0 (cons interval653_5219 nil)) (by decide +kernel)
theorem interval654_0 : Run views knots 654 0 4824 := (merge (merge (merge stamp654_0 stamp654_436) (merge stamp654_850 (merge stamp654_1235 stamp654_1592))) (merge (merge stamp654_1914 (merge stamp654_2220 stamp654_2525)) (merge stamp654_2908 (merge stamp654_3447 stamp654_4072))))
theorem interval654_5219 : Run views knots 654 5219 5347 := stamp654_5219
theorem distance654 : Included views knots 654 := included (cons interval654_0 (cons interval654_5219 nil)) (by decide +kernel)
theorem gaps645 : Range (Included views knots) 645 655 := (merge (merge (merge (one (P:=Included views knots) (a:=645) distance645) (one (P:=Included views knots) (a:=646) distance646)) (merge (one (P:=Included views knots) (a:=647) distance647) (merge (one (P:=Included views knots) (a:=648) distance648) (one (P:=Included views knots) (a:=649) distance649)))) (merge (merge (one (P:=Included views knots) (a:=650) distance650) (one (P:=Included views knots) (a:=651) distance651)) (merge (one (P:=Included views knots) (a:=652) distance652) (merge (one (P:=Included views knots) (a:=653) distance653) (one (P:=Included views knots) (a:=654) distance654)))))
end
end ContactsV3.Hats.Check
