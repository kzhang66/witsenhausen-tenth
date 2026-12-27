module

public import WitsBounds.LBProfile
public import WitsBounds.PriceHatSource

@[expose] public section

/- AI-assisted. A bounded receiver suffices for the capped site problem,
   regardless of the integrability of the original receiver. -/
namespace Four.Price
open MeasureTheory Post
open scoped ENNReal
noncomputable section
set_option maxHeartbeats 1800000
variable {g : ℝ → ℝ}
theorem clip_dist (g : ℝ → ℝ) {u : ℝ} (hu : |u| ≤ 31) (y : ℝ) :
    (clip g y-u)^2 ≤ (u-g y)^2 := by
  rw [abs_le] at hu
  unfold clip
  rcases le_total (g y) 31 with h|h
  · rw [min_eq_right h]
    rcases le_total (-31) (g y) with e|e
    · rw [max_eq_right e,sub_sq_comm]
    · rw [max_eq_left e,sub_sq_comm]
      exact pow_le_pow_left₀ (sub_nonneg.mpr hu.1) (sub_le_sub_left e _) _
  · rw [min_eq_left h,max_eq_right (by norm_num),sub_sq_comm u]
    exact pow_le_pow_left₀ (sub_nonneg.mpr hu.2) (sub_le_sub_right h _) _
theorem clip_risk (hg : Measurable g) {u : ℝ} (hu : |u| ≤ 31) :
    ENNReal.ofReal (R0 (clip g) u) ≤ risk g u := by
  rw [R0,ofReal_integral_eq_lintegral_ofReal (val_int (safe_clip hg) u)
    (.of_forall fun y => mul_nonneg (noise_pos _).le (sq_nonneg _))]
  apply lintegral_mono
  intro y
  exact ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_left (clip_dist g hu y) (noise_pos _).le)
def quote (g : ℝ → ℝ) (x a : ℝ) := A*(x-a)^2 + W g a
theorem site_lower (ok : ProfileTest) (hg : Measurable g) {x v : ℝ} (hx : |x| ≤ 25)
    (hv : v ≤ cap) (hm : ∀ a ∈ centers (clip g), v ≤ quote (clip g) x a) (u : ℝ) :
    ENNReal.ofReal v ≤ offer (1/100) (risk g) x u := by
  have hk : 0 ≤ K := by norm_num [K]
  by_cases hu : |u| ≤ 31
  · have hg' := safe_clip hg
    have hr : 0 ≤ R0 (clip g) u := integral_nonneg fun y =>
      mul_nonneg (noise_pos _).le (sq_nonneg _)
    have hc : v ≤ K*(x-u)^2 + R0 (clip g) u := by
      rcases lt_or_ge (R0 (clip g) u) cap with h|h
      · obtain ⟨a,ha,hd⟩ := locate hg' h
        apply le_trans _ (price_at ok hg' ha hd.le x)
        refine le_min hv ?_
        rcases lt_or_ge |a| (2927/100) with hs|hs
        · exact hm a ⟨ha,hs⟩
        · exact hv.trans (drop_far hx hs (W_nn _ _))
      · exact (hv.trans h).trans (le_add_of_nonneg_left (mul_nonneg hk (sq_nonneg _)))
    rw [sub_sq_comm] at hc
    apply (ENNReal.ofReal_le_ofReal hc).trans
    rw [ENNReal.ofReal_add (mul_nonneg hk (sq_nonneg _)) hr]
    exact add_le_add le_rfl (clip_risk hg hu)
  · have hl : 6 ≤ |u-x| := by linarith [abs_sub_abs_le_abs_sub u x]
    have he := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 6) hl 2
    rw [sq_abs] at he
    apply le_trans _ (le_add_of_nonneg_right bot_le)
    apply ENNReal.ofReal_le_ofReal
    unfold cap at hv
    linarith
end
end Four.Price
