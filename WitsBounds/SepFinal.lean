module

public import WitsBounds.SepAnalytic

@[expose] public section

namespace Four.Profile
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
    36/100 < ∫ y in Ioi (0:ℝ), binary r y := by
  have hs := s_pos
  have a : (36:ℝ)*(400*1000000*S)*(50*S) < 100*coeff j*binTotal j 175 := by
    exact_mod_cast (show 36*(400*1000000*S)*(50*S) < 100*coeff j*binTotal j 175 from ok)
  have e : (36:ℝ)/100 < (coeff j:ℝ)/(400*1000000*S)*((binTotal j 175:ℝ)/(50*S)) := by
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
    36/100 < ∫ y in Ioi (0:ℝ), binary r y := by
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
end Four.Profile
