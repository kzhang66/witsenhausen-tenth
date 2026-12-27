module

public import WitsBounds.LBSmooth
public import WitsBounds.SepFinal

@[expose] public section

/- AI-assisted. Two low risks cannot occur at an intermediate separation. -/
namespace Four.Price
open Real MeasureTheory Post Set
noncomputable section
set_option maxHeartbeats 1800000
theorem two_sq (a b v u w : ℝ) (h : u*w = 1) (hv : 0 < u+w) :
    (b-a)^2/(u+w) ≤ u*(v-a)^2 + w*(v-b)^2 := by
  rw [div_le_iff₀ hv]
  linarith only [sq_nonneg (u*(v-a)+w*(v-b)), congrArg (fun s => s*(b-a)^2) h]
theorem two_point (g : ℝ → ℝ) (a b y : ℝ) :
    Profile.binary (b-a) y / 2 ≤ value g a ((a+b)/2+y) + value g b ((a+b)/2+y) := by
  let r := b-a
  let U := exp (-(r*y/2))
  let V := exp (r*y/2)
  let M := noise (r/2)*exp (-(y^2)/2)
  have hu : noise ((a+b)/2+y-a) = M*U := by
    unfold M U noise r
    rw [mul_assoc phi0, mul_assoc phi0,← exp_add,← exp_add]
    ring_nf
  have hv : noise ((a+b)/2+y-b) = M*V := by
    unfold M V noise r
    rw [mul_assoc phi0, mul_assoc phi0,← exp_add,← exp_add]
    ring_nf
  have hp : U*V = 1 := by unfold U V; rw [← exp_add,neg_add_cancel,exp_zero]
  have he : Profile.binary (b-a) y/2 = M*((b-a)^2/(U+V)) := by
    unfold Profile.binary M U V r
    rw [cosh_eq,add_comm (exp _),div_div_eq_mul_div,div_right_comm]
    ring
  rw [he,value,value,hu,hv]
  have ht := two_sq a b (g ((a+b)/2+y)) U V hp (by unfold U V; positivity)
  have hm : 0 ≤ M := mul_nonneg (noise_pos _).le (exp_pos _).le
  linarith only [mul_le_mul_of_nonneg_left ht hm]
variable {g : ℝ → ℝ}
theorem binary_bound (hg : Safe g) (a b : ℝ) :
    (∫ y in Ioi (0:ℝ), Profile.binary (b-a) y) ≤ R0 g a + R0 g b := by
  let F := fun y => value g a y + value g b y
  let H := fun y => F ((a+b)/2+y)
  have hi : Integrable F := (val_int hg a).add (val_int hg b)
  have hj : Integrable H := hi.comp_add_left _
  have he : R0 g a + R0 g b = ∫ y in Ioi (0:ℝ), H y+H (-y) := by
    rw [integral_add hj.integrableOn hj.comp_neg.integrableOn,integral_comp_neg_Ioi,neg_zero,
      ← compl_Ioi,integral_add_compl measurableSet_Ioi hj]
    unfold H
    rw [integral_add_left_eq_self]
    exact (integral_add (val_int hg a) (val_int hg b)).symm
  rw [he]
  apply integral_mono (Profile.binary_integrable _).integrableOn (hj.add hj.comp_neg).integrableOn
  intro y
  change Profile.binary (b-a) y ≤ H y + H (-y)
  have h₁ : Profile.binary (b-a) y / 2 ≤ H y := two_point g a b y
  have h₂ : Profile.binary (b-a) (-y) / 2 ≤ H (-y) := two_point g a b (-y)
  rw [show Profile.binary (b-a) (-y) = Profile.binary (b-a) y by
    unfold Profile.binary; rw [neg_sq,mul_neg,neg_div (2:ℝ) ((b-a)*y),cosh_neg]] at h₂
  exact (add_halves _).symm.le.trans (add_le_add h₁ h₂)
theorem excluded (hg : Safe g) {a b : ℝ} (ha : R0 g a < cap) (hb : R0 g b < cap)
    (h : 13/10 ≤ |b-a|) : 89/20 < |b-a| := by
  by_contra! hd
  have he := Profile.separated h hd
  unfold cap at ha hb
  rcases le_total a b with hl|hl
  · rw [abs_of_nonneg (sub_nonneg.mpr hl)] at he
    linarith only [ha,hb,he,binary_bound hg a b]
  · rw [abs_sub_comm,abs_of_nonneg (sub_nonneg.mpr hl)] at he
    linarith only [ha,hb,he,binary_bound hg b a]
end
end Four.Price
