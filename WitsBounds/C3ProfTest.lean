module

public import WitsBounds.C3ProfGeom
public import WitsBounds.PriceRisk

@[expose] public section

/- AI-assisted. Exact endpoint tests and their affine extension. -/
namespace ContactsV3.Prof
open Four Four.Price
open Four.Profile (S s_pos)
noncomputable section
set_option maxHeartbeats 2600000
set_option maxRecDepth 8192

def alpha : ℝ := 989920/100000000
def ell : ℝ := 25/100000
def obj (w y : ℝ) := 2*K*y-K-(K-alpha-ell*w)*y^2

theorem coef_pos {i : ℕ} (h : i ≤ 190) : 0 < coef i := by unfold coef; omega

theorem coef_eq {i : ℕ} (h : i ≤ 190) :
    K-alpha-ell*((i:ℝ)/1000) = (coef i:ℝ)/20000000 := by
  unfold coef K alpha ell
  rw [Nat.cast_sub (by omega : 5*i ≤ 2016)]
  push_cast
  ring

theorem probe_pos (a : ℕ) {i : ℕ} (h : i ≤ 190) : (0:ℝ) < q a i := by
  have hc := coef_pos h
  unfold q atPeak
  simp only [decide_eq_true_eq]
  split
  · exact_mod_cast hc
  · rename_i he
    have ha : 0 < a := Nat.pos_of_ne_zero (fun e => by simp [e] at he)
    exact_mod_cast ha

theorem at_ratio {x y c : ℝ} (hy : 0 < y) :
    2*(1/100)*(x/y)-1/100-c/20000000*(x/y)^2 =
    (400000*x*y-200000*y^2-c*x^2)/(20000000*y^2) := by
  field_simp
  try ring

theorem maximal {i a : ℕ} (hi : i ≤ 190) {y : ℝ} (hy : (a:ℝ)*y ≤ 11680) :
    obj ((i:ℝ)/1000) y ≤ obj ((i:ℝ)/1000) ((p a i:ℝ)/q a i) := by
  have hc : (0:ℝ) < coef i := by exact_mod_cast coef_pos hi
  unfold obj
  rw [coef_eq hi]
  unfold K p q atPeak
  simp only [decide_eq_true_eq]
  split
  · push_cast
    rw [at_ratio hc,le_div_iff₀ (by positivity)]
    linarith only [mul_nonneg hc.le (sq_nonneg ((coef i:ℝ)*y-200000))]
  · rename_i h
    have ha : 0 < a := Nat.pos_of_ne_zero (fun e => by simp [e] at h)
    have ha' : (0:ℝ) < a := by exact_mod_cast ha
    have hp : 11680*(coef i:ℝ) < 200000*a := by exact_mod_cast lt_of_not_ge h
    have hy' : 0 ≤ 11680-(a:ℝ)*y := sub_nonneg.mpr hy
    push_cast
    rw [at_ratio ha',le_div_iff₀ (by positivity)]
    linarith only [mul_nonneg hc.le (sq_nonneg (11680-(a:ℝ)*y)),
      mul_nonneg hy' (sub_nonneg.mpr hp.le)]

theorem end_bound {i a r c : ℕ} (hi : i ≤ 190) (ok : checkEnd a r i c)
    {y : ℝ} (hy : (a:ℝ)*y ≤ 11680) :
    obj ((i:ℝ)/1000) y ≤ 1-((c:ℝ)+1000000)/(100*S) + (r:ℝ)/100*((i:ℝ)/1000) := by
  apply (maximal hi hy).trans
  have hq := probe_pos a hi
  have hs := s_pos
  have h :
      ((c:ℝ)+1000000)*(20000000*(q a i:ℝ)^2)+(100*S)*(400000*(p a i:ℝ)*q a i) ≤
      (100*S)*((20200000+200*(r:ℝ)*i)*(q a i:ℝ)^2+(coef i:ℝ)*(p a i:ℝ)^2) := by
    unfold checkEnd at ok
    dsimp only at ok
    exact_mod_cast ok
  unfold obj
  rw [coef_eq hi]
  unfold K
  rw [at_ratio hq,show 1-((c:ℝ)+1000000)/(100*S)+(r:ℝ)/100*((i:ℝ)/1000) =
    ((100*S)*(1+(r:ℝ)/100*((i:ℝ)/1000))-((c:ℝ)+1000000))/(100*S) by field_simp <;> ring,
    div_le_div_iff₀ (by positivity) (by positivity)]
  linarith only [h]

theorem test_ok {a b l h r : ℕ} (ok : claim a b l h r)
    {w y : ℝ} (hl : (l:ℝ)/1000 ≤ w) (hh : w ≤ (h:ℝ)/1000)
    (hy : (a:ℝ)*y ≤ 11680) :
    obj w y ≤ 1-((charge a b r 900:ℝ)+1000000)/(100*S) + (r:ℝ)/100*w := by
  obtain ⟨_,_,hlh,hh',_,h1,h2⟩ := ok
  rcases le_total (ell*y^2) ((r:ℝ)/100) with hz|hz
  · have ht := end_bound (hlh.trans hh') h1 hy
    unfold obj at *
    linarith only [ht,mul_nonneg (sub_nonneg.mpr hz) (sub_nonneg.mpr hl)]
  · have ht := end_bound hh' h2 hy
    unfold obj at *
    linarith only [ht,mul_nonneg (sub_nonneg.mpr hz) (sub_nonneg.mpr hh)]
end
end ContactsV3.Prof
