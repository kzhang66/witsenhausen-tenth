module
public import WitsBounds.C3ProfQuick
@[expose] public section
/-! AI-assisted. The same check as `batchQ`, reading the certificate and testing it in one pass.
`seq n f` is `f n`, written so that the kernel computes `n` once before it enters `f`. -/
namespace ContactsV3.Hats.Check
open Fast
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 3200000
def seq (n : ℕ) (f : ℕ → Bool) : Bool :=
  Nat.rec (motive := fun _ => Bool) (f 0) (fun k _ => f (Nat.succ k)) n
theorem seq_eq (n : ℕ) (f : ℕ → Bool) : seq n f = f n := by cases n <;> rfl

/-! Every kind of leaf has its own function, and the tests come after all numbers are known, so that
the kernel copies only short terms. -/
def fin3 (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z p q k d b : ℕ) : Bool :=
  Nat.ble p (digit v.p l) && Nat.ble q (digit w.p g) && quote tab p q k b &&
  pay v w l h g z d 0 0 b 0 0 0 0 0
def leaf3 (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z c : ℕ) : Bool :=
  seq (digit v.p l) fun p => seq (digit w.p g) fun q => seq (read c 3 10) fun k =>
  seq (digit w.keep (z-1)) fun d => seq (amountAt tab p q k) (fin3 M i j tab v w l h g z p q k d)
def fin4 (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z p P q Q k r s u m : ℕ) : Bool :=
  box v l h p P && box w g z q Q && cone tab p P q Q r s k u &&
  pay v w l h g z m r s 0 0 0 0 0 0
def leaf4 (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z c : ℕ) : Bool :=
  seq (digit v.p l) fun p => seq (digit v.p (h-1)) fun P =>
  seq (digit w.p g) fun q => seq (digit w.p (z-1)) fun Q =>
  seq (read c 3 10) fun k => seq (slope c 32) fun r => seq (slope c 64) fun s =>
  seq (read c 13 10) fun u => seq (value w g (read c 23 9) s 0) (fin4 M i j tab v w l h g z p P q Q k r s u)
def last (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z p P q Q k r s u y x1 x2 x3 x4 x5 a b A B o U V m : ℕ) : Bool :=
  box v l h p P && box w g z q Q &&
  (((r == 0) && (s == 0) && quote tab p q k y) || ((y == 0) && cone tab p P q Q r s k u)) &&
  prices v l h A a && prices w g z B b &&
  quick M i j ⟨x1,x2,x3,x4,x5,a,A,b,B,o,U,V⟩ &&
  pay v w l h g z m r s y o U V a b
def fan5 (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z c p P q Q k d y a b A B : ℕ) : Bool :=
  seq (read c 13 13) fun x => seq (read c 26 13) fun x3 => seq (read c 39 13) fun e =>
  seq (high M i j a b x x3 e - low M i j a b x x3 e) fun o =>
  seq ((M.z e-M.z e)*39999900) fun U => seq ((M.z x-M.z x)*39999900) fun V =>
  last M i j tab v w l h g z p P q Q k 0 0 0 y x x x3 e e a b A B o U V d
def leaf5 (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z c : ℕ) : Bool :=
  seq (digit v.p l) fun p => seq (digit v.p (h-1)) fun P =>
  seq (digit w.p g) fun q => seq (digit w.p (z-1)) fun Q => seq (read c 3 10) fun k =>
  seq (digit w.keep (z-1)) fun d => seq (amountAt tab p q k) fun y =>
  seq (capL-digit v.l l) fun a => seq (capL-digit w.l g) fun b =>
  seq (capL-digit v.l (h-1)) fun A => seq (capL-digit w.l (z-1)) (fan5 M i j tab v w l h g z c p P q Q k d y a b A)
def fan6 (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z c p P q Q k r s a b A B : ℕ) : Bool :=
  seq (read c 13 10) fun u =>
  seq (read c 96 13) fun x1 => seq (read c 109 13) fun x2 => seq (read c 122 13) fun x3 =>
  seq (read c 135 13) fun x4 => seq (read c 148 13) fun x5 =>
  seq (high M i j a b x1 x3 x5 - low M i j a b x1 x3 x5) fun o =>
  seq ((M.z x5-M.z x4)*39999900) fun U => seq ((M.z x2-M.z x1)*39999900) fun V =>
  seq (value w g (read c 23 9) s V) (last M i j tab v w l h g z p P q Q k r s u 0 x1 x2 x3 x4 x5 a b A B o U V)
def leaf6 (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z c : ℕ) : Bool :=
  seq (digit v.p l) fun p => seq (digit v.p (h-1)) fun P =>
  seq (digit w.p g) fun q => seq (digit w.p (z-1)) fun Q => seq (read c 3 10) fun k =>
  seq (slope c 32) fun r => seq (slope c 64) fun s =>
  seq (capL-digit v.l l) fun a => seq (capL-digit w.l g) fun b =>
  seq (capL-digit v.l (h-1)) fun A => seq (capL-digit w.l (z-1)) (fan6 M i j tab v w l h g z c p P q Q k r s a b A)
def leafC (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z c tag : ℕ) : Bool :=
  bif Nat.ble 6 tag then leaf6 M i j tab v w l h g z c else
  bif tag == 5 then leaf5 M i j tab v w l h g z c else
  bif tag == 4 then leaf4 M i j tab v w l h g z c else
  bif tag == 3 then leaf3 M i j tab v w l h g z c else
  bif tag == 2 then seq (digit w.keep (z-1)) fun d => pay v w l h g z d 0 0 0 0 0 0 0 0 else
  leaf6 M i j tab v w l h g z c

