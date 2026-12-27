module

public import WitsBounds.ProfRatio
public import WitsBounds.ProfEnclose

@[expose] public section

/- AI-assisted. Uniform integrable majorant outside the sampled cells. -/
namespace Four.Profile
open Real MeasureTheory
noncomputable section
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192

theorem exp_far : 100 * exp (-45/2) ≤ 1/10000000 := by
  have e := exp_top (v := -45/2) S 557 512 (by decide) (by decide) (by norm_num)
  have g : S * 512^256 / 557^256 + 1 ≤ 10 := by decide +kernel
  have h : ((S * 512^256 / 557^256 + 1:ℕ):ℝ) ≤ 10 := by exact_mod_cast g
  rw [div_self s_pos.ne',one_mul] at e
  unfold S at e h
  linarith only [e,h]

theorem far_normal {z : ℝ} (h : 9 ≤ |z|) :
    noise z * ((|z|+1)^2 * exp |z|^2 / (1/2)) ≤
     1/10000000 * exp (9-|z|) := by
  let t := |z|
  have ht : 9 ≤ t := h
  have h0 : 0 ≤ t := abs_nonneg _
  have h1 : t+1 ≤ 10*exp (t-9) := by linarith only [add_one_le_exp (t-9),ht]
  have h2 : phi0 ≤ 1/2 := by linarith only [normal_top]
  have h3 : -t^2/2 + ((t-9)+(t-9)) + (t+t) ≤ -45/2+(9-t) := by
    nlinarith only [ht,sq_nonneg (t-9)]
  unfold noise
  rw [← sq_abs]
  apply le_trans (mul_le_mul (mul_le_mul_of_nonneg_right h2 (exp_pos _).le)
    (div_le_div_of_nonneg_right
      (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) h1 2) (sq_nonneg _))
      (by norm_num)) (by positivity) (by positivity))
  apply le_trans _ (mul_le_mul_of_nonneg_right exp_far (exp_pos _).le)
  rw [mul_assoc _ (exp _) (exp _),← exp_add]
  apply le_trans _ (mul_le_mul_of_nonneg_left (exp_le_exp.mpr h3) (by norm_num : (0:ℝ) ≤ 100))
  rw [exp_add,exp_add,exp_add,exp_add]
  dsimp [t]
  exact le_of_eq (by ring)

theorem far_bound {z d : ℝ} (hd : 0 < d) (hD : d ≤ 66/100) (ht : 9 ≤ |z|) :
    0 < tilt d z-d*z-weight z ∧ loss d z ≤ 1/10000000 * exp (9-|z|) := by
  have h0 := abs_nonneg z
  have hx : |z-d/2| ≤ |z|+1 := by
    apply le_trans (abs_sub _ _)
    rw [abs_of_pos (by positivity : (0:ℝ)<d/2)]
    linarith
  have hx' : |z|-1 ≤ |z-d/2| := by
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
  have ha : 1/2 ≤ (1-weight z)/d^2+(z-d/2)^2/(2+|z|)-1/2 := by
    have he : 1 ≤ (z-d/2)^2/(2+|z|) := by
      rw [le_div_iff₀ (by positivity)]
      have hq := pow_le_pow_left₀ (by linarith) hx' 2
      rw [sq_abs] at hq
      nlinarith only [ht,hq,sq_nonneg (|z|-9)]
    rw [hw,sub_self,zero_div]
    linarith
  have hx2 := pow_le_pow_left₀ (abs_nonneg _) hx 2
  rw [sq_abs] at hx2
  have hr := ratio_master hd h0 hl hb hx2 (by norm_num) ha
  exact ⟨hr.1,(mul_le_mul_of_nonneg_left hr.2
    (show 0 ≤ noise z by unfold noise phi0; positivity)).trans (far_normal ht)⟩

end
end Four.Profile
