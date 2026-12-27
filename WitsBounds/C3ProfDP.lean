module

public import WitsBounds.C3ProfData
public import WitsBounds.C3ProfLedger

@[expose] public section

/- AI-assisted. Interpolate mass and price in the integer witness. -/
namespace ContactsV3.Bell
open Four
open ContactsV3.Hats
noncomputable section
set_option maxHeartbeats 2200000
set_option maxRecDepth 16384


def base (i s : ℕ) := 10^9*(move (site i) (site s)-Price.cap)
def scaleR (i s : ℕ) := reduced (site i) (site s)

theorem J_eq (i : ℕ) : (J i:ℝ)/2000 = ContactsV3.Anchor.u (site i) := by
  unfold J ContactsV3.Anchor.u site
  push_cast
  rw [show ((i:ℝ)-3000)/100 = ((i:ℝ)-3000)*(1/100) by ring]
  have hm : min 10 (((i:ℝ)-3000)*(1/100)) = min 1000 ((i:ℝ)-3000)*(1/100) := by
    rcases le_total ((i:ℝ)-3000) 1000 with h|h
    · rw [min_eq_right h,min_eq_right (by linarith)]
    · rw [min_eq_left h,min_eq_left (by linarith)];ring
  rw [hm]
  rcases le_total (min 1000 ((i:ℝ)-3000)) (-1000) with h|h
  · rw [max_eq_left h,max_eq_left (by linarith)];ring
  · rw [max_eq_right h,max_eq_right (by linarith)];ring

