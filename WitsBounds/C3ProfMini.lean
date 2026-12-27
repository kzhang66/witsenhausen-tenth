module

public import WitsBounds.C3ProfTiles

@[expose] public section

/- AI-assisted. Reconstruct transfer witnesses from a small hint stream.
   A malformed witness can only select another certificate to verify. -/
namespace ContactsV3.Hats.Check
open Fast
set_option maxRecDepth 16384

def read (c shift bits : ℕ) : ℕ := (c >>> shift) % (1 <<< bits)
def slope (c off : ℕ) := read c off 32

def value (w : Vec) (g r s V : ℕ) :=
  digit w.keep r + 40000000*s*digit w.p r + V*(digit w.l r - digit w.l g)

def witness (M : Moments) (i j : ℕ) (v w : Vec) (l h g z u t k m n : ℕ) : Fan :=
  let a := capL-digit v.l l
  let b := capL-digit w.l g
  ⟨u,t,k,m,n,a,capL-digit v.l (h-1),b,capL-digit w.l (z-1),
    (span M j b u k + span M i a k n).toNat,
    (M.z n-M.z m)*39999900,(M.z t-M.z u)*39999900⟩

def amountAt (tab : ℕ → ℕ) (p q k : ℕ) :=
  if p == 0 || q == 0 then 0 else interp tab (max p q) (min p q) k

def leaf (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec)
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
    .w p P q Q d 0 0 k 0 (amountAt tab p q k) (witness M i j v w l h g z a a b e e)
  else
    let f := witness M i j v w l h g z (read c 96 13) (read c 109 13) (read c 122 13)
      (read c 135 13) (read c 148 13)
    .w p P q Q (value w g y s f.V) r s k u 0 f

def restore (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) :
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
      else leaf M i j tab v w l h g z c)

def unpack (M : Moments) (i j : ℕ) (tab : ℕ → ℕ) (v w : Vec) (c : ℕ) :=
  restore M i j tab v w 1024 0 v.n 0 w.n c

end ContactsV3.Hats.Check
