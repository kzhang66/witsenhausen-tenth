module

public import WitsBounds.C3ProfCell

@[expose] public section

/- AI-assisted. Dithered contact profile with a mass-dependent tilt. -/
namespace ContactsV3.Prof
open Real Set MeasureTheory Four
open Four.Profile (S tilt normal_top s_pos exp_top ceil_cast exp_rest trapezoid exp_change far_normal)
noncomputable section
set_option maxHeartbeats 5500000
set_option maxRecDepth 16384
variable {r : ℕ}

theorem weight_meas : Measurable weight := by
  unfold weight
  repeat' first | exact measurable_const | apply Measurable.ite (measurableSet_lt (by fun_prop) measurable_const)

theorem loss_meas (d : ℝ) : Measurable (loss r d) := by
  have hw := weight_meas
  unfold loss ratio tilt noise
  fun_prop

theorem loss_nonneg {d z : ℝ} (h : 0 < tilt d z-d*z-amp r d*weight z) : 0 ≤ loss r d z := by
  unfold loss ratio noise phi0
  positivity

def joint (r : ℕ) (d t : ℝ) := loss r d t + loss r d (-t)

theorem joint_meas (d : ℝ) : Measurable (joint r d) :=
  (loss_meas (r := r) _).add ((loss_meas (r := r) _).comp measurable_neg)

def Cover (r : ℕ) (d : ℝ) (I : Set ℝ) (B : ℝ) :=
  (∀ t ∈ I, 0 < tilt d t-d*t-amp r d*weight t ∧ 0 < tilt d (-t)-d*(-t)-amp r d*weight (-t)) ∧
  IntegrableOn (joint r d) I ∧ (∫ t in I, joint r d t) ≤ B

theorem majorize {d : ℝ} {I : Set ℝ} {g : ℝ → ℝ}
    (hm : MeasurableSet I) (hg : IntegrableOn g I)
    (h : ∀ t ∈ I, 0 < tilt d t-d*t-amp r d*weight t ∧ 0 < tilt d (-t)-d*(-t)-amp r d*weight (-t) ∧
      joint r d t ≤ g t) {B : ℝ} (hb : (∫ t in I, g t) ≤ B) :
    Cover r d I B := by
  have hi : IntegrableOn (joint r d) I := by
    apply Integrable.mono' hg (joint_meas (r := r) _).aestronglyMeasurable
    filter_upwards [ae_restrict_mem hm] with t ht
    obtain ⟨h1,h2,h3⟩ := h t ht
    rwa [Real.norm_eq_abs,abs_of_nonneg (show 0 ≤ joint r d t from
      add_nonneg (loss_nonneg h1) (loss_nonneg h2))]
  exact ⟨fun t ht => ⟨(h t ht).1,(h t ht).2.1⟩,hi,
    (setIntegral_mono_on hi hg hm (fun t ht => (h t ht).2.2)).trans hb⟩

theorem cover_union {d : ℝ} {I J : Set ℝ} {B C : ℝ} (h : Cover r d I B) (k : Cover r d J C)
    (hd : Disjoint I J) (hm : MeasurableSet J) : Cover r d (I ∪ J) (B+C) := by
  refine ⟨fun t ht => ht.elim (h.1 t) (k.1 t),integrableOn_union.mpr ⟨h.2.1,k.2.1⟩,?_⟩
  rw [setIntegral_union hd hm h.2.1 k.2.1]
  exact add_le_add h.2.2 k.2.2

theorem cover_cells {a b : ℕ} {d : ℝ} (hd : 0 < d) (ha : (a:ℝ)/2000 ≤ d)
    (hb : d ≤ (b:ℝ)/2000) (n : ℕ) (ok : safe a b r n = true) :
    Cover r d (Ico 0 ((n:ℝ)/100)) ((charge a b r n:ℝ)/(100*S)) := by
  induction n with
  | zero => simp [Cover,charge]
  | succ n ih =>
    rw [safe,Bool.and_eq_true,Bool.and_eq_true] at ok
    have hi := ih ok.1.1
    have hl : (n:ℝ)/100 ≤ (n+1:ℝ)/100 := by linarith
    have hj : Cover r d (Ico ((n:ℝ)/100) ((n+1:ℝ)/100)) ((pair a b r n:ℝ)/(100*S)) := by
      apply majorize (g := fun _ => (pair a b r n:ℝ)/S) measurableSet_Ico (integrableOn_const (ne_of_lt ((by simp))))
      · rintro t ⟨ht,ht'⟩
        have h1 := cell_bound hd ha hb ht ht' ok.1.2
        have h2 := cell_bound hd ha hb ht ht' ok.2
        refine ⟨h1.1,h2.1,?_⟩
        rw [pair,Nat.cast_add,add_div]
        exact add_le_add h1.2 h2.2
      · rw [setIntegral_const,Real.volume_real_Ico, max_eq_left (sub_nonneg.mpr hl), smul_eq_mul]
        exact le_of_eq (by ring)
    have hu := cover_union hi hj (disjoint_left.mpr (fun _ h k => not_le.mpr h.2 k.1)) measurableSet_Ico
    rw [Ico_union_Ico_eq_Ico (by positivity) hl] at hu
    rw [charge,Nat.cast_add,Nat.cast_add,Nat.cast_one,add_div (↑(charge a b r n):ℝ)]
    exact hu

