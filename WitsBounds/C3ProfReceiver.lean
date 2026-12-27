module

public import WitsBounds.C3ProfFacing
public import WitsBounds.C3ProfThreshold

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

def part (d : ℕ) : ℕ → ℝ → ℝ → ℝ
  | 0, _, _ => 0
  | i+1, x, y => part d i x y + discount d i*paired d i x y
def pair (d : ℕ) (x y : ℝ) := part d 1200 x y * 10^9/400
def mix (t A B : ℝ) := (1-t)*A+t*B

theorem part_zero (d : ℕ) (x y : ℝ) : part d 0 x y = 0 := by rw [part]
theorem part_step (d i : ℕ) (x y : ℝ) :
    part d (i+1) x y = part d i x y + discount d i*paired d i x y := by rw [part]
theorem part_bound {g : ℝ → ℝ} (hg : Safe g) {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    {a b t : ℝ} (hr : 445/100 ≤ b-a) (ht : 0 ≤ t) (ht' : t ≤ 1) {d : ℕ}
    (he : b-a = (d:ℝ)/100+t/100) {i : ℕ} (hi : i ≤ 1200) :
    mix t (part d i x y) (part (d+1) i x y)/400 ≤
      ∫ s in (-3:ℝ)..(pixel i 0), both g a b x y s := by
  induction i with
  | zero =>
    rw [part_zero,part_zero,show pixel 0 0 = -3 by norm_num [pixel]]
    simp [mix]
  | succ i ih =>
    have hf := both_int hg a b x y
    have h0 := ih (by omega)
    have h1 := reflected_cell hg hx hy hr ht ht' he (show i < 1200 by omega)
    have hk := add_le_add h0 h1
    rw [intervalIntegral.integral_add_adjacent_intervals hf.intervalIntegrable hf.intervalIntegrable] at hk
    rw [part_step,part_step]
    apply le_trans _ hk
    unfold blend mix
    exact le_of_eq (by ring)


theorem pair_mix (d : ℕ) (x y t : ℝ) :
    ((1-t)*pair d x y+t*pair (d+1) x y)/10^9 =
      mix t (part d 1200 x y) (part (d+1) 1200 x y)/400 := by
  unfold pair mix
  ring
theorem pair_bound {g : ℝ → ℝ} (hg : Safe g) {x y a b : ℝ}
    (hx : 0 ≤ x) (hy : 0 ≤ y)
    (ha : |a| < 30) (hb : |b| < 30) (hr : 445/100 ≤ b-a) :
    (∫ p in (0:ℝ)..1, pair (gap a b p) x y)/10^9 ≤ x*right g a+y*left g b := by
  let d := ⌊(b-a)*100⌋₊
  let t := (b-a)*100-d
  have ht : 0 ≤ t := sub_nonneg.mpr (Nat.floor_le (by linarith))
  have ht' : t ≤ 1 := sub_le_iff_le_add.mpr (by
    rw [add_comm]; exact (Nat.lt_floor_add_one _).le)
  have he : b-a = (d:ℝ)/100+t/100 := by unfold t; ring
  have h := part_bound hg hx hy hr ht ht' he (le_refl 1200)
  rw [show pixel 1200 0 = 0 by norm_num [pixel]] at h
  rw [(gap_integral (fun i => pair i x y) ha hb hr).2,pair_mix]
  exact h.trans (both_le hg hx hy a b)
end
end ContactsV3.Hats
