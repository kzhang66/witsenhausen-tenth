module

public import WitsBounds.C3ProfFinish
public import WitsBounds.C3ProfLook
public import WitsBounds.BatchProfRun210
public import WitsBounds.BatchProfRun211
public import WitsBounds.BatchProfRun212
public import WitsBounds.BatchProfRun213

@[expose] public section

section


/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval845_481 : Run views knots 845 481 979 := stamp845_481
theorem interval845_4177 : Run views knots 845 4177 4675 := stamp845_4177
theorem distance845 : Included views knots 845 := included (cons interval845_481 (cons interval845_4177 nil)) (by decide +kernel)
theorem interval846_481 : Run views knots 846 481 957 := stamp846_481
theorem interval846_4198 : Run views knots 846 4198 4674 := stamp846_4198
theorem distance846 : Included views knots 846 := included (cons interval846_481 (cons interval846_4198 nil)) (by decide +kernel)
theorem interval847_482 : Run views knots 847 482 929 := stamp847_482
theorem interval847_4225 : Run views knots 847 4225 4672 := stamp847_4225
theorem distance847 : Included views knots 847 := included (cons interval847_482 (cons interval847_4225 nil)) (by decide +kernel)
theorem interval848_482 : Run views knots 848 482 910 := stamp848_482
theorem interval848_4243 : Run views knots 848 4243 4671 := stamp848_4243
theorem distance848 : Included views knots 848 := included (cons interval848_482 (cons interval848_4243 nil)) (by decide +kernel)
theorem interval849_483 : Run views knots 849 483 889 := stamp849_483
theorem interval849_4263 : Run views knots 849 4263 4669 := stamp849_4263
theorem distance849 : Included views knots 849 := included (cons interval849_483 (cons interval849_4263 nil)) (by decide +kernel)
theorem interval850_484 : Run views knots 850 484 870 := stamp850_484
theorem interval850_4281 : Run views knots 850 4281 4667 := stamp850_4281
theorem distance850 : Included views knots 850 := included (cons interval850_484 (cons interval850_4281 nil)) (by decide +kernel)
theorem interval851_484 : Run views knots 851 484 855 := stamp851_484
theorem interval851_4295 : Run views knots 851 4295 4666 := stamp851_4295
theorem distance851 : Included views knots 851 := included (cons interval851_484 (cons interval851_4295 nil)) (by decide +kernel)
theorem interval852_485 : Run views knots 852 485 834 := stamp852_485
theorem interval852_4315 : Run views knots 852 4315 4664 := stamp852_4315
theorem distance852 : Included views knots 852 := included (cons interval852_485 (cons interval852_4315 nil)) (by decide +kernel)
theorem interval853_487 : Run views knots 853 487 814 := stamp853_487
theorem interval853_4334 : Run views knots 853 4334 4661 := stamp853_4334
theorem distance853 : Included views knots 853 := included (cons interval853_487 (cons interval853_4334 nil)) (by decide +kernel)
theorem interval854_490 : Run views knots 854 490 791 := stamp854_490
theorem interval854_4356 : Run views knots 854 4356 4657 := stamp854_4356
theorem distance854 : Included views knots 854 := included (cons interval854_490 (cons interval854_4356 nil)) (by decide +kernel)
theorem gaps845 : Range (Included views knots) 845 855 := (merge (merge (merge (one (P:=Included views knots) (a:=845) distance845) (one (P:=Included views knots) (a:=846) distance846)) (merge (one (P:=Included views knots) (a:=847) distance847) (merge (one (P:=Included views knots) (a:=848) distance848) (one (P:=Included views knots) (a:=849) distance849)))) (merge (merge (one (P:=Included views knots) (a:=850) distance850) (one (P:=Included views knots) (a:=851) distance851)) (merge (one (P:=Included views knots) (a:=852) distance852) (merge (one (P:=Included views knots) (a:=853) distance853) (one (P:=Included views knots) (a:=854) distance854)))))
#print axioms gaps845
end
end ContactsV3.Hats.Check

