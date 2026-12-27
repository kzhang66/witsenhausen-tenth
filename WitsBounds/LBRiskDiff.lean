module

public import WitsBounds.LBWeight
public import WitsBounds.LBConvolution
public import WitsBounds.LBOde

@[expose] public section

/- AI-assisted. A Gaussian envelope controls the first two parameter derivatives
   even when the decision rule is only measurable. -/
namespace Four.Price
open MeasureTheory Post Real
noncomputable section
set_option maxHeartbeats 2000000
def value (g : ℝ → ℝ) (a y : ℝ) := noise (y-a)*(g y-a)^2
def jet (g : ℝ → ℝ) (a y : ℝ) :=
  noise (y-a)*((y-a)*(g y-a)^2-2*(g y-a))
def jet2 (g : ℝ → ℝ) (a y : ℝ) :=
  noise (y-a)*(((y-a)^2-1)*(g y-a)^2-4*(y-a)*(g y-a)+2)
def R0 (g : ℝ → ℝ) (a : ℝ) := ∫ y, value g a y
def R1 (g : ℝ → ℝ) (a : ℝ) := ∫ y, jet g a y
def R2 (g : ℝ → ℝ) (a : ℝ) := ∫ y, jet2 g a y
def env (t y : ℝ) := (32+|t|)^2 * 48 * Real.exp ((1+|t|)^2/2) * noise (y/2)
theorem env_int (t : ℝ) : Integrable (env t) := by
  unfold env; simp_rw [show ∀ y : ℝ, y/2 = 2⁻¹*y from fun y => div_eq_inv_mul y 2]
  exact (noise_int.comp_smul (show (2:ℝ)⁻¹ ≠ 0 by norm_num)).const_mul _
theorem gauss_env {a t : ℝ} (ha : |a| ≤ 1+|t|) (y : ℝ) :
    noise (y-a)*(1+(y-a)^2) ≤ 4 * Real.exp ((1+|t|)^2/2) * noise (y/2) := by
  have he : 1+(y-a)^2 ≤ 4 * Real.exp ((y-a)^2/4) := by
    linarith only [Real.add_one_le_exp ((y-a)^2/4)]
  refine (mul_le_mul_of_nonneg_left he (noise_pos _).le).trans ?_
  have hs : -((y-a)^2)/2 + (y-a)^2/4 ≤ (1+|t|)^2/2 + -((y/2)^2)/2 := by
    nlinarith only [sq_nonneg (y-2*a),sq_abs a,pow_le_pow_left₀ (abs_nonneg a) ha 2]
  have hm := mul_le_mul_of_nonneg_left (exp_le_exp.mpr hs)
    (show 0 ≤ 4*phi0 by unfold phi0; positivity)
  rw [exp_add,exp_add] at hm
  unfold noise
  linarith only [hm]
theorem scalar_env {v B : ℝ} (hv : |v| ≤ B) (hb : 1 ≤ B) (z : ℝ) :
    v^2 ≤ (1+z^2)*(12*B^2) ∧ |z*v^2-2*v| ≤ (1+z^2)*(12*B^2) ∧
    |(z^2-1)*v^2-4*z*v+2| ≤ (1+z^2)*(12*B^2) := by
  have hv2 := pow_le_pow_left₀ (abs_nonneg _) hv 2
  rw [sq_abs] at hv2
  have h1 : 1 ≤ B^2 := by nlinarith
  have h2 := mul_le_mul_of_nonneg_left hv2 (sq_nonneg z)
  have h3 := mul_le_mul_of_nonneg_right (sq_nonneg (z-1)) (sq_nonneg v)
  have h4 := mul_le_mul_of_nonneg_right (sq_nonneg (z+1)) (sq_nonneg v)
  have h5 := sq_nonneg (z*v-1)
  have h6 := sq_nonneg (z*v+1)
  have h7 := sq_nonneg (z*v)
  refine ⟨?_,abs_le.mpr ⟨?_,?_⟩,abs_le.mpr ⟨?_,?_⟩⟩ <;>
    linarith only [hv2,h1,h2,h3,h4,h5,h6,h7,sq_nonneg (v-1),sq_nonneg (v+1),sq_nonneg v]
