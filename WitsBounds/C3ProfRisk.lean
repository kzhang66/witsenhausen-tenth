module

public import WitsBounds.C3ProfCurve
public import WitsBounds.C3Anchor

@[expose] public section

/- AI-assisted. Transfer the tilted scalar bound to the shifted Gaussian risk. -/
namespace ContactsV3.Prof
open Real MeasureTheory Four Four.Post Four.Price
open Four.Profile (tilt)
open ContactsV3.Anchor (Tilted u abs_u)
noncomputable section
set_option maxHeartbeats 2700000
variable {g : ℝ → ℝ}

def raw (g : ℝ → ℝ) (a y : ℝ) := noise (y-a)*weight (y-a)*(g y-a)^2
def riskW (g : ℝ → ℝ) (a : ℝ) := ∫ y, raw g a y
def profile (g : ℝ → ℝ) (a x : ℝ) :=
  K*(x-a)^2-(K-alpha)*(x-a+u a)^2+(1+ell*(x-a+u a)^2)*riskW g a

theorem wpos (z : ℝ) : 0 < weight z := by unfold weight; split_ifs <;> norm_num
theorem wle (z : ℝ) : weight z ≤ 1 := by unfold weight; split_ifs <;> norm_num
theorem raw_nn (g : ℝ → ℝ) (a y : ℝ) : 0 ≤ raw g a y :=
  mul_nonneg (mul_nonneg (noise_pos _).le (wpos _).le) (sq_nonneg _)
theorem raw_le (g : ℝ → ℝ) (a y : ℝ) : raw g a y ≤ value g a y :=
  mul_le_mul_of_nonneg_right (mul_le_of_le_one_right (noise_pos _).le (wle _)) (sq_nonneg _)
theorem raw_int (hg : Safe g) (a : ℝ) : Integrable (raw g a) := by
  have hm : Measurable (raw g a) := by
    have h := hg.1
    have hw := weight_meas
    unfold raw noise
    fun_prop
  apply (val_int hg a).mono' hm.aestronglyMeasurable
  filter_upwards with y
  rw [Real.norm_eq_abs,abs_of_nonneg (raw_nn g a y)]
  exact raw_le g a y
theorem riskW_nn (g : ℝ → ℝ) (a : ℝ) : 0 ≤ riskW g a :=
  integral_nonneg (raw_nn g a)
theorem riskW_le (hg : Safe g) (a : ℝ) : riskW g a ≤ R0 g a :=
  integral_mono (raw_int hg a) (val_int hg a) (raw_le g a)
theorem riskW_small (hg : Safe g) {a : ℝ} (ha : Tilted g a) : riskW g a ≤ 19/100 :=
  (riskW_le hg a).trans (ha.1.le.trans (by norm_num))

theorem tilt_eq (a v y : ℝ) : noise (y-v) = noise (y-a)*tilt (v-a) (y-a) := by
  unfold noise tilt
  rw [mul_assoc,← Real.exp_add]
  ring_nf

theorem val_lower (g : ℝ → ℝ) (a v y : ℝ) {r : ℕ}
    (hp : ∀ z, 0 < tilt (v-a) z - (v-a)*z - amp r (v-a)*weight z) :
    (v-a)^2*(noise (y-v)-loss r (v-a) (y-a)) ≤
      value g v y - amp r (v-a)*raw g a y - (v-a)*jet g a y := by
  have hh := weighted_square _ (v-a) (y-a) _ (g y-a) (hp (y-a))
  unfold value raw loss ratio jet
  rw [tilt_eq a v y]
  linarith only [mul_le_mul_of_nonneg_left hh (noise_pos (y-a)).le]

theorem shifted (hg : Safe g) {a v : ℝ} (ha : Tilted g a) {r : ℕ}
    (hp : ∀ z, 0 < tilt (v-a) z - (v-a)*z - amp r (v-a)*weight z)
    (hi : Integrable (loss r (v-a))) :
    amp r (v-a)*riskW g a - 2*K*u a*(v-a) +
      (1-∫ z,loss r (v-a) z)*(v-a)^2 ≤ R0 g v := by
  have h := integral_mono (((noise_int.comp_sub_right v).sub (hi.comp_sub_right a)).const_mul ((v-a)^2))
    (((val_int hg v).sub ((raw_int hg a).const_mul (amp r (v-a)))).sub
      ((jet_int hg a).const_mul (v-a))) (fun y => val_lower g a v y hp)
  simp only [Pi.sub_apply] at h
  rw [integral_const_mul,integral_sub (noise_int.comp_sub_right _) (hi.comp_sub_right _),
    integral_sub_right_eq_self,noise_mass,integral_sub_right_eq_self,
    integral_sub (f := fun y => value g v y - amp r (v-a)*raw g a y)
      ((val_int hg v).sub ((raw_int hg a).const_mul _)) ((jet_int hg a).const_mul _),
    integral_const_mul,integral_sub (val_int hg v) ((raw_int hg a).const_mul _),
    integral_const_mul] at h
  change _ ≤ R0 g v - amp r (v-a)*riskW g a - (v-a)*R1 g a at h
  rw [ha.2] at h
  linarith only [h]

theorem substitute (w z : ℝ) {d : ℝ} (hd : d ≠ 0) :
    obj w (z/d)*d^2 = 2*K*z*d-K*d^2-(K-alpha-ell*w)*z^2 := by
  unfold obj
  field_simp
  try ring

theorem near_profile (hg : Safe g) {a v x : ℝ} (ha : Tilted g a)
    (hd : |v-a| ≤ 70/100) (hx : |x-a| ≤ 434/100) :
    profile g a x ≤ K*(x-v)^2+R0 g v := by
  have hw := riskW_small hg ha
  by_cases he : v-a = 0
  · have ht : 0 ≤ K-alpha-ell*riskW g a := by unfold K alpha ell; linarith
    rw [sub_eq_zero.mp he]
    unfold profile
    linarith only [riskW_le hg a,mul_nonneg ht (sq_nonneg (x-a+u a))]
  obtain ⟨r,hp,hi,ht⟩ := signed he hd (riskW_nn g a) hw
  have hs := shifted hg ha hp hi
  let z := x-a+u a
  have hz : |z| ≤ 584/100 := (abs_add_le _ _).trans (by linarith only [hx,abs_u a])
  have hz' : (v-a)*(z/(v-a)) = z := by field_simp
  have htest := ht (z/(v-a)) (by rw [hz'];exact (abs_le.mp hz).2)
    (by rw [hz'];exact (abs_le.mp hz).1)
  have hm := mul_le_mul_of_nonneg_right htest (sq_nonneg (v-a))
  rw [substitute _ _ he] at hm
  unfold z at hm
  unfold profile
  unfold amp at hs
  linarith only [hs,hm]

end
end ContactsV3.Prof
