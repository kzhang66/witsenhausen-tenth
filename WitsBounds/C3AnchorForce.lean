module

public import WitsBounds.LBCenter

@[expose] public section

/- AI-assisted. An exact polynomial witness replaces Gaussian quadrature.
   Its Gaussian derivative integrates to zero. -/
namespace ContactsV3.Anchor
open Real MeasureTheory Four Four.Price Four.Post
noncomputable section
set_option maxHeartbeats 3000000

def Q (z : ℝ) :=
  262269/1000000*z - 67137/1000000*z^3 + 62181/5000000*z^5 -
    6237/5000000*z^7 + 567/10000000*z^9
def dQ (z : ℝ) :=
  262269/1000000 - 67137/1000000*3*z^2 + 62181/5000000*5*z^4 -
    6237/5000000*7*z^6 + 567/10000000*9*z^8
def correction (z : ℝ) := (dQ z - z*Q z)*noise z

theorem cert (z v : ℝ) :
    328011/1000000 + (dQ z-z*Q z) ≤
      v^2+3/10*((z^2-1)*v^2-4*z*v+2) := by
  let D := 7/10 + 3/10*z^2
  let P := 13/10 - 1/4*z^2 + 3/200*z^4
  apply le_of_mul_le_mul_left _ (show 0 < D by unfold D; positivity)
  have hs := add_nonneg (sq_nonneg (D*v-3/5*z))
    (mul_nonneg (show (0:ℝ) ≤ 21/25 by norm_num) (sq_nonneg (1-D*P)))
  unfold D at hs ⊢
  unfold P at hs
  unfold dQ Q
  linarith only [hs]

theorem integrable_Q : Integrable (fun z => Q z*noise z) := by
  convert (((((monomial 1).const_mul (262269/1000000:ℝ)).sub
    ((monomial 3).const_mul (67137/1000000:ℝ))).add
    ((monomial 5).const_mul (62181/5000000:ℝ))).sub
    ((monomial 7).const_mul (6237/5000000:ℝ))).add
    ((monomial 9).const_mul (567/10000000:ℝ)) using 1
  ext z
  simp only [Q,Pi.add_apply,Pi.sub_apply]
  ring

theorem integrable_corr : Integrable correction := by
  have h (n : ℕ) : Integrable (fun z : ℝ => ((n+1:ℝ)*z^n-z^(n+2))*noise z) := by
    convert ((monomial n).const_mul (n+1:ℝ)).sub (monomial (n+2)) using 1
    ext z
    simp only [Pi.sub_apply]
    ring
  convert (((((h 0).const_mul (262269/1000000:ℝ)).sub
    ((h 2).const_mul (67137/1000000:ℝ))).add
    ((h 4).const_mul (62181/5000000:ℝ))).sub
    ((h 6).const_mul (6237/5000000:ℝ))).add
    ((h 8).const_mul (567/10000000:ℝ)) using 1
  ext z
  simp only [correction,dQ,Q,Pi.add_apply,Pi.sub_apply]
  push_cast
  ring

theorem corr_mass : (∫ z, correction z) = 0 := by
  have hd (z : ℝ) : HasDerivAt (fun x => Q x*noise x) (correction z) z := by
    have h := hasDerivAt_id' z
    convert (((((h.const_mul (262269/1000000:ℝ)).fun_sub
      ((h.fun_pow 3).const_mul (67137/1000000:ℝ))).fun_add
      ((h.fun_pow 5).const_mul (62181/5000000:ℝ))).fun_sub
      ((h.fun_pow 7).const_mul (6237/5000000:ℝ))).fun_add
      ((h.fun_pow 9).const_mul (567/10000000:ℝ))).fun_mul (noise_deriv z) using 1
    all_goals first
      | (unfold correction dQ Q; norm_num; ring)
      | (unfold correction dQ Q; ring)
      | (funext y; unfold Q; ring)
  exact integral_eq_zero_of_hasDerivAt_of_integrable hd integrable_corr integrable_Q

theorem force_strong {g : ℝ → ℝ} (hg : Safe g) (a : ℝ) :
    328011/1000000 ≤ R0 g a + 3/10*R2 g a := by
  let F := fun z => 328011/1000000 * noise z + correction z
  have hi : Integrable F := (noise_int.const_mul _).add integrable_corr
  have he : 328011/1000000 ≤ ∫ z, F z := by
    unfold F
    rw [integral_add (noise_int.const_mul _) integrable_corr, integral_const_mul,
      noise_mass,corr_mass]
    norm_num
  unfold R0 R2
  rw [← integral_const_mul, ← integral_add (val_int hg a) ((jet2_int hg a).const_mul _)]
  rw [← integral_sub_right_eq_self F a] at he
  refine he.trans (integral_mono (hi.comp_sub_right a)
    ((val_int hg a).add ((jet2_int hg a).const_mul _)) ?_)
  intro y
  simp only [Pi.add_apply,F,correction,value,jet2]
  linarith only [mul_le_mul_of_nonneg_right (cert (y-a) (g y-a)) (noise_pos (y-a)).le]

theorem force {g : ℝ → ℝ} (hg : Safe g) (a : ℝ) :
    32/100 < R0 g a + 3/10*R2 g a :=
  lt_of_lt_of_le (by norm_num) (force_strong hg a)

end
end ContactsV3.Anchor
