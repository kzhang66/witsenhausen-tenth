module

public import WitsBounds.C3ProfMass
public import WitsBounds.C3Prof
public import WitsBounds.C3ProfSide

@[expose] public section

/- AI-assisted. Harmonic cell endpoints and the frozen receiver. -/
namespace ContactsV3.Hats
open Real MeasureTheory Four Set
open Four.Price (Safe harm harm_eq)
open Four.Price.Binary (cellF)
open Four.Price.Hats (scaled frozen noise_gt one_plane meet)
open ContactsV3.Prof (weight wpos wle raw raw_int raw_nn riskW)
noncomputable section
set_option maxHeartbeats 3000000
def left (g : ℝ → ℝ) (a : ℝ) := ∫ y in Iic a, raw g a y
def right (g : ℝ → ℝ) (a : ℝ) := ∫ y in Ici a, raw g a y

theorem left_nn (g : ℝ → ℝ) (a : ℝ) : 0 ≤ left g a :=
  integral_nonneg (raw_nn g a)

theorem right_nn (g : ℝ → ℝ) (a : ℝ) : 0 ≤ right g a :=
  integral_nonneg (raw_nn g a)

theorem split_W {g : ℝ → ℝ} (hg : Safe g) (a : ℝ) :
    left g a + right g a = riskW g a := by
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
end ContactsV3.Hats
