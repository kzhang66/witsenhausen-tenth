module

public import WitsBounds.LBCenter
public import WitsBounds.PriceHalf

@[expose] public section

/- AI-assisted. Transport the scalar ratio estimates in either direction.
   Retain the Gaussian integral in physical coordinates. -/
namespace Four.Price
open MeasureTheory Post
noncomputable section
set_option maxHeartbeats 1800000
def ProfileTest : Prop :=
  ∀ {d : ℝ}, 0 < d → d ≤ 66/100 →
    (∀ z, 0 < Profile.tilt d z - d*z - Profile.weight z) ∧ Integrable (Profile.loss d) ∧
    ∃ lo : ℝ, 0 ≤ lo ∧ lo ≤ d ∧ test (probe lo) ≤ 1 - ∫ z, Profile.loss d z
theorem flipped (d z : ℝ) :
    Profile.tilt (-d) (-z) = Profile.tilt d z ∧ Profile.weight (-z) = Profile.weight z ∧
    Profile.loss (-d) (-z) = Profile.loss d z := by
  simp [Profile.tilt,Profile.weight,Profile.loss,Profile.ratio,noise]
theorem signed_profile (ok : ProfileTest) {d : ℝ} (hn : d ≠ 0) (hd : |d| ≤ 66/100) :
    (∀ z, 0 < Profile.tilt d z - d*z - Profile.weight z) ∧ Integrable (Profile.loss d) ∧
    ∃ lo : ℝ, 0 ≤ lo ∧ lo ≤ |d| ∧ test (probe lo) ≤ 1 - ∫ z, Profile.loss d z := by
  rcases lt_or_gt_of_ne hn with h|h
  · rw [abs_of_neg h] at hd ⊢
    obtain ⟨hp,hi,lo,hl,hu,ht⟩ := ok (neg_pos.mpr h) hd
    have he : (fun z => Profile.loss (-d) (-z)) = Profile.loss d := funext fun z => (flipped d z).2.2
    have he' := integral_neg_eq_self (μ := volume) (Profile.loss (-d))
    rw [← he'] at ht
    refine ⟨?_,by rw [← he]; exact hi.comp_neg,lo,hl,hu,?_⟩
    · intro z
      have hz := hp (-z)
      rwa [(flipped d z).1,(flipped d z).2.1,neg_mul_neg] at hz
    · simpa only [(flipped d _).2.2] using ht
  · rw [abs_of_pos h] at hd ⊢
    exact ok h hd
theorem tilt_eq (a u y : ℝ) : noise (y-u) = noise (y-a)*Profile.tilt (u-a) (y-a) := by
  unfold noise Profile.tilt
  rw [mul_assoc,← Real.exp_add]
  ring_nf
theorem val_lower (g : ℝ → ℝ) (a u y : ℝ)
    (hp : ∀ z, 0 < Profile.tilt (u-a) z - (u-a)*z - Profile.weight z) :
    (u-a)^2*(noise (y-u)-Profile.loss (u-a) (y-a)) ≤
      value g u y - Hats.raw g a y - (u-a)*jet g a y := by
  have hh := weighted_square _ (u-a) (y-a) _ (g y-a) (hp (y-a))
  unfold value Hats.raw Profile.loss Profile.ratio jet
  rw [tilt_eq a u y]
  linarith only [mul_le_mul_of_nonneg_left hh (noise_pos (y-a)).le]
variable {g : ℝ → ℝ}
theorem W_nn (g : ℝ → ℝ) (a : ℝ) : 0 ≤ W g a := integral_nonneg (Hats.raw_nn g a)
theorem W_le (hg : Safe g) (a : ℝ) : W g a ≤ R0 g a := by
  apply integral_mono (Hats.raw_int hg a) (val_int hg a)
  intro y
  exact mul_le_mul_of_nonneg_right (mul_le_of_le_one_right (noise_pos _).le (Hats.wle _)) (sq_nonneg _)
theorem price_at (ok : ProfileTest) (hg : Safe g) {a u : ℝ} (ha : critical g a)
    (hd : |u-a| ≤ 66/100) (x : ℝ) :
    min cap (A*(x-a)^2+W g a) ≤ K*(x-u)^2+R0 g u := by
  by_cases he : u-a = 0
  · have ha' := sub_eq_zero.mp he
    subst u
    exact (min_le_right _ _).trans (add_le_add
      (mul_le_mul_of_nonneg_right (by norm_num [K,A]) (sq_nonneg _)) (W_le hg a))
  obtain ⟨hp,hi,lo,hl,hu,ht⟩ := signed_profile ok he hd
  apply risk_reduction hl hu hd (W_nn g a) ht
  have h := integral_mono (((noise_int.comp_sub_right u).sub (hi.comp_sub_right a)).const_mul ((u-a)^2))
    (((val_int hg u).sub (Hats.raw_int hg a)).sub ((jet_int hg a).const_mul (u-a)))
    (fun y => val_lower g a u y hp)
  simp only [Pi.sub_apply] at h
  rw [integral_const_mul,integral_sub (noise_int.comp_sub_right _) (hi.comp_sub_right _),
    integral_sub_right_eq_self,noise_mass,integral_sub_right_eq_self,
    integral_sub (f := fun y => value g u y - Hats.raw g a y) ((val_int hg u).sub (Hats.raw_int hg a)) ((jet_int hg a).const_mul _),
    integral_const_mul,integral_sub (val_int hg u) (Hats.raw_int hg a)] at h
  rw [sq_abs]
  change _ ≤ R0 g u - W g a - (u-a)*R1 g a at h
  rwa [ha.2,mul_zero,sub_zero] at h
end
end Four.Price
