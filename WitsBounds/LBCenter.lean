module

public import WitsBounds.LBGap

@[expose] public section

/- AI-assisted. Every low offer has a nearby critical point. Restricting
   the possible centers to a bounded interval gives a finite menu. -/
namespace Four.Price
open Real MeasureTheory Post Set
noncomputable section
set_option maxHeartbeats 1400000
variable {g : ℝ → ℝ}
def critical (g : ℝ → ℝ) (a : ℝ) := R0 g a < cap ∧ R1 g a = 0
theorem locate (hg : Safe g) {u : ℝ} (hu : R0 g u < cap) :
    ∃ a, critical g a ∧ |u-a| < 66/100 := by
  have hc : Continuous (R0 g) := continuous_iff_continuousAt.mpr fun a =>
    (first_jet hg a).continuousAt
  have h0 : u ∈ Icc (u-13/10) (u+13/10) := by constructor <;> linarith
  obtain ⟨a,ha,hmin⟩ := isCompact_Icc.exists_isMinOn ⟨_,h0⟩ hc.continuousOn
  have he : R0 g a < cap := lt_of_le_of_lt (hmin h0) hu
  have hd : |u-a| < 13/10 := by
    by_contra! hd
    have hi := excluded hg he hu hd
    rw [lt_abs] at hi
    rcases hi with hi|hi <;> linarith [ha.1,ha.2]
  have hs : Icc (u-13/10) (u+13/10) ∈ nhds a := by
    rw [abs_lt] at hd
    exact Icc_mem_nhds (by linarith) (by linarith)
  have hp := (hmin.isLocalMin hs).hasDerivAt_eq_zero (first_jet hg a)
  exact ⟨a,⟨he,hp⟩,near (smooth hg) hd.le he hu hp⟩
theorem apart (hg : Safe g) {a b : ℝ} (ha : critical g a) (hb : critical g b)
    (hn : a ≠ b) : 89/20 < |b-a| :=
  excluded hg ha.1 hb.1 (gap_near (smooth hg) hn ha.1 hb.1 ha.2 hb.2).le
def centers (g : ℝ → ℝ) := {a : ℝ | critical g a ∧ |a| < 2927/100}
theorem finite_centers (hg : Safe g) : (centers g).Finite := by
  apply Set.Finite.of_finite_image (f := fun a : ℝ => ⌊a⌋)
  · apply (Set.finite_Icc (-30 : ℤ) 30).subset
    rintro _ ⟨a,ha,rfl⟩
    have hs := abs_lt.mp ha.2
    constructor
    · exact Int.le_floor.mpr (by push_cast; linarith)
    · exact Int.floor_le_floor (show a ≤ (30:ℤ) by push_cast; linarith) |>.trans (by simp)
  · intro a ha b hb he
    change ⌊a⌋ = ⌊b⌋ at he
    by_contra hn
    have hx := apart hg ha.1 hb.1 hn
    have h1 := Int.floor_le a
    have h2 := Int.lt_floor_add_one a
    rw [he] at h1 h2
    rw [lt_abs] at hx
    rcases hx with hx|hx <;> linarith [Int.floor_le b,Int.lt_floor_add_one b]
end
end Four.Price
