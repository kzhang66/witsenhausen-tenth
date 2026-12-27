module

public import WitsBounds.PriceRisk
public import Mathlib.Analysis.Calculus.MeanValue
public import Mathlib.Analysis.Calculus.Deriv.MeanValue

@[expose] public section

/- AI-assisted. Compare the risk at a stationary point via a sine test.
   The same comparison twice separates two stationary points. -/
namespace Four.Price
open Real Set
noncomputable section
set_option maxHeartbeats 1500000
def freq := Real.sqrt (40/7)
theorem freq_sq : freq^2 = 40/7 := Real.sq_sqrt (by norm_num)
theorem freq_bounds : 239/100 < freq ∧ freq < 12/5 := by
  have hp : 0 ≤ freq := Real.sqrt_nonneg _
  constructor <;> nlinarith only [hp,freq_sq]
structure Smooth (f p q : ℝ → ℝ) : Prop where
  first : ∀ t, HasDerivAt f (p t) t
  second : ∀ t, HasDerivAt p (q t) t
  force : ∀ t, beta ≤ f t + tau/2*q t
variable {f p q : ℝ → ℝ}
def bracket (f p : ℝ → ℝ) (b t : ℝ) :=
  p t * sin (freq*(b-t)) + freq*(f t-cap)*cos (freq*(b-t))
theorem bracket_deriv (h : Smooth f p q) (b t : ℝ) :
    HasDerivAt (bracket f p b) ((q t + freq^2*(f t-cap))*sin (freq*(b-t))) t := by
  have hv := ((hasDerivAt_id' t).const_sub b).const_mul freq
  refine (show HasDerivAt (bracket f p b) _ t from ((h.second t).fun_mul hv.sin).fun_add
    ((((h.first t).sub_const cap).const_mul freq).fun_mul hv.cos)).congr_deriv ?_
  ring
theorem angle {a b : ℝ} (ha : a < b) (hd : b-a ≤ 13/10) :
    0 < freq*(b-a) ∧ freq*(b-a) < π := by
  have ⟨hl,hu⟩ := freq_bounds
  constructor
  · exact mul_pos (by linarith) (by linarith)
  · nlinarith only [pi_gt_d2,hd, mul_lt_mul_of_pos_right hu (sub_pos.mpr ha)]
theorem compare_right (h : Smooth f p q) {a b : ℝ} (ha : a < b) (hd : b-a ≤ 13/10)
    (he : p a = 0) : (f a-cap)*cos (freq*(b-a)) < f b-cap := by
  have hmono : StrictMonoOn (bracket f p b) (Icc a b) := by
    apply strictMonoOn_of_deriv_pos (convex_Icc _ _) (continuous_iff_continuousAt.mpr
      fun t => (bracket_deriv h b t).continuousAt).continuousOn
    intro t ht
    rw [interior_Icc] at ht
    rw [(bracket_deriv h b t).deriv]
    apply mul_pos
    · rw [freq_sq]
      have hf := h.force t
      unfold tau at hf
      linarith only [hf,beta_bound]
    · exact sin_pos_of_pos_of_lt_pi (angle ht.2 (by linarith [ht.1])).1
        (angle ht.2 (by linarith [ht.1])).2
  have hm := hmono (left_mem_Icc.mpr ha.le) (right_mem_Icc.mpr ha.le) ha
  simp only [bracket,he,zero_mul,zero_add,sub_self,mul_zero,sin_zero,cos_zero,mul_one,
    mul_assoc] at hm
  exact lt_of_mul_lt_mul_left hm (by linarith [freq_bounds.1])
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
theorem compare_abs (h : Smooth f p q) {a b : ℝ} (ha : a ≠ b) (hd : |b-a| ≤ 13/10)
    (he : p a = 0) : (f a-cap)*cos (freq*|b-a|) < f b-cap := by
  rcases lt_or_gt_of_ne ha with hlt|hlt
  · rw [abs_of_pos (sub_pos.mpr hlt)] at hd ⊢
    exact compare_right h hlt hd he
  · rw [abs_of_neg (sub_neg.mpr hlt)] at hd ⊢
    simpa only [neg_neg,neg_sub_neg,neg_sub] using compare_right (mirrored h)
      (neg_lt_neg hlt) (by rw [neg_sub_neg]; linarith) (by simp [he])
theorem gap_near (h : Smooth f p q) {a b : ℝ} (ha : a ≠ b) (hx : f a < cap)
    (hy : f b < cap) (hp : p a = 0) (hr : p b = 0) : 13/10 < |b-a| := by
  by_contra! hd
  have u := compare_abs h ha hd hp
  have v := compare_abs h ha.symm (by rwa [abs_sub_comm]) hr
  rw [abs_sub_comm a b] at v
  have hm := mul_le_mul_of_nonpos_left (cos_le_one (freq*|b-a|))
    (show f a - cap + (f b-cap) ≤ 0 by linarith)
  linarith only [u,v,hm]
theorem near (h : Smooth f p q) {a b : ℝ} (hd : |b-a| ≤ 13/10)
    (hx : f a < cap) (hy : f b < cap) (hp : p a = 0) : |b-a| < 66/100 := by
  by_contra! hh
  have ha : a ≠ b := by intro e; simp [e] at hh; norm_num at hh
  have u := compare_abs h ha hd hp
  have hc : cos (freq*|b-a|) < 0 := by
    apply cos_neg_of_pi_div_two_lt_of_lt
    · nlinarith only [pi_lt_d2,hh,mul_lt_mul_of_pos_right freq_bounds.1
        (show 0 < |b-a| by linarith)]
    · nlinarith only [pi_gt_d2,hd,mul_lt_mul_of_pos_right freq_bounds.2
        (show 0 < |b-a| by linarith)]
  linarith only [hy,u,mul_pos_of_neg_of_neg (sub_neg.mpr hx) hc]
end
end Four.Price
