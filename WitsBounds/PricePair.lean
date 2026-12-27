module

public import WitsBounds.PriceDP

@[expose] public section

/- AI-assisted. The integer binary interpolation has a common supporting
plane from true, unrounded charges. No concavity of integer tables is used. -/
namespace Four.Price
noncomputable section
set_option maxHeartbeats 1000000
set_option maxRecDepth 4096

def Supported (f : ℝ → ℝ → ℝ) : Prop :=
  ∀ p q : ℝ, 0 ≤ p → 0 ≤ q → ∃ r s : ℝ, 0 ≤ r ∧ 0 ≤ s ∧
    r*p+s*q ≤ f p q ∧ ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → f a b ≤ r*a+s*b

def harm (x y : ℝ) := x*y/(x+y)

theorem harm_le (x y t : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    harm x y ≤ x*(1-t)^2 + y*t^2 := by
  rcases (add_nonneg hx hy).eq_or_lt with h|h
  · have hx0 : x = 0 := by linarith
    have hy0 : y = 0 := by linarith
    simp [harm, hx0, hy0]
  · exact Four.binary_harmonic x y t h

theorem harm_eq (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    x*(1-x/(x+y))^2+y*(x/(x+y))^2 = harm x y := by
  rcases (add_nonneg hx hy).eq_or_lt with h|h
  · have hx0 : x = 0 := by linarith
    have hy0 : y = 0 := by linarith
    simp [harm, hx0, hy0]
  · unfold harm
    field_simp
    try ring

theorem supported_cell (w a b : ℝ) (hw : 0 ≤ w) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    Supported (fun p q => w * harm (a*p) (b*q)) := by
  intro p q hp hq
  let t := a*p/(a*p+b*q)
  refine ⟨w*a*(1-t)^2,w*b*t^2, by positivity, by positivity, ?_, ?_⟩
  · dsimp only
    rw [← harm_eq (a*p) (b*q) (by positivity) (by positivity)]
    unfold t
    exact le_of_eq (by ring)
  · intro x y hx hy
    refine le_trans (mul_le_mul_of_nonneg_left
      (harm_le (a*x) (b*y) t (by positivity) (by positivity)) hw) ?_
    exact le_of_eq (by ring)

theorem supported_add {f g : ℝ → ℝ → ℝ} (hf : Supported f) (hg : Supported g) :
    Supported (fun p q => f p q + g p q) := by
  intro p q hp hq
  obtain ⟨r,s,hr,hs,h1,h2⟩ := hf p q hp hq
  obtain ⟨u,v,hu,hv,h3,h4⟩ := hg p q hp hq
  refine ⟨r+u,s+v,add_nonneg hr hu,add_nonneg hs hv,?_,?_⟩
  · dsimp only
    linarith only [h1,h3]
  · intro a b ha hb
    dsimp only
    linarith only [h2 a b ha hb,h4 a b ha hb]

theorem supported_sum (I : Finset ℕ) (f : ℕ → ℝ → ℝ → ℝ)
    (hf : ∀ i ∈ I, Supported (f i)) :
    Supported (fun p q => ∑ i ∈ I, f i p q) := by
  induction I using Finset.induction_on with
  | empty =>
    intro p q _ _
    refine ⟨0,0,le_rfl,le_rfl,?_,?_⟩ <;> simp
  | @insert a I h ih =>
    simp only [Finset.sum_insert h]
    exact supported_add (hf a (by simp)) (ih fun i hi => hf i (by simp [hi]))

def ratio (j : ℕ) : ℝ := (j:ℝ)^2 / 384^2

/-- Both weights must be checked with integer comparisons. -/
def Segment (tab : ℕ → ℝ) (p q v : ℝ) : Prop :=
  ∃ j : ℕ, j < 384 ∧ 0 ≤ ((j:ℝ)+1)^2*p - 384^2*q ∧
    0 ≤ 384^2*q - (j:ℝ)^2*p ∧
    v*(2*(j:ℝ)+1) ≤ tab j * (((j:ℝ)+1)^2*p - 384^2*q) +
      tab (j+1) * (384^2*q - (j:ℝ)^2*p)

theorem segment_bound {tab : ℕ → ℝ} {p q v r s : ℝ} (hv : Segment tab p q v)
    (h : ∀ j ≤ 384, tab j ≤ r*1 + s*ratio j) : v ≤ r*p+s*q := by
  obtain ⟨j,hj,hA,hB,hv⟩ := hv
  have h1 := mul_le_mul_of_nonneg_right (h j hj.le) hA
  have h2 := mul_le_mul_of_nonneg_right (h (j+1) hj) hB
  apply le_of_mul_le_mul_right _ (show 0 < 2*(j:ℝ)+1 by positivity)
  refine le_trans (hv.trans (add_le_add h1 h2)) ?_
  simp only [ratio, Nat.cast_add, Nat.cast_one]
  exact le_of_eq (by ring)

theorem charge_plane {c : Certificate} {x y : Node} {charge : Node → Node → ℝ}
    {tab : ℕ → ℝ} {f : ℝ → ℝ → ℝ}
    (hx : Legal c.ok x) (hy : Legal c.ok y)
    (hf : Supported f) (hc : f (used x) (used y) ≤ charge x y)
    (ht : ∀ j ≤ 384, tab j ≤ f 1 (ratio j) ∧ tab j ≤ f (ratio j) 1)
    (he : ∀ a, c.ok x.i a → ∀ b, c.ok y.i b → 0 ≤ a.p ∧ 0 ≤ b.p ∧
       (c.edge x.i y.i a b ≤ 0 ∨ Segment tab a.p b.p (c.edge x.i y.i a b) ∨
        Segment tab b.p a.p (c.edge x.i y.i a b))) :
    PairPlane c charge x y := by
  have hp : 0 ≤ used x := Finset.sum_nonneg hx.qty
  have hq : 0 ≤ used y := Finset.sum_nonneg hy.qty
  obtain ⟨r,s,hr,hs,h1,h2⟩ := hf _ _ hp hq
  refine ⟨r,s,hr,hs,h1.trans hc,?_⟩
  intro a ha b hb
  obtain ⟨ha',hb',h|h|h⟩ := he a ha b hb
  · exact h.trans (add_nonneg (mul_nonneg hr ha') (mul_nonneg hs hb'))
  · exact segment_bound h fun j hj => (ht j hj).1.trans (h2 1 (ratio j) zero_le_one (by unfold ratio; positivity))
  · rw [add_comm]
    apply segment_bound h
    intro j hj
    rw [add_comm]
    exact (ht j hj).2.trans (h2 (ratio j) 1 (by unfold ratio; positivity) zero_le_one)

theorem free_plane {c : Certificate} {x y : Node} {charge : Node → Node → ℝ}
    (hc : 0 ≤ charge x y)
    (he : ∀ a, c.ok x.i a → ∀ b, c.ok y.i b → c.edge x.i y.i a b ≤ 0) :
    PairPlane c charge x y := by
  refine ⟨0,0,le_rfl,le_rfl,by simpa using hc,?_⟩
  intro a ha b hb
  simpa using he a ha b hb

/-- A single interpolation, including its cost at the maximum variance point. -/
theorem movement_interpolation (u x t k : ℝ) (hk : k ≤ 1/100)
    (hk' : 0 ≤ k) :
    (1-t)*k*(u-x)^2 + t*k*(u-(x+1/50))^2 ≤
      k*(u-(x+t/50))^2 + 1/1000000 := by
  nlinarith only [mul_nonneg hk' (sq_nonneg (t-1/2)),hk]

theorem source_interpolation (u x t risk lo hi : ℝ) (ht : 0 ≤ t) (ht' : t ≤ 1)
    (hl : lo ≤ 1/100*(u-x)^2 + risk) (hh : hi ≤ 1/100*(u-(x+1/50))^2 + risk) :
    (1-t)*lo + t*hi - 1/1000000 ≤ 1/100*(u-(x+t/50))^2 + risk := by
  linarith only [movement_interpolation u x t (1/100) le_rfl (by norm_num),
    mul_le_mul_of_nonneg_left hl (sub_nonneg.mpr ht'), mul_le_mul_of_nonneg_left hh ht]

theorem center_interpolation (u x t : ℝ) :
    (1-t)*(98975/10000000)*(u-x)^2 + t*(98975/10000000)*(u-(x+1/50))^2 ≤
      (98975/10000000)*(u-(x+t/50))^2 + 1/1000000 :=
  movement_interpolation u x t _ (by norm_num) (by norm_num)

theorem unit_conversion (i s : ℕ) :
    move i s / 10^9 = (98975/10000000) * (((i : ℝ)-s)/50)^2 := by
  unfold move
  ring

def gross (c : Certificate) (charge : Node → Node → ℝ) (xs : List Node) : ℝ :=
  (H*(∑ s ∈ sites, c.u s) + pathCost charge xs) / 10^21

set_option maxRecDepth 20000 in
theorem central {c : Certificate} {charge : Node → Node → ℝ} {xs : List Node}
    (hv : Valid c charge xs) (hu : ∀ s ∈ sites, total xs s ≤ c.u s)
    (hm : 999998098035 ≤ ∑ s ∈ sites, c.u s)
    (hl : -127781076144050000000 ≤ c.floor) :
    5221658150225 / (10:ℝ)^14 ≤ gross c charge xs - 1/1000000 - 1/1000000 := by
  have hp := path_lower hv hu
  unfold gross H
  unfold H at hp
  generalize (∑ s ∈ sites, c.u s) = S at hp hm ⊢
  generalize pathCost charge xs = P at hp ⊢
  linarith only [hp, hm, hl]

theorem with_tail {c : Certificate} {charge : Node → Node → ℝ} {xs : List Node}
    (hv : Valid c charge xs) (hu : ∀ s ∈ sites, total xs s ≤ c.u s)
    (hm : 999998098035 ≤ ∑ s ∈ sites, c.u s)
    (hl : -127781076144050000000 ≤ c.floor) :
    522165826446 / (10:ℝ)^13 <
      gross c charge xs - 1/1000000 - 1/1000000 + tailExpr (1/100) (1251/50) :=
  by
    have h := Four.one_arithmetic
    have k := central hv hu hm hl
    generalize tailExpr (1/100) (1251/50) = T at h ⊢
    generalize gross c charge xs = G at k ⊢
    linarith only [h, k]

end
end Four.Price
