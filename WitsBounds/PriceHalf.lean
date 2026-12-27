module

public import WitsBounds.PriceSidePlane
public import WitsBounds.LBHermite

@[expose] public section

/- AI-assisted. The right and left half-risks add to the weighted risk. -/
namespace Four.Price.Hats
open MeasureTheory Set
noncomputable section
set_option maxHeartbeats 1800000

def raw (g : ℝ → ℝ) (a y : ℝ) := noise (y-a)*Profile.weight (y-a)*(g y-a)^2
def left (g : ℝ → ℝ) (a : ℝ) := ∫ y in Iic a, raw g a y
def right (g : ℝ → ℝ) (a : ℝ) := ∫ y in Ici a, raw g a y

theorem raw_nn (g : ℝ → ℝ) (a y : ℝ) : 0 ≤ raw g a y :=
  mul_nonneg (mul_nonneg (noise_gt _).le (wpos _).le) (sq_nonneg _)

theorem left_nn (g : ℝ → ℝ) (a : ℝ) : 0 ≤ left g a :=
  integral_nonneg (raw_nn g a)

theorem right_nn (g : ℝ → ℝ) (a : ℝ) : 0 ≤ right g a :=
  integral_nonneg (raw_nn g a)

theorem raw_int {g : ℝ → ℝ} (hg : Safe g) (a : ℝ) : Integrable (raw g a) := by
  have hm : Measurable (raw g a) := by
    have h := hg.1
    have hw : Measurable (fun y => Profile.weight (y-a)) := by
      unfold Profile.weight
      repeat' first | exact measurable_const | apply Measurable.ite (measurableSet_lt (by fun_prop) measurable_const)
    unfold raw noise
    exact ((show Measurable (fun y => phi0*Real.exp (-((y-a)^2)/2)) by fun_prop).mul hw).mul
      (by fun_prop)
  apply ((Post.noise_int.comp_sub_right a).mul_const ((31+|a|)^2)).mono' hm.aestronglyMeasurable
  filter_upwards with y
  rw [Real.norm_eq_abs,abs_of_nonneg (raw_nn g a y)]
  unfold raw
  have h : |g y-a| ≤ 31+|a| := (abs_sub _ _).trans (add_le_add (hg.2 y) le_rfl)
  have h' := pow_le_pow_left₀ (abs_nonneg _) h 2
  rw [sq_abs] at h'
  exact mul_le_mul (mul_le_of_le_one_right (noise_gt _).le (wle _)) h'
    (sq_nonneg _) (noise_gt _).le

theorem split_W {g : ℝ → ℝ} (hg : Safe g) (a : ℝ) :
    left g a + right g a = W g a := by
  unfold left right
  rw [← Measure.restrict_congr_set Ioi_ae_eq_Ici, ← compl_Iic]
  exact integral_add_compl measurableSet_Iic (raw_int hg a)

def facing (g : ℝ → ℝ) (a b x y s : ℝ) :=
  x*(Ici a).indicator (raw g a) ((a+b)/2+s)+
  y*(Iic b).indicator (raw g b) ((a+b)/2+s)

theorem facing_int {g : ℝ → ℝ} (hg : Safe g) (a b x y : ℝ) :
    Integrable (facing g a b x y) := by
  have hf := ((raw_int hg a).indicator (measurableSet_Ici (a:=a))).comp_add_left ((a+b)/2)
  have hg' := ((raw_int hg b).indicator (measurableSet_Iic (a:=b))).comp_add_left ((a+b)/2)
  exact (hf.const_mul x).add (hg'.const_mul y)

theorem facing_nn (g : ℝ → ℝ) (a b : ℝ) {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (s : ℝ) :
    0 ≤ facing g a b x y s := by
  exact add_nonneg (mul_nonneg hx (Set.indicator_nonneg (fun z _ => raw_nn g a z) _))
    (mul_nonneg hy (Set.indicator_nonneg (fun z _ => raw_nn g b z) _))

theorem facing_total {g : ℝ → ℝ} (hg : Safe g) (a b x y : ℝ) :
    (∫ s, facing g a b x y s) = x*right g a+y*left g b := by
  have hf := ((raw_int hg a).indicator (measurableSet_Ici (a:=a))).comp_add_left ((a+b)/2)
  have hg' := ((raw_int hg b).indicator (measurableSet_Iic (a:=b))).comp_add_left ((a+b)/2)
  unfold facing
  rw [integral_add (hf.const_mul x) (hg'.const_mul y),integral_const_mul,integral_const_mul,
    integral_add_left_eq_self,integral_add_left_eq_self,integral_indicator measurableSet_Ici,
    integral_indicator measurableSet_Iic]
  rfl
end
end Four.Price.Hats
