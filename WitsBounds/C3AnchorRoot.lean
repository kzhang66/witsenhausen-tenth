module

public import WitsBounds.C3AnchorOde

@[expose] public section

/- AI-assisted. A first zero of the perturbed derivative lies within 0.066. -/
namespace ContactsV3.Anchor
open Real Set Four Four.Price
noncomputable section
set_option maxHeartbeats 1600000

def u (a : ℝ) := 15/100 * max (-10) (min 10 a)

theorem continuous_u : Continuous u :=
  continuous_const.mul (continuous_const.max (continuous_const.min continuous_id))

theorem monotone_u : Monotone u := by
  intro a b h
  exact mul_le_mul_of_nonneg_left (max_le_max le_rfl (min_le_min le_rfl h)) (by norm_num)

theorem abs_u (a : ℝ) : |u a| ≤ 3/2 := by
  have h : max (-10:ℝ) (min 10 a) ≤ 10 := max_le (by norm_num) (min_le_left _ _)
  rw [abs_le]
  unfold u
  constructor <;> linarith [le_max_left (-10:ℝ) (min 10 a)]

theorem u_zero : u 0 = 0 := by norm_num [u]

variable {f p q : ℝ → ℝ}
theorem move_left (h : Smooth f p q) (T : ℝ → ℝ) (ht : Continuous T)
    (hb : ∀ x, T x ≤ 3/100) {b : ℝ} (he : 0 ≤ T b)
    (hp : p b = 0) (hf : f b < cap) :
    ∃ a, |a-b| ≤ 66/1000 ∧ f a < 182/1000 ∧ p a + T a = 0 := by
  let l := b-66/1000
  let F := fun t => p t + T t
  have hc : Continuous p := continuous_iff_continuousAt.mpr fun t => (h.second t).continuousAt
  have hc' : Continuous f := continuous_iff_continuousAt.mpr fun t => (h.first t).continuousAt
  have hF : Continuous F := hc.add ht
  have hFb : 0 ≤ F b := by simpa only [F,hp,zero_add] using he
  have hl : l < b := by unfold l; linarith
  have low {x : ℝ} (hx : x ∈ Icc l b) (hs : ∀ y ∈ Icc x b, 0 ≤ F y) :
      f x < 182/1000 := by
    unfold cap at hf
    rcases lt_or_eq_of_le hx.2 with hxb|rfl
    · obtain ⟨t,ht',htp⟩ := exists_hasDerivAt_eq_slope f p hxb hc'.continuousOn
        (fun t _ => h.first t)
      have hz := hs t (Ioo_subset_Icc_self ht')
      unfold F at hz
      rw [eq_div_iff (sub_pos.mpr hxb).ne'] at htp
      have hg : -3/100 ≤ p t := by linarith [hb t]
      have hd : b-x ≤ 66/1000 := by unfold l at hx; linarith [hx.1]
      linarith only [hf,htp,hd,mul_le_mul_of_nonneg_right hg (sub_nonneg.mpr hxb.le)]
    · linarith
  have hz : (Icc l b ∩ {x | F x = 0}).Nonempty := by
    by_contra hem
    have hs (x : ℝ) (hx : x ∈ Icc l b) : 0 ≤ F x := by
      by_contra! hn
      obtain ⟨t,ht',htz⟩ := intermediate_value_Icc hx.2 hF.continuousOn
        (show (0:ℝ) ∈ Icc (F x) (F b) from ⟨hn.le,hFb⟩)
      exact hem ⟨t,⟨hx.1.trans ht'.1,ht'.2⟩,htz⟩
    obtain ⟨t,ht',htq⟩ := exists_hasDerivAt_eq_slope p q hl hc.continuousOn
      (fun t _ => h.second t)
    have hh := low (Ioo_subset_Icc_self ht') (fun y hy => hs y ⟨ht'.1.le.trans hy.1,hy.2⟩)
    have hq := h.force t
    unfold c at hq
    have hhq : 46/100 < q t := by linarith only [hh,hq]
    have hsl := hs l (left_mem_Icc.mpr hl.le)
    unfold F at hsl
    rw [hp,show b-l = 66/1000 by unfold l; ring] at htq
    linarith only [hsl,hb l,htq,hhq]
  obtain ⟨a,⟨ha,hzero⟩,hmax⟩ :=
    (isCompact_Icc.inter_right (isClosed_eq hF continuous_const)).exists_isMaxOn hz
      continuous_id.continuousOn
  have hs (x : ℝ) (hx : x ∈ Icc a b) : 0 ≤ F x := by
    by_contra! hn
    obtain ⟨t,ht',htz⟩ := intermediate_value_Icc hx.2 hF.continuousOn
      (show (0:ℝ) ∈ Icc (F x) (F b) from ⟨hn.le,hFb⟩)
    have htmax : t ≤ a := hmax (show t ∈ Icc l b ∩ {z | F z = 0} from
      ⟨⟨(ha.1.trans hx.1).trans ht'.1,ht'.2⟩,htz⟩)
    have heq := le_antisymm (ht'.1.trans htmax) hx.1
    exact hn.ne (heq ▸ (show F a = 0 from hzero))
  refine ⟨a,?_,low ha hs,hzero⟩
  unfold l at ha
  rw [abs_le]
  constructor <;> linarith [ha.1,ha.2]

def Tilted (g : ℝ → ℝ) (a : ℝ) : Prop :=
  R0 g a < 182/1000 ∧ R1 g a = -2*K*u a

theorem recenter {g : ℝ → ℝ} (hg : Safe g) {b : ℝ} (hb : critical g b) :
    ∃ a, |a-b| ≤ 66/1000 ∧ Tilted g a := by
  rcases le_total 0 b with h|h
  · obtain ⟨a,ha,hf,hp⟩ := move_left (smooth hg) (fun x => 2*K*u x)
      (continuous_const.mul continuous_u)
      (fun x => by unfold K; linarith [(abs_le.mp (abs_u x)).2])
      (b := b) (by unfold K; linarith [u_zero,monotone_u h]) hb.2 hb.1
    exact ⟨a,ha,hf,by linarith⟩
  · obtain ⟨a,ha,hf,hp⟩ := move_left (mirrored (smooth hg)) (fun x => -(2*K*u (-x)))
      (continuous_const.mul (continuous_u.comp continuous_id.neg)).neg
      (fun x => by unfold K; linarith [(abs_le.mp (abs_u (-x))).1])
      (b := -b) (by simp only [neg_neg]; unfold K; linarith [u_zero,monotone_u h])
      (by simp only [neg_neg,hb.2,neg_zero]) (by simpa only [neg_neg] using hb.1)
    exact ⟨-a,by rwa [show -a-b = -(a - -b) by ring,abs_neg],hf,by linarith⟩

end
end ContactsV3.Anchor