end

section


/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval855_495 : Run views knots 855 495 778 := stamp855_495
theorem interval855_4368 : Run views knots 855 4368 4651 := stamp855_4368
theorem distance855 : Included views knots 855 := included (cons interval855_495 (cons interval855_4368 nil)) (by decide +kernel)
theorem interval856_496 : Run views knots 856 496 764 := stamp856_496
theorem interval856_4381 : Run views knots 856 4381 4649 := stamp856_4381
theorem distance856 : Included views knots 856 := included (cons interval856_496 (cons interval856_4381 nil)) (by decide +kernel)
theorem interval857_496 : Run views knots 857 496 751 := stamp857_496
theorem interval857_4393 : Run views knots 857 4393 4648 := stamp857_4393
theorem distance857 : Included views knots 857 := included (cons interval857_496 (cons interval857_4393 nil)) (by decide +kernel)
theorem interval858_496 : Run views knots 858 496 737 := stamp858_496
theorem interval858_4406 : Run views knots 858 4406 4647 := stamp858_4406
theorem distance858 : Included views knots 858 := included (cons interval858_496 (cons interval858_4406 nil)) (by decide +kernel)
theorem interval859_496 : Run views knots 859 496 727 := stamp859_496
theorem interval859_4415 : Run views knots 859 4415 4646 := stamp859_4415
theorem distance859 : Included views knots 859 := included (cons interval859_496 (cons interval859_4415 nil)) (by decide +kernel)
theorem interval860_497 : Run views knots 860 497 712 := stamp860_497
theorem interval860_4429 : Run views knots 860 4429 4644 := stamp860_4429
theorem distance860 : Included views knots 860 := included (cons interval860_497 (cons interval860_4429 nil)) (by decide +kernel)
theorem interval861_499 : Run views knots 861 499 695 := stamp861_499
theorem interval861_4445 : Run views knots 861 4445 4641 := stamp861_4445
theorem distance861 : Included views knots 861 := included (cons interval861_499 (cons interval861_4445 nil)) (by decide +kernel)
theorem interval862_501 : Run views knots 862 501 684 := stamp862_501
theorem interval862_4455 : Run views knots 862 4455 4638 := stamp862_4455
theorem distance862 : Included views knots 862 := included (cons interval862_501 (cons interval862_4455 nil)) (by decide +kernel)
theorem interval863_503 : Run views knots 863 503 680 := stamp863_503
theorem interval863_4458 : Run views knots 863 4458 4635 := stamp863_4458
theorem distance863 : Included views knots 863 := included (cons interval863_503 (cons interval863_4458 nil)) (by decide +kernel)
theorem interval864_505 : Run views knots 864 505 669 := stamp864_505
theorem interval864_4468 : Run views knots 864 4468 4632 := stamp864_4468
theorem distance864 : Included views knots 864 := included (cons interval864_505 (cons interval864_4468 nil)) (by decide +kernel)
theorem gaps855 : Range (Included views knots) 855 865 := (merge (merge (merge (one (P:=Included views knots) (a:=855) distance855) (one (P:=Included views knots) (a:=856) distance856)) (merge (one (P:=Included views knots) (a:=857) distance857) (merge (one (P:=Included views knots) (a:=858) distance858) (one (P:=Included views knots) (a:=859) distance859)))) (merge (merge (one (P:=Included views knots) (a:=860) distance860) (one (P:=Included views knots) (a:=861) distance861)) (merge (one (P:=Included views knots) (a:=862) distance862) (merge (one (P:=Included views knots) (a:=863) distance863) (one (P:=Included views knots) (a:=864) distance864)))))
#print axioms gaps855
end
end ContactsV3.Hats.Check

end

section


