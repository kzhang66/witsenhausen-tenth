module

public import WitsBounds.C3ProfRisk
public import WitsBounds.LBClip

@[expose] public section

/- AI-assisted. Formula (1) for low components and a finite cap-or-profile
   bound at a source point for every measurable receiver. -/
namespace ContactsV3.Prof
open Real MeasureTheory Four Four.Post Four.Price
open ContactsV3.Anchor (Tilted u abs_u)
open scoped ENNReal
noncomputable section
set_option maxHeartbeats 1800000
variable {g : ℝ → ℝ}

theorem boundary {a x : ℝ} (g : ℝ → ℝ) (hx : |x-a| = 434/100) :
    cap ≤ profile g a x := by
  have hz : |x-a+u a| ≤ 584/100 := (abs_add_le _ _).trans (by linarith only [hx,abs_u a])
  have hs := pow_le_pow_left₀ (abs_nonneg _) hz 2
  rw [sq_abs] at hs
  have he : (x-a)^2 = (434/100)^2 := by rw [← sq_abs,hx]
  have hw := mul_nonneg (show 0 ≤ 1+ell*(x-a+u a)^2 by unfold ell; positivity) (riskW_nn g a)
  unfold profile cap K alpha
  linarith only [hw,he,hs]

theorem outside (hg : Safe g) {a v x : ℝ} (ha : Tilted g a)
    (hd : |v-a| ≤ 70/100) (hx : 434/100 ≤ |x-a|) :
    cap ≤ K*(x-v)^2+R0 g v := by
  rw [abs_le] at hd
  rcases le_abs.mp hx with h|h
  · have he : |a+434/100-a| = 434/100 := by rw [add_sub_cancel_left,abs_of_pos (by norm_num)]
    apply (boundary g he).trans
    apply (near_profile hg ha (abs_le.mpr hd) he.le).trans
    apply add_le_add _ le_rfl
    apply mul_le_mul_of_nonneg_left _ (by norm_num [K])
    exact
      pow_le_pow_left₀ (by linarith) (by linarith) 2
  · have he : |a-434/100-a| = 434/100 := by
      rw [show a-434/100-a = -(434/100) by ring,abs_neg,abs_of_pos (by norm_num)]
    apply (boundary g he).trans
    apply (near_profile hg ha (abs_le.mpr hd) he.le).trans
    rw [sub_sq_comm (a-434/100),sub_sq_comm x]
    apply add_le_add _ le_rfl
    apply mul_le_mul_of_nonneg_left _ (by norm_num [K])
    exact
      pow_le_pow_left₀ (by linarith) (by linarith) 2

theorem price_at (hg : Safe g) {a v : ℝ} (ha : Tilted g a)
    (hd : |v-a| ≤ 70/100) (x : ℝ) :
    min cap (profile g a x) ≤ K*(x-v)^2+R0 g v := by
  rcases le_total |x-a| (434/100) with hx|hx
  · exact (min_le_right _ _).trans (near_profile hg ha hd hx)
  · exact (min_le_left _ _).trans (outside hg ha hd hx)

theorem pointwise (hg : Safe g) {x t : ℝ} (hx : |x| ≤ 25) (ht : t ≤ cap)
    (hm : ∀ a ∈ Anchor.centers g, t ≤ profile g a x) (v : ℝ) :
    t ≤ K*(v-x)^2 + R0 g v := by
  rcases lt_or_ge (K*(v-x)^2 + R0 g v) cap with h|h
  · obtain ⟨a,ha,hd⟩ := Anchor.offer_anchor hg hx h
    rw [sub_sq_comm]
    exact (le_min ht (hm a ha)).trans (price_at hg ha.1 hd.le x)
  · exact ht.trans h

theorem site_lower (hg : Measurable g) {x t : ℝ} (hx : |x| ≤ 25)
    (ht : t ≤ cap) (hm : ∀ a ∈ Anchor.centers (clip g), t ≤ profile (clip g) a x) (v : ℝ) :
    ENNReal.ofReal t ≤ offer (1/100) (risk g) x v := by
  by_cases hv : |v| ≤ 31
  · apply (ENNReal.ofReal_le_ofReal (pointwise (safe_clip hg) hx ht hm v)).trans
    rw [ENNReal.ofReal_add (mul_nonneg (show 0 ≤ K by norm_num [K]) (sq_nonneg _))
      (Anchor.risk_nn _ _)]
    exact add_le_add le_rfl (clip_risk hg hv)
  · have hl : 6 ≤ |v-x| := by linarith [abs_sub_abs_le_abs_sub v x]
    have he := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 6) hl 2
    rw [sq_abs] at he
    apply le_trans _ (le_add_of_nonneg_right bot_le)
    apply ENNReal.ofReal_le_ofReal
    unfold cap at ht
    linarith

end
end ContactsV3.Prof
