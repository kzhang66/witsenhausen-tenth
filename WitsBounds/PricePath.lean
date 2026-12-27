module

public import WitsBounds.GaussianGrid

@[expose] public section

/- AI-assisted. Finite-path certificates for ordered risk anchors.
   A path is written with its final site first. -/
namespace PricePath
variable {α : Type*}

inductive Legal (edge : α → α → Prop) : List α → Prop
  | empty : Legal edge []
  | single (x : α) : Legal edge [x]
  | step {x y : α} {t : List α} : edge x y → Legal edge (x::t) →
      Legal edge (y::x::t)

def total (fee : α → ℤ) (arc : α → α → ℤ) : List α → ℤ
  | [] => 0
  | [x] => -fee x
  | y::x::rest => total fee arc (x::rest)+arc x y-fee y

theorem label_bound (edge : α → α → Prop) (fee : α → ℤ) (arc : α → α → ℤ)
    (D : α → ℤ) (start : ∀ y, D y + fee y ≤ 0)
    (extend : ∀ x y, edge x y → D y + fee y ≤ D x + arc x y)
    (xs : List α) (h : Legal edge xs) :
    (match xs with | [] => 0 | x::_ => D x) ≤ total fee arc xs := by
  induction h with
  | empty => simp [total]
  | single x =>
    simp only [total]
    have := start x
    omega
  | @step x y t hxy _ ih =>
    change D x ≤ total fee arc (x::t) at ih
    change D y ≤ total fee arc (y::x::t)
    rw [total]
    have := extend x y hxy
    omega

theorem all_paths (edge : α → α → Prop) (fee : α → ℤ) (arc : α → α → ℤ)
    (D : α → ℤ) (start : ∀ y, D y + fee y ≤ 0)
    (extend : ∀ x y, edge x y → D y + fee y ≤ D x + arc x y)
    (low : ℤ) (hempty : low ≤ 0) (hmin : ∀ y, low ≤ D y)
    (xs : List α) (h : Legal edge xs) :
    low ≤ total fee arc xs := by
  apply le_trans _ (label_bound edge fee arc D start extend xs h)
  cases xs with
  | nil => exact hempty
  | cons y ys => exact hmin y

theorem cover_rectangle {past edge demand pastMin edgeMin demandMax : ℤ}
    (hp : pastMin ≤ past) (he : edgeMin ≤ edge)
    (hd : demand ≤ demandMax) (ht : demandMax ≤ pastMin+edgeMin) :
    demand ≤ past+edge :=
  le_trans hd (le_trans ht (add_le_add hp he))

theorem price_debit {p q x y t : ℝ} (hp : p ≤ q) (hx : y ≤ x) :
    (1-t)*(-p*x)+t*(-q*y)-(q-p)*(x-y)/4 ≤
      -((1-t)*p+t*q)*((1-t)*x+t*y) := by
  linarith only [mul_nonneg (sq_nonneg (t-1/2))
    (mul_nonneg (sub_nonneg.mpr hp) (sub_nonneg.mpr hx))]

theorem only_neighbors (x y z : ℝ) (hx : 0 ≤ x) (hz : 0 ≤ z) (h : x = 0 ∨ z = 0)
    (hy : 0 ≤ y) : max x (max y z) = x+y+z-min x y-min y z := by
  rcases h with h|h
  · subst x
    rw [max_eq_right (hy.trans (le_max_left y z)),min_eq_left hy]
    rcases le_total y z with h|h
    · rw [max_eq_right h,min_eq_left h];ring
    · rw [max_eq_left h,min_eq_right h];ring
  · subst z
    rw [max_eq_left hy,min_eq_right hy]
    rcases le_total x y with h|h
    · rw [max_eq_right h,min_eq_left h];ring
    · rw [max_eq_left h,min_eq_right h];ring
end PricePath
