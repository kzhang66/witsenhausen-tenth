module

public import WitsBounds.PricePair

@[expose] public section

/- AI-assisted. Kernel-generated k=0.1 density and hat-integral lower weights. -/
namespace Four.Price
noncomputable section
set_option maxRecDepth 16384
set_option maxHeartbeats 16000000

def pdf (j : ℕ) := (39894228040143267 * negVal (j^2) 80000 * 10^16) / (10^17 * scale)
def radius (s : ℕ) := s - 1500 + (1500 - s)
def hat (s : ℕ) := (eval5 (radius s) 50 * 749999 * 10^12) / (50*750000*scale)
def units (s : ℕ) : ℕ := if 250 ≤ s ∧ s ≤ 2750 then hat s else 0
def mass (s : ℕ) : ℝ := units s

theorem pdf_le (j : ℕ) : (pdf j : ℝ)/10^16 ≤ phi0 * Real.exp (-((j:ℝ)/200)^2/2) := by
  have hp := posS
  have h := negVal_le (j^2) 80000 (by decide)
  push_cast at h
  rw [show -((j:ℝ)/200)^2/2 = -(j:ℝ)^2/80000 by ring]
  refine le_trans ?_ (mul_le_mul norm_const h (by positivity) (le_trans (by norm_num) norm_const))
  unfold pdf
  refine le_trans (div_le_div_of_nonneg_right Nat.cast_div_le (by norm_num)) ?_
  push_cast
  exact le_of_eq (by ring)

theorem hat_le (s : ℕ) :
    (hat s : ℝ)/10^12 ≤ density5 (((s:ℝ)-1500)/50) / 50 * (1 - (1/50)^2/300) := by
  have hp := posS
  have h := eval5_le (radius s) 50 (by decide)
  have he : density5 ((radius s : ℝ)/50) = density5 (((s:ℝ)-1500)/50) := by
    unfold density5 radius
    rcases le_total s 1500 with hs|hs
    · rw [Nat.sub_eq_zero_of_le hs, zero_add, Nat.cast_sub hs]
      push_cast
      rw [show ((1500-(s:ℝ))/50)^2 = (((s:ℝ)-1500)/50)^2 by ring]
    · rw [Nat.sub_eq_zero_of_le hs, add_zero, Nat.cast_sub hs]
      push_cast
      rfl
  push_cast at h
  rw [← he]
  refine le_trans ?_ (mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_right h
    (by norm_num : (0:ℝ) ≤ 50)) (by norm_num))
  unfold hat
  refine le_trans (div_le_div_of_nonneg_right Nat.cast_div_le (by norm_num)) ?_
  push_cast
  exact le_of_eq (by ring)

theorem mass_nonneg (s : ℕ) : 0 ≤ mass s := Nat.cast_nonneg _

theorem units_le (s : ℕ) :
    mass s / 10^12 ≤ density5 (((s:ℝ)-1500)/50) / 50 * (1 - (1/50)^2/300) := by
  unfold mass units
  split
  · exact hat_le s
  · exact le_trans (div_le_div_of_nonneg_right (Nat.cast_le.mpr (Nat.zero_le _)) (by norm_num)) (hat_le s)

theorem units_sum : sumN units 3001 = 999998098035 := by decide +kernel

theorem mass_sum : ∑ s ∈ sites, mass s = 999998098035 := by
  have h := sumN_cast units 3001 1
  rw [units_sum] at h
  simp only [div_one] at h
  unfold mass sites
  rw [← h]
  norm_num

theorem central_mass {c : Certificate} {charge : Node → Node → ℝ} {xs : List Node}
    (hv : Valid c charge xs) (hu : ∀ s ∈ sites, total xs s ≤ c.u s) (hm : c.u = mass)
    (hl : -127781076144050000000 ≤ c.floor) :
    5221658150225 / (10:ℝ)^14 ≤ gross c charge xs - 1/1000000 - 1/1000000 := by
  apply central hv hu _ hl
  rw [hm,mass_sum]

end
end Four.Price
