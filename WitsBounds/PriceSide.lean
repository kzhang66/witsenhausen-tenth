module

public import WitsBounds.PriceBinary

@[expose] public section

/- AI-assisted. Physical units of the integer cell and row lower bounds. -/
namespace Four.Price.Binary
noncomputable section
set_option maxHeartbeats 800000
set_option maxRecDepth 4096

def endpoint (q : ℕ) : ℝ := phi0 * Real.exp (-((q:ℝ)/200)^2/2)

theorem side_floor (q : ℕ) (hq : 2 ≤ q) :
    (side q : ℝ) / (10:ℝ)^16 ≤
      2 * harm ((pdf q : ℝ)/10^16) ((pdf (q+1) : ℝ)/10^16) * wt (q-2) / 1000 := by
  unfold side
  rw [if_neg (not_lt.mpr hq)]
  refine le_trans (div_le_div_of_nonneg_right Nat.cast_div_le (by norm_num)) ?_
  push_cast
  unfold harm
  rw [← add_div, div_mul_div_comm, div_div_div_comm, ← div_div _ ((pdf q : ℝ) + ↑(pdf (q+1))) 1000]
  exact le_of_eq (by ring)

theorem harm_mono {x y a b : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (ha : x ≤ a) (hb : y ≤ b) :
    harm x y ≤ harm a b := by
  have h := harm_le x y (a/(a+b)) hx hy
  refine h.trans ?_
  rw [← harm_eq a b (hx.trans ha) (hy.trans hb)]
  exact add_le_add (mul_le_mul_of_nonneg_right ha (sq_nonneg _))
    (mul_le_mul_of_nonneg_right hb (sq_nonneg _))

theorem side_bound (q : ℕ) (hq : 2 ≤ q) :
    (side q : ℝ) / (10:ℝ)^16 ≤
      2 * harm (endpoint q) (endpoint (q+1)) * wt (q-2) / 1000 := by
  refine (side_floor q hq).trans ?_
  exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left (harm_mono (by positivity) (by positivity)
      (pdf_le q) (pdf_le (q+1))) (by norm_num)) (Nat.cast_nonneg _)) (by norm_num)

theorem exact_units (d : ℕ) (x y : ℝ) :
    exact d x y / 10^9 =
      ((d:ℝ)/50)^2 * (1-2/50^2) * (form (cells d 600) x y / 10^16) / 200 := by
  unfold exact num den
  push_cast
  ring

end
end Four.Price.Binary
