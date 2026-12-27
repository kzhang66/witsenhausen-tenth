module

public import WitsBounds.ProfDefs
public import WitsBounds.LBExpected

@[expose] public section

/- AI-assisted. Clipped receiver and weighted risk at a center. -/
namespace Four.Price
open MeasureTheory
noncomputable section
def clip (g : ℝ → ℝ) (y : ℝ) := max (-31) (min 31 (g y))
def W (g : ℝ → ℝ) (a : ℝ) :=
  ∫ y, noise (y-a) * Profile.weight (y-a) * (g y-a)^2
def Safe (g : ℝ → ℝ) := Measurable g ∧ ∀ y, |g y| ≤ 31
theorem safe_clip {g : ℝ → ℝ} (hg : Measurable g) : Safe (clip g) := by
  constructor
  · unfold clip; fun_prop
  · intro y
    exact abs_le.mpr ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩
end
end Four.Price
