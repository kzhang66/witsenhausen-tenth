module

public import WitsBounds.ProfDefs
public import WitsBounds.FourthHyper
public import WitsBounds.SourceBernstein

@[expose] public section

/- AI-assisted. A trapezoid estimate at half the exponent and a positive
   rational minorant for the quadratic remainder. -/
namespace Four.Profile
open Real MeasureTheory
noncomputable section
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

theorem trapezoid_pos {y : ℝ} (hy : 0 ≤ y) : 2*(exp y-1) ≤ y*(exp y+1) := by
  have h := mul_le_mul_of_nonneg_right (Fourth.sinh_cosh (show 0 ≤ y/2 by positivity))
    (exp_pos (y/2)).le
  rw [Real.sinh_eq,Real.cosh_eq] at h
  have h1 : exp (y/2)*exp (y/2) = exp y := by rw [← exp_add,add_halves]
  have h2 : exp (-(y/2))*exp (y/2) = 1 := by rw [← exp_add, neg_add_cancel,exp_zero]
  nlinarith only [h,h1,h2,congrArg (fun x : ℝ => y*x) h1,congrArg (fun x : ℝ => y*x) h2]

theorem trapezoid_neg {y : ℝ} (hy : y ≤ 0) : 2*(1-exp y) ≤ -y*(exp y+1) := by
  have h := mul_le_mul_of_nonneg_right (trapezoid_pos (neg_nonneg.mpr hy)) (exp_pos y).le
  have e : exp (-y)*exp y = 1 := by rw [← exp_add,neg_add_cancel,exp_zero]
  nlinarith only [h,e,congrArg (fun x : ℝ => y*x) e]

theorem trapezoid (y : ℝ) : |exp y-1| ≤ |y| * ((exp y+1)/2) := by
  rcases le_total 0 y with h|h
  · rw [abs_of_nonneg h,abs_of_nonneg (sub_nonneg.mpr (one_le_exp_iff.mpr h))]
    linarith only [trapezoid_pos h]
  · rw [abs_of_nonpos h,abs_of_nonpos (sub_nonpos.mpr (exp_le_one_iff.mpr h))]
    linarith only [trapezoid_neg h]

theorem exp_change (y : ℝ) : |exp y-1| ≤ |y| * ((1+exp (y/2))^2/4) := by
  rw [show exp y-1 = (exp (y/2)-1)*(exp (y/2)+1) by
    rw [show exp y = exp (y/2)*exp (y/2) by rw [← exp_add,add_halves]];ring,
    abs_mul, abs_of_pos (by positivity : 0 < exp (y/2)+1)]
  apply le_trans (mul_le_mul_of_nonneg_right (trapezoid (y/2)) (by positivity))
  rw [abs_div,abs_of_pos (by norm_num : (0:ℝ)<2)]
  exact le_of_eq (by ring)

theorem exp_rest {y u : ℝ} (hu : 0 ≤ u) (hl : -u ≤ y) :
    y^2/(2+u) ≤ exp y-1-y := by
  rcases le_total 0 y with h|h
  · have hc := Source.cubic y
    unfold Source.T at hc
    apply le_trans (div_le_div_of_nonneg_left (sq_nonneg _) (by norm_num) (show (2:ℝ) ≤ 2+u by linarith))
    linarith only [hc, pow_nonneg h 3]
  · apply le_trans (div_le_div_of_nonneg_left (sq_nonneg _) (by linarith : 0 < 2-y)
      (show 2-y ≤ 2+u by linarith))
    rw [div_le_iff₀ (by linarith : 0 < 2-y)]
    nlinarith only [trapezoid_neg h]

theorem ratio_master {d z u B X A : ℝ}
    (hd : 0 < d) (hu : 0 ≤ u) (hl : -u ≤ d*(z-d/2))
    (hb : |exp (d*(z-d/2))-1| ≤ |d*(z-d/2)| * B)
    (hx : (z-d/2)^2 ≤ X) (ha : 0 < A)
    (ha' : A ≤ (1-weight z)/d^2 + (z-d/2)^2/(2+u) - 1/2) :
    0 < tilt d z-d*z-weight z ∧ ratio d z ≤ X*B^2/A := by
  have he := exp_rest hu hl
  have eq : tilt d z = exp (d*(z-d/2)) := by unfold tilt; congr 1;ring
  have hm := mul_le_mul_of_nonneg_left ha' (sq_nonneg d)
  have ee : d^2*((1-weight z)/d^2 + (z-d/2)^2/(2+u)-1/2) =
      1-weight z+(d*(z-d/2))^2/(2+u)-d^2/2 := by field_simp <;> ring
  rw [ee] at hm
  have he' : d^2*A ≤ tilt d z-d*z-weight z := by rw [eq];linarith only [he,hm]
  have hp : 0 < d^2*A := by positivity
  refine ⟨hp.trans_le he',?_⟩
  unfold ratio
  apply le_trans (div_le_div_of_nonneg_left (sq_nonneg _) hp he')
  rw [eq]
  have hin := pow_le_pow_left₀ (abs_nonneg _) hb 2
  rw [sq_abs,mul_pow,sq_abs,mul_pow] at hin
  apply le_trans (div_le_div_of_nonneg_right
    (hin.trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hx (sq_nonneg d))
      (sq_nonneg B))) hp.le)
  rw [mul_assoc,mul_div_mul_left _ _ (by positivity : d^2 ≠ 0)]

end
end Four.Profile
