module
public import WitsBounds.C3FastDirect
@[expose] public section
/-! AI-assisted. A leaf tests numbers which it has just computed from the certificate. The comparisons that hold
by construction are left out here, and the coefficients of the quadratics are computed once. All intermediate numbers are passed as arguments
of functions, in one substitution; the kernel remembers the value of a closed term, so sharing costs nothing. -/
namespace ContactsV3.Hats.Check
open Fast
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 3200000
def pos0 (i l : ℕ) := 7200000000000000 + Y l * shift i * shift i
def neg0 (i l : ℕ) := 39999900*l + 40000000000*i*i
def neg1 (i l : ℕ) := 40*Y l*shift i
def horner (a b c s : ℕ) := (c*s+b)*s+a
def dot (a b c x y z : ℕ) := a*x+b*y+c*z
/-- the comparison of the two quadratics at `s` -/
def under (a b c x y z s : ℕ) : Bool := Nat.ble (horner a b c s) (horner x y z s)

theorem lower_under (i j s a b : ℕ) : lower i j s a b =
    under (pos0 i a+neg0 j b) (80000000000*i+neg1 j b) (400*Y a+40000000000)
      (pos0 j b+neg0 i a) (80000000000*j+neg1 i a) (400*Y b+40000000000) s := by
  unfold lower under
  congr 1
  · unfold pos neg horner pos0 neg0 neg1; ring
  · unfold pos neg horner pos0 neg0 neg1; ring

theorem high_dot (M : Moments) (i j a b l k z : ℕ) : high M i j a b l k z =
    dot (pos0 j b+neg0 i a) (80000000000*j+neg1 i a) (400*Y b+40000000000) (M.z k) (M.p k) (M.q k)
    + dot (neg0 j b) (neg1 j b) 40000000000 (M.z l) (M.p l) (M.q l)
    + dot (pos0 i a) (80000000000*i) (400*Y a) (M.z z) (M.p z) (M.q z) := by
  unfold high posM negM pos neg dot pos0 neg0 neg1; ring
theorem low_dot (M : Moments) (i j a b l k z : ℕ) : low M i j a b l k z =
    dot (pos0 i a+neg0 j b) (80000000000*i+neg1 j b) (400*Y a+40000000000) (M.z k) (M.p k) (M.q k)
    + dot (pos0 j b) (80000000000*j) (400*Y b) (M.z l) (M.p l) (M.q l)
    + dot (neg0 i a) (neg1 i a) 40000000000 (M.z z) (M.p z) (M.q z) := by
  unfold low posM negM pos neg dot pos0 neg0 neg1; ring

def orders (x1 x2 x3 x4 x5 : ℕ) : Bool :=
  Nat.ble x1 x2 && Nat.ble x2 x3 && Nat.ble x3 x4 && Nat.ble x4 x5 && Nat.ble x5 6001

/-- the last step: everything has been computed -/
def end7 (tab : ℕ → ℕ) (v w : Vec) (l h g z p P q Q k r s u y a b o U V m : ℕ) : Bool :=
  (((r == 0) && (s == 0) && quote tab p q k y) || ((y == 0) && cone tab p P q Q r s k u)) &&
  pay v w l h g z m r s y o U V a b
/-- the comparisons of quadratics; `t` is the certificate word for the last amount, `d` the constant one -/
def mid7 (i j : ℕ) (x1 x2 x3 x4 x5 a b A B c0 c1 c2 d0 d1 d2 : ℕ) : Bool :=
  orders x1 x2 x3 x4 x5 &&
  ((x1 == x2) || lower j i (x2-1) B a) && ((x1 == x3) || under d0 d1 d2 c0 c1 c2 (x3-1)) &&
  ((x3 == x5) || under c0 c1 c2 d0 d1 d2 x3) && ((x4 == x5) || lower i j x4 A b)

def fin8 (tab : ℕ → ℕ) (v w : Vec) (l h g z p P q Q k r s u y a b U V m H L : ℕ) : Bool :=
  Nat.ble L H && end7 tab v w l h g z p P q Q k r s u y a b (H-L) U V m
