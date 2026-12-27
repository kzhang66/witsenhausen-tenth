module

public import WitsBounds.PriceTilt
public import WitsBounds.PriceSide

@[expose] public section

/- AI-assisted. Affine minorants for individual endpoint cell objectives.
   The free linear term in the receiver cancels between opposite sides. -/
namespace Four.Price.Hats
open Real Binary
noncomputable section
set_option maxHeartbeats 2000000

theorem recip_chord {z l h : ℝ} (hz : 0 ≤ z) (hz' : z ≤ 1) :
    1/noise ((1-z)*l+z*h) ≤ (1-z)*(1/noise l)+z*(1/noise h) := by
  have hc : 0 < phi0 := by unfold phi0; positivity
  have he (u : ℝ) : 1/noise u = (1/phi0)*exp (u^2/2) := by
    unfold noise
    rw [neg_div, exp_neg]
    field_simp
  simp_rw [he]
  have hk := convexOn_exp.2 (Set.mem_univ (l^2/2)) (Set.mem_univ (h^2/2))
    (sub_nonneg.mpr hz') hz (by ring)
  simp only [smul_eq_mul] at hk
  have hi : ((1-z)*l+z*h)^2/2 ≤ (1-z)*(l^2/2)+z*(h^2/2) := by
    linarith only [mul_nonneg (mul_nonneg (sub_nonneg.mpr hz') hz) (sq_nonneg (l-h))]
  apply le_trans (mul_le_mul_of_nonneg_left ((exp_le_exp.mpr hi).trans hk)
    (by positivity : 0 ≤ 1/phi0))
  exact le_of_eq (by ring)

theorem wt_bound {q : ℕ} {s : ℝ} (hs : (q:ℝ)/200 ≤ |s|) :
    (wt q:ℝ)/1000 ≤ Profile.weight s := by
  unfold wt Profile.weight
  simp only [show (q < 300) = ((q:ℝ) < 300) by norm_cast,
    show (q < 400) = ((q:ℝ) < 400) by norm_cast,
    show (q < 450) = ((q:ℝ) < 450) by norm_cast,
    show (q < 500) = ((q:ℝ) < 500) by norm_cast,
    show (q < 580) = ((q:ℝ) < 580) by norm_cast]
  split_ifs <;> norm_num <;> linarith

theorem wpos (s : ℝ) : 0 < Profile.weight s := by
  unfold Profile.weight; split_ifs <;> norm_num

theorem wle (s : ℝ) : Profile.weight s ≤ 1 := by
  unfold Profile.weight; split_ifs <;> norm_num

theorem side_recip (q : ℕ) (hq : 2 ≤ q) :
    ((side q:ℝ)/10^16)*((1/endpoint q + 1/endpoint (q+1))/2) ≤ (wt (q-2):ℝ)/1000 := by
  have h0 : 0 < endpoint q := noise_gt _
  have h1 : 0 < endpoint (q+1) := noise_gt _
  apply le_trans (mul_le_mul_of_nonneg_right (side_bound q hq) (by positivity))
  unfold harm
  exact le_of_eq (by field_simp <;> ring)

theorem one_plane {A W l h : ℝ} (ha : 0 ≤ A) (hw : 0 < W)
    (hh : A*((1/noise l + 1/noise h)/2) ≤ W) (u : ℝ) :
    ∃ S : ℝ, ∀ z, 0 ≤ z → z ≤ 1 → ∀ t : ℝ,
      A*(2*u*t-u^2)+S*(z-1/2) ≤ W*noise ((1-z)*l+z*h)*t^2 := by
  let c := (A*u)^2/W
  have hc : 0 ≤ c := by unfold c; positivity
  refine ⟨c*(1/noise l-1/noise h),?_⟩
  intro z hz hz' t
  let w := noise ((1-z)*l+z*h)
  have hw' : 0 < w := noise_gt _
  have hh' : c*((1/noise l + 1/noise h)/2) ≤ A*u^2 := by
    unfold c
    rw [div_mul_eq_mul_div,div_le_iff₀ hw]
    linarith only [mul_le_mul_of_nonneg_left hh (show 0 ≤ A*u^2 by positivity)]
  have hm : 2*A*u*t - c*(1/w) ≤ W*w*t^2 := by
    unfold c
    field_simp
    nlinarith only [sq_nonneg (W*w*t-A*u)]
  have hr : c*(1/w) ≤ c*((1-z)*(1/noise l)+z*(1/noise h)) :=
    mul_le_mul_of_nonneg_left (recip_chord hz hz') hc
  change _ ≤ W*w*t^2
  linarith only [hr,hh',hm]

def val (q : ℕ) := (side q : ℝ)/10^16

theorem side_plane {q : ℕ} {w : ℝ} (hq : 2 ≤ q) (hw : 0 < w) (hb : (wt (q-2):ℝ)/1000 ≤ w)
    (u : ℝ) :
    ∃ S : ℝ, ∀ z, 0 ≤ z → z ≤ 1 → ∀ t : ℝ,
      val q*(2*u*t-u^2)+S*(z-1/2) ≤ w*noise (((q:ℝ)+z)/200)*t^2 := by
  obtain ⟨S,hS⟩ := one_plane (l := (q:ℝ)/200) (h := ((q+1:ℕ):ℝ)/200)
    (show 0 ≤ val q by unfold val; positivity) hw ((side_recip q hq).trans hb) u
  refine ⟨S,fun z hz hz' t => ?_⟩
  rw [show ((q:ℝ)+z)/200 = (1-z)*((q:ℝ)/200)+z*(((q+1:ℕ):ℝ)/200) by push_cast; ring]
  exact hS z hz hz' t
end
end Four.Price.Hats
