module

public import WitsBounds.PriceTilt

@[expose] public section

/- AI-assisted. The two adjacent endpoint discounts bound the same true slope. -/
namespace ContactsV3.Hats
open Real Four
open Four.Price.Hats (noise_gt tangent scaled frozen tilt_log tilt_pos)
noncomputable section
set_option maxHeartbeats 2200000

def pixel (i : ℕ) (z : ℝ) := -3+((i:ℝ)+z)/400
def lmg (d i : ℕ) :=
  max 500 ((10*(d+1)+5*(1200-i)+3)/4 - 200000/(d+1))
def disc (d i : ℕ) := 80000000000 - (lmg d i)^2
def discount (d i : ℕ) := (disc d i:ℝ)/80000000000
theorem disc_nn (d i : ℕ) : 0 ≤ discount d i := by unfold discount; positivity

theorem slope_bound {r s : ℝ} (hr : 445/100 ≤ r) :
    |Four.Price.Hats.slope r s| ≤ r/4+|s|/2-2/r := by
  have h : 0 < r := by linarith
  have he : 2/r ≤ r/4 := (div_le_iff₀ h).mpr (by nlinarith only [hr])
  unfold Four.Price.Hats.slope
  rw [abs_le]
  constructor <;> linarith only [he,le_abs_self s,neg_le_abs s]