def high8 (M : Moments) (i a x1 x3 x5 p0 N0 N1 d0 d1 d2 : ℕ) : ℕ :=
  dot d0 d1 d2 (M.z x3) (M.p x3) (M.q x3) + dot N0 N1 40000000000 (M.z x1) (M.p x1) (M.q x1) +
  dot p0 (80000000000*i) (400*Y a) (M.z x5) (M.p x5) (M.q x5)
def low8 (M : Moments) (j b x1 x3 x5 P0 n0 n1 c0 c1 c2 : ℕ) : ℕ :=
  dot c0 c1 c2 (M.z x3) (M.p x3) (M.q x3) + dot P0 (80000000000*j) (400*Y b) (M.z x1) (M.p x1) (M.q x1) +
  dot n0 n1 40000000000 (M.z x5) (M.p x5) (M.q x5)
def last8 (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z p P q Q k r s u y x1 x2 x3 x4 x5 a b LA LB U V m p0 n0 n1 P0 N0 N1 c0 c1 c2 d0 d1 d2 : ℕ) : Bool :=
  mid7 i j x1 x2 x3 x4 x5 a b (capL-LA) (capL-LB) c0 c1 c2 d0 d1 d2 &&
  fin8 tab v w l h g z p P q Q k r s u y a b U V m
    (high8 M i a x1 x3 x5 p0 N0 N1 d0 d1 d2) (low8 M j b x1 x3 x5 P0 n0 n1 c0 c1 c2)
def next8 (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z p P q Q k r s u y x1 x2 x3 x4 x5 a b LA LB U V m p0 n0 n1 P0 N0 N1 : ℕ) : Bool :=
  last8 M i j tab v w l h g z p P q Q k r s u y x1 x2 x3 x4 x5 a b LA LB U V m p0 n0 n1 P0 N0 N1
    (p0+N0) (80000000000*i+N1) (400*Y a+40000000000) (P0+n0) (80000000000*j+n1) (400*Y b+40000000000)
def core8 (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z p P q Q k r s u y x1 x2 x3 x4 x5 a b LA LB V m : ℕ) : Bool :=
  Nat.ble LA capL && Nat.ble LB capL && Nat.ble (M.z x4) (M.z x5) && Nat.ble (M.z x1) (M.z x2) &&
  next8 M i j tab v w l h g z p P q Q k r s u y x1 x2 x3 x4 x5 a b LA LB ((M.z x5-M.z x4)*39999900) V m
    (pos0 i a) (neg0 i a) (neg1 i a) (pos0 j b) (neg0 j b) (neg1 j b)

theorem core8_eq (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec)
    (l h g z k r s u y x1 x2 x3 x4 x5 m : ℕ) :
    core8 M i j tab v w l h g z (digit v.p l) (digit v.p (h-1)) (digit w.p g) (digit w.p (z-1)) k r s u y
      x1 x2 x3 x4 x5 (capL-digit v.l l) (capL-digit w.l g) (digit v.l (h-1)) (digit w.l (z-1))
      ((M.z x2-M.z x1)*39999900) m =
    last M i j tab v w l h g z (digit v.p l) (digit v.p (h-1)) (digit w.p g) (digit w.p (z-1)) k r s u y
      x1 x2 x3 x4 x5 (capL-digit v.l l) (capL-digit w.l g) (capL-digit v.l (h-1)) (capL-digit w.l (z-1))
      (high M i j (capL-digit v.l l) (capL-digit w.l g) x1 x3 x5 -
        low M i j (capL-digit v.l l) (capL-digit w.l g) x1 x3 x5)
      ((M.z x5-M.z x4)*39999900) ((M.z x2-M.z x1)*39999900) m := by
  have ha (x : ℕ) : Nat.ble capL (x+(capL-x)) = true := by rw [Nat.ble_eq]; omega
  have hb (x : ℕ) : Nat.ble (x+(capL-x)) capL = Nat.ble x capL := by
    rw [Bool.eq_iff_iff,Nat.ble_eq,Nat.ble_eq]; omega
  have hc (x y : ℕ) : Nat.ble ((x-y)*39999900+y*39999900) (x*39999900) = Nat.ble y x := by
    rw [Bool.eq_iff_iff,Nat.ble_eq,Nat.ble_eq]; omega
  have hd (x y : ℕ) : Nat.ble (x-y+y) x = Nat.ble y x := by
    rw [Bool.eq_iff_iff,Nat.ble_eq,Nat.ble_eq]; omega
  have hr (x : ℕ) : Nat.ble x x = true := by rw [Nat.ble_eq]
  simp only [core8,next8,last8,fin8,high8,low8,mid7,← high_dot,← low_dot,← lower_under,end7,last,quick,box,prices,
    ha,hb,hc,hd,hr,orders,Bool.true_and,Bool.and_true]
  ac_rfl