theorem leafC_eq (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (l h g z c : ℕ) :
    leafC M i j tab v w l h g z c (c%8) = checkQ M i j tab v w (leafQ M i j tab v w l h g z c) l h g z := by
  unfold leafC leafQ
  simp only []
  generalize c%8 = t
  by_cases h2 : t = 2
  · subst h2
    change (seq (digit w.keep (z-1)) fun d => pay v w l h g z d 0 0 0 0 0 0 0 0) = _
    rw [seq_eq]; rfl
  by_cases h3 : t = 3
  · subst h3
    change leaf3 M i j tab v w l h g z c = _
    simp only [leaf3,seq_eq]; rfl
  by_cases h4 : t = 4
  · subst h4
    change leaf4 M i j tab v w l h g z c = _
    simp only [leaf4,seq_eq]; rfl
  by_cases h5 : t = 5
  · subst h5
    change leaf5 M i j tab v w l h g z c = _
    simp only [leaf5,fan5,seq_eq]; rfl
  simp only [Bool.cond_eq_ite,beq_iff_eq,h2,h3,h4,h5,↓reduceIte,ite_self]
  simp only [leaf6,fan6,seq_eq]; rfl

def runC (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) : ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → Bool :=
  Nat.rec (motive := fun _ => ℕ → ℕ → ℕ → ℕ → ℕ → Bool)
    (fun l h g z _ => pay v w l h g z 0 0 0 0 0 0 0 0 0) (fun _ more l h g z c =>
      seq (c%8) fun tag =>
      bif Nat.ble 2 tag then leafC M i j tab v w l h g z c tag else
      seq (read c 12 20) fun off =>
      bif tag == 0 then
        seq (l+read c 3 9) fun y => Nat.ble y h && more l y g z (read c 32 off) && more y h g z (c >>> (32+off))
      else
        seq (g+read c 3 9) fun y => Nat.ble y z && more l h g y (read c 32 off) && more l h y z (c >>> (32+off)))

theorem runC_succ (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (n l h g z c : ℕ) :
    runC M i j tab v w (n+1) l h g z c = (seq (c%8) fun tag =>
      bif Nat.ble 2 tag then leafC M i j tab v w l h g z c tag else
      seq (read c 12 20) fun off =>
      bif tag == 0 then
        seq (l+read c 3 9) fun y => Nat.ble y h && runC M i j tab v w n l y g z (read c 32 off) &&
          runC M i j tab v w n y h g z (c >>> (32+off))
      else
        seq (g+read c 3 9) fun y => Nat.ble y z && runC M i j tab v w n l h g y (read c 32 off) &&
          runC M i j tab v w n l h y z (c >>> (32+off))) := rfl
theorem restoreQ_succ (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (n l h g z c : ℕ) :
    restoreQ M i j tab v w (n+1) l h g z c =
      if c%8 == 0 then .x (read c 3 9) (restoreQ M i j tab v w n l (l+read c 3 9) g z (read c 32 (read c 12 20)))
        (restoreQ M i j tab v w n (l+read c 3 9) h g z (c >>> (32+read c 12 20)))
      else if c%8 == 1 then .y (read c 3 9) (restoreQ M i j tab v w n l h g (g+read c 3 9) (read c 32 (read c 12 20)))
        (restoreQ M i j tab v w n l h (g+read c 3 9) z (c >>> (32+read c 12 20)))
      else leafQ M i j tab v w l h g z c := rfl

theorem runC_eq (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (n l h g z c : ℕ) :
    runC M i j tab v w n l h g z c = checkQ M i j tab v w (restoreQ M i j tab v w n l h g z c) l h g z := by
  induction n generalizing l h g z c with
  | zero => rfl
  | succ n ih =>
    rw [runC_succ,restoreQ_succ]
    simp only [seq_eq,Bool.cond_eq_ite]
    by_cases h0 : c%8 = 0
    · simp only [h0,ih,checkQ]; rfl
    by_cases h1 : c%8 = 1
    · simp only [h1,ih,checkQ]; rfl
    · have h2 : Nat.ble 2 (c%8) = true := by rw [Nat.ble_eq]; omega
      rw [if_pos h2,if_neg (by simpa using h0),if_neg (by simpa using h1),leafC_eq]

def batchC (V : ℕ → Vec) (tab : ℕ → ℕ) (d : ℕ) : ℕ → ℕ → ℕ → Bool :=
  Nat.rec (motive:=fun _ => ℕ → ℕ → Bool) (fun _ _ => true)
    (fun _ more i z => seq (z % 1048576) fun m => seq (i+d) fun j => seq (read z 20 m) fun c =>
      runC sums i j tab (V i) (V j) 1024 0 (V i).n 0 (V j).n c && more (i+1) (z >>> (20+m)))

theorem batchC_eq (V : ℕ → Vec) (tab : ℕ → ℕ) (d n i z : ℕ) :
    batchC V tab d n i z = batchQ V tab d n i z := by
  induction n generalizing i z with
  | zero => rfl
  | succ n ih =>
    change (seq (z % 1048576) fun m => seq (i+d) fun j => seq (read z 20 m) fun c =>
      runC sums i j tab (V i) (V j) 1024 0 (V i).n 0 (V j).n c && batchC V tab d n (i+1) (z >>> (20+m))) =
      (singleQ V tab d i (read z 20 (z % 1048576)) && batchQ V tab d n (i+1) (z >>> (20+z % 1048576)))
    rw [seq_eq,seq_eq,seq_eq,runC_eq,ih,singleQ]
end
end ContactsV3.Hats.Check
