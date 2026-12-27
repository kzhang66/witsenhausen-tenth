module

public import WitsBounds.GaussianGrid

@[expose] public section

/- AI-assisted. Single-site algebra for a tilted risk center. -/
namespace TiltedRisk
noncomputable section
set_option maxHeartbeats 2000000
def K : ℝ := 1/100
def alpha : ℝ := 98992/10000000
def ell : ℝ := 1/4000
def lobe (s u : ℝ) := K*s^2 - (K-alpha)*(s+u)^2
def rho (s u : ℝ) := 1 + ell*(s+u)^2
def rhoDown (s u : ℝ) := 9999975/10000000 + (99/400000)*(s+u)^2

theorem completed_curvature (w z v τ : ℝ) (hw : 0 < w) :
    τ - τ^2*z^2/w ≤ τ + (w*v^2-2*τ*z*v) := by
  rw [sub_le_iff_le_add, ← sub_le_iff_le_add', le_div_iff₀ hw]
  linarith only [sq_nonneg (w*v-τ*z)]

theorem risk_shift (d E z v w q : ℝ) :
    E*(v-d)^2 - d*(z*v^2-2*v) - (1+q*d^2)*w*v^2 =
    d^2*E+(E-d*z-(1+q*d^2)*w)*v^2-2*d*(E-1)*v := by ring

theorem risk_square {D : ℝ} (v d E : ℝ) (hD : 0 < D) :
    -(d^2*(E-1)^2)/D ≤ D*v^2-2*d*(E-1)*v := by
  rw [div_le_iff₀ hD]
  linarith only [sq_nonneg (D*v-d*(E-1))]

theorem row_envelope {s u W R d C q : ℝ}
    (hR : W*(1+q*d^2)-2*K*u*d+C*d^2 ≤ R)
    (hC : 2*K*(s+u)*d-K*d^2-(K-alpha-ell*W)*(s+u)^2 ≤ (C+q*W)*d^2) :
    lobe s u + rho s u * W ≤ K*(s-d)^2+R := by
  unfold lobe rho
  linarith only [hC,hR]

theorem threshold {s u : ℝ} (hs : |s| = 434/100) (hu : |u| ≤ 3/2) :
    18/100 < lobe s u := by
  have he : |s+u| ≤ (584:ℝ)/100 := (abs_add_le s u).trans (by linarith)
  have h1 := pow_le_pow_left₀ (abs_nonneg _) he 2
  have h2 := congrArg (fun x : ℝ => x^2) hs
  try dsimp at h2
  rw [sq_abs] at h1 h2
  unfold lobe alpha K
  linarith only [h1,h2]

theorem rounded_multiplier (s u a b : ℝ) (h : |(a+b)-(s+u)| ≤ 1/100) :
    rhoDown a b ≤ rho s u := by
  have h1 := pow_le_pow_left₀ (abs_nonneg _) h 2
  rw [sq_abs] at h1
  unfold rhoDown rho ell
  linarith only [h1, sq_nonneg (s+u-99*((a+b)-(s+u)))]

theorem common_rounding (s u t v p : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) :
    (1-p)*lobe s u + p*lobe t v ≤
        lobe ((1-p)*s+p*t) ((1-p)*u+p*v) + K*(s-t)^2/4 := by
  have h := mul_nonneg (mul_nonneg hp (sub_nonneg.mpr hp')) (sq_nonneg (s+u-(t+v)))
  unfold lobe K alpha
  linarith only [h, sq_nonneg ((p-1/2)*(s-t))]

theorem polynomial (i J price : ℝ) :
    18/100 - lobe (i/100) (J/2000) - price*rhoDown (i/100) (J/2000) =
    18/100 - price*(9999975/10000000) - i^2/1000000 +
      (1008/10000000 - price*(99/400000))*(20*i+J)^2/4000000 := by
  unfold lobe K alpha rhoDown
  ring

theorem margin :
    (18:ℝ)/100+3/100*(66/1000) < 182/1000 ∧
    (3:ℝ)/100 < (138/1000)/(3/10)*(66/1000) ∧
    (63:ℝ)/100 + 66/1000 < 7/10 ∧
    (32:ℝ)/100*((63/100)^2/(3/10)/2-((63/100)^2/(3/10))^2/24) > 18/100 := by norm_num
end
end TiltedRisk
