module

public import WitsBounds.C3ProfTilt
public import WitsBounds.C3ProfHalf

@[expose] public section

/- AI-assisted. Integrate the common-receiver charge with knot-specific discounts. -/
namespace ContactsV3.Hats
open Four Real MeasureTheory Set
open Four.Price (Safe)
open Four.Price.Binary (cellF)
open Four.Price.Hats (scaled frozen noise_gt)
open ContactsV3.Prof (raw weight)
noncomputable section
set_option maxHeartbeats 3400000
def item (d i : ℕ) (x y : ℝ) :=
  if d < 1000 then ((d:ℝ)/100)^2 *
    (cellF (side (2*d+i-1200)) (side (2*d+1199-i)) x y /10^16) else 0
theorem atGap_nn (v r s : ℝ) {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (u : ℝ) :
    0 ≤ atGap v r s x y u := by
  unfold atGap frozen scaled
  have := toward_nn (r/2+s)
  have := toward_nn (r/2 + -s)
  have := noise_gt (v/2+s)
  have := noise_gt (v/2 + -s)
  positivity

theorem item_plane (d : ℕ) {i : ℕ} (hi : i < 1200) {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    {r : ℝ} (hr : (d:ℝ)/100-1/100 ≤ r) :
    ∃ S : ℝ, ∀ z, 0 ≤ z → z ≤ 1 → ∀ u : ℝ,
      item d i x y + S*(z-1/2) ≤ atGap ((d:ℝ)/100) r (pixel i z) x y u := by
  unfold item
  split
  · obtain ⟨S,hS⟩ := cell_plane (2*d+i-1200) (2*d+1199-i) ((d:ℝ)/100) hx hy
    refine ⟨S,fun z hz hz' u => hS z hz hz' _ _ u ?_ ?_ hr⟩
    · intro h
      rw [Nat.cast_sub (by omega : 1200 ≤ 2*d+i)]
      unfold pixel
      push_cast; ring
    · intro h
      rw [Nat.cast_sub (by omega : i ≤ 2*d+1199)]
      unfold pixel
      push_cast; ring
  · exact ⟨0,fun z _ _ u => by simpa using atGap_nn ((d:ℝ)/100) r (pixel i z) hx hy u⟩

theorem blended {d i : ℕ} (hi : i < 1200) {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    {r t : ℝ} (hr : 445/100 ≤ r) (ht : 0 ≤ t) (ht' : t ≤ 1) (he : r = (d:ℝ)/100+t/100) :
    ∃ S : ℝ, ∀ z, 0 ≤ z → z ≤ 1 → ∀ u : ℝ,
      blend d i t (item d i x y) (item (d+1) i x y) + S*(z-1/2) ≤
        atGap r r (pixel i z) x y u := by
  by_cases hd : d < 1000
  · have hu : r ≤ 10 := by
      have : (d:ℝ) ≤ 999 := by exact_mod_cast (show d ≤ 999 by omega)
      linarith
    obtain ⟨A,hA⟩ := item_plane d hi hx hy (r := r) (by linarith)
    obtain ⟨B,hB⟩ := item_plane (d+1) hi hx hy (r := r) (by push_cast; linarith)
    refine ⟨blend d i t A B,?_⟩
    intro z hz hz' u

    apply le_trans _ (frozen_mix hd hi hr ht ht' he hz hz'
      (mul_nonneg hx (toward_nn _)) (mul_nonneg hy (toward_nn _)) u)
    have h := hB z hz hz' u
    rw [show ((d+1:ℕ):ℝ)/100=(d:ℝ)/100+1/100 by push_cast; ring] at h
    have h'' := mul_le_mul_of_nonneg_left h (mul_nonneg ht (disc_nn (d+1) i))
    have hh := add_le_add
      (mul_le_mul_of_nonneg_left (hA z hz hz' u) (mul_nonneg (sub_nonneg.mpr ht') (disc_nn d i))) h''
    unfold atGap at hh
    unfold blend
    linarith only [hh]
  · refine ⟨0,fun z _ _ u => ?_⟩
    simpa [blend,item,hd,show ¬d+1<1000 by omega] using atGap_nn r r (pixel i z) hx hy u
end
end ContactsV3.Hats
