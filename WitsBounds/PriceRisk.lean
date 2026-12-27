module

public import WitsBounds.PricePair

@[expose] public section

/- AI-assisted. Algebraic transfer of the k=0.1 risk-profile bounds.
The derivative and expectation identities, interval certificates, and Gaussian
integral enclosures are independent obligations. -/
namespace Four.Price
noncomputable section
set_option maxHeartbeats 900000
set_option maxRecDepth 4096

def K : ℝ := 1/100
def A : ℝ := 98975/10000000
def cap : ℝ := 18/100
def rad : ℝ := 427/100
def tau : ℝ := 35/100
def beta : ℝ := tau - tau^2/(1-tau/2)

theorem beta_bound : cap < beta := by norm_num [cap,beta,tau]

theorem curvature_point (z v : ℝ) :
    -(tau^2/(1-tau/2))*z^2 ≤ (1-tau/2+tau*z^2/2)*v^2 - 2*tau*z*v := by
  unfold tau
  nlinarith only [sq_nonneg (33*v - 14*z),sq_nonneg (z*v)]

theorem local_curvature {r r'' : ℝ} (hr : r < cap) (h : beta ≤ r + tau/2*r'') :
    0 < r'' := by
  have e := beta_bound
  unfold tau at h
  linarith only [e,h,hr]

theorem weighted_square (e d z w v : ℝ) (h : 0 < e - d*z - w) :
    -(d^2)*((e-1)^2/(e-d*z-w)) ≤ (e-d*z-w)*v^2 - 2*d*(e-1)*v := by
  rw [← mul_div_assoc,div_le_iff₀ h]
  nlinarith only [sq_nonneg ((e-d*z-w)*v-d*(e-1))]

theorem normalized_profile {e F1 F2 d z w : ℝ}
    (hd : 0 < d) (h1 : e - 1 = d*(z-d/2)*F1)
    (h2 : e - 1 - d*(z-d/2) = (d*(z-d/2))^2*F2)
    (hD : 0 < (1-w)/d^2 + (z-d/2)^2*F2 - 1/2) :
    0 < e-d*z-w ∧ (e-1)^2/(e-d*z-w) =
      (z-d/2)^2 * F1^2 / ((1-w)/d^2 + (z-d/2)^2*F2 - 1/2) := by
  have h : e-d*z-w = d^2*((1-w)/d^2 + (z-d/2)^2*F2 - 1/2) := by
    rw [mul_sub,mul_add,mul_div_cancel₀ _ (by positivity : d^2 ≠ 0)]
    linarith only [h2]
  rw [h]
  refine ⟨mul_pos (by positivity) hD,?_⟩
  rw [h1, mul_pow,mul_pow, mul_assoc, mul_div_mul_left _ _ (by positivity : d^2 ≠ 0)]

def test (t : ℝ) := A*t^2 - K*(t-1)^2
def peak := K/(K-A)
def probe (lo : ℝ) := if lo = 0 then peak else min peak (rad / lo)

theorem peak_max (t : ℝ) : test t ≤ test peak := by
  unfold test peak A K
  nlinarith only [sq_nonneg (41*t-4000)]

theorem test_mono {s t : ℝ} (h : s ≤ t) (ht : t ≤ peak) : test s ≤ test t := by
  unfold peak K A at ht
  unfold test A K
  nlinarith only [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr ht), sq_nonneg (t-s)]

theorem test_bound {d lo s : ℝ} (hl : 0 ≤ lo) (hd : 0 < d)
    (hld : lo ≤ d) (hs : s ≤ rad) : test (s/d) ≤ test (probe lo) := by
  unfold probe
  split
  · exact peak_max _
  · next h =>
      have hlo : 0 < lo := lt_of_le_of_ne hl (Ne.symm h)
      rcases le_total peak (rad/lo) with hp|hp
      · rw [min_eq_left hp]
        exact peak_max _
      · rw [min_eq_right hp]
        apply test_mono _ hp
        exact (div_le_div_of_nonneg_right hs hd.le).trans
          (div_le_div_of_nonneg_left (by norm_num [rad]) hlo hld)

theorem profile_small {s d C lo : ℝ} (hl : 0 ≤ lo) (hd : 0 < d) (hld : lo ≤ d)
    (hs : s ≤ rad) (hc : test (probe lo) ≤ C) :
    A*s^2 ≤ K*(s-d)^2 + d^2*C := by
  have h := (test_bound hl hd hld hs).trans hc
  unfold test at h
  have e := mul_le_mul_of_nonneg_left h (sq_nonneg d)
  rw [show d^2 * (A*(s/d)^2 - K*(s/d-1)^2) = A*s^2 - K*(s-d)^2 by field_simp] at e
  linarith only [e]

theorem movement_floor {x u a : ℝ} : (|x-a|-|u-a|)^2 ≤ (x-u)^2 := by
  have h := abs_abs_sub_abs_le_abs_sub (x-a) (u-a)
  rw [sub_sub_sub_cancel_right] at h
  have h' := pow_le_pow_left₀ (abs_nonneg _) h 2
  rwa [sq_abs,sq_abs] at h'

theorem risk_reduction {x u a r w lo C : ℝ}
    (hl : 0 ≤ lo) (hld : lo ≤ |u-a|) (hd : |u-a| ≤ 66/100)
    (hw : 0 ≤ w) (hc : test (probe lo) ≤ C) (hr : |u-a|^2*C ≤ r-w) :
    min cap (A*(x-a)^2+w) ≤ K*(x-u)^2+r := by
  have hk : 0 ≤ K := by norm_num [K]
  have hmove := mul_le_mul_of_nonneg_left (movement_floor (x := x) (u := u) (a := a)) hk
  rcases (abs_nonneg (u-a)).eq_or_lt with h|h
  · rw [← h,zero_pow (by decide : 2 ≠ 0),zero_mul] at hr
    rw [← h,sub_zero,sq_abs] at hmove
    apply le_trans (min_le_right _ _)
    linarith only [hmove,hr,mul_le_mul_of_nonneg_right (show A ≤ K by norm_num [A,K]) (sq_nonneg (x-a))]
  · rcases le_total |x-a| rad with hx|hx
    · apply le_trans (min_le_right _ _)
      have h0 := profile_small hl h hld hx hc
      rw [sq_abs (x-a)] at h0
      linarith only [hmove,hr,h0]
    · apply le_trans (min_le_left _ _)
      have h0 := profile_small hl h hld (le_refl rad) hc
      have h1 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀
        (sub_nonneg.mpr (hd.trans (show 66/100 ≤ rad by norm_num [rad])))
        (sub_le_sub_right hx |u-a|) 2) hk
      have h2 : cap ≤ A*rad^2 := by norm_num [cap,A,rad]
      linarith only [h0,h1,h2,hr,hmove,hw]

theorem drop_far {x a w : ℝ} (hx : |x| ≤ 25) (ha : 2927/100 ≤ |a|) (hw : 0 ≤ w) :
    cap ≤ A*(x-a)^2+w := by
  have h := abs_abs_sub_abs_le_abs_sub a x
  rw [abs_sub_comm a x] at h
  have h' : rad ≤ |x-a| := by
    unfold rad
    linarith only [ha,hx,h,le_abs_self (|a|-|x|)]
  have e := pow_le_pow_left₀ (by norm_num [rad] : 0 ≤ rad) h' 2
  rw [sq_abs] at e
  have h0 : cap ≤ A*rad^2 := by norm_num [cap,A,rad]
  linarith only [h0,mul_le_mul_of_nonneg_left e (by norm_num [A] : 0 ≤ A),hw]

end
end Four.Price