def ends8 (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z c p P q Q k s a b A B x1 x2 V : ℕ) : Bool :=
  core8 M i j tab v w l h g z p P q Q k (slope c 32) s (read c 13 10) 0 x1 x2
    (read c 122 13) (read c 135 13) (read c 148 13) a b A B V (value w g (read c 23 9) s V)
def mids8 (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z c p P q Q k s a b A B x1 x2 : ℕ) : Bool :=
  ends8 M i j tab v w l h g z c p P q Q k s a b A B x1 x2 ((M.z x2-M.z x1)*39999900)
def leaf8 (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z c : ℕ) : Bool :=
  mids8 M i j tab v w l h g z c (digit v.p l) (digit v.p (h-1)) (digit w.p g) (digit w.p (z-1))
    (read c 3 10) (slope c 64) (capL-digit v.l l) (capL-digit w.l g) (digit v.l (h-1)) (digit w.l (z-1))
    (read c 96 13) (read c 109 13)
def ends5 (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z c p P q Q k a b A B x e : ℕ) : Bool :=
  core8 M i j tab v w l h g z p P q Q k 0 0 0 (amountAt tab p q k) x x (read c 26 13) e e a b A B
    ((M.z x-M.z x)*39999900) (digit w.keep (z-1))
def leaf7 (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z c : ℕ) : Bool :=
  ends5 M i j tab v w l h g z c (digit v.p l) (digit v.p (h-1)) (digit w.p g) (digit w.p (z-1))
    (read c 3 10) (capL-digit v.l l) (capL-digit w.l g) (digit v.l (h-1)) (digit w.l (z-1))
    (read c 13 13) (read c 39 13)
def pay4 (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z p P q Q k r s u m : ℕ) : Bool :=
  cone tab p P q Q r s k u && pay v w l h g z m r s 0 0 0 0 0 0
def leaf4S (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z c : ℕ) : Bool :=
  pay4 M i j tab v w l h g z (digit v.p l) (digit v.p (h-1)) (digit w.p g) (digit w.p (z-1))
    (read c 3 10) (slope c 32) (slope c 64) (read c 13 10) (value w g (read c 23 9) (slope c 64) 0)
def pay3 (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z p q k b : ℕ) : Bool :=
  quote tab p q k b && pay v w l h g z (digit w.keep (z-1)) 0 0 b 0 0 0 0 0
def mid3 (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z p q k : ℕ) : Bool := pay3 M i j tab v w l h g z p q k (amountAt tab p q k)
def leaf3S (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z c : ℕ) : Bool :=
  mid3 M i j tab v w l h g z (digit v.p l) (digit w.p g) (read c 3 10)

theorem leaf8_eq (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z c : ℕ) :
    leaf8 M i j tab v w l h g z c = leaf6 M i j tab v w l h g z c := by
  simp only [leaf8,mids8,ends8,leaf6,fan6,seq_eq,core8_eq]
theorem leaf7_eq (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z c : ℕ) :
    leaf7 M i j tab v w l h g z c = leaf5 M i j tab v w l h g z c := by
  simp only [leaf7,ends5,leaf5,fan5,seq_eq,core8_eq]
theorem leaf4S_eq (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z c : ℕ) :
    leaf4S M i j tab v w l h g z c = leaf4 M i j tab v w l h g z c := by
  have hr (x : ℕ) : Nat.ble x x = true := by rw [Nat.ble_eq]
  simp only [leaf4S,pay4,leaf4,fin4,seq_eq,box,hr,Bool.true_and]
