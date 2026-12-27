module

public import WitsBounds.C3AnchorForce

@[expose] public section

/- AI-assisted. A sine test for the tilted derivative, including both signs. -/
namespace ContactsV3.Anchor
open Real Set Four Four.Price
noncomputable section
set_option maxHeartbeats 1800000
def c : ℝ := 32/100
def freq := Real.sqrt (10/3)
theorem freq_sq : freq^2 = 10/3 := Real.sq_sqrt (by norm_num)
theorem freq_bounds : 182/100 < freq ∧ freq < 183/100 := by
  have hp : 0 ≤ freq := Real.sqrt_nonneg _
  constructor <;> nlinarith only [hp,freq_sq]
structure Smooth (f p q : ℝ → ℝ) : Prop where
  first : ∀ t, HasDerivAt f (p t) t
  second : ∀ t, HasDerivAt p (q t) t
  force : ∀ t, c < f t + 3/10*q t
variable {f p q : ℝ → ℝ}
def bracket (f p : ℝ → ℝ) (b t : ℝ) :=
  p t * sin (freq*(b-t)) + freq*(f t-c)*cos (freq*(b-t))
theorem bracket_deriv (h : Smooth f p q) (b t : ℝ) :
    HasDerivAt (bracket f p b) ((q t + freq^2*(f t-c))*sin (freq*(b-t))) t := by
  have hv := ((hasDerivAt_id' t).const_sub b).const_mul freq
  refine (show HasDerivAt (bracket f p b) _ t from ((h.second t).fun_mul hv.sin).fun_add
    ((((h.first t).sub_const c).const_mul freq).fun_mul hv.cos)).congr_deriv ?_
  ring
theorem angle {a b : ℝ} (ha : a < b) (hd : b-a ≤ 13/10) :
    0 < freq*(b-a) ∧ freq*(b-a) < π := by
  have ⟨hl,hu⟩ := freq_bounds
  constructor
  · exact mul_pos (by linarith) (by linarith)
  · nlinarith only [pi_gt_d2,hd, mul_lt_mul_of_pos_right hu (sub_pos.mpr ha)]
theorem compare_right (h : Smooth f p q) {a b : ℝ} (ha : a < b) (hd : b-a ≤ 13/10)
    : p a*sin (freq*(b-a)) + freq*(f a-c)*cos (freq*(b-a)) < freq*(f b-c) := by
  have hmono : StrictMonoOn (bracket f p b) (Icc a b) := by
    apply strictMonoOn_of_deriv_pos (convex_Icc _ _) (continuous_iff_continuousAt.mpr
      fun t => (bracket_deriv h b t).continuousAt).continuousOn
    intro t ht
    rw [interior_Icc] at ht
    rw [(bracket_deriv h b t).deriv]
    apply mul_pos
    · rw [freq_sq]
      have hf := h.force t
      unfold c at hf ⊢
      linarith only [hf]
    · exact sin_pos_of_pos_of_lt_pi (angle ht.2 (by linarith [ht.1])).1
        (angle ht.2 (by linarith [ht.1])).2
  have hm := hmono (left_mem_Icc.mpr ha.le) (right_mem_Icc.mpr ha.le) ha
  simpa only [bracket, sub_self,mul_zero,sin_zero,cos_zero,mul_one,zero_add] using hm
theorem mirrored (h : Smooth f p q) :
    Smooth (fun t => f (-t)) (fun t => -p (-t)) (fun t => q (-t)) := by
  constructor
  · intro t
    simpa only [Function.comp_def,mul_neg_one] using
      (h.first (-t)).comp t (hasDerivAt_id' t).neg
  · intro t
    simpa only [Function.comp_def,mul_neg_one,neg_neg] using
      ((h.second (-t)).comp t (hasDerivAt_id' t).neg).fun_neg
  · exact fun t => h.force (-t)

theorem smooth {g : ℝ → ℝ} (hg : Safe g) : Smooth (R0 g) (R1 g) (R2 g) :=
  ⟨first_jet hg, second_jet hg, force hg⟩

theorem compare_left (h : Smooth f p q) {a b : ℝ} (ha : a < b) (hd : b-a ≤ 13/10) :
    -p b*sin (freq*(b-a)) + freq*(f b-c)*cos (freq*(b-a)) < freq*(f a-c) := by
  simpa only [neg_neg,neg_sub_neg] using compare_right (mirrored h)
    (neg_lt_neg ha) (by rwa [neg_sub_neg])

theorem separate_short (h : Smooth f p q) {a b : ℝ} (ha : a < b)
    (hx : f a < c) (hy : f b < c) (hp : p b ≤ p a) : 13/10 < b-a := by
  by_contra! hd
  have u := compare_right h ha hd
  have v := compare_left h ha hd
  have hs := mul_le_mul_of_nonneg_right hp
    (sin_pos_of_pos_of_lt_pi (angle ha hd).1 (angle ha hd).2).le
  have hf : 0 < freq := by linarith [freq_bounds.1]
  have hm := mul_le_mul_of_nonpos_left (cos_le_one (freq*(b-a)))
    (show freq*(f a-c) + freq*(f b-c) ≤ 0 by
      exact add_nonpos (mul_nonpos_of_nonneg_of_nonpos hf.le (sub_nonpos.mpr hx.le))
        (mul_nonpos_of_nonneg_of_nonpos hf.le (sub_nonpos.mpr hy.le)))
  linarith only [u,v,hs,hm]

theorem near (h : Smooth f p q) {a b : ℝ} (hd : |b-a| ≤ 13/10)
    (hx : 0 ≤ f a) (hxa : f a < c) (hy : f b < cap) (hp : p a = 0) : |b-a| < 63/100 := by
  by_contra! hh
  have hf : 0 < freq := by linarith [freq_bounds.1]
  have hm : (f a-c)*cos (freq*|b-a|) < f b-c := by
    apply lt_of_mul_lt_mul_left _ hf.le
    rw [← mul_assoc]
    rcases lt_or_ge a b with hab|hab
    · rw [abs_of_pos (sub_pos.mpr hab)] at hd ⊢
      simpa only [hp,zero_mul,zero_add] using compare_right h hab hd
    · rw [abs_of_nonpos (sub_nonpos.mpr hab)] at hd hh ⊢
      rw [neg_sub] at hd hh ⊢
      simpa only [hp,neg_zero,zero_mul,zero_add] using compare_left h (show b < a by linarith) hd
  have hc : cos (freq*|b-a|) ≤ 43/100 := by
    have h1 := mul_lt_mul_of_pos_right freq_bounds.1 (show 0 < |b-a| by linarith)
    have h2 := mul_lt_mul_of_pos_right freq_bounds.2 (show 0 < |b-a| by linarith)
    rcases le_total (freq*|b-a|) (π/2) with hl|hl
    · rw [← sin_pi_div_two_sub]
      exact (sin_le (sub_nonneg.mpr hl)).trans (by linarith only [h1,hh,pi_lt_d2])
    · exact (cos_nonpos_of_pi_div_two_le_of_le hl (by linarith only [h2,hd,pi_gt_d2])).trans
        (by norm_num)
  unfold cap at hy
  unfold c at hm
  have hz := mul_le_mul_of_nonpos_left hc (sub_nonpos.mpr hxa.le)
  unfold c at hz
  linarith only [hm,hz,hy,hx]

end
end ContactsV3.Anchor
