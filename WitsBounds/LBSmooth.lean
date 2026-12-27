module

public import WitsBounds.LBRiskDiff

@[expose] public section

/- AI-assisted. Uniform positive force on the clipped Gaussian risk. -/
namespace Four.Price
open MeasureTheory Post
noncomputable section
set_option maxHeartbeats 1500000
theorem unit_variance : (∫ y : ℝ, y^2*noise y) = 1 := by
  have hi : Integrable (fun y => y*noise y) := by simpa using monomial 1
  have hd (y : ℝ) : HasDerivAt (fun y => y*noise y) (noise y-y^2*noise y) y := by
    convert (hasDerivAt_id' y).mul (noise_deriv y) using 1
    ring
  have he := integral_eq_zero_of_hasDerivAt_of_integrable hd (noise_int.sub (monomial 2)) hi
  rw [integral_sub noise_int (monomial 2), noise_mass] at he
  linarith
def rhs (z : ℝ) := tau*noise z - tau^2/(1-tau/2)*(z^2*noise z)
theorem rhs_int : Integrable rhs :=
  (noise_int.const_mul _).sub ((monomial 2).const_mul _)
theorem rhs_eq : (∫ z, rhs z) = beta := by
  unfold rhs beta
  rw [integral_sub (noise_int.const_mul _) ((monomial 2).const_mul _),integral_const_mul,
    integral_const_mul,noise_mass,unit_variance,mul_one,mul_one]
theorem smooth {g : ℝ → ℝ} (hg : Safe g) : Smooth (R0 g) (R1 g) (R2 g) := by
  refine ⟨first_jet hg,second_jet hg,?_⟩
  intro a
  unfold R0 R2
  rw [← rhs_eq, ← integral_sub_right_eq_self rhs a,← integral_const_mul,
    ← integral_add (val_int hg a) ((jet2_int hg a).const_mul _)]
  apply integral_mono (rhs_int.comp_sub_right a) ((val_int hg a).add ((jet2_int hg a).const_mul _))
  intro y
  simp only [Pi.add_apply,value,jet2,rhs]
  linarith only [mul_le_mul_of_nonneg_left (curvature_point (y-a) (g y-a))
    (noise_pos (y-a)).le]
end
end Four.Price
