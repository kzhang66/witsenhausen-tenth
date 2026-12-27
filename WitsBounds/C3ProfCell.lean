module

public import WitsBounds.C3ProfRatio

@[expose] public section

/- AI-assisted. Dithered contact profile with a mass-dependent tilt. -/
namespace ContactsV3.Prof
open Real Set MeasureTheory Four
open Four.Profile (S tilt normal_top s_pos exp_top ceil_cast exp_rest trapezoid exp_change far_normal)
noncomputable section
set_option maxHeartbeats 5500000
set_option maxRecDepth 16384
variable {r : ℕ}

def bot (a b j r : ℕ) (s : Bool) : ℝ :=
  (D a b j r s:ℝ) / (100000*(b:ℝ)^2*T b j s)

theorem bot_bound {a b j : ℕ} {s : Bool} {d z : ℝ}
    (hd : 0 < d) (hb : d ≤ (b:ℝ)/2000)
    (hw : 1-weight z = (W j:ℝ)/1000)
    (hl : (lo a b j s:ℝ)/4000 ≤ |z-d/2|)
    (hh : 0 < D a b j r s) :
    0 < bot a b j r s ∧ bot a b j r s ≤ (1-weight z)/d^2 +
      (z-d/2)^2/(2+(b:ℝ)*neg b j s/8000000) - 1/2 - (r:ℝ)/100*weight z := by
  have hb' : (0:ℝ) < b := by linarith
  have hh' : (0:ℝ) < D a b j r s := by exact_mod_cast hh
  have ht : (0:ℝ) < T b j s := by unfold T;positivity
  refine ⟨by unfold bot; positivity,?_⟩
  have hd2 : d^2 ≤ ((b:ℝ)/2000)^2 := pow_le_pow_left₀ hd.le hb 2
  have hl2 := pow_le_pow_left₀ (by positivity) hl 2
  rw [sq_abs] at hl2
  rw [hw]
  have hd' := div_le_div_of_nonneg_left (show 0 ≤ (W j:ℝ)/1000 by positivity)
    (by positivity) hd2
  have hx := div_le_div_of_nonneg_right hl2
    (show 0 ≤ 2+(b:ℝ)*neg b j s/8000000 by positivity)
  apply le_trans _ (sub_le_sub_right (sub_le_sub_right (add_le_add hd' hx) (1/2)) _)
  have he : (50000+r*(1000-W j))*b^2*T b j s ≤ 50000*(8000*W j*T b j s + (lo a b j s)^2*b^2) := by
    unfold D at hh;omega
  apply le_of_eq
  unfold bot D
  have hW : W j ≤ 1000 := by unfold W; split_ifs <;> decide
  rw [Nat.cast_sub he]
  simp only [Nat.cast_mul,Nat.cast_add]
  rw [Nat.cast_sub hW,show weight z = 1-(W j:ℝ)/1000 by linarith only [hw]]
  unfold T
  push_cast
  field_simp
  try ring

theorem cost_bound {a b j : ℕ} {s : Bool} (hb : (0:ℝ) < b)
    (hh : 0 < D a b j r s) :
    (tiny j:ℝ)/S * (((hi a b j s:ℝ)/4000)^2 * ((1 + (U a b j s:ℝ)/S)^2/4)^2 /
       bot a b j r s) ≤ (cost a b j r s:ℝ)/S := by
  have hs := s_pos
  have hp : 0 < b := by exact_mod_cast hb
  have ht : (0:ℝ) < T b j s := by unfold T;positivity
  have hh' : (0:ℝ) < D a b j r s := by exact_mod_cast hh
  have hq : 0 < denom a b j r s := by unfold denom S;positivity
  apply le_trans _ (div_le_div_of_nonneg_right (ceil_cast _ _ hq) hs.le)
  unfold num denom bot
  push_cast
  apply le_of_eq
  field_simp
  try ring

theorem cell_bound {a b j : ℕ} {s : Bool} {d t : ℝ}
    (hd : 0 < d) (ha : (a:ℝ)/2000 ≤ d) (hb : d ≤ (b:ℝ)/2000)
    (ht : (j:ℝ)/100 ≤ t) (ht' : t < (j+1:ℝ)/100)
    (ok : checkCell a b j r s = true) :
    let z := if s then -t else t
    0 < tilt d z-d*z-amp r d*weight z ∧ loss r d z ≤ (cost a b j r s:ℝ)/S := by
  simp only [checkCell,Bool.and_eq_true,decide_eq_true_eq] at ok
  let z := if s then -t else t
  have he : |z| = t := by
    have h0 : 0 ≤ t := le_trans (by positivity) ht
    unfold z;split <;> simp [abs_of_nonneg h0]
  have hz : (j:ℝ)/100 ≤ |z| := by rwa [he]
  have hz' : |z| < (j+1:ℝ)/100 := by rwa [he]
  obtain ⟨hlo,hhi,hneg,htop⟩ := geometry a b j s d t hd ha hb ht ht' ok.1
  have hu := U_top _ _ _ _ _ ok.1 htop
  have hh := bot_bound hd hb (weight_cell _ _ hz hz') hlo ok.2
  have h1 := le_trans (exp_change (d*(z-d/2))) (mul_le_mul_of_nonneg_left
    (div_le_div_of_nonneg_right (pow_le_pow_left₀ (by positivity) (add_le_add_right hu 1) 2)
      (show (0:ℝ) ≤ 4 by norm_num)) (abs_nonneg _))
  have h2 := pow_le_pow_left₀ (abs_nonneg _) hhi 2
  rw [sq_abs] at h2
  have hr := ratio_master hd (by positivity) hneg h1 h2 hh.1 hh.2
  refine ⟨hr.1,?_⟩
  apply le_trans _ (cost_bound (by linarith) ok.2)
  exact mul_le_mul (tiny_top _ _ hz) hr.2
    (by unfold ratio;exact div_nonneg (sq_nonneg _) hr.1.le)
    (by have := s_pos;positivity)

end
end ContactsV3.Prof