theorem lobe_lower (i s l : ℕ) :
    -base i s - (l:ℝ)*scaleR i s ≤ (lobeN i s l:ℝ)/40000000 := by
  have hy : (1008000:ℝ)-(l:ℝ)*2475/1000000 ≤ Y l := by
    have hd : (↑(l*2475/1000000:ℕ):ℝ) ≤ (l:ℝ)*2475/1000000 := by
      have h : (↑(l*2475/1000000:ℕ):ℝ) ≤ (↑(l*2475:ℕ):ℝ)/↑(1000000:ℕ) := Nat.cast_div_le
      push_cast at h
      exact h
    have hs : 1008000 ≤ Y l + l*2475/1000000 := by unfold Y; omega
    have hs' : (1008000:ℝ) ≤ (Y l:ℝ)+↑(l*2475/1000000:ℕ) := by exact_mod_cast hs
    linarith only [hd,hs']
  have hb : (poly i s l:ℝ) ≤ (lobeN i s l:ℝ) := by
    exact_mod_cast Int.self_le_toNat (poly i s l)
  apply le_trans _ (div_le_div_of_nonneg_right hb (by norm_num))
  unfold base scaleR move reduced
  rw [← J_eq]
  unfold site Price.cap TiltedRisk.lobe TiltedRisk.rhoDown TiltedRisk.K TiltedRisk.alpha poly
  push_cast
  linarith only [mul_le_mul_of_nonneg_right hy
    (sq_nonneg (20*((s:ℝ)-i)+(J i:ℝ)))]

structure Knot where
  p : ℝ
  lamN : ℕ
  pen : ℝ
  v : ℝ

def Knot.lam (a : Knot) : ℝ := a.lamN

structure Node where
  i : ℕ
  qty : ℕ → ℝ
  a : Knot
  b : Knot
  t : ℝ

def avg (x : Node) (f : Knot → ℝ) : ℝ := (1-x.t)*f x.a + x.t*f x.b

def both (x y : Node) (f : Knot → Knot → ℝ) : ℝ :=
  avg x fun a => avg y (f a)

def lobe (i s : ℕ) (a : Knot) : ℝ := (lobeN i s a.lamN:ℝ)/40000000
def shade (x : Node) (s : ℕ) : ℝ := avg x (lobe x.i s)
def used (x : Node) : ℝ := ∑ s ∈ sites, x.qty s * scaleR x.i s
def fee (u : ℕ → ℝ) (i : ℕ) (a : Knot) : ℝ :=
  (∑ s ∈ sites, u s * lobe i s a) + a.p*a.lam + a.pen
def ov (u : ℕ → ℝ) (i j : ℕ) (a b : Knot) : ℝ :=
  ∑ s ∈ sites, u s * min (lobe i s a) (lobe j s b)

def discount (x : Node) : ℝ := (x.b.p - x.a.p) * (x.a.lam - x.b.lam) / 4

structure Legal (ok : ℕ → Knot → Prop) (x : Node) : Prop where
  left : ok x.i x.a
  right : ok x.i x.b
  lo : 0 ≤ x.t
  hi : x.t ≤ 1
  qty : ∀ s ∈ sites, 0 ≤ x.qty s
  mass : x.a.p ≤ x.b.p
  price : x.b.lam ≤ x.a.lam
  penA : discount x ≤ x.a.pen
  penB : discount x ≤ x.b.pen
  clip : used x = avg x Knot.p ∨ (avg x Knot.p ≤ used x ∧ avg x Knot.lam = 0)

theorem avg_mono {ok : ℕ → Knot → Prop} {x : Node} (hx : Legal ok x)
    {f g : Knot → ℝ} (h : ∀ a, ok x.i a → f a ≤ g a) : avg x f ≤ avg x g :=
  add_le_add (mul_le_mul_of_nonneg_left (h _ hx.left) (sub_nonneg.mpr hx.hi))
    (mul_le_mul_of_nonneg_left (h _ hx.right) hx.lo)

theorem avg_const (x : Node) (c : ℝ) : avg x (fun _ => c) = c := by
  unfold avg
  ring

theorem avg_sum (x : Node) (f : ℕ → Knot → ℝ) :
    avg x (fun a => ∑ s ∈ sites, f s a) = ∑ s ∈ sites, avg x (f s) := by
  simp only [avg, Finset.mul_sum, Finset.sum_add_distrib]

theorem both_mono {ok : ℕ → Knot → Prop} {x y : Node} (hx : Legal ok x) (hy : Legal ok y)
    {f g : Knot → Knot → ℝ}
    (h : ∀ a, ok x.i a → ∀ b, ok y.i b → f a b ≤ g a b) : both x y f ≤ both x y g :=
  avg_mono hx fun a ha => avg_mono hy (h a ha)

theorem penalty {ok : ℕ → Knot → Prop} {x : Node} (hx : Legal ok x) :
    used x * avg x Knot.lam ≤ avg x (fun a => a.p * a.lam + a.pen) := by
  have he : used x * avg x Knot.lam = avg x Knot.p * avg x Knot.lam := by
    rcases hx.clip with h|⟨_,h⟩
    · rw [h]
    · rw [h]; ring
  rw [he]
  have hp := Four.price_interpolation x.t (x.b.p-x.a.p) (x.a.lam-x.b.lam)
    (sub_nonneg.mpr hx.mass) (sub_nonneg.mpr hx.price)
  have hA := mul_le_mul_of_nonneg_left hx.penA (sub_nonneg.mpr hx.hi)
  have hB := mul_le_mul_of_nonneg_left hx.penB hx.lo
  unfold discount at hA hB
  simp only [avg]
  linarith only [hp, hA, hB]

theorem shade_nonneg {ok : ℕ → Knot → Prop} {x : Node} (hx : Legal ok x) (s : ℕ) :
    0 ≤ shade x s := by
  have h := avg_mono hx (f := fun _ => 0) (g := lobe x.i s) (fun _ _ => by unfold lobe; positivity)
  rwa [avg_const] at h

theorem price_lobe {ok : ℕ → Knot → Prop} {x : Node} (hx : Legal ok x) (s : ℕ) :
    -base x.i s ≤ shade x s + avg x Knot.lam*scaleR x.i s := by
  have h := avg_mono hx (f := fun a => -base x.i s - a.lam*scaleR x.i s) (g := lobe x.i s)
    (fun a _ => lobe_lower x.i s a.lamN)
  simp only [shade, avg] at h ⊢
  linarith only [h]

def excess (x : Node) : ℝ := ∑ s ∈ sites, x.qty s * base x.i s
def reserve (u : ℕ → ℝ) (x : Node) : ℝ :=
  ∑ s ∈ sites, (u s - x.qty s) * shade x s

theorem fee_bound {ok : ℕ → Knot → Prop} {x : Node} (hx : Legal ok x) (u : ℕ → ℝ) :
    reserve u x ≤ excess x + avg x (fee u x.i) := by
  have h := penalty hx
  have he : avg x (fee u x.i) = (∑ s ∈ sites, u s * shade x s) +
      avg x (fun a => a.p * a.lam + a.pen) := by
    have hs : (∑ s ∈ sites, u s * shade x s) =
        avg x (fun a => ∑ s ∈ sites, u s * lobe x.i s a) := by
      rw [avg_sum x (fun s a => u s * lobe x.i s a)]
      apply Finset.sum_congr rfl
      intro s _
      simp only [shade, avg]
      ring
    rw [hs]
    simp only [fee, avg]
    ring
  rw [he]
  refine le_trans ?_ (add_le_add le_rfl (add_le_add le_rfl h))
  unfold reserve excess used
  rw [Finset.sum_mul, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro s hs
  linarith only [mul_le_mul_of_nonneg_left (price_lobe hx s) (hx.qty s hs)]

def total : List Node → ℕ → ℝ
  | [], _ => 0
  | x :: xs, s => x.qty s + total xs s

def margin (u : ℕ → ℝ) (x : Node) (xs : List Node) : ℝ :=
  ∑ s ∈ sites, (u s - total (x::xs) s) * shade x s

def meanOverlap (x y : Node) (s : ℕ) : ℝ :=
  both x y fun a b => min (lobe x.i s a) (lobe y.i s b)

theorem overlap_mix (x y : Node) (u : ℕ → ℝ) :
    both x y (ov u x.i y.i) = ∑ s ∈ sites, u s * meanOverlap x y s := by
  unfold both ov meanOverlap
  simp only [both, avg, Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro s _
  ring

theorem reserve_merge {ok : ℕ → Knot → Prop} {x y : Node} (hx : Legal ok x)
    (hy : Legal ok y) (u : ℕ → ℝ) (ys : List Node)
    (ht : ∀ s ∈ sites, 0 ≤ total (y::ys) s ∧ total (y::ys) s ≤ u s) :
    margin u x (y::ys) + both x y (ov u x.i y.i) ≤ reserve u x + margin u y ys := by
  rw [overlap_mix]
  unfold reserve margin
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro s hs
  have hl : meanOverlap x y s ≤ shade x s := by
    refine le_trans (both_mono hx hy (g := fun a _ => lobe x.i s a)
      (f := fun a b => min (lobe x.i s a) (lobe y.i s b))
      (fun _ _ _ _ => min_le_left _ _)) ?_
    simp only [both, avg_const, shade, le_refl]
  have hr : meanOverlap x y s ≤ shade y s := by
    refine le_trans (both_mono hx hy (g := fun _ b => lobe y.i s b)
      (f := fun a b => min (lobe x.i s a) (lobe y.i s b))
      (fun _ _ _ _ => min_le_right _ _)) ?_
    simp only [both, avg_const, shade, le_refl]
  rw [total]
  linarith only [mul_le_mul_of_nonneg_left hl (ht s hs).1,
    mul_le_mul_of_nonneg_left hr (sub_nonneg.mpr (ht s hs).2)]

structure Certificate where
  u : ℕ → ℝ
  ok : ℕ → Knot → Prop
  edge : ℕ → ℕ → Knot → Knot → ℝ
  floor : ℝ
  empty : floor ≤ 0
  start : ∀ j b, ok j b → b.v + fee u j b ≤ 0
  stop : ∀ i a, ok i a → floor ≤ a.v
  step : ∀ i j, i + 445 ≤ j → ∀ a, ok i a → ∀ b, ok j b →
    b.v + fee u j b ≤ a.v + ov u i j a b + edge i j a b

/-- This hypothesis is a pointwise upper plane on knot charges and a lower
bound for the actual pair. The plane may depend on both assigned masses. -/
def PairPlane (c : Certificate) (charge : Node → Node → ℝ) (x y : Node) : Prop :=
  ∃ r s : ℝ, 0 ≤ r ∧ 0 ≤ s ∧ r * used x + s * used y ≤ charge x y ∧
    ∀ a, c.ok x.i a → ∀ b, c.ok y.i b → c.edge x.i y.i a b ≤ r*a.p+s*b.p

theorem clip_mass {ok : ℕ → Knot → Prop} {x : Node} (hx : Legal ok x) :
    avg x Knot.p ≤ used x := by
  rcases hx.clip with h|h
  · exact h.ge
  · exact h.1

theorem pair_mix {c : Certificate} {x y : Node} {charge : Node → Node → ℝ}
    (hx : Legal c.ok x) (hy : Legal c.ok y) (hp : PairPlane c charge x y) :
    both x y (c.edge x.i y.i) ≤ charge x y := by
  obtain ⟨r,s,hr,hs,hcost,hk⟩ := hp
  refine le_trans (both_mono hx hy (g := fun a b => r*a.p+s*b.p) hk) ?_
  refine le_trans ?_ ((add_le_add (mul_le_mul_of_nonneg_left (clip_mass hx) hr)
    (mul_le_mul_of_nonneg_left (clip_mass hy) hs)).trans hcost)
  apply le_of_eq
  simp only [both, avg]
  ring

theorem next_mix {c : Certificate} {x y : Node} {charge : Node → Node → ℝ}
    (hx : Legal c.ok x) (hy : Legal c.ok y)
    (hgap : x.i + 445 ≤ y.i) (hp : PairPlane c charge x y) :
    avg y Knot.v + avg y (fee c.u y.i) ≤
      avg x Knot.v + both x y (ov c.u x.i y.i) + charge x y := by
  refine le_trans ?_ (add_le_add le_rfl (pair_mix hx hy hp))
  have hh := both_mono hx hy (f := fun _ b => b.v + fee c.u y.i b)
    (g := fun a b => a.v + ov c.u x.i y.i a b + c.edge x.i y.i a b)
    (c.step x.i y.i hgap)
  simp only [both, avg] at hh ⊢
  linarith only [hh]

/-- Lists are traversed from right to left. -/
inductive Valid (c : Certificate) (charge : Node → Node → ℝ) : List Node → Prop
  | nil : Valid c charge []
  | single {x : _} : Legal c.ok x → Valid c charge [x]
  | more {x y xs : _} : Legal c.ok y → Valid c charge (x::xs) →
      x.i + 445 ≤ y.i → PairPlane c charge x y → Valid c charge (y::x::xs)

def pathCost (charge : Node → Node → ℝ) : List Node → ℝ
  | [] => 0
  | [x] => excess x
  | y :: x :: xs => excess y + charge x y + pathCost charge (x::xs)

theorem head_legal {c : Certificate} {charge : Node → Node → ℝ} {x : Node} {xs : List Node}
    (hv : Valid c charge (x::xs)) : Legal c.ok x := by
  cases hv with
  | single h => exact h
  | more h _ _ _ => exact h

theorem total_nonneg {c : Certificate} {charge : Node → Node → ℝ} {xs : List Node}
    (hv : Valid c charge xs) (s : ℕ) (hs : s ∈ sites) : 0 ≤ total xs s := by
  induction hv with
  | nil => exact le_rfl
  | single hx => simpa only [total, add_zero] using hx.qty s hs
  | more hy _ _ _ ih => exact add_nonneg (hy.qty s hs) ih

theorem terminal_mix {c : Certificate} {x : Node} (hx : Legal c.ok x) :
    avg x Knot.v + avg x (fee c.u x.i) ≤ 0 := by
  have h := avg_mono hx (f := fun a => a.v + fee c.u x.i a) (g := fun _ => 0) (c.start x.i)
  simp only [avg] at h ⊢
  linarith only [h]

theorem path_induction {c : Certificate} {charge : Node → Node → ℝ}
    {xs : List Node} (hv : Valid c charge xs)
    (hu : ∀ s ∈ sites, total xs s ≤ c.u s) :
    ∀ x ys, xs = x::ys → avg x Knot.v + margin c.u x ys ≤ pathCost charge xs := by
  induction hv with
  | nil => intro _ _ h; cases h
  | @single x hx =>
    intro y ys he
    cases he
    rw [pathCost]
    have hm : margin c.u x [] = reserve c.u x := by
      simp only [margin, reserve, total, add_zero]
    rw [hm]
    linarith only [fee_bound hx c.u, terminal_mix (c := c) hx]
  | @more x y xs hy hv hg hp ih =>
    intro z zs he
    cases he
    have hx := head_legal hv
    have hu' : ∀ s ∈ sites, total (x::xs) s ≤ c.u s := by
      intro s hs
      exact le_trans (le_add_of_nonneg_left (hy.qty s hs)) (hu s hs)
    have hm := reserve_merge hy hx c.u xs fun s hs => ⟨total_nonneg hv s hs, hu' s hs⟩
    have symm : both y x (ov c.u y.i x.i) = both x y (ov c.u x.i y.i) := by
      rw [overlap_mix, overlap_mix]
      apply Finset.sum_congr rfl
      intro s _
      simp only [meanOverlap, both, avg, min_comm (lobe y.i s _) (lobe x.i s _)]
      ring
    rw [symm] at hm
    rw [pathCost]
    linarith only [fee_bound hy c.u, next_mix hx hy hg hp, ih hu' x xs rfl, hm]

theorem path_lower {c : Certificate} {charge : Node → Node → ℝ}
    {xs : List Node} (hv : Valid c charge xs)
    (hu : ∀ s ∈ sites, total xs s ≤ c.u s) : c.floor ≤ pathCost charge xs := by
  cases xs with
  | nil => exact c.empty
  | cons x xs =>
    have hx := head_legal hv
    have h := avg_mono hx (f := fun _ => c.floor) (g := Knot.v) (c.stop x.i)
    rw [avg_const] at h
    have hnn : 0 ≤ margin c.u x xs := Finset.sum_nonneg fun s hs =>
      mul_nonneg (sub_nonneg.mpr (hu s hs)) (shade_nonneg hx s)
    exact h.trans ((le_add_of_nonneg_right hnn).trans (path_induction hv hu x xs rfl))

end
end ContactsV3.Bell