theorem lmg_bound {r : ℝ} {d i : ℕ} {z : ℝ} (hi : i < 1200)
    (hr : 445/100 ≤ r) (hu : r ≤ (d:ℝ)/100+1/100)
    (hz : 0 ≤ z) (hz' : z ≤ 1) :
    r/4+|pixel i z|/2-2/r ≤ (lmg d i:ℝ)/1000 := by
  have hp : 0 < r := by linarith
  let k := (10*(d+1)+5*(1200-i)+3)/4
  let n := 200000/(d+1)
  have h1 : (k:ℝ) ≤ lmg d i+n := by
    exact_mod_cast (show k ≤ lmg d i+n by unfold lmg k n; omega)
  have h2 : 10*((d:ℝ)+1)+5*(1200-(i:ℝ)) ≤ 4*(k:ℝ) := by
    have he : 10*(d+1)+5*(1200-i) ≤ 4*k := by unfold k; omega
    have he' := Nat.cast_le (α:=ℝ) |>.mpr he
    rw [Nat.cast_mul,Nat.cast_add,Nat.cast_mul,Nat.cast_mul,Nat.cast_sub hi.le] at he'
    push_cast at he'
    exact he'
  have h3 : (n:ℝ)*((d:ℝ)+1) ≤ 200000 := by
    exact_mod_cast Nat.div_mul_le_self 200000 (d+1)
  have h4 : (n:ℝ)/1000 ≤ 2/r := by
    rw [le_div_iff₀ hp]
    linarith only [h3,mul_le_mul_of_nonneg_left hu (Nat.cast_nonneg (α:=ℝ) n)]
  have hi' : (i:ℝ)+1 ≤ 1200 := by exact_mod_cast hi
  unfold pixel
  rw [abs_of_nonpos (by linarith)]
  linarith only [hu,hz,h1,h2,h4]

theorem disc_bound {d i : ℕ} {A B : ℝ} (hd : d ≤ 1000)
    (hb : |B-A| ≤ (lmg d i:ℝ)/100000) :
    discount d i ≤ exp (-((B-A)^2/8)) := by
  have hl : lmg d i ≤ 5000 := by
    unfold lmg
    apply max_le (by norm_num)
    apply le_trans (Nat.sub_le _ _)
    have : 1200-i ≤ 1200 := Nat.sub_le _ _
    omega
  have he : lmg d i ^2 ≤ 80000000000 :=
    (Nat.pow_le_pow_left hl 2).trans (by decide)
  apply le_trans _ (add_one_le_exp _)
  have hh := pow_le_pow_left₀ (abs_nonneg _) hb 2
  rw [sq_abs] at hh
  unfold discount disc
  rw [Nat.cast_sub he]
  push_cast
  linarith only [hh]

theorem compensation {d i : ℕ} {t A B : ℝ} (hl : d < 1000) (ht : 0 ≤ t) (hu : t ≤ 1)
    (h1 : |B-A| ≤ (lmg d i:ℝ)/100000) (h2 : |B-A| ≤ (lmg (d+1) i:ℝ)/100000)
    (hm : (1-t)*A+t*B = 0) :
    (1-t)*discount d i*exp A+t*discount (d+1) i*exp B ≤ 1 := by
  have hx := (log_le_iff_le_exp (tilt_pos ht hu (B-A))).mp (tilt_log ht hu (B-A))
  have hy := mul_le_mul_of_nonneg_left hx (exp_pos A).le
  rw [← exp_add,show A+(t*(B-A)+(B-A)^2/8) = (B-A)^2/8 by linarith only [hm]] at hy
  have hh : (1-t)*exp A+t*exp B ≤ exp ((B-A)^2/8) := by
    rw [show (1-t)*exp A+t*exp B = exp A*Four.Price.Hats.tilt t (B-A) by
      unfold Four.Price.Hats.tilt
      rw [exp_sub]
      field_simp]
    exact hy
  have he := mul_le_mul_of_nonneg_left hh (exp_pos (-((B-A)^2/8))).le
  rw [← exp_add,neg_add_cancel,exp_zero] at he
  linarith only [he, mul_le_mul_of_nonneg_right (disc_bound hl.le h1)
    (mul_nonneg (sub_nonneg.mpr hu) (exp_pos A).le),
    mul_le_mul_of_nonneg_right (disc_bound hl h2) (mul_nonneg ht (exp_pos B).le)]

def blend (d i : ℕ) (t A B : ℝ) :=
  (1-t)*discount d i*A+t*discount (d+1) i*B

theorem scaled_mix {d i : ℕ} {v r s t : ℝ} (hd : d < 1000) (hv : 0 ≤ v)
    (hr : 445/100 ≤ r) (ht : 0 ≤ t) (ht' : t ≤ 1) (he : r = v+t/100)
    (h1 : r/4+|s|/2-2/r ≤ (lmg d i:ℝ)/1000)
    (h2 : r/4+|s|/2-2/r ≤ (lmg (d+1) i:ℝ)/1000) :
    blend d i t (scaled v s) (scaled (v+1/100) s) ≤ scaled r s := by
  let A := Four.Price.Hats.slope r s*(v-r)
  let B := Four.Price.Hats.slope r s*(v+1/100-r)
  have hx : |B-A| = |Four.Price.Hats.slope r s|/100 := by
    rw [show B-A=Four.Price.Hats.slope r s/100 by unfold B A; ring,abs_div,abs_of_pos (by norm_num : (0:ℝ)<100)]
  have hm : (1-t)*A+t*B=0 := by unfold B A; rw [he]; ring
  have hy := compensation hd ht ht' (i := i)
    (by rw [hx];linarith only [h1,slope_bound (s:=s) hr])
    (by rw [hx];linarith only [h2,slope_bound (s:=s) hr]) hm
  have hr0 : 0 < r := by linarith
  have hz := mul_le_mul_of_nonneg_left hy
    (show 0 ≤ scaled r s from mul_nonneg (sq_nonneg _) (noise_gt _).le)
  unfold A B at hz
  unfold blend
  linarith only [hz,
    mul_le_mul_of_nonneg_left (tangent hv hr0 s) (mul_nonneg (sub_nonneg.mpr ht') (disc_nn d i)),
    mul_le_mul_of_nonneg_left (tangent (by linarith : 0 ≤ v+1/100) hr0 s)
      (mul_nonneg ht (disc_nn (d+1) i))]

theorem frozen_mix {d i : ℕ} {r z t x y : ℝ} (hd : d < 1000) (hi : i < 1200)
    (hr : 445/100 ≤ r) (ht : 0 ≤ t) (ht' : t ≤ 1) (he : r = (d:ℝ)/100+t/100)
    (hz : 0 ≤ z) (hz' : z ≤ 1) (hx : 0 ≤ x) (hy : 0 ≤ y) (u : ℝ) :
    blend d i t (frozen ((d:ℝ)/100) (pixel i z) x y u)
      (frozen ((d:ℝ)/100+1/100) (pixel i z) x y u) ≤ frozen r (pixel i z) x y u := by
  have h1 := lmg_bound (d:=d) hi hr (by linarith) hz hz'
  have h2 := lmg_bound (d:=d+1) hi hr (by push_cast;linarith) hz hz'
  have hp := scaled_mix hd (by positivity) hr ht ht' he h1 h2
  have hm := scaled_mix (s := -pixel i z) (i:=i) hd (by positivity) hr ht ht' he
    (by rwa [abs_neg]) (by rwa [abs_neg])
  unfold frozen blend
  unfold blend at hp hm
  linarith only [mul_le_mul_of_nonneg_right hp (show 0 ≤ x*u^2 by positivity),
    mul_le_mul_of_nonneg_right hm (show 0 ≤ y*(1-u)^2 by positivity)]
end
end ContactsV3.Hats
