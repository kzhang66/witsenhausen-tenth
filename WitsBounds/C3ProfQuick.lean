module

public import WitsBounds.C3ProfUnsigned

@[expose] public section

/- AI-assisted. Equivalent implementation of the same packed predicate.
   The equivalence proof is uniform in every input natural. -/
namespace ContactsV3.Hats.Check
open Fast
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 3200000

def witnessQ (M : Moments) (i j : ℕ) (v w : Vec) (l h g z u t k m n : ℕ) : Fan :=
  let a := capL-digit v.l l
  let b := capL-digit w.l g
  ⟨u,t,k,m,n,a,capL-digit v.l (h-1),b,capL-digit w.l (z-1),
    high M i j a b u k n - low M i j a b u k n,
    (M.z n-M.z m)*39999900,(M.z t-M.z u)*39999900⟩


theorem witnessQ_eq (M : Moments) (i j : ℕ) (v w : Vec) (l h g z u t k m n : ℕ) :
    witnessQ M i j v w l h g z u t k m n = witness M i j v w l h g z u t k m n := by
  have hj (a b : ℕ) : ((a:ℤ)-b).toNat = a-b := by omega
  simp only [witnessQ,witness,spans,hj]

def leafQ (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec)
    (l h g z c : ℕ) : Tile :=
  let tag := c%8
  let p := digit v.p l
  let P := digit v.p (h-1)
  let q := digit w.p g
  let Q := digit w.p (z-1)
  let k := read c 3 10
  let u := read c 13 10
  let y := read c 23 9
  let r := slope c 32
  let s := slope c 64
  let d := digit w.keep (z-1)
  if tag == 2 then .c d
  else if tag == 3 then .f p q d k (amountAt tab p q k)
  else if tag == 4 then .a p P q Q (value w g y s 0) r s k u
  else if tag == 5 then
    let a := read c 13 13
    let b := read c 26 13
    let e := read c 39 13
    .w p P q Q d 0 0 k 0 (amountAt tab p q k) (witnessQ M i j v w l h g z a a b e e)
  else
    let f := witnessQ M i j v w l h g z (read c 96 13) (read c 109 13) (read c 122 13)
      (read c 135 13) (read c 148 13)
    .w p P q Q (value w g y s f.V) r s k u 0 f


theorem leafQ_eq (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec)
    (l h g z c : ℕ) : leafQ M i j tab v w l h g z c = leaf M i j tab v w l h g z c := by
  simp only [leafQ,leaf,witnessQ_eq]

def restoreQ (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) :
    ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → Tile :=
  Nat.rec (motive:=fun _ => ℕ → ℕ → ℕ → ℕ → ℕ → Tile)
    (fun _ _ _ _ _ => .c 0) (fun _ more l h g z c =>
      let tag := c%8
      let n := read c 3 9
      let off := read c 12 20
      let left := read c 32 off
      let right := c >>> (32+off)
      if tag == 0 then .x n (more l (l+n) g z left) (more (l+n) h g z right)
      else if tag == 1 then .y n (more l h g (g+n) left) (more l h (g+n) z right)
      else leafQ M i j tab v w l h g z c)


theorem restoreQ_eq (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) :
    restoreQ M i j tab v w = restore M i j tab v w := by
  simp only [restoreQ,restore,leafQ_eq]

def checkQ (M : Moments) (i j : ℕ) (t : ℕ → ℕ) (v w : Vec) :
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
    prices v l h e.A e.a && prices w g z e.B e.b && quick M i j e &&
    pay v w l h g z m r s b e.o e.U e.V e.a e.b
  | .x n a b, l, h, g, z =>
    Nat.ble (l+n) h && checkQ M i j t v w a l (l+n) g z && checkQ M i j t v w b (l+n) h g z
  | .y n a b, l, h, g, z =>
    Nat.ble (g+n) z && checkQ M i j t v w a l h g (g+n) && checkQ M i j t v w b l h (g+n) z


theorem checkQ_eq (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (a : Tile) :
    checkQ M i j tab v w a = check M i j tab v w a := by
  induction a <;> funext l h g z <;> simp only [checkQ,check,quick_ok, *]

def singleQ (V : ℕ → Vec) (tab : ℕ → ℕ) (d i c : ℕ) : Bool :=
  checkQ sums i (i+d) tab (V i) (V (i+d))
    (restoreQ sums i (i+d) tab (V i) (V (i+d)) 1024 0 (V i).n 0 (V (i+d)).n c) 0 (V i).n 0 (V (i+d)).n


theorem singleQ_eq (V : ℕ → Vec) (tab : ℕ → ℕ) (d i c : ℕ) :
    singleQ V tab d i c = single V tab d i c := by
  simp only [singleQ,single,checkQ_eq,restoreQ_eq,unpack]

def batchQ (V : ℕ → Vec) (tab : ℕ → ℕ) (d : ℕ) : ℕ → ℕ → ℕ → Bool :=
  Nat.rec (motive:=fun _ => ℕ → ℕ → Bool) (fun _ _ => true)
    (fun _ more i z =>
      let m := z % 1048576
      singleQ V tab d i (read z 20 m) && more (i+1) (z >>> (20+m)))


theorem batchQ_eq (V : ℕ → Vec) (tab : ℕ → ℕ) (d : ℕ) :
    batchQ V tab d = batch V tab d := by
  simp only [batchQ,batch,singleQ_eq]

theorem batchQ_ok (V : ℕ → Vec) (T : ℕ → ℕ → ℕ) (d i n z : ℕ)
    (h : batchQ V (T d) d n i z = true) : Run V T d i (i+n) :=
  batch_ok V T d i n z (by rwa [batchQ_eq] at h)

end
end ContactsV3.Hats.Check
