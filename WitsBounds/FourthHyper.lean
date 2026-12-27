module

public import WitsBounds.GaussianGrid
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

@[expose] public section

/- AI-assisted. Scalar estimate behind the fourth-order interpolation operator. -/
namespace Four.Fourth
open Real Set
noncomputable section
set_option maxHeartbeats 2000000

theorem sinh_scale {a x : ℝ} (ha : 0 ≤ a) (ha' : a ≤ 1) (hx : 0 ≤ x) :
    sinh (a*x) ≤ a*sinh x := by
  have hm : MonotoneOn (fun y => a*sinh y-sinh (a*y)) (Ici (0:ℝ)) := by
    apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici _) (by fun_prop)
      (fun y _ => (((Real.hasDerivAt_sinh y).const_mul a).sub
        (((hasDerivAt_id' y).const_mul a).sinh)).hasDerivWithinAt)
    intro y _
    have hh : cosh (a*y) ≤ cosh y := by
      rw [Real.cosh_le_cosh,abs_mul,abs_of_nonneg ha]
      exact mul_le_of_le_one_left (abs_nonneg _) ha'
    linarith only [mul_le_mul_of_nonneg_left hh ha]
  have h := hm (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr hx) hx
  simpa [sub_nonneg] using h

theorem sinh_cosh {x : ℝ} (hx : 0 ≤ x) : sinh x ≤ x*cosh x := by
  have hm : MonotoneOn (fun y => y*cosh y-sinh y) (Ici (0:ℝ)) := by
    apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici _) (by fun_prop)
      (fun y _ => (((hasDerivAt_id' y).mul (Real.hasDerivAt_cosh y)).sub
        (Real.hasDerivAt_sinh y)).hasDerivWithinAt)
    intro y hy
    have hy' : 0 ≤ y := Set.mem_Ici.mp (interior_subset hy)
    linarith only [mul_nonneg hy' (sinh_nonneg_iff.mpr hy')]
  have h := hm (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr hx) hx
  simpa [sub_nonneg] using h

theorem lower_mix {a : ℝ} (ha : 0 ≤ a) (x : ℝ) :
    a*(sinh x)^2 ≤ sinh x*cosh x*sinh (a*x) := by
  have aux (y : ℝ) (h : 0 ≤ y) :
      a*(sinh y)^2 ≤ sinh y*cosh y*sinh (a*y) := by
    have hs := sinh_nonneg_iff.mpr h
    have hc := (cosh_pos y).le
    have he := mul_le_mul_of_nonneg_left (sinh_cosh h) (mul_nonneg ha hs)
    have hf := mul_le_mul_of_nonneg_left (self_le_sinh_iff.mpr (mul_nonneg ha h))
      (mul_nonneg hs hc)
    linarith only [he,hf]
  rcases le_total 0 x with h|h
  · exact aux x h
  · simpa [mul_neg] using aux (-x) (by linarith)

theorem scalar {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1/2) (x : ℝ) :
    cosh (2*t*x)*(1+2*t^2*(sinh x)^2)-2*t*sinh x*cosh x*sinh (2*t*x) +
      (1-t^2)*(sinh x)^2*(sinh (2*t*x))^2/cosh (2*t*x) ≤ 1+4*t^2*(sinh x)^4 := by
  have h0 : 0 ≤ 2*t := by positivity
  have h1 : 2*t ≤ 1 := by linarith
  have hu : |sinh (2*t*x)| ≤ 2*t*|sinh x| := by
    rw [abs_sinh,abs_mul,abs_of_nonneg h0,abs_sinh]
    exact sinh_scale h0 h1 (abs_nonneg x)
  have hs := pow_le_pow_left₀ (abs_nonneg _) hu 2
  rw [sq_abs,mul_pow,sq_abs] at hs
  have hc := one_le_cosh (2*t*x)
  have hb : cosh (2*t*x) ≤ 1+2*t^2*(sinh x)^2 := by
    nlinarith only [hs,cosh_sq_sub_sinh_sq (2*t*x),sq_nonneg (cosh (2*t*x)-1)]
  have hv : 0 ≤ (1-t^2)*(sinh x)^2 := mul_nonneg (by nlinarith) (sq_nonneg _)
  have hd := div_le_self (mul_nonneg hv (sq_nonneg (sinh (2*t*x)))) hc
  have hw := hd.trans (mul_le_mul_of_nonneg_left hs hv)
  have hm := mul_le_mul_of_nonneg_left (lower_mix h0 x) h0
  have he := mul_le_mul_of_nonneg_right hb (by positivity : 0 ≤ 1+2*t^2*(sinh x)^2)
  linarith only [hw,hm,he]
end
end Four.Fourth
