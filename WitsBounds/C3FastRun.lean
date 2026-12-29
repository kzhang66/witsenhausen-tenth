module
public import WitsBounds.C3ProfLook
public import WitsBounds.C3FastWords
public import WitsBounds.C3FastLeaf
public import WitsBounds.RawOps
@[expose] public section
/-! AI-assisted. `batchF` is `batchQ` for the fixed tables, in the form which the kernel evaluates quickly. -/
namespace ContactsV3.Hats.Check
open Fast
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000

/- AI-assisted. Fast slices in the new transfer data. -/
def digit.raw (u k : ℕ) := Nat.land (Nat.shiftRight u (Nat.mul 128 k)) 0xffffffffffffffffffffffffffffffff
theorem digit.raw_eq : digit.raw = digit := by
  funext u k
  exact Nat.and_two_pow_sub_one_eq_mod (Nat.shiftRight u (Nat.mul 128 k)) 128
def read.raw (c shift bits : ℕ) :=
  Nat.land (Nat.shiftRight c shift) (Nat.sub (Nat.shiftLeft 1 bits) 1)
theorem read.raw_eq : read.raw = read := by
  funext c shift bits
  change ((c >>> shift) &&& ((1 <<< bits) - 1)) = (c >>> shift) % (1 <<< bits)
  rw [Nat.shiftLeft_eq,Nat.one_mul]
  exact Nat.and_two_pow_sub_one_eq_mod _ _
def fastTab (d j : ℕ) := Nat.land (Nat.shiftRight (grids d) (Nat.mul 64 j)) 0xffffffffffffffff
theorem fastTab_eq : fastTab = knots := by
  funext d j
  exact Nat.and_two_pow_sub_one_eq_mod (Nat.shiftRight (grids d) (Nat.mul 64 j)) 64


def test.raw (v : Vec) (A lo hi r u a b : ℕ) : Bool :=
  Nat.ble r 0x400000000000000000 && Nat.ble u 0x100000000000000000000 &&
  Nat.ble a 0x1000000000000000000000000000000 && Nat.ble b 0x1000000000000000000000000000000 &&
    Nat.beq (Nat.land (Nat.shiftRight
      (Nat.add (Nat.add (Nat.add (Nat.mul v.p r) (Nat.mul v.l u)) A)
        (Nat.mul (Nat.div (Nat.sub (Nat.shiftLeft 1 (Nat.mul 128 v.n)) 1) 0xffffffffffffffffffffffffffffffff)
          (Nat.sub (Nat.add 0x80000000000000000000000000000000 a) b)))
      (Nat.mul 128 lo)) (Nat.mul (Nat.div (Nat.sub (Nat.shiftLeft 1 (Nat.mul 128 (Nat.sub hi lo))) 1) 0xffffffffffffffffffffffffffffffff) 0x80000000000000000000000000000000))
      (Nat.mul (Nat.div (Nat.sub (Nat.shiftLeft 1 (Nat.mul 128 (Nat.sub hi lo))) 1) 0xffffffffffffffffffffffffffffffff) 0x80000000000000000000000000000000)
theorem test.raw_eq : test.raw = test := by rfl

def pay.raw (v w : Vec) (l h g z m r s b o U V a c : ℕ) : Bool :=
  test.raw v v.loss l h (Nat.mul 40000000 r) U (Nat.add (Nat.add (Nat.add m o) (Nat.mul 40000000 b)) (Nat.mul a U)) (Nat.add 0x1000000000000000000000000 (Nat.mul 180000000 U)) &&
  test.raw w w.keep g z (Nat.mul 40000000 s) V (Nat.mul c V) (Nat.add m (Nat.mul 180000000 V))
theorem pay.raw_eq : pay.raw = pay := by rfl

def seq.raw (n : ℕ) (f : ℕ → Bool) := f n
theorem seq.raw_eq : seq.raw = seq := by funext n f; exact (seq_eq n f).symm

def bracketFast (t : ℕ → ℕ) (k b a m c n : ℕ) :=
  Nat.ble a m && Nat.ble m c &&
  Nat.ble (Nat.mul b n)
   (Nat.add (Nat.mul (t k) (Nat.sub c m)) (Nat.mul (t (Nat.add k 1)) (Nat.sub m a)))
def edgeFast (t : ℕ → ℕ) (k b x y : ℕ) :=
  bracketFast t k b (Nat.mul (Nat.mul k k) x) (Nat.mul 409600 y)
    (Nat.mul (Nat.mul (Nat.add k 1) (Nat.add k 1)) x) (Nat.add (Nat.mul 2 k) 1)
def quote.raw (t : ℕ → ℕ) (p q k b : ℕ) : Bool :=
  bif Nat.beq b 0 then true else
  Nat.ble k 639 && (bif Nat.ble q p then edgeFast t k b p q else edgeFast t k b q p)
theorem edgeFast_eq (t : ℕ → ℕ) (k b x y : ℕ) :
    (Nat.ble k 639 && edgeFast t k b x y) =
    (Nat.ble k 639 && Nat.ble (k*k*x) (409600*y) &&
    Nat.ble (409600*y) ((k+1)*(k+1)*x) && Nat.ble b (interp t x y k)) := by
  apply Bool.eq_iff_iff.mpr
  simp only [edgeFast,bracketFast,interp,Bool.and_eq_true,Nat.ble_eq,Nat.pow_two,
    Nat.le_div_iff_mul_le (Nat.succ_pos (2*k)), and_assoc]
  <;> rfl
theorem quote.raw_eq : quote.raw = quote := by
  funext t p q k b
  unfold quote.raw quote
  change (bif (b == 0) then true else _) = _
  cases h : (b == 0) with
  | true => simp
  | false =>
    by_cases hx : q ≤ p
    · have e : Nat.ble q p = true := Nat.ble_eq.mpr hx
      simp only [e, Bool.false_eq_true, ite_false, Nat.max_eq_left hx, Nat.min_eq_right hx]
      exact edgeFast_eq t k b p q
    · have e : Nat.ble q p = false := Bool.eq_false_iff.mpr (fun h => hx (Nat.ble_eq.mp h))
      have hy := Nat.le_of_not_ge hx
      simp only [e, Bool.false_eq_true, ite_false, Nat.max_eq_right hy, Nat.min_eq_left hy]
      exact edgeFast_eq t k b q p

#raw batchS stop views knots
def batchF (d n i z : ℕ) : Bool := batchS.raw views (fastTab d) d n i z
theorem batchF_ok (d i n z : ℕ) (h : batchF d n i z = true) : Run views knots d i (i+n) := by
  refine batchQ_ok views knots d i n z ?_
  rw [← batchS_eq,← congrFun (congrFun (congrFun (congrFun (congrFun (congrFun batchS.raw_eq views) (knots d)) d) n) i) z]
  unfold batchF at h
  rw [fastTab_eq] at h
  exact h
end
end ContactsV3.Hats.Check
