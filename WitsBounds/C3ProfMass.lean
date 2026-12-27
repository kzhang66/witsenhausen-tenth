module

public import WitsBounds.PriceInputs
public import WitsBounds.LBExpected
public import WitsBounds.TailInterval
public import WitsBounds.SourceBernstein

@[expose] public section

/- AI-assisted. Both price.in arrays are computed from the Gaussian grid.
   The 5,001 source masses occupy indices 500 through 5,500. -/
namespace ContactsV3.Hats
open Real MeasureTheory Four
open scoped ENNReal
noncomputable section
set_option maxHeartbeats 24000000
set_option maxRecDepth 32768

def pdf (j : ℕ) := 39894228040143267 * negVal (j^2) 320000 * 10^16 / (10^17*scale)
def site (s : ℕ) : ℝ := ((s:ℝ)-3000)/100
def sites := Finset.range 6001
def radius (s : ℕ) := s-3000+(3000-s)
def hat (s : ℕ) := eval5 (radius s) 100 * (937499687500000000+1249999*(radius s)^2) *
  10^12 / (100*937500000000000000*scale)
def units (s : ℕ) := if 500 ≤ s ∧ s ≤ 5500 then hat s else 0
def mass (s : ℕ) : ℝ := units s
def factor (x : ℝ) := 1-(1/100)^2/300+x^2/1250*((1/100)^2/6-(1/100)^4/750)
def shape (s : ℕ) (x : ℝ) := max 0 (1-100*|x-site s|)
def measured (s : ℕ) (x : ℝ) := ENNReal.ofReal (density x*shape s x)
def coeff (x t : ℝ) := 2*(1-100*t)*(1-t^2/50)*(1+x^2*t^2/1250)

theorem pdf_le (j : ℕ) : (pdf j : ℝ)/10^16 ≤ noise ((j:ℝ)/400) := by
  have hp := posS
  have h := negVal_le (j^2) 320000 (by decide)
  push_cast at h
  unfold noise
  rw [show -((j:ℝ)/400)^2/2 = -(j:ℝ)^2/320000 by ring]
  refine le_trans ?_ (mul_le_mul norm_const h (by positivity) (le_trans (by norm_num) norm_const))
  unfold pdf
  refine le_trans (div_le_div_of_nonneg_right Nat.cast_div_le (by norm_num)) ?_
  push_cast
  exact le_of_eq (by ring)

theorem rad_sq (s : ℕ) : (radius s:ℝ)^2 = ((s:ℝ)-3000)^2 := by
  unfold radius
  rcases le_total s 3000 with hs|hs
  · rw [Nat.sub_eq_zero_of_le hs,zero_add,Nat.cast_sub hs]
    push_cast
    ring
  · rw [Nat.sub_eq_zero_of_le hs, add_zero, Nat.cast_sub hs]
    push_cast
    rfl

theorem hat_le (s : ℕ) :
    (hat s : ℝ)/10^12 ≤ density (site s)/100*factor (site s) := by
  have hp := posS
  have h := eval5_le (radius s) 100 (by decide)
  have he : density5 ((radius s : ℝ)/100) = density5 (site s) := by
    unfold density5 site
    rw [div_pow,rad_sq,div_pow]
  push_cast at h
  rw [density_eq,← he]
  have hf : 0 ≤ factor (site s) := by
    unfold factor
    exact add_nonneg (by norm_num) (mul_nonneg (by positivity) (by norm_num))
  refine le_trans ?_ (mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_right h
    (by norm_num : (0:ℝ) ≤ 100)) hf)
  unfold hat
  refine le_trans (div_le_div_of_nonneg_right Nat.cast_div_le (by norm_num)) ?_
  push_cast
  unfold factor site
  rw [rad_sq]
  exact le_of_eq (by ring)

theorem mass_nonneg (s : ℕ) : 0 ≤ mass s := Nat.cast_nonneg _
theorem shape_nn (s : ℕ) (x : ℝ) : 0 ≤ shape s x := le_max_left _ _
theorem density_pos (x : ℝ) : 0 < density x := by unfold density noise phi0; positivity

