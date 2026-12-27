module

public import Mathlib.NumberTheory.ZetaValues
public import Mathlib.MeasureTheory.Function.Floor
public import WitsBounds.LBExpected

@[expose] public section

/- AI-assisted. The exact Gaussian debit for piecewise linear interpolation. -/
namespace ContactsV3.Hats
open Real MeasureTheory ProbabilityTheory Four
open scoped ENNReal
noncomputable section
set_option maxHeartbeats 2500000

def phase (x : ℝ) := Int.fract (100*x)
def remainder (x : ℝ) := phase x*(1-phase x)
def error (x : ℝ) := 1/1000000 * remainder x

theorem phase_range (x : ℝ) : phase x ∈ Set.Ico (0:ℝ) 1 :=
  ⟨Int.fract_nonneg _,Int.fract_lt_one _⟩
theorem rem_range (x : ℝ) : remainder x ∈ Set.Icc (0:ℝ) 1 := by
  have ⟨h1,h2⟩ := phase_range x
  unfold remainder
  exact ⟨mul_nonneg h1 (by linarith),by nlinarith [sq_nonneg (phase x)]⟩
theorem rem_meas : Measurable remainder := by
  unfold remainder phase
  fun_prop

theorem rem_int : Integrable remainder (gaussianReal 0 25) := by
  apply (integrable_const (1:ℝ)).mono' rem_meas.aestronglyMeasurable
  filter_upwards with x
  rw [Real.norm_eq_abs,abs_of_nonneg (rem_range x).1]
  exact (rem_range x).2

theorem char_cos (t : ℝ) : 0 ≤ ∫ x, cos (t*x) ∂gaussianReal 0 25 := by
  let f := fun x : ℝ => Complex.exp (↑(t*x)*Complex.I)
  have hi : Integrable f (gaussianReal 0 25) := by
    apply (integrable_const (1:ℝ)).mono' (show Measurable f by unfold f; fun_prop).aestronglyMeasurable
    filter_upwards with x
    exact (Complex.norm_exp_ofReal_mul_I _).le
  have he : (∫ x, f x ∂gaussianReal 0 25) = Complex.exp (↑(-25*t^2/2 : ℝ)) := by
    unfold f
    simp only [Complex.ofReal_mul]
    rw [← charFun_apply_real,charFun_gaussianReal]
    congr 1
    push_cast
    ring
  have hs : (∫ x, cos (t*x) ∂gaussianReal 0 25) = RCLike.re (∫ x, f x ∂gaussianReal 0 25) := by
    rw [← integral_re hi]
    exact integral_congr_ae (.of_forall fun x => (Complex.exp_ofReal_mul_I_re _).symm)
  rw [hs,he]
  change 0 ≤ (Complex.exp (↑(-25*t^2/2 : ℝ))).re
  rw [Complex.exp_ofReal_re]
  exact (exp_pos _).le

theorem bernoulli2 (x : ℝ) :
    ((Polynomial.bernoulli 2).map (algebraMap ℚ ℝ)).eval x = 1/6-x*(1-x) := by
  simp_rw [Polynomial.bernoulli,Finset.sum_range_succ,Finset.sum_range_zero,
    Polynomial.map_add,Polynomial.map_zero,Polynomial.map_monomial,
    Polynomial.eval_add,Polynomial.eval_zero,Polynomial.eval_monomial]
  norm_num [bernoulli_one,bernoulli_eq_bernoulli'_of_ne_one zero_ne_one,
    bernoulli_eq_bernoulli'_of_ne_one (by decide : 2 ≠ 1),bernoulli'_two,bernoulli'_zero]
  ring

def wave (n : ℕ) (x : ℝ) := 1/(n:ℝ)^2 * cos ((2*π*n*100)*x)
theorem series (x : ℝ) :
    HasSum (fun n => wave n x) (π^2*(1/6-remainder x)) := by
  have hs := hasSum_one_div_nat_pow_mul_cos one_ne_zero
    (Set.Ico_subset_Icc_self (phase_range x))
  rw [mul_one,bernoulli2] at hs
  convert hs using 1
  · ext n
    unfold wave phase Int.fract
    rw [show 2*π*(n:ℝ)*(100*x-↑⌊100*x⌋) =
      2*π*n*100*x-↑((n:ℤ)*⌊100*x⌋)*(2*π) by push_cast; ring,
      cos_sub_int_mul_two_pi]
  · unfold remainder
    norm_num [Nat.factorial]
    ring_nf
    simp

theorem debit_mean : (∫ x, remainder x ∂gaussianReal 0 25) ≤ 1/6 := by
  have hs := hasSum_integral_of_dominated_convergence (μ := gaussianReal 0 25)
    (F := wave) (f := fun x => π^2*(1/6-remainder x))
    (fun n _ => 1/(n:ℝ)^2)
    (fun n => (show Measurable (wave n) by unfold wave; fun_prop).aestronglyMeasurable)
    (fun n => .of_forall fun x => by
      unfold wave
      rw [Real.norm_eq_abs,abs_mul,abs_of_nonneg (by positivity : 0 ≤ 1/(n:ℝ)^2)]
      exact mul_le_of_le_one_right (by positivity) (abs_cos_le_one _))
    (.of_forall fun _ => hasSum_zeta_two.summable)
    (integrable_const _) (.of_forall series)
  have hn := hs.nonneg (fun n => by
    unfold wave
    rw [integral_const_mul]
    exact mul_nonneg (by positivity) (char_cos _))
  rw [integral_const_mul, integral_sub (integrable_const _) rem_int,
    integral_const,probReal_univ,one_smul] at hn
  exact sub_nonneg.mp (nonneg_of_mul_nonneg_right hn (by positivity))

theorem debit_bound :
    (∫⁻ x, ENNReal.ofReal (density x)*ENNReal.ofReal (error x)) ≤
      ENNReal.ofReal (1/6000000) := by
  have hm : Measurable error := measurable_const.mul rem_meas
  have hn (x : ℝ) : 0 ≤ error x := mul_nonneg (by norm_num) (rem_range x).1
  have hi := ofReal_integral_eq_lintegral_ofReal (μ := gaussianReal 0 25)
    (f := error) (rem_int.const_mul _) (.of_forall hn)
  rw [gaussianReal_of_var_ne_zero _ (by norm_num : (25 : NNReal) ≠ 0),
    lintegral_withDensity_eq_lintegral_mul _ (measurable_gaussianPDF _ _)
      hm.ennreal_ofReal] at hi
  simp only [Pi.mul_apply,gaussianPDF,← source_eq] at hi
  rw [← hi,← gaussianReal_of_var_ne_zero _ (by norm_num : (25 : NNReal) ≠ 0)]
  apply ENNReal.ofReal_le_ofReal
  unfold error
  rw [integral_const_mul]
  linarith only [debit_mean]
end
end ContactsV3.Hats
