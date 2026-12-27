module

public import WitsBounds.C3ProfMass
public import WitsBounds.C3Prof
public import WitsBounds.PriceCellPlane

@[expose] public section

/- AI-assisted. Harmonic cell endpoints and the frozen receiver. -/
namespace ContactsV3.Hats
open Real MeasureTheory Four
open Four.Price (Safe harm harm_eq)
open Four.Price.Binary (cellF)
open Four.Price.Hats (scaled frozen noise_gt one_plane meet)
open ContactsV3.Prof (weight wpos wle raw raw_int raw_nn riskW)
noncomputable section
set_option maxHeartbeats 3000000

def wt (q : ℕ) : ℕ :=
  if q < 600 then 10 else if q < 800 then 50 else if q < 920 then 220 else
  if q < 1040 then 620 else if q < 1140 then 890 else if q < 1240 then 987 else
  if q < 1360 then 998 else 1000

def side (q : ℕ) : ℕ :=
  if q < 2 then 0 else
    (2 * pdf q * pdf (q+1) * wt (q-2)) / ((pdf q + pdf (q+1)) * 1000)

def endpoint (q : ℕ) := noise ((q:ℝ)/400)

theorem side_floor (q : ℕ) (hq : 2 ≤ q) :
    (side q : ℝ) / (10:ℝ)^16 ≤
      2 * harm ((pdf q : ℝ)/10^16) ((pdf (q+1) : ℝ)/10^16) * wt (q-2) / 1000 := by
  unfold side
  rw [if_neg (not_lt.mpr hq)]
  refine le_trans (div_le_div_of_nonneg_right Nat.cast_div_le (by norm_num)) ?_
  push_cast
  unfold harm
  rw [← add_div, div_mul_div_comm, div_div_div_comm, ← div_div _ ((pdf q : ℝ) + ↑(pdf (q+1))) 1000]
  exact le_of_eq (by ring)

theorem side_bound (q : ℕ) (hq : 2 ≤ q) :
    (side q : ℝ) / (10:ℝ)^16 ≤
      2 * harm (endpoint q) (endpoint (q+1)) * wt (q-2) / 1000 := by
  refine (side_floor q hq).trans ?_
  exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left (Four.Price.Binary.harm_mono (by positivity) (by positivity)
      (pdf_le q) (pdf_le (q+1))) (by norm_num)) (Nat.cast_nonneg _)) (by norm_num)

theorem wt_bound {q : ℕ} {s : ℝ} (hs : (q:ℝ)/400 ≤ |s|) :
    (wt q:ℝ)/1000 ≤ weight s := by
  unfold wt weight
  simp only [show (q < 600) = ((q:ℝ) < 600) by norm_cast,
    show (q < 800) = ((q:ℝ) < 800) by norm_cast,
    show (q < 920) = ((q:ℝ) < 920) by norm_cast,
    show (q < 1040) = ((q:ℝ) < 1040) by norm_cast,
    show (q < 1140) = ((q:ℝ) < 1140) by norm_cast,
    show (q < 1240) = ((q:ℝ) < 1240) by norm_cast,
    show (q < 1360) = ((q:ℝ) < 1360) by norm_cast]
  split_ifs <;> norm_num <;> linarith

theorem side_recip (q : ℕ) (hq : 2 ≤ q) :
    ((side q:ℝ)/10^16)*((1/endpoint q + 1/endpoint (q+1))/2) ≤ (wt (q-2):ℝ)/1000 := by
  have h0 : 0 < endpoint q := noise_gt _
  have h1 : 0 < endpoint (q+1) := noise_gt _
  apply le_trans (mul_le_mul_of_nonneg_right (side_bound q hq) (by positivity))
  unfold harm
  exact le_of_eq (by field_simp <;> ring)

def val (q : ℕ) := (side q : ℝ)/10^16