theorem coeff_int (x : ℝ) :
    (∫ t in Set.Ioc (0:ℝ) (1/100), coeff x t) = 1/100*factor x := by
  let H := fun t : ℝ => 2*t-100*t^2+2*(x^2/1250-1/50)*(t^3/3-25*t^4)-
    2*x^2/62500*(t^5/5-100*t^6/6)
  have hd (t : ℝ) : HasDerivAt H (coeff x t) t := by
    have ht := hasDerivAt_id' t
    unfold H coeff
    convert (((ht.const_mul 2).sub ((ht.pow 2).const_mul 100)).add
      ((((ht.pow 3).div_const 3).sub ((ht.pow 4).const_mul 25)).const_mul (2*(x^2/1250-1/50)))).sub
      ((((ht.pow 5).div_const 5).sub (((ht.pow 6).const_mul 100).div_const 6)).const_mul
        (2*x^2/62500)) using 1
    norm_num
    ring
  rw [← intervalIntegral.integral_of_le (by norm_num : (0:ℝ) ≤ 1/100),
      intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hd t)
        (Continuous.intervalIntegrable (by unfold coeff; fun_prop) _ _)]
  unfold H factor
  ring

theorem density_pair (x t : ℝ) :
    2*(1-t^2/50)*(1+x^2*t^2/1250)*density x ≤ density (x+t)+density (x-t) := by
  have h : 2*(1-t^2/50)*(1+x^2*t^2/1250) ≤
      exp (-(t^2)/50)*(exp (-(x*t)/25)+exp (x*t/25)) := by
    have hl : 1-t^2/50 ≤ exp (-(t^2)/50) := by linarith only [add_one_le_exp (-(t^2)/50)]
    have hc : 2*(1+x^2*t^2/1250) ≤ exp (-(x*t)/25)+exp (x*t/25) := by
      have h1 := Source.cubic (-(x*t)/25)
      have h2 := Source.cubic (x*t/25)
      unfold Source.T at h1 h2
      linarith only [h1,h2]
    rw [mul_right_comm, mul_comm _ (1-t^2/50)]
    exact (mul_le_mul_of_nonneg_right hl (by positivity)).trans
      (mul_le_mul_of_nonneg_left hc (exp_pos _).le)
  apply le_trans (mul_le_mul_of_nonneg_right h (density_pos _).le)
  simp only [density_eq,density5]
  rw [show -((x+t)^2)/50=-(x^2)/50+(-(x*t)/25+ -(t^2)/50) by ring,
    show -((x-t)^2)/50=-(x^2)/50+(-(t^2)/50+x*t/25) by ring]
  simp only [Real.exp_add]
  exact le_of_eq (by ring)

theorem coeff_mass (s : ℕ) :
    ENNReal.ofReal (density (site s)/100*factor (site s)) ≤
    Tail.seg (measured s) (site s-1/100) (site s+1/100) := by
  have hm : Measurable (measured s) := by unfold measured density noise shape; fun_prop
  rw [Tail.sides hm _ _ (by norm_num)]
  have hc : IntegrableOn (fun t => coeff (site s) t*density (site s)) (Set.Ioc (0:ℝ) (1/100)) :=
    (show Continuous (fun t => coeff (site s) t*density (site s)) by
      unfold coeff; fun_prop).integrableOn_Icc.mono_set Set.Ioc_subset_Icc_self
  have hn : 0 ≤ᵐ[volume.restrict (Set.Ioc (0:ℝ) (1/100))]
      (fun t => coeff (site s) t*density (site s)) := by
    filter_upwards [ae_restrict_mem measurableSet_Ioc] with t ht
    exact mul_nonneg (mul_nonneg (mul_nonneg (mul_nonneg (by norm_num) (by linarith [ht.2]))
      (by nlinarith [ht.1,ht.2])) (by positivity)) (density_pos _).le
  have he := ofReal_integral_eq_lintegral_ofReal hc hn
  rw [integral_mul_const, coeff_int] at he
  rw [show density (site s)/100*factor (site s) =
      1/100*factor (site s)*density (site s) by ring,he]
  apply lintegral_mono_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with t ht
  dsimp only [measured]
  apply le_trans _ ENNReal.ofReal_add_le
  apply ENNReal.ofReal_le_ofReal
  have hp : 0 ≤ 1-100*t := by linarith [ht.2]
  rw [shape,shape,add_sub_cancel_left,sub_right_comm,sub_self,zero_sub,abs_neg,
    abs_of_pos ht.1,max_eq_right hp]
  unfold coeff
  linarith only [mul_le_mul_of_nonneg_left (density_pair (site s) t) hp]

theorem mass_lower (s : ℕ) :
    ENNReal.ofReal (mass s/10^12) ≤ ∫⁻ x, measured s x := by
  by_cases hs : 500 ≤ s ∧ s ≤ 5500
  · rw [mass,units,if_pos hs]
    exact (ENNReal.ofReal_le_ofReal (hat_le s)).trans
      ((coeff_mass s).trans (setLIntegral_le_lintegral _ _))
  · simp [mass,units,hs]

end
end ContactsV3.Hats