/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem interval865_506 : Run views knots 865 506 659 := stamp865_506
theorem interval865_4477 : Run views knots 865 4477 4630 := stamp865_4477
theorem distance865 : Included views knots 865 := included (cons interval865_506 (cons interval865_4477 nil)) (by decide +kernel)
theorem interval866_508 : Run views knots 866 508 650 := stamp866_508
theorem interval866_4485 : Run views knots 866 4485 4627 := stamp866_4485
theorem distance866 : Included views knots 866 := included (cons interval866_508 (cons interval866_4485 nil)) (by decide +kernel)
theorem interval867_513 : Run views knots 867 513 634 := stamp867_513
theorem interval867_4500 : Run views knots 867 4500 4621 := stamp867_4500
theorem distance867 : Included views knots 867 := included (cons interval867_513 (cons interval867_4500 nil)) (by decide +kernel)
theorem interval868_518 : Run views knots 868 518 626 := stamp868_518
theorem interval868_4507 : Run views knots 868 4507 4615 := stamp868_4507
theorem distance868 : Included views knots 868 := included (cons interval868_518 (cons interval868_4507 nil)) (by decide +kernel)
theorem interval869_529 : Run views knots 869 529 621 := stamp869_529
theorem interval869_4511 : Run views knots 869 4511 4603 := stamp869_4511
theorem distance869 : Included views knots 869 := included (cons interval869_529 (cons interval869_4511 nil)) (by decide +kernel)
theorem interval870_530 : Run views knots 870 530 615 := stamp870_530
theorem interval870_4516 : Run views knots 870 4516 4601 := stamp870_4516
theorem distance870 : Included views knots 870 := included (cons interval870_530 (cons interval870_4516 nil)) (by decide +kernel)
theorem interval871_532 : Run views knots 871 532 609 := stamp871_532
theorem interval871_4521 : Run views knots 871 4521 4598 := stamp871_4521
theorem distance871 : Included views knots 871 := included (cons interval871_532 (cons interval871_4521 nil)) (by decide +kernel)
theorem interval872_534 : Run views knots 872 534 572 := stamp872_534
theorem interval872_577 : Run views knots 872 577 585 := stamp872_577
theorem interval872_591 : Run views knots 872 591 592 := stamp872_591
theorem interval872_4537 : Run views knots 872 4537 4538 := stamp872_4537
theorem interval872_4544 : Run views knots 872 4544 4552 := stamp872_4544
theorem interval872_4557 : Run views knots 872 4557 4595 := stamp872_4557
theorem distance872 : Included views knots 872 := included (cons interval872_534 (cons interval872_577 (cons interval872_591 (cons interval872_4537 (cons interval872_4544 (cons interval872_4557 nil)))))) (by decide +kernel)
theorem interval873_538 : Run views knots 873 538 562 := stamp873_538
theorem interval873_4566 : Run views knots 873 4566 4590 := stamp873_4566
theorem distance873 : Included views knots 873 := included (cons interval873_538 (cons interval873_4566 nil)) (by decide +kernel)
theorem interval874_543 : Run views knots 874 543 556 := stamp874_543
theorem interval874_4571 : Run views knots 874 4571 4584 := stamp874_4571
theorem distance874 : Included views knots 874 := included (cons interval874_543 (cons interval874_4571 nil)) (by decide +kernel)
theorem gaps865 : Range (Included views knots) 865 875 := (merge (merge (merge (one (P:=Included views knots) (a:=865) distance865) (one (P:=Included views knots) (a:=866) distance866)) (merge (one (P:=Included views knots) (a:=867) distance867) (merge (one (P:=Included views knots) (a:=868) distance868) (one (P:=Included views knots) (a:=869) distance869)))) (merge (merge (one (P:=Included views knots) (a:=870) distance870) (one (P:=Included views knots) (a:=871) distance871)) (merge (one (P:=Included views knots) (a:=872) distance872) (merge (one (P:=Included views knots) (a:=873) distance873) (one (P:=Included views knots) (a:=874) distance874)))))
#print axioms gaps865
end
end ContactsV3.Hats.Check

