module

public import WitsBounds.LBCenter

@[expose] public section

/- AI-assisted. Stronger numerical margin on the original mesh. -/
namespace ContactsV3.Anchor
open Four Four.Profile
def sepOK (j : Nat) : Prop :=
  37*(400*1000000*S)*(50*S) < 100*coeff j*binTotal j 175
instance (j : Nat) : Decidable (sepOK j) := by unfold sepOK; infer_instance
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


open Real MeasureTheory Set Finset
open scoped ENNReal
noncomputable section
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

theorem binTotal_cast (j m : ℕ) :
    (binTotal j m:ℝ) = ∑ k ∈ range m, (binPay j k:ℝ) := by
  induction m with
  | zero => simp [binTotal]
  | succ m ih => rw [binTotal,Nat.cast_add,ih,sum_range_succ]

theorem sep_bin (j : ℕ) (r : ℝ) (hl : (j:ℝ)/20 ≤ r)
    (hr : r ≤ (j+1:ℝ)/20) (ok : sepOK j) :
    37/100 < ∫ y in Ioi (0:ℝ), binary r y := by
  have hs := s_pos
  have a : (37:ℝ)*(400*1000000*S)*(50*S) < 100*coeff j*binTotal j 175 := by
    exact_mod_cast (show 37*(400*1000000*S)*(50*S) < 100*coeff j*binTotal j 175 from ok)
  have e : (37:ℝ)/100 < (coeff j:ℝ)/(400*1000000*S)*((binTotal j 175:ℝ)/(50*S)) := by
    rw [div_mul_div_comm,div_lt_div_iff₀ (by positivity) (by positivity)]
    linarith
  apply lt_of_lt_of_le e
  apply (ENNReal.ofReal_le_ofReal_iff (by
    apply integral_nonneg; intro y; unfold binary noise phi0;positivity)).mp
  rw [ofReal_integral_eq_lintegral_ofReal (binary_integrable _).integrableOn
    (Filter.Eventually.of_forall (fun y => by unfold binary noise phi0;positivity))]
  let f := fun y => ENNReal.ofReal (binary r y)
  refine le_trans (b := Tail.seg f 0 (0+((175:ℕ):ℝ)*(1/50))) ?_
    (lintegral_mono_set (fun _ h => h.1))
  rw [Tail.grid f 0 (1/50) (by norm_num) 175,binTotal_cast,Finset.sum_div,Finset.mul_sum,
    ENNReal.ofReal_sum_of_nonneg (by intros;positivity)]
  apply Finset.sum_le_sum
  intro k _
  rw [show (coeff j:ℝ)/(400*1000000*S)*((binPay j k:ℝ)/(50*S)) =
    ((coeff j:ℝ)/(400*1000000*S)*((binPay j k:ℝ)/S))*
      ((0+(k+1:ℝ)*(1/50))-(0+(k:ℝ)*(1/50))) by ring]
  apply Tail.rect (by linarith)
  rintro y ⟨hy,hy'⟩
  exact ENNReal.ofReal_le_ofReal (binary_point j k r y hl hr (by linarith [Nat.cast_nonneg (α:=ℝ) k])
    (by linarith))

theorem separated {r : ℝ} (h : 13/10 ≤ r) (hr : r ≤ 89/20) :
    37/100 < ∫ y in Ioi (0:ℝ), binary r y := by
  let j := min 88 ⌊20*r⌋₊
  have h1 : (⌊20*r⌋₊:ℝ) ≤ 20*r := Nat.floor_le (by linarith)
  have h2 := Nat.lt_floor_add_one (20*r)
  have h3 : 26 ≤ ⌊20*r⌋₊ := Nat.le_floor (by push_cast; linarith)
  apply sep_bin j r _ _ (all_sep _ (le_min (by decide) h3) (min_le_left _ _))
  · have hj : (j:ℝ) ≤ ⌊20*r⌋₊ := by exact_mod_cast min_le_right (88:ℕ) ⌊20*r⌋₊
    linarith
  · unfold j
    rcases min_choice 88 ⌊20*r⌋₊ with he|he <;> rw [he] <;> push_cast <;> linarith
end
end ContactsV3.Anchor
