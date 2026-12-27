module

public import WitsBounds.PriceInputs
public import WitsBounds.LBExpected
public import WitsBounds.TailInterval

@[expose] public section

/- AI-assisted. Gaussian source masses for the piecewise linear interpolation hats. -/
namespace Four.Price.Hats
open MeasureTheory Real
open scoped ENNReal
noncomputable section
set_option maxHeartbeats 2000000

def site (s : ℕ) : ℝ := ((s:ℝ)-1500)/50
def shape (s : ℕ) (x : ℝ) : ℝ := max 0 (1-50*|x-site s|)
def band := Set.Icc (-(1251/50:ℝ)) (1251/50)
def coeff (t : ℝ) := 2*(1-50*t)*(1-t^2/50)

theorem shape_nn (s : ℕ) (x : ℝ) : 0 ≤ shape s x := le_max_left _ _
theorem density_pos (x : ℝ) : 0 < density x := by unfold density noise phi0; positivity

theorem coeff_int :
    (∫ t in Set.Ioc (0:ℝ) (1/50), coeff t) = 1/50*(1-(1/50)^2/300) := by
  let H := fun t : ℝ => 2*t-50*t^2-t^3/75+t^4/2
  have hd (t : ℝ) : HasDerivAt H (coeff t) t := by
    have hx := hasDerivAt_id' t
    unfold H coeff
    convert ((((hx.const_mul 2).sub ((hx.pow 2).const_mul 50)).sub
      ((hx.pow 3).div_const 75)).add ((hx.pow 4).div_const 2)) using 1
    norm_num
    ring
  rw [← intervalIntegral.integral_of_le (by norm_num : (0:ℝ) ≤ 1/50),
      intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hd t)
        (Continuous.intervalIntegrable (by unfold coeff; fun_prop) _ _)]
  unfold H
  norm_num

theorem density_pair (x t : ℝ) :
    2*(1-t^2/50)*density x ≤ density (x+t)+density (x-t) := by
  have h : 2*(1-t^2/50) ≤ exp (-(t^2)/50)*(exp (-(x*t)/25)+exp (x*t/25)) := by
    have hl : 1-t^2/50 ≤ exp (-(t^2)/50) := by linarith only [add_one_le_exp (-(t^2)/50)]
    have hc : 2 ≤ exp (-(x*t)/25)+exp (x*t/25) := by
      linarith only [add_one_le_exp (-(x*t)/25),add_one_le_exp (x*t/25)]
    linarith only [hl,mul_le_mul_of_nonneg_left hc (exp_pos (-(t^2)/50)).le]
  apply le_trans (mul_le_mul_of_nonneg_right h (density_pos _).le)
  simp only [density_eq,density5]
  rw [show -((x+t)^2)/50=-(x^2)/50+(-(t^2)/50+ -(x*t)/25) by ring,
    show -((x-t)^2)/50=-(x^2)/50+(-(t^2)/50+x*t/25) by ring]
  simp only [Real.exp_add]
  exact le_of_eq (by ring)

def measured (s : ℕ) (x : ℝ) := ENNReal.ofReal (density x*shape s x)

theorem coeff_mass (s : ℕ) :
    ENNReal.ofReal (density (site s)/50*(1-(1/50)^2/300)) ≤
    Tail.seg (measured s) (site s-1/50) (site s+1/50) := by
  have hm : Measurable (measured s) := by unfold measured density noise shape; fun_prop
  rw [Tail.sides hm _ _ (by norm_num)]
  have hc : IntegrableOn (fun t => coeff t*density (site s)) (Set.Ioc (0:ℝ) (1/50)) :=
    (show Continuous (fun t => coeff t*density (site s)) by
      unfold coeff; fun_prop).integrableOn_Icc.mono_set Set.Ioc_subset_Icc_self
  have hn : 0 ≤ᵐ[volume.restrict (Set.Ioc (0:ℝ) (1/50))]
      (fun t => coeff t*density (site s)) := by
    filter_upwards [ae_restrict_mem measurableSet_Ioc] with t ht
    exact mul_nonneg (mul_nonneg (mul_nonneg (by norm_num) (by linarith [ht.2]))
      (by nlinarith [ht.1,ht.2])) (density_pos _).le
  have he := ofReal_integral_eq_lintegral_ofReal hc hn
  rw [integral_mul_const, coeff_int] at he
  rw [show density (site s)/50*(1-(1/50)^2/300) =
      1/50*(1-(1/50)^2/300)*density (site s) by ring,he]
  apply lintegral_mono_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with t ht
  dsimp only [measured]
  apply le_trans _ ENNReal.ofReal_add_le
  apply ENNReal.ofReal_le_ofReal
  have hp : 0 ≤ 1-50*t := by linarith [ht.2]
  rw [shape,shape,add_sub_cancel_left,sub_right_comm,sub_self,zero_sub,abs_neg,
    abs_of_pos ht.1,max_eq_right hp]
  unfold coeff
  linarith only [mul_le_mul_of_nonneg_left (density_pair (site s) t) hp]

theorem mass_lower (s : ℕ) :
    ENNReal.ofReal (mass s/10^12) ≤ ∫⁻ x in band, measured s x := by
  by_cases hs : 250 ≤ s ∧ s ≤ 2750
  · have h := units_le s
    rw [← density_eq] at h
    refine (ENNReal.ofReal_le_ofReal h).trans ((coeff_mass s).trans (lintegral_mono_set ?_))
    have h1 : (250:ℝ) ≤ s := by exact_mod_cast hs.1
    have h2 : (s:ℝ) ≤ 2750 := by exact_mod_cast hs.2
    intro x hx
    unfold site at hx
    exact ⟨by linarith [hx.1],by linarith [hx.2]⟩
  · simp [mass,units,hs]
end
end Four.Price.Hats
