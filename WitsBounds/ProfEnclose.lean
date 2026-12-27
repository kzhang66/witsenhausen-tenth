module

public import WitsBounds.SepAnalytic

@[expose] public section

/- AI-assisted. Directed 256th-power rational exponential estimates. -/
namespace Four.Profile
open Real MeasureTheory
noncomputable section
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

theorem ceil_cast (p q : ℕ) (hq : 0 < q) :
    (p:ℝ)/q ≤ ((p/q + 1 : ℕ):ℝ) := by
  rw [div_le_iff₀ (by exact_mod_cast hq : (0:ℝ)<q)]
  exact_mod_cast Nat.le_of_lt ((Nat.div_lt_iff_lt_mul hq).mp (Nat.lt_succ_self _))

theorem exp_top {v : ℝ} (a n d : ℕ) (hn : 0 < n) (hd : 0 < d)
    (hv : v ≤ 256*(1-(n:ℝ)/d)) :
    (a:ℝ)/S * exp v ≤ ((a*d^256/n^256 + 1 : ℕ):ℝ)/S := by
  have hs := s_pos
  have hn' : (0:ℝ)<n := by exact_mod_cast hn
  have hd' : (0:ℝ)<d := by exact_mod_cast hd
  have h : (n:ℝ)/d ≤ exp (-v/256) := by
    apply le_trans _ (Real.add_one_le_exp _)
    linarith
  have h1 := pow_le_pow_left₀ (by positivity) h 256
  rw [← Real.exp_nat_mul, show ((256:ℕ):ℝ)*(-v/256) = -v by push_cast;ring,
    Real.exp_neg,div_pow] at h1
  have h2 : exp v ≤ (d:ℝ)^256/n^256 := by
    rw [← one_div, div_le_div_iff₀ (by positivity) (Real.exp_pos _),one_mul] at h1
    rw [le_div_iff₀ (by positivity),mul_comm]
    exact h1
  refine le_trans (mul_le_mul_of_nonneg_left h2 (by positivity)) ?_
  apply le_trans _ (div_le_div_of_nonneg_right (ceil_cast _ _ (pow_pos hn 256)) hs.le)
  push_cast
  exact le_of_eq (by ring)

theorem normal_top : phi0 ≤ 398943/(1000000:ℝ) := by
  unfold phi0
  rw [div_le_iff₀ (by positivity)]
  apply le_of_sq_le_sq _ (by positivity)
  rw [mul_pow,Real.sq_sqrt (by positivity)]
  linarith only [Real.pi_gt_d20]

theorem tiny_top (j : ℕ) (z : ℝ) (hz : (j:ℝ)/100 ≤ |z|) :
    noise z ≤ (tiny j:ℝ)/S := by
  have e := exp_top (v := -(z^2)/2) (398943*10000) (5120000+j^2) 5120000
    (by positivity) (by decide) (by
      push_cast
      have e := pow_le_pow_left₀ (by positivity) hz 2
      rw [sq_abs] at e
      linarith)
  apply le_trans _ e
  apply mul_le_mul_of_nonneg_right _ (exp_pos _).le
  exact le_trans normal_top (by norm_num [S])

theorem U_top (a b j : ℕ) (s : Bool) (v : ℝ)
    (hn : 0 < eBase a b j s) (hv : v ≤ 256*(1-(eBase a b j s:ℝ)/40960000)) :
    exp v ≤ (U a b j s:ℝ)/S := by
  have e := exp_top (v := v) S (eBase a b j s) 40960000 hn (by decide) (by simpa using hv)
  rwa [div_self s_pos.ne',one_mul] at e

end
end Four.Profile
