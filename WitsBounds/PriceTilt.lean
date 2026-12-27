module

public import WitsBounds.PriceMoment
public import WitsBounds.LBWeight

@[expose] public section

/- AI-assisted. Apply the exponential comparison to each side of the
   squared-error objective, keeping the normalized receiver fixed. -/
namespace Four.Price.Hats
open Real
noncomputable section
set_option maxHeartbeats 1600000

theorem noise_gt (x : ℝ) : 0 < noise x := by unfold noise phi0; positivity

def scaled (v s : ℝ) := v^2*noise (v/2+s)
def slope (r s : ℝ) := 2/r-(r/2+s)/2

theorem slope_abs {r s : ℝ} (hr : 445/100 ≤ r) (hu : r ≤ 10) (hs : |s| ≤ 3) :
    |slope r s| ≤ 4 := by
  have h : 0 < r := by linarith
  have hx : 2/r ≤ 1 := (div_le_iff₀ h).mpr (by linarith)
  unfold slope
  rw [abs_le] at hs ⊢
  constructor <;> linarith [show 0 < 2/r by positivity]

theorem tangent {v r : ℝ} (hv : 0 ≤ v) (hr : 0 < r) (s : ℝ) :
    scaled v s ≤ scaled r s * exp (slope r s*(v-r)) := by
  have hp : v/r ≤ exp ((v-r)/r) := by
    refine le_trans (le_of_eq ?_) (add_one_le_exp _)
    field_simp
    ring
  have hq := pow_le_pow_left₀ hv ((div_le_iff₀ hr).mp hp) 2
  unfold scaled noise
  have hc : 0 < phi0 := by unfold phi0; positivity
  apply le_trans (mul_le_mul_of_nonneg_right hq (by positivity))
  rw [mul_pow, ← exp_nat_mul]
  push_cast
  rw [show exp (2*((v-r)/r))*r^2*(phi0*exp (-((v/2+s)^2)/2)) =
    r^2*phi0*exp (2*((v-r)/r)+(-((v/2+s)^2)/2)) by rw [exp_add]; ring,
    show r^2*(phi0*exp (-((r/2+s)^2)/2))*exp (slope r s*(v-r)) =
    r^2*phi0*exp (-((r/2+s)^2)/2+slope r s*(v-r)) by rw [exp_add]; ring]
  apply mul_le_mul_of_nonneg_left (exp_le_exp.mpr _) (by positivity)
  unfold slope
  rw [show 2*((v-r)/r) = 2/r*(v-r) by ring]
  nlinarith only [sq_nonneg (v-r)]

theorem scaled_mix {v r s t : ℝ} (hv : 0 ≤ v) (hr : 445/100 ≤ r) (hu : r ≤ 10)
    (hs : |s| ≤ 3) (ht : 0 ≤ t) (ht' : t ≤ 1) (he : r = v+t/50) :
    (1-2/50^2)*((1-t)*scaled v s+t*scaled (v+1/50) s) ≤ scaled r s := by
  let A := slope r s*(v-r)
  let B := slope r s*(v+1/50-r)
  have hd : |B-A| ≤ 4/50 := by
    rw [show B-A=slope r s/50 by unfold B A; ring,abs_div,abs_of_pos (by norm_num : (0:ℝ)<50)]
    exact div_le_div_of_nonneg_right (slope_abs hr hu hs) (by norm_num)
  have hm : (1-t)*A+t*B=0 := by unfold B A; rw [he]; ring
  have hy := compensation ht ht' hd hm
  have hr0 : 0 < r := by linarith
  apply le_trans (mul_le_mul_of_nonneg_left (add_le_add
    (mul_le_mul_of_nonneg_left (tangent hv hr0 s) (sub_nonneg.mpr ht'))
    (mul_le_mul_of_nonneg_left (tangent (by linarith : 0 ≤ v+1/50) hr0 s) ht))
    (by norm_num : (0:ℝ) ≤ 1-2/50^2))
  have hz := mul_le_mul_of_nonneg_left hy
    (show 0 ≤ scaled r s from mul_nonneg (sq_nonneg _) (noise_gt _).le)
  unfold A B at hz
  linarith only [hz]

def frozen (v s x y u : ℝ) := scaled v s*x*u^2 + scaled v (-s)*y*(1-u)^2

theorem frozen_mix {v r s t x y : ℝ} (hv : 0 ≤ v) (hr : 445/100 ≤ r) (hu : r ≤ 10)
    (hs : |s| ≤ 3) (ht : 0 ≤ t) (ht' : t ≤ 1) (he : r = v+t/50)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (u : ℝ) :
    (1-2/50^2)*((1-t)*frozen v s x y u+t*frozen (v+1/50) s x y u) ≤
      frozen r s x y u := by
  unfold frozen
  linarith only [mul_le_mul_of_nonneg_right (scaled_mix hv hr hu hs ht ht' he)
    (show 0 ≤ x*u^2 by positivity),
    mul_le_mul_of_nonneg_right (scaled_mix hv hr hu (show |-s| ≤ 3 by rwa [abs_neg]) ht ht' he)
    (show 0 ≤ y*(1-u)^2 by positivity)]
end
end Four.Price.Hats