theorem leaf3S_eq (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z c : ℕ) :
    leaf3S M i j tab v w l h g z c = leaf3 M i j tab v w l h g z c := by
  have hr (x : ℕ) : Nat.ble x x = true := by rw [Nat.ble_eq]
  simp only [leaf3S,mid3,pay3,leaf3,fin3,seq_eq,hr,Bool.true_and]

def leafS (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z c tag : ℕ) : Bool :=
  bif Nat.ble 6 tag then leaf8 M i j tab v w l h g z c else
  bif tag == 5 then leaf7 M i j tab v w l h g z c else
  bif tag == 4 then leaf4S M i j tab v w l h g z c else
  bif tag == 3 then leaf3S M i j tab v w l h g z c else
  bif tag == 2 then pay v w l h g z (digit w.keep (z-1)) 0 0 0 0 0 0 0 0 else
  leaf8 M i j tab v w l h g z c
theorem leafS_eq (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z c tag : ℕ) :
    leafS M i j tab v w l h g z c tag = leafC M i j tab v w l h g z c tag := by
  simp only [leafS,leafC,seq_eq,leaf8_eq,leaf7_eq,leaf4S_eq,leaf3S_eq]

def cutX (more : ℕ → ℕ → ℕ → ℕ → ℕ → Bool) (l h g z c y off : ℕ) : Bool :=
  Nat.ble y h && more l y g z (read c 32 off) && more y h g z (c >>> (32+off))
def cutY (more : ℕ → ℕ → ℕ → ℕ → ℕ → Bool) (l h g z c y off : ℕ) : Bool :=
  Nat.ble y z && more l h g y (read c 32 off) && more l h y z (c >>> (32+off))
def stepS (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (more : ℕ → ℕ → ℕ → ℕ → ℕ → Bool)
    (l h g z c tag : ℕ) : Bool :=
  bif Nat.ble 2 tag then leafS M i j tab v w l h g z c tag else
  bif tag == 0 then cutX more l h g z c (l+read c 3 9) (read c 12 20)
  else cutY more l h g z c (g+read c 3 9) (read c 12 20)
def runS (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) : ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → Bool :=
  Nat.rec (motive := fun _ => ℕ → ℕ → ℕ → ℕ → ℕ → Bool)
    (fun l h g z _ => pay v w l h g z 0 0 0 0 0 0 0 0 0)
    (fun _ more l h g z c => seq c fun c => stepS M i j tab v w more l h g z c (c%8))
theorem runS_eq (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (n : ℕ) :
    runS M i j tab v w n = runC M i j tab v w n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    funext l h g z c
    rw [runC_succ,← ih]
    change (seq c fun c => stepS M i j tab v w (runS M i j tab v w n) l h g z c (c%8)) = _
    simp only [seq_eq,stepS,leafS_eq,cutX,cutY]

def oneS (V : ℕ → Vec) (tab : ℕ → ℕ) (i j : ℕ) (v w : Vec) (c : ℕ) : Bool :=
  runS sums i j tab v w 1024 0 v.n 0 w.n c
def batchS (V : ℕ → Vec) (tab : ℕ → ℕ) (d : ℕ) : ℕ → ℕ → ℕ → Bool :=
  Nat.rec (motive:=fun _ => ℕ → ℕ → Bool) (fun _ _ => true)
    (fun _ more i z => seq (z % 1048576) fun m => seq (i+d) fun j =>
      oneS V tab i j (V i) (V j) (read z 20 m) && more (i+1) (z >>> (20+m)))
theorem batchS_eq (V : ℕ → Vec) (tab : ℕ → ℕ) (d n i z : ℕ) :
    batchS V tab d n i z = batchQ V tab d n i z := by
  rw [← batchC_eq]
  induction n generalizing i z with
  | zero => rfl
  | succ n ih =>
    change (seq (z % 1048576) fun m => seq (i+d) fun j => oneS V tab i j (V i) (V j) (read z 20 m) &&
        batchS V tab d n (i+1) (z >>> (20+m))) =
      (seq (z % 1048576) fun m => seq (i+d) fun j => seq (read z 20 m) fun c =>
        runC sums i j tab (V i) (V j) 1024 0 (V i).n 0 (V j).n c && batchC V tab d n (i+1) (z >>> (20+m)))
    simp only [seq_eq,oneS,runS_eq,ih]
end
end ContactsV3.Hats.Check
