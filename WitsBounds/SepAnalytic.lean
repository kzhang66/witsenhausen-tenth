module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import WitsBounds.ProfDefs
public import WitsBounds.SepBins
public import WitsBounds.TailInterval
public import WitsBounds.LBHermite

@[expose] public section

/- AI-assisted. Right endpoint lower sums for the two-point separation test. -/
namespace Four.Profile
open Real MeasureTheory Set Finset
open scoped ENNReal
noncomputable section
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

theorem s_pos : (0:ℝ) < S := by norm_num [S]
theorem low_bound (n d : ℕ) (hd : 0 < d) :
    (lowExp n d:ℝ)/S ≤ exp (-(n:ℝ)/d) := by
  have hs := s_pos
  have hd' : (0:ℝ)<d := by exact_mod_cast hd
  by_cases hn : n ≤ 256*d
  · have hx : (0:ℝ) ≤ 256*d-n := sub_nonneg.mpr (by exact_mod_cast hn)
    have h : ((256*(d:ℝ)-n)/(256*d)) ≤ exp (-(n:ℝ)/(256*d)) := by
      apply le_trans _ (Real.add_one_le_exp _)
      exact le_of_eq (by field_simp <;> ring)
    have h1 := pow_le_pow_left₀ (by positivity) h 256
    rw [← Real.exp_nat_mul, show ((256:ℕ):ℝ)*(-(n:ℝ)/(256*d)) = -(n:ℝ)/d by
      push_cast; field_simp <;> ring] at h1
    unfold lowExp
    apply le_trans _ h1
    refine le_trans (div_le_div_of_nonneg_right Nat.cast_div_le hs.le) ?_
    rw [Nat.cast_mul, Nat.cast_pow,Nat.cast_pow,Nat.cast_sub hn]
    rw [mul_div_assoc,mul_div_cancel_left₀ _ hs.ne',div_pow]
    push_cast
    exact le_rfl
  · simp only [lowExp,Nat.sub_eq_zero_of_le (Nat.le_of_not_ge hn)]
    norm_num
    exact (Real.exp_pos _).le

theorem sech_bound (x u : ℝ) (hx : 0 ≤ x) (_hu : 0 ≤ u) (he : u ≤ exp (-x)) :
    2*u/(1+u^2) ≤ 1/cosh x := by
  have hv : exp (-x) ≤ 1 := exp_le_one_iff.mpr (by linarith)
  have hm : u*exp (-x) ≤ 1 := mul_le_one₀ (he.trans hv) (exp_pos _).le hv
  have hh : exp x * exp (-x) = 1 := by rw [← exp_add,add_neg_cancel,exp_zero]
  rw [div_le_div_iff₀ (by positivity) (cosh_pos x),Real.cosh_eq]
  apply le_of_mul_le_mul_right _ (exp_pos (-x))
  nlinarith only [mul_nonneg (sub_nonneg.mpr he) (sub_nonneg.mpr hm),
    congrArg (fun t : ℝ => u*t) hh]

theorem kernel_bound (j k : ℕ) (r y : ℝ)
    (hr : 0 ≤ r) (hr' : r ≤ (j+1:ℝ)/20)
    (hy : 0 ≤ y) (hy' : y ≤ (k+1:ℝ)/50) :
    (binPay j k:ℝ)/S ≤ exp (-(y^2)/2)/cosh (r*y/2) := by
  have hs := s_pos
  have e1 : (lowExp ((k+1)^2) 5000:ℝ)/S ≤ exp (-(y^2)/2) := by
    apply le_trans (low_bound _ _ (by decide))
    apply exp_le_exp.mpr
    push_cast
    linarith only [pow_le_pow_left₀ hy hy' 2]
  have e2 : (recip j k:ℝ)/S ≤ exp (-(r*y/2)) := by
    apply le_trans (low_bound _ _ (by decide))
    apply exp_le_exp.mpr
    push_cast
    linarith only [mul_le_mul hr' hy' hy (by positivity)]
  have e3 := sech_bound _ _ (by positivity) (by positivity) e2
  rw [← mul_one_div (exp (-(y^2)/2))]
  refine le_trans ?_ (mul_le_mul e1 e3 (by positivity) (exp_pos _).le)
  unfold binPay
  refine le_trans (div_le_div_of_nonneg_right Nat.cast_div_le hs.le) ?_
  push_cast
  exact le_of_eq (by field_simp <;> ring)

theorem pref_bound (j : ℕ) (r : ℝ) (hl : (j:ℝ)/20 ≤ r)
    (hr : r ≤ (j+1:ℝ)/20) :
    (coeff j:ℝ)/(400*1000000*S) ≤ r^2*noise (r/2) := by
  have hs := s_pos
  have hn : 0 ≤ r := le_trans (by positivity) hl
  have e : (lowExp ((j+1)^2) 3200:ℝ)/S ≤ exp (-((r/2)^2)/2) := by
    apply le_trans (low_bound _ _ (by decide))
    apply exp_le_exp.mpr;push_cast
    linarith only [pow_le_pow_left₀ hn hr 2]
  have h0 : (398942:ℝ)/1000000 ≤ phi0 := le_trans (by norm_num) norm_const
  unfold noise coeff
  apply le_trans _ (mul_le_mul (pow_le_pow_left₀ (by positivity) hl 2)
    (mul_le_mul h0 e (by positivity) (by unfold phi0;positivity)) (by positivity) (sq_nonneg _))
  push_cast
  exact le_of_eq (by ring)

theorem binary_integrable (r : ℝ) : Integrable (binary r) := by
  have cont : Continuous (binary r) := by
    unfold binary
    generalize noise (r/2) = c
    exact Continuous.div
      (continuous_const.mul (Real.continuous_exp.comp (show Continuous fun y : ℝ => -(y^2)/2 by fun_prop)))
      (Real.continuous_cosh.comp (show Continuous fun y : ℝ => r*y/2 by fun_prop)) (fun _ => (cosh_pos _).ne')
  apply (Post.noise_int.const_mul (r^2*exp (-((r/2)^2)/2))).mono' cont.aestronglyMeasurable
  filter_upwards with y
  rw [Real.norm_eq_abs,abs_of_nonneg (by unfold binary noise phi0; positivity)]
  unfold binary noise
  apply le_trans (div_le_self (by unfold phi0;positivity) (one_le_cosh _))
  exact le_of_eq (by ring)

theorem binary_point (j k : ℕ) (r y : ℝ) (hl : (j:ℝ)/20 ≤ r)
    (hr : r ≤ (j+1:ℝ)/20) (hy : 0 ≤ y) (hy' : y ≤ (k+1:ℝ)/50) :
    (coeff j:ℝ)/(400*1000000*S)*((binPay j k:ℝ)/S) ≤ binary r y := by
  have hs := s_pos
  unfold binary
  rw [mul_div_assoc]
  exact mul_le_mul (pref_bound j r hl hr)
    (kernel_bound j k r y (le_trans (by positivity) hl) hr hy hy')
    (by positivity) (by unfold noise phi0;positivity)

end
end Four.Profile