end

section


/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem distance875 : Included views knots 875 := included nil (by decide +kernel)
theorem distance876 : Included views knots 876 := included nil (by decide +kernel)
theorem distance877 : Included views knots 877 := included nil (by decide +kernel)
theorem distance878 : Included views knots 878 := included nil (by decide +kernel)
theorem distance879 : Included views knots 879 := included nil (by decide +kernel)
theorem distance880 : Included views knots 880 := included nil (by decide +kernel)
theorem distance881 : Included views knots 881 := included nil (by decide +kernel)
theorem distance882 : Included views knots 882 := included nil (by decide +kernel)
theorem distance883 : Included views knots 883 := included nil (by decide +kernel)
theorem distance884 : Included views knots 884 := included nil (by decide +kernel)
theorem gaps875 : Range (Included views knots) 875 885 := (merge (merge (merge (one (P:=Included views knots) (a:=875) distance875) (one (P:=Included views knots) (a:=876) distance876)) (merge (one (P:=Included views knots) (a:=877) distance877) (merge (one (P:=Included views knots) (a:=878) distance878) (one (P:=Included views knots) (a:=879) distance879)))) (merge (merge (one (P:=Included views knots) (a:=880) distance880) (one (P:=Included views knots) (a:=881) distance881)) (merge (one (P:=Included views knots) (a:=882) distance882) (merge (one (P:=Included views knots) (a:=883) distance883) (one (P:=Included views knots) (a:=884) distance884)))))
#print axioms gaps875
end
end ContactsV3.Hats.Check

end

section


/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem distance885 : Included views knots 885 := included nil (by decide +kernel)
theorem distance886 : Included views knots 886 := included nil (by decide +kernel)
theorem distance887 : Included views knots 887 := included nil (by decide +kernel)
theorem distance888 : Included views knots 888 := included nil (by decide +kernel)
theorem distance889 : Included views knots 889 := included nil (by decide +kernel)
theorem distance890 : Included views knots 890 := included nil (by decide +kernel)
theorem distance891 : Included views knots 891 := included nil (by decide +kernel)
theorem distance892 : Included views knots 892 := included nil (by decide +kernel)
theorem distance893 : Included views knots 893 := included nil (by decide +kernel)
theorem distance894 : Included views knots 894 := included nil (by decide +kernel)
theorem gaps885 : Range (Included views knots) 885 895 := (merge (merge (merge (one (P:=Included views knots) (a:=885) distance885) (one (P:=Included views knots) (a:=886) distance886)) (merge (one (P:=Included views knots) (a:=887) distance887) (merge (one (P:=Included views knots) (a:=888) distance888) (one (P:=Included views knots) (a:=889) distance889)))) (merge (merge (one (P:=Included views knots) (a:=890) distance890) (one (P:=Included views knots) (a:=891) distance891)) (merge (one (P:=Included views knots) (a:=892) distance892) (merge (one (P:=Included views knots) (a:=893) distance893) (one (P:=Included views knots) (a:=894) distance894)))))
#print axioms gaps885
end
end ContactsV3.Hats.Check

end

section


