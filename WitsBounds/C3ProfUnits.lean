module

public import WitsBounds.C3ProfMass

@[expose] public section

/- AI-assisted. Full-grid total in units of 10^-12. -/
namespace ContactsV3.Hats
open Four
noncomputable section
set_option maxRecDepth 32768
set_option maxHeartbeats 50000000

theorem units_sum : sumN units 6001 = 999999427198 := by decide +kernel

theorem mass_sum : ∑ s ∈ sites, mass s = 999999427198 := by
  have h := sumN_cast units 6001 1
  rw [units_sum] at h
  simp only [div_one] at h
  unfold mass sites
  rw [← h]
  norm_num

end
end ContactsV3.Hats