theorem side_plane {q : ℕ} {w : ℝ} (hq : 2 ≤ q) (hw : 0 < w) (hb : (wt (q-2):ℝ)/1000 ≤ w)
    (u : ℝ) :
    ∃ S : ℝ, ∀ z, 0 ≤ z → z ≤ 1 → ∀ t : ℝ,
      val q*(2*u*t-u^2)+S*(z-1/2) ≤ w*noise (((q:ℝ)+z)/400)*t^2 := by
  obtain ⟨S,hS⟩ := one_plane (l := (q:ℝ)/400) (h := ((q+1:ℕ):ℝ)/400)
    (show 0 ≤ val q by unfold val; positivity) hw ((side_recip q hq).trans hb) u
  refine ⟨S,fun z hz hz' t => ?_⟩
  rw [show ((q:ℝ)+z)/400 = (1-z)*((q:ℝ)/400)+z*(((q+1:ℕ):ℝ)/400) by push_cast; ring]
  exact hS z hz hz' t
def toward (z : ℝ) := if 0 ≤ z then weight z else 0

theorem toward_nn (z : ℝ) : 0 ≤ toward z := by
  unfold toward; split; exact (wpos _).le; exact le_rfl

theorem moving_plane (q : ℕ) (u : ℝ) :
    ∃ S : ℝ, ∀ z, 0 ≤ z → z ≤ 1 → ∀ s r t : ℝ, (2 ≤ q → s = ((q:ℝ)+z)/400) →
      s-1/200 ≤ r → val q*(2*u*t-u^2)+S*(z-1/2) ≤ toward r*noise s*t^2 := by
  by_cases h : 2 ≤ q
  · let w := (wt (q-2):ℝ)/1000
    have hw : 0 < w := by unfold w wt; split_ifs <;> norm_num
    obtain ⟨S,hS⟩ := side_plane h hw le_rfl u
    refine ⟨S,fun z hz hz' s r t he hr => ?_⟩
    have hq : (((q-2:ℕ):ℝ))/400 ≤ r := by
      rw [Nat.cast_sub h]
      push_cast
      linarith [he h]
    have hr0 : 0 ≤ r := le_trans (by positivity) hq
    apply le_trans (hS z hz hz' t)
    rw [← he h,toward,if_pos hr0]
    exact mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right (wt_bound (hq.trans (le_abs_self _))) (noise_gt _).le)
      (sq_nonneg _)
  · refine ⟨0,fun z _ _ s r t _ _ => ?_⟩
    simp only [val,side,if_pos (lt_of_not_ge h),Nat.cast_zero,zero_div,zero_mul,add_zero]
    exact mul_nonneg (mul_nonneg (toward_nn _) (noise_gt _).le) (sq_nonneg _)

theorem cell_scaled (j k : ℕ) (x y : ℝ) :
    cellF (side j) (side k) x y /10^16 = harm (val j*x) (val k*y) := by
  unfold cellF val harm
  rw [div_mul_eq_mul_div (side j:ℝ),div_mul_eq_mul_div (side k:ℝ),← add_div,div_mul_div_comm,div_div_div_comm]
  simp only [div_eq_mul_inv,mul_inv_rev]
  ring

def atGap (v r s x y u : ℝ) := frozen v s (x*toward (r/2+s)) (y*toward (r/2 + -s)) u

theorem cell_plane (j k : ℕ) (v : ℝ) {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    ∃ S : ℝ, ∀ z, 0 ≤ z → z ≤ 1 → ∀ s r u : ℝ,
    (2 ≤ j → v/2+s = ((j:ℝ)+z)/400) → (2 ≤ k → v/2 + -s = ((k:ℝ)+(1-z))/400) →
    v-1/100 ≤ r →
    v^2*(cellF (side j) (side k) x y /10^16)+S*(z-1/2) ≤ atGap v r s x y u := by
  have ha : 0 ≤ val j*x := by unfold val; positivity
  have hb : 0 ≤ val k*y := by unfold val; positivity
  obtain ⟨c,hc⟩ := meet _ _ ha hb
  obtain ⟨A,hA⟩ := moving_plane j c
  obtain ⟨B,hB⟩ := moving_plane k (1-c)
  refine ⟨v^2*(x*A-y*B),?_⟩
  intro z hz hz' s r u hj hk hr
  rw [cell_scaled,hc u]
  unfold atGap frozen scaled
  linarith only [mul_le_mul_of_nonneg_left
    (hA z hz hz' _ (r/2+s) u hj (by linarith)) (show 0 ≤ v^2*x by positivity),
    mul_le_mul_of_nonneg_left
    (hB (1-z) (by linarith) (by linarith) _ (r/2 + -s) (1-u) hk (by linarith))
    (show 0 ≤ v^2*y by positivity)]
end
end ContactsV3.Hats
