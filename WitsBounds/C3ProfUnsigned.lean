module

public import WitsBounds.C3ProfAtlas

@[expose] public section

/- AI-assisted. Evaluate all signed quadratic comparisons using two
   natural numbers. Each identity holds even before the row bounds. -/
namespace ContactsV3.Hats.Check
open Fast
set_option maxHeartbeats 2400000
set_option maxRecDepth 16384
noncomputable section

def shift (i : ℕ) := 20*i+3000 - 3*min 2000 (i-2000)

theorem shift_ok (i : ℕ) : (shift i:ℤ) = 20*(i:ℤ)-J i := by
  unfold shift J
  omega

def pos (i l x y z : ℕ) :=
  (7200000000000000 + Y l * shift i * shift i)*x + 80000000000*i*y
    + 400*Y l*z
def neg (i l x y z : ℕ) :=
  (39999900*l + 40000000000*i*i)*x + 40*Y l*shift i*y + 40000000000*z

theorem poly_pn (i s l : ℕ) : poly i s l =
    (pos i l 1 s (s*s):ℤ) - neg i l 1 s (s*s) := by
  unfold pos neg poly
  push_cast
  rw [shift_ok]
  ring

def posM (M : Moments) (i l s : ℕ) := pos i l (M.z s) (M.p s) (M.q s)
def negM (M : Moments) (i l s : ℕ) := neg i l (M.z s) (M.p s) (M.q s)

theorem amount_pn (M : Moments) (i l s : ℕ) :
    Fast.amount M i l s = (posM M i l s:ℤ) - negM M i l s := by
  unfold posM negM pos neg Fast.amount c0 c1 c2
  push_cast
  rw [shift_ok]
  ring

def lower (i j s a b : ℕ) : Bool :=
  Nat.ble (pos i a 1 s (s*s) + neg j b 1 s (s*s)) (pos j b 1 s (s*s) + neg i a 1 s (s*s))

theorem lower_ok (i j s a b : ℕ) : lower i j s a b = true ↔ poly i s a ≤ poly j s b := by
  rw [lower,Nat.ble_eq,poly_pn,poly_pn]
  omega

def high (M : Moments) (i j a b l k z : ℕ) :=
  posM M j b k + negM M j b l + posM M i a z + negM M i a k
def low (M : Moments) (i j a b l k z : ℕ) :=
  negM M j b k + posM M j b l + negM M i a z + posM M i a k

theorem spans (M : Moments) (i j a b l k z : ℕ) :
    span M j b l k + span M i a k z = (high M i j a b l k z:ℤ)-low M i j a b l k z := by
  simp only [span,amount_pn,high,low,Int.natCast_add]
  ring

def quick (M : Moments) (i j : ℕ) (w : Fan) : Bool :=
  Nat.ble w.l w.h && Nat.ble w.h w.k && Nat.ble w.k w.g && Nat.ble w.g w.z && Nat.ble w.z 6001 &&
  ((w.l==w.h) || lower j i (w.h-1) w.B w.a) &&
  ((w.l==w.k) || lower j i (w.k-1) w.b w.a) &&
  ((w.k==w.z) || lower i j w.k w.a w.b) &&
  ((w.g==w.z) || lower i j w.g w.A w.b) &&
  Nat.ble (w.o+low M i j w.a w.b w.l w.k w.z) (high M i j w.a w.b w.l w.k w.z) &&
  Nat.ble (w.U + M.z w.g*39999900) (M.z w.z*39999900) &&
  Nat.ble (w.V + M.z w.l*39999900) (M.z w.h*39999900)

theorem quick_ok (M : Moments) (i j : ℕ) (w : Fan) :
    quick M i j w = decide (Good M i j w) := by
  rw [Bool.eq_iff_iff]
  simp only [quick,Good,decide_eq_true_eq,Bool.and_eq_true,Bool.or_eq_true,beq_iff_eq,
    Nat.ble_eq,lower_ok,spans,sub_mul]
  have hh (a b c : ℕ) : a + b*39999900 ≤ c*39999900 ↔
      (a:ℤ) ≤ (c:ℤ)*39999900 - (b:ℤ)*39999900 := by omega
  have hg (a b c : ℕ) : a + b ≤ c ↔ (a:ℤ) ≤ (c:ℤ)-b := by omega
  simp only [hh,hg w.o,and_assoc]

end
end ContactsV3.Hats.Check
