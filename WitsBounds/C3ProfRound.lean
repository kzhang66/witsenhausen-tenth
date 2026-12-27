module

public import WitsBounds.C3ProfThreshold

@[expose] public section

/- AI-assisted. The movement correction and the smaller rounded mass. -/
namespace ContactsV3.Hats
open MeasureTheory ContactsV3.Anchor TiltedRisk
noncomputable section
set_option maxHeartbeats 2100000

def move (a x : ℝ) := lobe (x-a) (u a)
def mult (a x : ℝ) := rho (x-a) (u a)
def reduced (a x : ℝ) := rhoDown (x-a) (u a)

theorem profile_eq (g : ℝ → ℝ) (a x : ℝ) :
    Prof.profile g a x = move a x + mult a x * Prof.riskW g a := by
  unfold Prof.profile move mult lobe rho K Four.Price.K alpha Prof.alpha ell Prof.ell
  ring

theorem step_site (i : ℕ) : site (i+1) = site i+1/100 := by
  unfold site;push_cast;ring

theorem u_affine (i : ℕ) {t : ℝ} (ht : 0 ≤ t) (hu : t ≤ 1) :
    (1-t)*u (site i)+t*u (site (i+1)) = u (site i+t/100) := by
  rw [step_site]
  have he : site i ≤ site i+t/100 := by linarith
  have he' : site i+t/100 ≤ site i+1/100 := by linarith
  have lo {a : ℝ} (h : a ≤ -10) : u a = 15/100*(-10) := by
    unfold u;rw [max_eq_left ((min_le_right _ _).trans h)]
  have hi {a : ℝ} (h : 10 ≤ a) : u a = 15/100*10 := by
    unfold u;rw [min_eq_left h,max_eq_right (by norm_num)]
  have md {a : ℝ} (h : -10 ≤ a) (h' : a ≤ 10) : u a = 15/100*a := by
    unfold u;rw [min_eq_right h',max_eq_right h]
  by_cases h : i < 2000
  · have h' : site i+1/100 ≤ -10 := by
      have : (i:ℝ) ≤ 1999 := by exact_mod_cast (show i ≤ 1999 by omega)
      unfold site; linarith
    rw [lo (he.trans (he'.trans h')),lo h',lo (he'.trans h')]
    ring
  by_cases k : 4000 ≤ i
  · have h' : 10 ≤ site i := by
      have : (4000:ℝ) ≤ i := by exact_mod_cast k
      unfold site; linarith
    rw [hi h',hi ((h'.trans he).trans he'),hi (h'.trans he)]
    ring
  have l : -10 ≤ site i := by
    have : (2000:ℝ) ≤ i := by exact_mod_cast (show 2000 ≤ i by omega)
    unfold site; linarith
  have m : site i+1/100 ≤ 10 := by
    have : (i:ℝ) ≤ 3999 := by exact_mod_cast (show i ≤ 3999 by omega)
    unfold site; linarith
  rw [md l (he.trans (he'.trans m)),md ((l.trans he).trans he') m,md (l.trans he) (he'.trans m)]
  ring

theorem move_mean (x : ℝ) {a : ℝ} (ha : |a| < 30) :
    (∫ p in (0:ℝ)..1, move (site (idx a p)) x) ≤ move a x+1/4000000 := by
  rw [(idx_integral (fun i => move (site i) x) ha).2]
  let t := a*100+3000-idx a 0
  let i := idx a 0
  obtain ⟨hl,hh⟩ := idx_floor ha (Set.left_mem_Icc.mpr zero_le_one)
  have ht : 0 ≤ t := by unfold t; linarith
  have hu : t ≤ 1 := by unfold t; linarith
  have h1 : site i+t/100 = a := by unfold site t i;ring
  have h2 : (1-t)*(x-site i)+t*(x-site (i+1)) = x-a := by
    rw [step_site];linarith only [h1]
  have h3 := common_rounding (x-site i) (u (site i)) (x-site (i+1)) (u (site (i+1))) t ht hu
  rw [h2,u_affine i ht hu,h1] at h3
  rw [show K*(x-site i-(x-site (i+1)))^2 = 1/1000000 by rw [step_site]; unfold K; ring] at h3
  exact h3.trans (by norm_num [move])

theorem clip_lip {a b : ℝ} (h : a ≤ b) : u b-u a ≤ b-a := by
  have hp : min 10 b-min 10 a ≤ b-a := by
    rcases le_total a 10 with h1|h1
    · rw [min_eq_right h1];linarith only [min_le_right (10:ℝ) b]
    · rw [min_eq_left h1,min_eq_left (h1.trans h)];linarith
  have hq : max (-10) (min 10 b)-max (-10) (min 10 a) ≤ b-a := by
    rcases le_total (min 10 b) (-10) with h1|h1
    · rw [max_eq_left h1]; linarith [le_max_left (-10:ℝ) (min 10 a)]
    · rw [max_eq_right h1];linarith [le_max_right (-10:ℝ) (min 10 a)]
  unfold u
  linarith only [hq,h]

theorem reduced_le (x : ℝ) {a p : ℝ} (ha : |a| < 30) (hp : p ∈ Set.Icc (0:ℝ) 1) :
    reduced (site (idx a p)) x ≤ mult a x := by
  obtain ⟨hl,hu⟩ := idx_floor ha hp
  have hd : |site (idx a p)-a| ≤ 1/100 := by
    unfold site;rw [abs_le];constructor <;> linarith [hp.1,hp.2]
  apply rounded_multiplier
  rw [abs_le] at hd ⊢
  rcases le_total a (site (idx a p)) with h|h <;>
    constructor <;> linarith [clip_lip h,monotone_u h]

theorem reduced_nn (a x : ℝ) : 0 ≤ reduced a x := by unfold reduced rhoDown; positivity

end
end ContactsV3.Hats
