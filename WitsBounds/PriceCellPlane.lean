module

public import WitsBounds.PriceSidePlane

@[expose] public section

/- AI-assisted. Pair the one-sided quadratic lower planes on each cell. -/
namespace Four.Price.Hats
open Binary
noncomputable section
set_option maxHeartbeats 2400000

def toward (z : ℝ) := if 0 ≤ z then Profile.weight z else 0

theorem toward_nn (z : ℝ) : 0 ≤ toward z := by
  unfold toward; split; exact (wpos _).le; exact le_rfl

theorem moving_plane (q : ℕ) (u : ℝ) :
    ∃ S : ℝ, ∀ z, 0 ≤ z → z ≤ 1 → ∀ s r t : ℝ, (2 ≤ q → s = ((q:ℝ)+z)/200) →
      s-1/100 ≤ r → val q*(2*u*t-u^2)+S*(z-1/2) ≤ toward r*noise s*t^2 := by
  by_cases h : 2 ≤ q
  · let w := (wt (q-2):ℝ)/1000
    have hw : 0 < w := by unfold w wt; split_ifs <;> norm_num
    obtain ⟨S,hS⟩ := side_plane h hw le_rfl u
    refine ⟨S,fun z hz hz' s r t he hr => ?_⟩
    have hq : (((q-2:ℕ):ℝ))/200 ≤ r := by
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

theorem meet (A B : ℝ) (ha : 0 ≤ A) (hb : 0 ≤ B) :
    ∃ c : ℝ, ∀ t : ℝ, harm A B = A*(2*c*t-c^2)+B*(2*(1-c)*(1-t)-(1-c)^2) := by
  let c := 1-A/(A+B)
  have he : A*c=B*(1-c) := by
    rcases (add_nonneg ha hb).eq_or_lt with h|h
    · rw [show A=0 by linarith,show B=0 by linarith,zero_mul,zero_mul]
    · unfold c
      field_simp
      try ring
  refine ⟨c,fun t => ?_⟩
  have h : A*c^2+B*(1-c)^2 = harm A B := by
    unfold c
    rw [sub_sub_cancel]
    exact harm_eq A B ha hb
  have h1 : (A*c)*(t-c)=(B*(1-c))*(t-c) := by rw [he]
  linarith only [h,h1]

theorem cell_scaled (j k : ℕ) (x y : ℝ) :
    cellF (side j) (side k) x y /10^16 = harm (val j*x) (val k*y) := by
  unfold cellF val harm
  rw [div_mul_eq_mul_div (side j:ℝ),div_mul_eq_mul_div (side k:ℝ),← add_div,div_mul_div_comm,div_div_div_comm]
  simp only [div_eq_mul_inv,mul_inv_rev]
  ring

def atGap (v r s x y u : ℝ) := frozen v s (x*toward (r/2+s)) (y*toward (r/2 + -s)) u

theorem cell_plane (j k : ℕ) (v : ℝ) {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    ∃ S : ℝ, ∀ z, 0 ≤ z → z ≤ 1 → ∀ s r u : ℝ,
    (2 ≤ j → v/2+s = ((j:ℝ)+z)/200) → (2 ≤ k → v/2 + -s = ((k:ℝ)+(1-z))/200) →
    v-1/50 ≤ r →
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
end Four.Price.Hats
