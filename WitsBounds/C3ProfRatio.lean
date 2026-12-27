module

public import WitsBounds.C3ProfGeom

@[expose] public section

/- AI-assisted. Dithered contact profile with a mass-dependent tilt. -/
namespace ContactsV3.Prof
open Real Set MeasureTheory Four
open Four.Profile (S tilt normal_top s_pos exp_top ceil_cast exp_rest trapezoid exp_change far_normal)
noncomputable section
set_option maxHeartbeats 5500000
set_option maxRecDepth 16384
variable {r : ℕ}

theorem ratio_master {d z u B X A : ℝ}
    (hd : 0 < d) (hu : 0 ≤ u) (hl : -u ≤ d*(z-d/2))
    (hb : |exp (d*(z-d/2))-1| ≤ |d*(z-d/2)| * B)
    (hx : (z-d/2)^2 ≤ X) (ha : 0 < A)
    (ha' : A ≤ (1-weight z)/d^2 + (z-d/2)^2/(2+u) - 1/2 - (r:ℝ)/100*weight z) :
    0 < tilt d z-d*z-amp r d*weight z ∧ ratio r d z ≤ X*B^2/A := by
  have he := exp_rest hu hl
  have eq : tilt d z = exp (d*(z-d/2)) := by unfold tilt; congr 1;ring
  have hm := mul_le_mul_of_nonneg_left ha' (sq_nonneg d)
  have ee : d^2*((1-weight z)/d^2 + (z-d/2)^2/(2+u)-1/2-(r:ℝ)/100*weight z) =
      1-weight z+(d*(z-d/2))^2/(2+u)-d^2/2-d^2*((r:ℝ)/100*weight z) := by field_simp <;> ring
  rw [ee] at hm
  have he' : d^2*A ≤ tilt d z-d*z-amp r d*weight z := by rw [eq];unfold amp;linarith only [he,hm]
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
theorem far_bound {z d : ℝ} (hd : 0 < d) (hD : d ≤ 70/100) (hr : r ≤ 500) (ht : 9 ≤ |z|) :
    0 < tilt d z-d*z-amp r d*weight z ∧ loss r d z ≤ 1/10000000 * exp (9-|z|) := by
  have h0 := abs_nonneg z
  have hx : |z-d/2| ≤ |z|+1 := by
    apply le_trans (abs_sub _ _)
    rw [abs_of_pos (by positivity : (0:ℝ)<d/2)]
    linarith
  have hx' : |z|-35/100 ≤ |z-d/2| := by
    have h := abs_add_le (z-d/2) (d/2)
    rw [sub_add_cancel,abs_of_pos (by positivity : (0:ℝ)<d/2)] at h
    linarith
  have hy : |d*(z-d/2)| ≤ |z| := by
    rw [abs_mul,abs_of_pos hd]
    apply le_trans (mul_le_mul hD hx (abs_nonneg _) (by norm_num))
    linarith
  obtain ⟨hl,hu⟩ := abs_le.mp hy
  have hb : |exp (d*(z-d/2))-1| ≤ |d*(z-d/2)| * exp |z| := by
    apply le_trans (trapezoid _)
    apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
    linarith only [exp_le_exp.mpr hu,one_le_exp_iff.mpr h0]
  have hw : weight z = 1 := by unfold weight; split_ifs <;> linarith
  have ha : 1/2 ≤ (1-weight z)/d^2+(z-d/2)^2/(2+|z|)-1/2-(r:ℝ)/100*weight z := by
    have he : 6 ≤ (z-d/2)^2/(2+|z|) := by
      rw [le_div_iff₀ (by positivity)]
      have hq := pow_le_pow_left₀ (by linarith) hx' 2
      rw [sq_abs] at hq
      nlinarith only [ht,hq,sq_nonneg (|z|-9)]
    rw [hw,sub_self,zero_div]
    linarith only [he,show (r:ℝ) ≤ 500 by exact_mod_cast hr]
  have hx2 := pow_le_pow_left₀ (abs_nonneg _) hx 2
  rw [sq_abs] at hx2
  have hr := ratio_master hd h0 hl hb hx2 (by norm_num) ha
  exact ⟨hr.1,(mul_le_mul_of_nonneg_left hr.2
    (show 0 ≤ noise z by unfold noise phi0; positivity)).trans (far_normal ht)⟩

end
end ContactsV3.Prof