variable {g : ℝ → ℝ}
theorem bounds (hg : Safe g) {t a : ℝ} (ha : a ∈ Metric.ball t 1) (y : ℝ) :
    ‖value g a y‖ ≤ env t y ∧ ‖jet g a y‖ ≤ env t y ∧ ‖jet2 g a y‖ ≤ env t y := by
  rw [Metric.mem_ball,Real.dist_eq] at ha
  have he : |a| ≤ 1+|t| := by linarith [abs_sub_abs_le_abs_sub a t]
  have hu : |g y-a| ≤ 32+|t| := by linarith [abs_sub (g y) a,hg.2 y]
  have hm := scalar_env hu (by linarith [abs_nonneg t]) (y-a)
  have hh := mul_le_mul_of_nonneg_right (gauss_env he y) (show 0 ≤ 12*(32+|t|)^2 by positivity)
  simp only [Real.norm_eq_abs,value,jet,jet2,abs_mul,abs_of_pos (noise_pos _),abs_pow]
  rw [sq_abs]
  have h (v : ℝ) (hv : v ≤ (1+(y-a)^2)*(12*(32+|t|)^2)) : noise (y-a)*v ≤ env t y := by
    unfold env
    linarith only [hh,mul_le_mul_of_nonneg_left hv (noise_pos (y-a)).le]
  exact ⟨h _ hm.1,h _ hm.2.1,h _ hm.2.2⟩
theorem val_deriv (g : ℝ → ℝ) (a y : ℝ) :
    HasDerivAt (fun x => value g x y) (jet g a y) a := by
  have hv := (hasDerivAt_id' a).const_sub (g y)
  have hz := (hasDerivAt_id' a).const_sub y
  refine (show HasDerivAt (fun x => value g x y) _ a from
    ((noise_deriv (y-a)).comp a hz).fun_mul (hv.fun_pow 2)).congr_deriv ?_
  simp only [jet,Function.comp_apply]
  ring
theorem jet_deriv (g : ℝ → ℝ) (a y : ℝ) :
    HasDerivAt (fun x => jet g x y) (jet2 g a y) a := by
  have hv := (hasDerivAt_id' a).const_sub (g y)
  have hz := (hasDerivAt_id' a).const_sub y
  refine (show HasDerivAt (fun x => jet g x y) _ a from
    ((noise_deriv (y-a)).comp a hz).fun_mul
    ((hz.fun_mul (hv.fun_pow 2)).fun_sub (hv.const_mul 2))).congr_deriv ?_
  simp only [jet2,Function.comp_apply]
  ring
theorem val_meas (hg : Safe g) (a : ℝ) : Measurable (value g a) := by
  have := hg.1
  unfold value noise
  fun_prop
theorem jet_meas (hg : Safe g) (a : ℝ) : Measurable (jet g a) := by
  have := hg.1
  unfold jet noise
  fun_prop
theorem jet2_meas (hg : Safe g) (a : ℝ) : Measurable (jet2 g a) := by
  have := hg.1
  unfold jet2 noise
  fun_prop
theorem val_int (hg : Safe g) (a : ℝ) : Integrable (value g a) :=
  (env_int a).mono' (val_meas hg a).aestronglyMeasurable
    (.of_forall fun y => (bounds hg (Metric.mem_ball_self zero_lt_one) y).1)
theorem jet_int (hg : Safe g) (a : ℝ) : Integrable (jet g a) :=
  (env_int a).mono' (jet_meas hg a).aestronglyMeasurable
    (.of_forall fun y => (bounds hg (Metric.mem_ball_self zero_lt_one) y).2.1)
theorem jet2_int (hg : Safe g) (a : ℝ) : Integrable (jet2 g a) :=
  (env_int a).mono' (jet2_meas hg a).aestronglyMeasurable
    (.of_forall fun y => (bounds hg (Metric.mem_ball_self zero_lt_one) y).2.2)
theorem first_jet (hg : Safe g) (a : ℝ) : HasDerivAt (R0 g) (R1 g a) a :=
  (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume)
    (F := value g) (F' := jet g) (x₀ := a) (Metric.ball_mem_nhds _ zero_lt_one)
    (.of_forall fun t => (val_meas hg t).aestronglyMeasurable) (val_int hg a)
    (jet_meas hg a).aestronglyMeasurable
    (.of_forall fun y _ ht => (bounds hg ht y).2.1) (env_int a)
    (.of_forall fun y t _ => val_deriv g t y)).2
theorem second_jet (hg : Safe g) (a : ℝ) : HasDerivAt (R1 g) (R2 g a) a :=
  (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume)
    (F := jet g) (F' := jet2 g) (x₀ := a) (Metric.ball_mem_nhds _ zero_lt_one)
    (.of_forall fun t => (jet_meas hg t).aestronglyMeasurable) (jet_int hg a)
    (jet2_meas hg a).aestronglyMeasurable
    (.of_forall fun y _ ht => (bounds hg ht y).2.2) (env_int a)
    (.of_forall fun y t _ => jet_deriv g t y)).2
end
end Four.Price
