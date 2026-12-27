module

public import WitsBounds.C3ProfInt
public import WitsBounds.ProfFar

@[expose] public section

/- AI-assisted. Adjusted profile and Gaussian cubic majorant. -/
namespace ContactsV3.Prof
open Real MeasureTheory Four
open Four.Profile (S tilt normal_top s_pos exp_top ceil_cast exp_rest trapezoid exp_change far_normal)
noncomputable section
set_option maxHeartbeats 4000000
set_option maxRecDepth 8192

def weight (z : ℝ) : ℝ :=
  if |z| < 3/2 then 10/1000 else if |z| < 2 then 50/1000 else
  if |z| < 23/10 then 220/1000 else if |z| < 26/10 then 620/1000 else
  if |z| < 285/100 then 890/1000 else if |z| < 31/10 then 987/1000 else
  if |z| < 34/10 then 998/1000 else 1

def amp (r : ℕ) (d : ℝ) := 1+(r:ℝ)/100*d^2
def ratio (r : ℕ) (d z : ℝ) := (tilt d z-1)^2/(tilt d z-d*z-amp r d*weight z)
def loss (r : ℕ) (d z : ℝ) := noise z * ratio r d z

theorem tiny_top (j : ℕ) (z : ℝ) (hz : (j:ℝ)/100 ≤ |z|) :
    noise z ≤ (tiny j:ℝ)/S := by
  have hd : (0:ℝ) < den0 := by norm_num [den0]
  have hp : (0:ℕ) < poly j := by unfold poly den0; positivity
  have hp' : (0:ℝ) < poly j := by exact_mod_cast hp
  have h : (poly j:ℝ)/den0 ≤ exp (z^2/32) := by
    apply le_trans _ (exp_le_exp.mpr (show (j:ℝ)^2/320000 ≤ z^2/32 by
      have he := pow_le_pow_left₀ (by positivity) hz 2
      rw [sq_abs] at he
      linarith))
    apply le_trans _ (Source.cubic _)
    unfold poly den0 Source.T
    push_cast
    exact le_of_eq (by ring)
  have h1 := pow_le_pow_left₀ (by positivity) h 16
  rw [← Real.exp_nat_mul, show ((16:ℕ):ℝ)*(z^2/32) = -(-(z^2)/2) by push_cast;ring,
    Real.exp_neg,div_pow] at h1
  have h2 : exp (-(z^2)/2) ≤ (den0:ℝ)^16/(poly j:ℝ)^16 := by
    rw [← one_div, div_le_div_iff₀ (by positivity) (Real.exp_pos _),one_mul] at h1
    rw [le_div_iff₀ (by positivity),mul_comm]
    exact h1
  unfold noise tiny
  apply le_trans (mul_le_mul normal_top h2 (exp_pos _).le (by positivity))
  apply le_trans _ (div_le_div_of_nonneg_right (ceil_cast _ _ (pow_pos hp 16)) s_pos.le)
  unfold S
  push_cast
  exact le_of_eq (by ring)