/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem distance895 : Included views knots 895 := included nil (by decide +kernel)
theorem distance896 : Included views knots 896 := included nil (by decide +kernel)
theorem distance897 : Included views knots 897 := included nil (by decide +kernel)
theorem distance898 : Included views knots 898 := included nil (by decide +kernel)
theorem distance899 : Included views knots 899 := included nil (by decide +kernel)
theorem distance900 : Included views knots 900 := included nil (by decide +kernel)
theorem distance901 : Included views knots 901 := included nil (by decide +kernel)
theorem distance902 : Included views knots 902 := included nil (by decide +kernel)
theorem distance903 : Included views knots 903 := included nil (by decide +kernel)
theorem distance904 : Included views knots 904 := included nil (by decide +kernel)
theorem gaps895 : Range (Included views knots) 895 905 := (merge (merge (merge (one (P:=Included views knots) (a:=895) distance895) (one (P:=Included views knots) (a:=896) distance896)) (merge (one (P:=Included views knots) (a:=897) distance897) (merge (one (P:=Included views knots) (a:=898) distance898) (one (P:=Included views knots) (a:=899) distance899)))) (merge (merge (one (P:=Included views knots) (a:=900) distance900) (one (P:=Included views knots) (a:=901) distance901)) (merge (one (P:=Included views knots) (a:=902) distance902) (merge (one (P:=Included views knots) (a:=903) distance903) (one (P:=Included views knots) (a:=904) distance904)))))
#print axioms gaps895
end
end ContactsV3.Hats.Check

end

section


/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem distance905 : Included views knots 905 := included nil (by decide +kernel)
theorem distance906 : Included views knots 906 := included nil (by decide +kernel)
theorem distance907 : Included views knots 907 := included nil (by decide +kernel)
theorem distance908 : Included views knots 908 := included nil (by decide +kernel)
theorem distance909 : Included views knots 909 := included nil (by decide +kernel)
theorem distance910 : Included views knots 910 := included nil (by decide +kernel)
theorem distance911 : Included views knots 911 := included nil (by decide +kernel)
theorem distance912 : Included views knots 912 := included nil (by decide +kernel)
theorem distance913 : Included views knots 913 := included nil (by decide +kernel)
theorem distance914 : Included views knots 914 := included nil (by decide +kernel)
theorem gaps905 : Range (Included views knots) 905 915 := (merge (merge (merge (one (P:=Included views knots) (a:=905) distance905) (one (P:=Included views knots) (a:=906) distance906)) (merge (one (P:=Included views knots) (a:=907) distance907) (merge (one (P:=Included views knots) (a:=908) distance908) (one (P:=Included views knots) (a:=909) distance909)))) (merge (merge (one (P:=Included views knots) (a:=910) distance910) (one (P:=Included views knots) (a:=911) distance911)) (merge (one (P:=Included views knots) (a:=912) distance912) (merge (one (P:=Included views knots) (a:=913) distance913) (one (P:=Included views knots) (a:=914) distance914)))))
#print axioms gaps905
end
end ContactsV3.Hats.Check

end

section


/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem distance915 : Included views knots 915 := included nil (by decide +kernel)
theorem distance916 : Included views knots 916 := included nil (by decide +kernel)
theorem distance917 : Included views knots 917 := included nil (by decide +kernel)
theorem distance918 : Included views knots 918 := included nil (by decide +kernel)
theorem distance919 : Included views knots 919 := included nil (by decide +kernel)
theorem distance920 : Included views knots 920 := included nil (by decide +kernel)
theorem distance921 : Included views knots 921 := included nil (by decide +kernel)
theorem distance922 : Included views knots 922 := included nil (by decide +kernel)
theorem distance923 : Included views knots 923 := included nil (by decide +kernel)
theorem distance924 : Included views knots 924 := included nil (by decide +kernel)
theorem gaps915 : Range (Included views knots) 915 925 := (merge (merge (merge (one (P:=Included views knots) (a:=915) distance915) (one (P:=Included views knots) (a:=916) distance916)) (merge (one (P:=Included views knots) (a:=917) distance917) (merge (one (P:=Included views knots) (a:=918) distance918) (one (P:=Included views knots) (a:=919) distance919)))) (merge (merge (one (P:=Included views knots) (a:=920) distance920) (one (P:=Included views knots) (a:=921) distance921)) (merge (one (P:=Included views knots) (a:=922) distance922) (merge (one (P:=Included views knots) (a:=923) distance923) (one (P:=Included views knots) (a:=924) distance924)))))
#print axioms gaps915
end
end ContactsV3.Hats.Check

end
