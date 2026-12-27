module

public import WitsBounds.SepInt

@[expose] public section

namespace Four.Profile
set_option maxHeartbeats 50000000
set_option maxRecDepth 32768
theorem sep26 : sepOK 26 := by decide +kernel
theorem sep27 : sepOK 27 := by decide +kernel
theorem sep28 : sepOK 28 := by decide +kernel
theorem sep29 : sepOK 29 := by decide +kernel
theorem sep30 : sepOK 30 := by decide +kernel
theorem sep31 : sepOK 31 := by decide +kernel
theorem sep32 : sepOK 32 := by decide +kernel
theorem sep33 : sepOK 33 := by decide +kernel
theorem sep34 : sepOK 34 := by decide +kernel
theorem sep35 : sepOK 35 := by decide +kernel
theorem sep36 : sepOK 36 := by decide +kernel
theorem sep37 : sepOK 37 := by decide +kernel
theorem sep38 : sepOK 38 := by decide +kernel
theorem sep39 : sepOK 39 := by decide +kernel
theorem sep40 : sepOK 40 := by decide +kernel
theorem sep41 : sepOK 41 := by decide +kernel
theorem sep42 : sepOK 42 := by decide +kernel
theorem sep43 : sepOK 43 := by decide +kernel
theorem sep44 : sepOK 44 := by decide +kernel
theorem sep45 : sepOK 45 := by decide +kernel
theorem sep46 : sepOK 46 := by decide +kernel
theorem sep47 : sepOK 47 := by decide +kernel
theorem sep48 : sepOK 48 := by decide +kernel
theorem sep49 : sepOK 49 := by decide +kernel
theorem sep50 : sepOK 50 := by decide +kernel
theorem sep51 : sepOK 51 := by decide +kernel
theorem sep52 : sepOK 52 := by decide +kernel
theorem sep53 : sepOK 53 := by decide +kernel
theorem sep54 : sepOK 54 := by decide +kernel
theorem sep55 : sepOK 55 := by decide +kernel
theorem sep56 : sepOK 56 := by decide +kernel
theorem sep57 : sepOK 57 := by decide +kernel
theorem sep58 : sepOK 58 := by decide +kernel
theorem sep59 : sepOK 59 := by decide +kernel
theorem sep60 : sepOK 60 := by decide +kernel
theorem sep61 : sepOK 61 := by decide +kernel
theorem sep62 : sepOK 62 := by decide +kernel
theorem sep63 : sepOK 63 := by decide +kernel
theorem sep64 : sepOK 64 := by decide +kernel
theorem sep65 : sepOK 65 := by decide +kernel
theorem sep66 : sepOK 66 := by decide +kernel
theorem sep67 : sepOK 67 := by decide +kernel
theorem sep68 : sepOK 68 := by decide +kernel
theorem sep69 : sepOK 69 := by decide +kernel
theorem sep70 : sepOK 70 := by decide +kernel
theorem sep71 : sepOK 71 := by decide +kernel
theorem sep72 : sepOK 72 := by decide +kernel
theorem sep73 : sepOK 73 := by decide +kernel
theorem sep74 : sepOK 74 := by decide +kernel
theorem sep75 : sepOK 75 := by decide +kernel
theorem sep76 : sepOK 76 := by decide +kernel
theorem sep77 : sepOK 77 := by decide +kernel
theorem sep78 : sepOK 78 := by decide +kernel
theorem sep79 : sepOK 79 := by decide +kernel
theorem sep80 : sepOK 80 := by decide +kernel
theorem sep81 : sepOK 81 := by decide +kernel
theorem sep82 : sepOK 82 := by decide +kernel
theorem sep83 : sepOK 83 := by decide +kernel
theorem sep84 : sepOK 84 := by decide +kernel
theorem sep85 : sepOK 85 := by decide +kernel
theorem sep86 : sepOK 86 := by decide +kernel
theorem sep87 : sepOK 87 := by decide +kernel
theorem sep88 : sepOK 88 := by decide +kernel
theorem all_sep (j : Nat) (hl : 26 ≤ j) (hr : j ≤ 88) : sepOK j := by
  have hh : ([26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88] : List Nat).all (fun i => decide (sepOK i)) = true := by
    simp only [List.all_cons,List.all_nil,Bool.and_true,sep26,sep27,sep28,sep29,sep30,sep31,sep32,sep33,sep34,sep35,sep36,sep37,sep38,sep39,sep40,sep41,sep42,sep43,sep44,sep45,sep46,sep47,sep48,sep49,sep50,sep51,sep52,sep53,sep54,sep55,sep56,sep57,sep58,sep59,sep60,sep61,sep62,sep63,sep64,sep65,sep66,sep67,sep68,sep69,sep70,sep71,sep72,sep73,sep74,sep75,sep76,sep77,sep78,sep79,sep80,sep81,sep82,sep83,sep84,sep85,sep86,sep87,sep88,decide_true]
  apply of_decide_eq_true
  apply List.all_eq_true.mp hh j
  simp only [List.mem_cons,List.not_mem_nil]
  omega
end Four.Profile
