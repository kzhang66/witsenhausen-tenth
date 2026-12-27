module

public import WitsBounds.C3ProfVec
public import WitsBounds.C3ProfFan
public import WitsBounds.C3ProfCone

@[expose] public section

/- AI-assisted. A packed verifier for partition certificates.
   The integer comparisons at a leaf cover every pair of its indices.
   Splits use half-open intervals. -/
namespace ContactsV3.Hats.Check
open Fast
noncomputable section
set_option maxHeartbeats 3600000
set_option maxRecDepth 16384

inductive Tile where
  | c (m : ℕ)
  | f (p q m j b : ℕ)
  | a (p P q Q m r s j k : ℕ)
  | w (p P q Q m r s j k b : ℕ) (fan : Fan)
  | x (n : ℕ) (l r : Tile)
  | y (n : ℕ) (l r : Tile)

def pay (v w : Vec) (l h g z m r s b o U V a c : ℕ) : Bool :=
  test v v.loss l h (40000000*r) U (m+o+40000000*b+a*U) (capC+capL*U) &&
  test w w.keep g z (40000000*s) V (c*V) (m+capL*V)

def box (v : Vec) (l h p P : ℕ) : Bool :=
  Nat.ble p (digit v.p l) && Nat.ble (digit v.p (h-1)) P

def prices (v : Vec) (l h A a : ℕ) : Bool :=
  Nat.ble capL (digit v.l l + a) && Nat.ble (digit v.l (h-1) + A) capL

def check (M : Moments) (i j : ℕ) (t : ℕ → ℕ) (v w : Vec) :
    Tile → ℕ → ℕ → ℕ → ℕ → Bool
  | .c m, l, h, g, z => pay v w l h g z m 0 0 0 0 0 0 0 0
  | .f p q m k b, l, h, g, z =>
    Nat.ble p (digit v.p l) && Nat.ble q (digit w.p g) && quote t p q k b &&
    pay v w l h g z m 0 0 b 0 0 0 0 0
  | .a p P q Q m r s k u, l, h, g, z =>
    box v l h p P && box w g z q Q && cone t p P q Q r s k u &&
    pay v w l h g z m r s 0 0 0 0 0 0
  | .w p P q Q m r s k u b e, l, h, g, z =>
    box v l h p P && box w g z q Q &&
    (((r == 0) && (s == 0) && quote t p q k b) ||
      ((b == 0) && cone t p P q Q r s k u)) &&
    prices v l h e.A e.a && prices w g z e.B e.b && decide (Good M i j e) &&
    pay v w l h g z m r s b e.o e.U e.V e.a e.b
  | .x n a b, l, h, g, z =>
    Nat.ble (l+n) h && check M i j t v w a l (l+n) g z && check M i j t v w b (l+n) h g z
  | .y n a b, l, h, g, z =>
    Nat.ble (g+n) z && check M i j t v w a l h g (g+n) && check M i j t v w b l h (g+n) z

def Paid (i j : ℕ) (x y : State) : Prop :=
  x.credit+y.fee ≤ y.credit + over i j x.lam y.lam + 40000000*weight (j-i) x.p y.p

structure Inside (v : Vec) (xs : List State) (x : State) (k l h : ℕ) : Prop where
  ok : Authentic v xs
  enc : Enc v k x
  lo : l ≤ k
  hi : k < h
  top : h ≤ v.n

variable {v w : Vec} {xs ys : List State} {x y : State} {u t l h g z : ℕ}

theorem Inside.left (a : Inside v xs x u l h) {m : ℕ} (hm : u < m) (hh : m ≤ h) :
    Inside v xs x u l m := ⟨a.ok,a.enc,a.lo,hm,hh.trans a.top⟩

theorem Inside.right (a : Inside v xs x u l h) {m : ℕ} (hm : m ≤ u) :
    Inside v xs x u m h := ⟨a.ok,a.enc,hm,a.hi,a.top⟩

theorem Inside.min (a : Inside v xs x u l h) {p : ℕ} (hp : p ≤ digit v.p l) :
    p ≤ x.p := (hp.trans (a.ok.sorted l u a.lo (a.hi.trans_le a.top)).1).trans_eq a.enc.1

theorem Inside.boxed (a : Inside v xs x u l h) {p P : ℕ} (hp : box v l h p P = true) :
    p ≤ x.p ∧ x.p ≤ P := by
  simp only [box,Bool.and_eq_true,Nat.ble_eq] at hp
  have hu := a.hi
  have hh := a.top
  exact ⟨a.min hp.1,a.enc.1.symm.trans_le
    ((a.ok.sorted u (h-1) (by omega) (by omega)).1.trans hp.2)⟩

theorem Inside.rangePrice (a : Inside v xs x u l h) {b B : ℕ}
    (hb : prices v l h B b = true) : B ≤ x.lam ∧ x.lam ≤ b := by
  simp only [prices,Bool.and_eq_true,Nat.ble_eq] at hb
  have hu := a.hi
  have hh := a.top
  have hs := (a.ok.sorted u (h-1) (by omega) (by omega)).2
  have ht := (a.ok.sorted l u a.lo (hu.trans_le hh)).2
  have he := a.enc.2.1
  omega

