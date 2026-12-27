module

public import WitsBounds.LBMeanSlope
public import WitsBounds.AverageMain
public import Mathlib.Analysis.Calculus.ParametricIntegral

@[expose] public section

/- AI-assisted. Derivative of the smoothed posterior for a single signal. -/
namespace Four.Post
open MeasureTheory Real
noncomputable section
set_option maxHeartbeats 2000000

def sm (g : ℝ → ℝ) (b a x : ℝ) :=
  ∫ z, noise z * (b*g ((b*a+x+z)/b))
def dsm (v : ℝ → ℝ) (b a x : ℝ) :=
  ∫ z, noise (b*z-x) * v (a+z)
variable {ι : Type} [Fintype ι] [Nonempty ι] {w : ι → ℝ}
theorem dsm_int (hw : ∀ i, 0 < w i) (u : ι → ℝ) {b : ℝ} (hb : 0 < b) (a x : ℝ) :
    Integrable (fun z => noise (b*z-x) * slope w u (a+z)) := by
  obtain ⟨C,_,hC⟩ := slope_bdd hw u
  have hi : Integrable (fun z => noise (b*z-x)) :=
    (noise_int.comp_sub_right x).comp_smul hb.ne'
  apply (hi.mul_const C).mono'
  · have hs := slope_cont hw u
    apply Continuous.aestronglyMeasurable
    unfold noise
    fun_prop
  exact Filter.Eventually.of_forall fun z => by
    rw [Real.norm_eq_abs,abs_mul,abs_of_pos (noise_pos _),abs_of_nonneg (nonneg hw u _)]
    exact mul_le_mul_of_nonneg_left (hC _) (noise_pos _).le
theorem sm_deriv (hw : ∀ i, 0 < w i) (u : ι → ℝ) {b : ℝ} (hb : 0 < b) (a x : ℝ) :
    HasDerivAt (sm (mean w u) b a) (b * dsm (slope w u) b a x) x := by
  obtain ⟨C,_,hC⟩ := slope_bdd hw u
  obtain ⟨D,_,hD⟩ := mean_bdd hw u
  have hm := mean_cont hw u
  have hs := slope_cont hw u
  have hh := hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume)
    (F := fun t z => noise z * (b*mean w u ((b*a+t+z)/b)))
    (F' := fun t z => noise z * slope w u ((b*a+t+z)/b)) (x₀ := x)
    (Metric.ball_mem_nhds _ (show (0:ℝ)<1 by norm_num))
    (.of_forall fun _ => by apply Continuous.aestronglyMeasurable; unfold noise; fun_prop)
    (Average.noise_times (by fun_prop) ⟨b*D, fun z => by
      rw [abs_mul,abs_of_pos hb]; exact mul_le_mul_of_nonneg_left (hD _) hb.le⟩)
    (by apply Continuous.aestronglyMeasurable; unfold noise; fun_prop)
    (.of_forall fun z t _ => by
      rw [Real.norm_eq_abs,abs_mul,abs_of_pos (noise_pos _),abs_of_nonneg (nonneg hw u _)]
      exact mul_le_mul_of_nonneg_left (hC _) (noise_pos _).le)
    (noise_int.mul_const C)
    (.of_forall fun z t _ => by
      have hd := (mean_deriv hw u ((b*a+t+z)/b)).comp t
        ((((hasDerivAt_id' t).const_add (b*a)).add_const z).div_const b)
      exact ((hd.const_mul b).const_mul (noise z)).congr_deriv (by field_simp))
  have e : (∫ z, noise z * slope w u ((b*a+x+z)/b)) = b * dsm (slope w u) b a x := by
    have h := Measure.integral_comp_inv_mul_left (fun z => noise (b*z-x) * slope w u (a+z)) b
    rw [abs_of_pos hb, smul_eq_mul] at h
    refine Eq.trans ?_ h
    rw [← integral_add_left_eq_self (fun z => noise (b*(b⁻¹*z)-x) * slope w u (a+b⁻¹*z)) x]
    apply integral_congr_ae
    exact Filter.Eventually.of_forall fun z => by
      dsimp only
      rw [show b*(b⁻¹*(x+z))-x=z by rw [mul_inv_cancel_left₀ hb.ne'];ring,
        show (b*a+x+z)/b = a+b⁻¹*(x+z) by field_simp <;> ring]
  rw [← e]
  exact hh.2
end
end Four.Post