theorem cover_tail {d : ℝ} (hd : 0 < d) (hD : d ≤ 70/100) (hr : r ≤ 500) :
    Cover r d (Ici 9) (1/1000000) := by
  have hj : IntegrableOn (fun x : ℝ => exp (-x)) (Ici 9) :=
    (integrableOn_exp_neg_Ioi _).congr_set_ae Ioi_ae_eq_Ici.symm
  apply majorize measurableSet_Ici (Integrable.const_mul hj (2/10000000*exp 9))
  · intro t ht
    change 9 ≤ t at ht
    have hp := abs_of_pos (show 0 < t by linarith)
    have h1 := far_bound (z:=t) hd hD hr (by rwa [hp])
    have h2 := far_bound (z:=-t) hd hD hr (by rwa [abs_neg,hp])
    rw [hp,sub_eq_add_neg 9 t,exp_add] at h1
    rw [abs_neg,hp,sub_eq_add_neg 9 t,exp_add] at h2
    refine ⟨h1.1,h2.1,?_⟩
    unfold joint
    linarith only [h1.2,h2.2]
  · rw [integral_Ici_eq_integral_Ioi,integral_const_mul,integral_exp_neg_Ioi,
      mul_assoc,← exp_add,add_neg_cancel,exp_zero]
    norm_num

theorem cover_line {d B : ℝ} (h : Cover r d (Ici 0) B) :
    (∀ z, 0 < tilt d z-d*z-amp r d*weight z) ∧ Integrable (loss r d) ∧
      (∫ z, loss r d z) ≤ B := by
  have hp : ∀ z, 0 < tilt d z-d*z-amp r d*weight z := by
    intro z
    rcases le_total 0 z with hz|hz
    · exact (h.1 z hz).1
    · simpa using (h.1 (-z) (neg_nonneg.mpr hz)).2
  have hi := (show IntegrableOn _ (Ici (0:ℝ)) from h.2.1).congr_set_ae Ioi_ae_eq_Ici
  have h1 : IntegrableOn (loss r d) (Ioi 0) := by
    apply Integrable.mono' hi (loss_meas (r := r) d).aestronglyMeasurable
    filter_upwards with t
    rw [Real.norm_eq_abs,abs_of_nonneg (loss_nonneg (hp t))]
    exact le_add_of_nonneg_right (loss_nonneg (hp _))
  have h2 : IntegrableOn (fun t => loss r d (-t)) (Ioi (0:ℝ)) := by
    apply Integrable.mono' hi ((loss_meas (r := r) d).comp measurable_neg).aestronglyMeasurable
    filter_upwards with t
    rw [Real.norm_eq_abs,Function.comp_apply,abs_of_nonneg (loss_nonneg (hp (-t)))]
    exact le_add_of_nonneg_left (loss_nonneg (hp _))
  have h3 : IntegrableOn (loss r d) (Iic 0) := by
    apply ((Measure.measurePreserving_neg (volume : Measure ℝ)).integrableOn_comp_preimage
      (MeasurableEquiv.neg ℝ).measurableEmbedding).mp
    rw [show Neg.neg ⁻¹' (Iic (0:ℝ)) = Ici 0 by ext; simp]
    exact h2.congr_set_ae Ioi_ae_eq_Ici.symm
  have h4 : Integrable (loss r d) := by
    rw [← integrableOn_univ, ← Iic_union_Ioi (a:=(0:ℝ))]
    exact integrableOn_union.mpr ⟨h3,h1⟩
  refine ⟨hp,h4,?_⟩
  apply le_trans _ h.2.2
  rw [integral_Ici_eq_integral_Ioi,← integral_add_compl measurableSet_Ioi h4,compl_Ioi]
  unfold joint
  rw [integral_add h1 h2,integral_comp_neg_Ioi,neg_zero]

theorem sum_line {a b : ℕ} {d : ℝ} (hd : 0 < d) (ha : (a:ℝ)/2000 ≤ d)
    (hb : d ≤ (b:ℝ)/2000) (hD : d ≤ 70/100) (hr : r ≤ 500) (ok : safe a b r 900 = true) :
    (∀ z, 0 < tilt d z-d*z-amp r d*weight z) ∧ Integrable (loss r d) ∧
      (∫ z, loss r d z) ≤ ((charge a b r 900:ℝ)+1000000)/(100*S) := by
  have hi := cover_cells hd ha hb 900 ok
  rw [show ((900:ℕ):ℝ)/100=9 by norm_num] at hi
  have hu := cover_union hi (cover_tail hd hD hr)
    (disjoint_left.mpr (fun _ h k => not_le.mpr h.2 k)) measurableSet_Ici
  rw [Ico_union_Ici_eq_Ici (by norm_num)] at hu
  rw [add_div,show (1000000:ℝ)/(100*S)=1/1000000 by norm_num [S]]
  exact cover_line hu
end
end ContactsV3.Prof