theorem paid_ok {i j m r s b o U V a c : ℕ}
    (hv : Inside v xs x u l h) (hw : Inside w ys y t g z)
    (hp : pay v w l h g z m r s b o U V a c = true)
    (hb : b+r*x.p+s*y.p ≤ weight (j-i) x.p y.p)
    (ho : o+U*(a-x.lam)+V*(c-y.lam) ≤ over i j x.lam y.lam) :
    Paid i j x y := by
  rw [pay,Bool.and_eq_true] at hp
  have hx := left_ok hv.ok hv.enc hp.1 hv.lo hv.hi (hv.hi.trans_le hv.top)
  have hy := right_ok hw.ok hw.enc hp.2 hw.lo hw.hi (hw.hi.trans_le hw.top)
  have h1 : a*U ≤ x.lam*U + U*(a-x.lam) := by
    rw [mul_comm U,← add_mul]
    exact Nat.mul_le_mul_right _ (by omega)
  have h2 : c*V ≤ y.lam*V + V*(c-y.lam) := by
    rw [mul_comm V,← add_mul]
    exact Nat.mul_le_mul_right _ (by omega)
  unfold Paid
  linarith only [hx,hy,h1,h2,hb,ho]

theorem check_ok {M : Moments} (hm : Aligned M) {i j : ℕ} (hij : i+445 ≤ j) (hj : j ≤ 6000)
    {tab : ℕ → ℕ} (ht : Table (j-i) tab)
    (hv : Inside v xs x u l h) (hw : Inside w ys y t g z)
    {tree : Tile} (hf : check M i j tab v w tree l h g z = true) : Paid i j x y := by
  induction tree generalizing l h g z with
  | c m =>
    rw [check] at hf
    exact paid_ok hv hw hf (by simp) (by simp)
  | f p q m k b =>
    simp only [check,Bool.and_eq_true,Nat.ble_eq] at hf
    obtain ⟨⟨⟨h1,h2⟩,ha⟩,hp⟩ := hf
    exact paid_ok hv hw hp (by simpa using flat_ok ht ha (hv.min h1) (hw.min h2)) (by simp)
  | a p P q Q m r s k k' =>
    simp only [check,Bool.and_eq_true] at hf
    obtain ⟨⟨⟨h1,h2⟩,ha⟩,hp⟩ := hf
    obtain ⟨h3,h4⟩ := hv.boxed h1
    obtain ⟨h5,h6⟩ := hw.boxed h2
    exact paid_ok hv hw hp (by simpa using cone_ok ht ha h3 h4 h5 h6) (by simp)
  | w p P q Q m r s k k' b e =>
    simp only [check,Bool.and_eq_true,Bool.or_eq_true,beq_iff_eq,decide_eq_true_eq] at hf
    obtain ⟨⟨⟨⟨⟨⟨h1,h2⟩,ha⟩,h3⟩,h4⟩,he⟩,hp⟩ := hf
    obtain ⟨h5,h6⟩ := hv.boxed h1
    obtain ⟨h7,h8⟩ := hw.boxed h2
    obtain ⟨h9,h10⟩ := hv.rangePrice h3
    obtain ⟨h11,h12⟩ := hw.rangePrice h4
    refine paid_ok hv hw hp ?_ (fan_ok hm hij hj he h9 h10 h11 h12)
    rcases ha with ⟨⟨rfl,rfl⟩,ha⟩|⟨rfl,ha⟩
    · simpa using flat_ok ht ha h5 h7
    · simpa using cone_ok ht ha h5 h6 h7 h8
  | x n a b ih jh =>
    simp only [check,Bool.and_eq_true,Nat.ble_eq] at hf
    rcases lt_or_ge u (l+n) with hu|hu
    · exact ih (hv.left hu hf.1.1) hw hf.1.2
    · exact jh (hv.right hu) hw hf.2
  | y n a b ih jh =>
    simp only [check,Bool.and_eq_true,Nat.ble_eq] at hf
    rcases lt_or_ge t (g+n) with hu|hu
    · exact ih hv (hw.left hu hf.1.1) hf.1.2
    · exact jh hv (hw.right hu) hf.2

theorem full {M : Moments} (hm : Aligned M) {i j : ℕ} (hij : i+445 ≤ j) (hj : j ≤ 6000)
    {tab : ℕ → ℕ} (ht : Table (j-i) tab)
    (hv : Authentic v xs) (hw : Authentic w ys)
    {tree : Tile} (hf : check M i j tab v w tree 0 v.n 0 w.n = true) :
    ∀ x ∈ xs, ∀ y ∈ ys, Paid i j x y := by
  intro x hx y hy
  obtain ⟨a,ha,he⟩ := hv.covers x hx
  obtain ⟨b,hb,hf'⟩ := hw.covers y hy
  exact check_ok hm hij hj ht ⟨hv,he,zero_le,ha,le_rfl⟩ ⟨hw,hf',zero_le,hb,le_rfl⟩ hf
end
end ContactsV3.Hats.Check
