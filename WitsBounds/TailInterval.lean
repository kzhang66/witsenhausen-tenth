module

public import WitsBounds.LBModel
public import WitsBounds.LocalChecks
public import WitsBounds.TailGrid

@[expose] public section

/- AI-assisted. Half-open decompositions of nonnegative Lebesgue integrals. -/
namespace Four.Tail
open MeasureTheory Set Finset
open scoped ENNReal
noncomputable section
set_option maxHeartbeats 1200000

def seg (f : ℝ → ℝ≥0∞) (a b : ℝ) := ∫⁻ x in Ioc a b, f x

theorem split (f : ℝ → ℝ≥0∞) {a b c : ℝ} (hab : a ≤ b) (hbc : b ≤ c) :
    seg f a c = seg f a b + seg f b c := by
  unfold seg
  rw [← Ioc_union_Ioc_eq_Ioc hab hbc, lintegral_union measurableSet_Ioc
    (Ioc_disjoint_Ioc_of_le (le_refl b))]

theorem move (f : ℝ → ℝ≥0∞) (a b c : ℝ) :
    seg f (c + a) (c + b) = seg (fun t => f (c+t)) a b := by
  unfold seg
  rw [(measurePreserving_add_left volume c).setLIntegral_comp_emb
    (MeasurableEquiv.addLeft c).measurableEmbedding]
  have he : (fun x => c+x) '' Ioc a b = Ioc (c+a) (c+b) := by
    ext x
    simp only [Set.mem_image, Set.mem_Ioc]
    constructor
    · rintro ⟨t, ⟨h1,h2⟩, rfl⟩
      constructor <;> linarith
    · rintro ⟨h1,h2⟩
      exact ⟨x-c, ⟨by linarith, by linarith⟩, by ring⟩
  rw [he]

theorem reflect (f : ℝ → ℝ≥0∞) (a b : ℝ) :
    seg f (-b) (-a) = seg (fun t => f (-t)) a b := by
  unfold seg
  rw [(Measure.measurePreserving_neg volume).setLIntegral_comp_emb
    (MeasurableEquiv.neg ℝ).measurableEmbedding, image_neg_Ioc,
    Measure.restrict_congr_set Ioc_ae_eq_Icc, Measure.restrict_congr_set Ico_ae_eq_Icc]

theorem sides {f : ℝ → ℝ≥0∞} (hf : Measurable f) (c w : ℝ) (hw : 0 ≤ w) :
    seg f (c-w) (c+w) = seg (fun t => f (c+t) + f (c-t)) 0 w := by
  rw [split f (show c-w ≤ c by linarith) (by linarith), add_comm,
    show seg f c (c+w) = seg (fun t => f (c+t)) 0 w by simpa using move f 0 w c,
    show seg f (c-w) c = seg (fun t => f (c-t)) 0 w by
      simpa [sub_eq_add_neg] using (move f (-w) (-0) c).trans
        (reflect (fun x => f (c+x)) 0 w)]
  unfold seg
  exact (lintegral_add_left (show Measurable (fun t => f (c+t)) from hf.comp (measurable_const.add measurable_id)) (fun t => f (c-t))).symm
  
theorem rect {f : ℝ → ℝ≥0∞} {a b d : ℝ}
    (hab : a ≤ b) (h : ∀ x ∈ Ioc a b, ENNReal.ofReal d ≤ f x) :
    ENNReal.ofReal (d*(b-a)) ≤ seg f a b := by
  have he : ENNReal.ofReal (d*(b-a)) ≤ ENNReal.ofReal d * ENNReal.ofReal (b-a) := by
    rw [mul_comm d, ENNReal.ofReal_mul (by linarith), mul_comm]
  apply he.trans
  rw [← Real.volume_Ioc, ← setLIntegral_const]
  apply lintegral_mono_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with x hx using h x hx

theorem grid (f : ℝ → ℝ≥0∞) (a d : ℝ) (hd : 0 ≤ d) (n : ℕ) :
    seg f a (a+n*d) =
      ∑ i ∈ range n, seg f (a+i*d) (a+(i+1:ℝ)*d) := by
  induction n with
  | zero => simp [seg]
  | succ n ih =>
    rw [sum_range_succ, Nat.cast_succ, ← ih]
    exact split f (by exact le_add_of_nonneg_right (by positivity)) (by linarith)
end
end Four.Tail