theorem U_top (a b j : ℕ) (s : Bool) (v : ℝ)
    (hn : 0 < eBase a b j s) (hv : v ≤ 256*(1-(eBase a b j s:ℝ)/4096000000)) :
    exp v ≤ (U a b j s:ℝ)/S := by
  have e := exp_top (v := v) S (eBase a b j s) 4096000000 hn (by decide) (by simpa using hv)
  rwa [div_self s_pos.ne',one_mul] at e

theorem weight_cell (j : ℕ) (z : ℝ) (hz : (j:ℝ)/100 ≤ |z|)
    (hz' : |z| < (j+1:ℝ)/100) :
    1-weight z = (W j:ℝ)/1000 := by
  have iff' (k : ℕ) : |z| < (k:ℝ)/100 ↔ j < k := by
    constructor
    · intro h;exact_mod_cast (show (j:ℝ)<k by linarith)
    · intro h
      have e : (j:ℝ)+1 ≤ k := by exact_mod_cast h
      linarith
  have i150 : |z| < 3/2 ↔ j < 150 := by rw [← iff' 150]; norm_num
  have i200 : |z| < 2 ↔ j < 200 := by rw [← iff' 200]; norm_num
  have i230 : |z| < 23/10 ↔ j < 230 := by rw [← iff' 230]; norm_num
  have i260 : |z| < 26/10 ↔ j < 260 := by rw [← iff' 260]; norm_num
  have i285 : |z| < 285/100 ↔ j < 285 := by rw [← iff' 285]; norm_num
  have i310 : |z| < 31/10 ↔ j < 310 := by rw [← iff' 310]; norm_num
  have i340 : |z| < 34/10 ↔ j < 340 := by rw [← iff' 340]; norm_num
  simp only [weight,W,i150,i200,i230,i260,i285,i310,i340]
  split_ifs <;> norm_num

theorem left_diff (a b : ℕ) : (a:ℝ)-b ≤ ((a-b:ℕ):ℝ) := by
  by_cases h : b ≤ a
  · rw [Nat.cast_sub h]
  · have : (a:ℝ) < b := by exact_mod_cast Nat.lt_of_not_ge h
    exact le_trans (sub_nonpos.mpr this.le) (Nat.cast_nonneg _)

theorem geometry (a b j : ℕ) (s : Bool) (d t : ℝ)
    (hd : 0 < d) (ha : (a:ℝ)/2000 ≤ d) (hb : d ≤ (b:ℝ)/2000)
    (ht : (j:ℝ)/100 ≤ t) (ht' : t < (j+1:ℝ)/100)
    (hn : 0 < eBase a b j s) :
    let x := (if s then -t else t)-d/2
    (lo a b j s:ℝ)/4000 ≤ |x| ∧ |x| ≤ (hi a b j s:ℝ)/4000 ∧
    -((b:ℝ)*neg b j s/8000000) ≤ d*x ∧
    d*x/2 ≤ 256*(1-(eBase a b j s:ℝ)/4096000000) := by
  have ht0 : 0 ≤ t := le_trans (by positivity) ht
  cases s with
  | true =>
    simp only [lo,hi,neg,eBase,if_true]
    rw [abs_of_nonpos (by linarith : -t-d/2 ≤ 0)]
    push_cast
    refine ⟨by linarith,by linarith,?_,?_⟩
    · linarith only [mul_le_mul hb (show t+d/2 ≤ (40*j+40+(b:ℝ))/4000 by linarith)
        (by positivity) (by positivity)]
    · linarith only [mul_le_mul ha (show (40*j+(a:ℝ))/4000 ≤ t+d/2 by linarith)
        (by positivity) hd.le]
  | false =>
    let u := 40*j+40-a
    let v := b-40*j
    have hu : t-d/2 ≤ (u:ℝ)/4000 := by
      have h := left_diff (40*j+40) a
      unfold u;push_cast at h;linarith
    have hv : -(v:ℝ)/4000 ≤ t-d/2 := by
      have h := left_diff b (40*j)
      unfold v;push_cast at h;linarith
    change 0 < 4096000000-b*u at hn
    have he : b*u ≤ 4096000000 := by omega
    simp only [lo,hi,neg,eBase,Bool.false_eq_true,if_false]
    change ((40*j-b:ℕ):ℝ)/4000 ≤ _ ∧ _ ≤ ((max u v:ℕ):ℝ)/4000 ∧
      -((b:ℝ)*v/8000000) ≤ _ ∧ _ ≤ 256*(1-((4096000000-b*u:ℕ):ℝ)/4096000000)
    refine ⟨?_,?_,?_,?_⟩
    · by_cases h : b ≤ 40*j
      · rw [Nat.cast_sub h];push_cast;linarith [le_abs_self (t-d/2)]
      · rw [Nat.sub_eq_zero_of_le (by omega : 40*j ≤ b)];simp
    · rw [Nat.cast_max,abs_le]
      constructor
      · linarith [le_max_right (u:ℝ) v]
      · linarith [le_max_left (u:ℝ) v]
    · linarith only [mul_le_mul_of_nonneg_left hv hd.le,
        mul_le_mul_of_nonneg_right hb (Nat.cast_nonneg (α:=ℝ) v)]
    · rw [Nat.cast_sub he];push_cast
      linarith only [mul_le_mul_of_nonneg_left hu hd.le,
        mul_le_mul_of_nonneg_right hb (Nat.cast_nonneg (α:=ℝ) u)]

end
end ContactsV3.Prof
