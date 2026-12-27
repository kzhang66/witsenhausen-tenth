module

public import WitsBounds.PriceHatMass

@[expose] public section

/- AI-assisted. A two-point sub-Gaussian inequality, via monotonicity
   of the derivative of the deficit. -/
namespace Four.Price.Hats
open Real Set
noncomputable section
set_option maxHeartbeats 1800000

def tilt (t x : ℝ) := 1-t+t*exp x
def prob (t x : ℝ) := t*exp x/tilt t x

theorem tilt_pos {t : ℝ} (ht : 0 ≤ t) (hu : t ≤ 1) (x : ℝ) : 0 < tilt t x := by
  unfold tilt
  rcases ht.eq_or_lt with h|h
  · simp [← h]
  exact add_pos_of_nonneg_of_pos (sub_nonneg.mpr hu) (mul_pos h (exp_pos x))

theorem tilt_deriv (t x : ℝ) : HasDerivAt (tilt t) (t*exp x) x :=
  ((hasDerivAt_exp x).const_mul t).const_add (1-t)

theorem prob_deriv {t : ℝ} (ht : 0 ≤ t) (hu : t ≤ 1) (x : ℝ) :
    HasDerivAt (prob t) (prob t x*(1-prob t x)) x := by
  have hp := tilt_pos ht hu x
  refine (show HasDerivAt (prob t) _ x from
    ((hasDerivAt_exp x).const_mul t).fun_div (tilt_deriv t x) hp.ne').congr_deriv ?_
  unfold prob
  field_simp
  try ring

theorem tilt_log {t : ℝ} (ht : 0 ≤ t) (hu : t ≤ 1) (x : ℝ) :
    log (tilt t x) ≤ t*x+x^2/8 := by
  let F := fun y => t*y+y^2/8-log (tilt t y)
  let G := fun y => t+y/4-prob t y
  have hf (y : ℝ) : HasDerivAt F (G y) y := by
    convert (((hasDerivAt_id' y).const_mul t).add
      (((hasDerivAt_id' y).pow 2).div_const 8)).sub
      ((tilt_deriv t y).log (tilt_pos ht hu y).ne') using 1
    unfold G prob
    ring
  have hg : Monotone G := by
    apply monotone_of_hasDerivAt_nonneg (f' := fun y => 1/4-prob t y*(1-prob t y))
    · intro y
      exact (((hasDerivAt_id' y).div_const 4).const_add t).sub (prob_deriv ht hu y)
    intro y
    change (0:ℝ) ≤ 1/4-prob t y*(1-prob t y)
    nlinarith only [sq_nonneg (prob t y-1/2)]
  have h0 : G 0 = 0 := by simp [G,prob,tilt]
  have h1 : F 0 = 0 := by simp [F,tilt]
  have hc : Continuous F := continuous_iff_continuousAt.mpr (fun y => (hf y).continuousAt)
  suffices h : F 0 ≤ F x from sub_nonneg.mp (h1 ▸ h)
  rcases le_total 0 x with hx|hx
  · have hm : MonotoneOn F (Ici 0) := monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici _)
      hc.continuousOn (fun y _ => (hf y).hasDerivWithinAt)
      (fun y hy => h0 ▸ hg (show 0 ≤ y from interior_subset hy))
    exact hm (mem_Ici.mpr le_rfl) hx hx
  · have hm : AntitoneOn F (Iic 0) := antitoneOn_of_hasDerivWithinAt_nonpos (convex_Iic _)
      hc.continuousOn (fun y _ => (hf y).hasDerivWithinAt)
      (fun y hy => h0 ▸ hg (show y ≤ 0 from Set.mem_Iic.mp (interior_subset hy)))
    exact hm hx (mem_Iic.mpr le_rfl) hx

theorem compensation {t A B : ℝ} (ht : 0 ≤ t) (hu : t ≤ 1)
    (hd : |B-A| ≤ 4/50) (hm : (1-t)*A+t*B = 0) :
    (1-2/50^2)*((1-t)*exp A+t*exp B) ≤ 1 := by
  have hx := (log_le_iff_le_exp (tilt_pos ht hu (B-A))).mp (tilt_log ht hu (B-A))
  have hy := mul_le_mul_of_nonneg_left hx (exp_pos A).le
  rw [← exp_add,show A+(t*(B-A)+(B-A)^2/8) = (B-A)^2/8 by linarith only [hm]] at hy
  rw [show (1-t)*exp A+t*exp B = exp A*tilt t (B-A) by
    unfold tilt
    rw [exp_sub]
    field_simp]
  have he : 1-2/50^2 ≤ exp (-((B-A)^2/8)) := by
    apply le_trans _ (add_one_le_exp _)
    nlinarith only [(abs_le.mp hd).1,(abs_le.mp hd).2]
  refine le_trans (mul_le_mul he hy (mul_pos (exp_pos _) (tilt_pos ht hu _)).le (exp_pos _).le) ?_
  rw [← exp_add,neg_add_cancel,exp_zero]
end
end Four.Price.Hats
