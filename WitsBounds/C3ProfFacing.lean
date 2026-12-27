module

public import WitsBounds.C3ProfMixed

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
theorem facing_eq (g : ℝ → ℝ) {a b : ℝ} (hr : 445/100 ≤ b-a) (x y s : ℝ) :
    facing g a b x y s =
      atGap (b-a) (b-a) s x y ((g ((a+b)/2+s)-a)/(b-a)) := by
  let z := (a+b)/2+s
  let u := (g z-a)/(b-a)
  have h0 : b-a ≠ 0 := by linarith
  have h1 : (g z-a)^2=(b-a)^2*u^2 := by unfold u; field_simp
  have h2 : (g z-b)^2=(b-a)^2*(1-u)^2 := by unfold u; field_simp <;> ring
  have h3 : (Ici a).indicator (raw g a) z =
      noise ((b-a)/2+s)*toward ((b-a)/2+s)*((b-a)^2*u^2) := by
    rw [show (b-a)/2+s = z-a by unfold z; ring,← h1]
    unfold toward raw
    simp only [indicator,mem_Ici,sub_nonneg]
    split <;> simp
  have h4 : (Iic b).indicator (raw g b) z =
      noise ((b-a)/2 + -s)*toward ((b-a)/2 + -s)*((b-a)^2*(1-u)^2) := by
    rw [show (b-a)/2 + -s = -(z-b) by unfold z; ring,← h2]
    unfold toward raw
    simp only [indicator,mem_Iic,neg_nonneg,sub_nonpos]
    split
    · simp only [weight,noise,abs_neg,neg_sq]
    · simp
  change x*(Ici a).indicator (raw g a) z+y*(Iic b).indicator (raw g b) z =
    atGap (b-a) (b-a) s x y u
  rw [h3,h4]
  unfold atGap frozen scaled
  ring

theorem reflected (v r s x y u : ℝ) :
    atGap v r (-s) x y u = atGap v r s y x (1-u) := by
  unfold atGap frozen
  rw [neg_neg,sub_sub_cancel,add_comm]

theorem lin_int (C S L : ℝ) :
    (∫ s in L..L+1/400, C+S*((s-L)*400-1/2)) = C/400 := by
  let F := fun s => C*s+S*(200*(s-L)^2-s/2)
  have hd (s : ℝ) : HasDerivAt F (C+S*((s-L)*400-1/2)) s := by
    convert ((hasDerivAt_id' s).const_mul C).add
      ((((((hasDerivAt_id' s).sub_const L).pow 2).const_mul 200).sub
        ((hasDerivAt_id' s).div_const 2)).const_mul S) using 1
    norm_num; ring_nf; simp
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun s _ => hd s)
    (Continuous.intervalIntegrable (by fun_prop) _ _)]
  unfold F
  ring

theorem integral_plane (i : ℕ) (C S : ℝ) {F : ℝ → ℝ} (hi : Integrable F)
    (h : ∀ z, 0 ≤ z → z ≤ 1 → C+S*(z-1/2) ≤ F (pixel i z)) :
    C/400 ≤ ∫ s in (pixel i 0)..(pixel (i+1) 0), F s := by
  rw [show pixel (i+1) 0 = pixel i 0+1/400 by unfold pixel; push_cast; ring,
    ← lin_int C S (pixel i 0)]
  apply intervalIntegral.integral_mono_on (by linarith) (Continuous.intervalIntegrable (by fun_prop) _ _)
    hi.intervalIntegrable
  intro s hs
  have hx := h ((s-pixel i 0)*400) (by linarith [hs.1]) (by linarith [hs.2])
  rwa [show pixel i ((s-pixel i 0)*400)=s by unfold pixel; ring] at hx

def both (g : ℝ → ℝ) (a b x y s : ℝ) :=
  facing g a b x y s+facing g a b x y (-s)

theorem both_int {g : ℝ → ℝ} (hg : Safe g) (a b x y : ℝ) : Integrable (both g a b x y) :=
  (facing_int hg a b x y).add (facing_int hg a b x y).comp_neg

theorem both_le {g : ℝ → ℝ} (hg : Safe g) {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (a b : ℝ) :
    (∫ s in (-3:ℝ)..0, both g a b x y s) ≤ x*right g a+y*left g b := by
  have hf := facing_int hg a b x y
  unfold both
  rw [intervalIntegral.integral_add hf.intervalIntegrable hf.comp_neg.intervalIntegrable,
    intervalIntegral.integral_comp_neg,neg_zero,neg_neg,
    intervalIntegral.integral_add_adjacent_intervals hf.intervalIntegrable hf.intervalIntegrable,
    intervalIntegral.integral_of_le (by norm_num),← facing_total hg]
  exact setIntegral_le_integral hf (Filter.Eventually.of_forall (facing_nn g _ _ hx hy))

def paired (d i : ℕ) (x y : ℝ) := item d i x y + item d i y x

theorem reflected_cell {g : ℝ → ℝ} (hg : Safe g) {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    {a b t : ℝ} (hr : 445/100 ≤ b-a) (ht : 0 ≤ t) (ht' : t ≤ 1) {d : ℕ}
    (he : b-a = (d:ℝ)/100+t/100) {i : ℕ} (hi : i < 1200) :
    blend d i t (paired d i x y) (paired (d+1) i x y) / 400 ≤
      ∫ s in (pixel i 0)..(pixel (i+1) 0), both g a b x y s := by
  obtain ⟨S,hS⟩ := blended hi hx hy hr ht ht' he
  obtain ⟨T,hT⟩ := blended hi hy hx hr ht ht' he
  apply integral_plane i _ (S+T) (both_int hg a b x y)
  intro z hz hz'
  unfold both
  rw [facing_eq g hr,facing_eq g hr,reflected]
  apply le_trans _ (add_le_add (hS z hz hz' _) (hT z hz hz' _))
  unfold paired blend
  exact le_of_eq (by ring)
end
end ContactsV3.Hats
