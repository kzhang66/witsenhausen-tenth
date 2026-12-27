module

public import WitsBounds.LBEpsilon

@[expose] public section

/- AI-assisted. A reflected-interval proof of the covariance bound. No
   derivative or regularity assumption on the dither is required. -/
namespace Four.Post
open MeasureTheory Set
noncomputable section
set_option maxHeartbeats 3000000

theorem symmetric_compare {l r : ℝ} (hl : l ≤ r) {f g : ℝ → ℝ}
    (hf : Continuous f) (hg : Continuous g)
    (h : ∀ p ∈ Set.Icc l r, f p + f (l+r-p) ≤ g p + g (l+r-p)) :
    (∫ p in l..r, f p) ≤ ∫ p in l..r, g p := by
  have he (u : ℝ → ℝ) (hu : Continuous u) :
      (∫ p in l..r, u p + u (l+r-p)) = 2 * ∫ p in l..r, u p := by
    rw [intervalIntegral.integral_add (hu.intervalIntegrable _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_comp_sub_left,add_sub_cancel_right,add_sub_cancel_left]
    ring
  have hm := intervalIntegral.integral_mono_on (μ := volume) hl
    (f := fun p => f p + f (l+r-p)) (g := fun p => g p + g (l+r-p))
    (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _) h
  rw [he _ hf,he _ hg] at hm
  linarith

theorem pair_mass (l r : ℝ) : (∫ p in l..r, (l+r-2*p)^2) = (r-l)^3/3 := by
  let F := fun p : ℝ => -((l+r-2*p)^3)/6
  have hd (p : ℝ) : HasDerivAt F ((l+r-2*p)^2) p := by
    unfold F
    convert (((((hasDerivAt_id' p).const_mul 2).const_sub (l+r)).pow 3).neg.div_const 6) using 1
    norm_num
    ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun p _ => hd p)
    (Continuous.intervalIntegrable (by fun_prop) _ _)]
  unfold F
  ring

theorem tau_abs {h p : ℝ} (hh : 0 < h) (hp : p ∈ Set.Icc (0:ℝ) 1) :
    |tau h p| ≤ h/2 := by
  rw [tau,abs_le]
  constructor <;> nlinarith [hp.1,hp.2]

def evenCost (h : ℝ) (F : ℝ → ℝ) (p : ℝ) := tau h p * F (tau h p)

theorem even_lower {h M : ℝ} (hh : 0 < h) (F : ℝ → ℝ) (hf : Continuous F)
    (he : ∀ x, 0 ≤ x → x ≤ h/2 → 2*x*M ≤ F x - F (-x)) :
    t h * M ≤ ∫ p in (0:ℝ)..1, evenCost h F p := by
  rw [show t h*M = M*h^2/4 * ((1-0)^3/3) by unfold t; ring,← pair_mass,
    ← intervalIntegral.integral_const_mul]
  apply symmetric_compare zero_le_one (by fun_prop) (by unfold evenCost tau; fun_prop)
  intro p hp
  have hb := tau_abs hh hp
  have hu := mul_le_mul_of_nonneg_left (he _ (abs_nonneg _) hb) (abs_nonneg (tau h p))
  rw [evenCost,evenCost,show tau h (0+1-p) = -tau h p by unfold tau; ring]
  rcases le_total 0 (tau h p) with h0|h0
  · rw [abs_of_nonneg h0] at hu
    unfold tau at hu ⊢
    linarith only [hu]
  · rw [abs_of_nonpos h0, neg_neg] at hu
    unfold tau at hu ⊢
    linarith only [hu]

def paired (h c l r : ℝ) (F : ℝ → ℝ) (p : ℝ) :=
  (tau h (l+r-p)-c*tau h p)*F (tau h (l+r-p))

theorem pair_lower {h c L l r : ℝ} (hh : 0 < h) (hc : 0 < c)
    (hl : 0 ≤ l) (hlr : l ≤ r) (hr : r ≤ 1)
    (F : ℝ → ℝ) (hf : Continuous F)
    (hm : ∀ x y, -h/2 ≤ x → x ≤ y → y ≤ h/2 → (y-x)*L ≤ F y - F x) :
    (1-c)*(∫ p in l..r, evenCost h F p) + c*L*h^2/2*((r-l)^3/3) ≤
      ∫ p in l..r, paired h c l r F p := by
  rw [← pair_mass,← intervalIntegral.integral_const_mul,← intervalIntegral.integral_const_mul,
    ← intervalIntegral.integral_add (Continuous.intervalIntegrable
      (by unfold evenCost tau; fun_prop) _ _) (Continuous.intervalIntegrable (by fun_prop) _ _)]
  apply symmetric_compare hlr (by unfold evenCost tau; fun_prop)
    (by unfold paired tau; fun_prop)
  intro p hp
  let x := tau h p
  let y := tau h (l+r-p)
  have hx : |x| ≤ h/2 := tau_abs hh ⟨by linarith [hp.1], by linarith [hp.2]⟩
  have hy : |y| ≤ h/2 := tau_abs hh ⟨by linarith [hp.2], by linarith [hp.1]⟩
  have hk : (y-x)^2*L ≤ (y-x)*(F y-F x) := by
    rw [abs_le] at hx hy
    rcases le_total x y with hxy|hxy
    · linarith only [mul_le_mul_of_nonneg_left (hm x y (by linarith) hxy hy.2)
        (sub_nonneg.mpr hxy)]
    · linarith only [mul_le_mul_of_nonneg_left (hm y x (by linarith) hxy hx.2)
        (sub_nonneg.mpr hxy)]
  rw [evenCost,evenCost,paired,paired,show l+r-(l+r-p)=p by ring]
  have hh' := mul_le_mul_of_nonneg_left hk hc.le
  unfold x y tau at hh'
  unfold tau
  linarith only [hh']

theorem piece {l r : ℝ} (hl : l ≤ r) (f g : ℝ → ℝ) (hg : Continuous g)
    (he : ∀ p ∈ Set.Ico l r, f p = g p) :
    IntervalIntegrable f volume l r ∧ (∫ p in l..r, f p) = ∫ p in l..r, g p := by
  have hae : f =ᵐ[volume.restrict (Set.Ioc l r)] g := by
    rw [Measure.restrict_congr_set Ioc_ae_eq_Icc,← Measure.restrict_congr_set Ico_ae_eq_Icc]
    filter_upwards [ae_restrict_mem measurableSet_Ico] with p hp using he p hp
  rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hl,intervalIntegral.integral_of_le hl,
    intervalIntegral.integral_of_le hl]
  exact ⟨(hg.integrableOn_Icc.mono_set Set.Ioc_subset_Icc_self).congr hae.symm,integral_congr_ae hae⟩

theorem cov_lower {h b a c M L : ℝ} (hh : 0 < h) (hc : 0 < c) (hc' : c < 1)
    (F : ℝ → ℝ) (hf : Continuous F)
    (he : ∀ x, 0 ≤ x → x ≤ h/2 → 2*x*M ≤ F x - F (-x))
    (hm : ∀ x y, -h/2 ≤ x → x ≤ y → y ≤ h/2 → (y-x)*L ≤ F y - F x) (hl : 0 ≤ L) :
    t h*((1-c)*M + c/2*L) ≤ ∫ p in (0:ℝ)..1,
      (epsilon h b p a - c*tau h p) * F (epsilon h b p a) := by
  let r := 1-Int.fract (b*a/h)
  have hr : 0 ≤ r := by unfold r; linarith [Int.fract_lt_one (b*a/h)]
  have hr' : r ≤ 1 := by unfold r; linarith [Int.fract_nonneg (b*a/h)]
  let f := fun p => (epsilon h b p a - c*tau h p) * F (epsilon h b p a)
  have hs (p : ℝ) : Int.fract (b*a/h+p) = Int.fract (1-r+p) := by
    rw [show b*a/h+p = (1-r+p)+(⌊b*a/h⌋:ℝ) by
      unfold r; linarith only [Int.fract_add_floor (b*a/h)],Int.fract_add_intCast]
  have h0 := piece hr f (paired h c 0 r F) (by unfold paired tau; fun_prop) (by
    intro p hp
    have hx : epsilon h b p a = tau h (0+r-p) := by
      rw [epsilon_eq hh,hs,Int.fract_eq_self.mpr ⟨by linarith [hp.1],by linarith [hp.2]⟩,
        show 1-(1-r+p)=0+r-p by ring]
    unfold f paired; rw [hx])
  have h1 := piece hr' f (paired h c r 1 F) (by unfold paired tau; fun_prop) (by
    intro p hp
    have hx : epsilon h b p a = tau h (r+1-p) := by
      rw [epsilon_eq hh,hs,← Int.fract_sub_one,Int.fract_eq_self.mpr
        ⟨by linarith [hp.1],by linarith [hp.2]⟩,show 1-(1-r+p-1)=r+1-p by ring]
    unfold f paired; rw [hx])
  have hA := pair_lower hh hc le_rfl hr hr' F hf hm
  have hB := pair_lower hh hc hr hr' le_rfl F hf hm
  have hG : Continuous (evenCost h F) := by unfold evenCost tau; fun_prop
  have hs' := intervalIntegral.integral_add_adjacent_intervals (μ := volume)
    (hG.intervalIntegrable 0 r) (hG.intervalIntegrable r 1)
  have hz := mul_le_mul_of_nonneg_left (even_lower hh F hf he) (sub_nonneg.mpr hc'.le)
  rw [← hs',mul_add] at hz
  have hw : 1/4 ≤ (r-0)^3 + (1-r)^3 := by nlinarith only [sq_nonneg (r-1/2)]
  have hw' := mul_le_mul_of_nonneg_left hw (by positivity : 0 ≤ c*L*h^2)
  rw [← intervalIntegral.integral_add_adjacent_intervals h0.1 h1.1,h0.2,h1.2]
  unfold t at hz ⊢
  linarith only [hz,hA,hB,hw']
end
end Four.Post
