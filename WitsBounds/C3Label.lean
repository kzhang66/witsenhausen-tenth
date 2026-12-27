module

public import WitsBounds.PricePath

@[expose] public section

/- AI-assisted. Each little-endian 48-byte record is a natural number.
   The high 128 bits are a signed two's-complement label. -/
namespace ContactsV3.Label
def floorMag : Nat := 5107833281566799875814815788
def mass (x : Nat) := x % 2^64
def price (x : Nat) := (x >>> 64) % 2^64
def fee (x : Nat) := (x >>> 128) % 2^128
def code (x : Nat) := (x >>> 256) % 2^128
def mag (x : Nat) := (2^128 - code x) % 2^128
def signed (x : Nat) : Int :=
  if code x < 2^127 then (code x : Int) else (code x : Int) - 2^128
def ok (x : Nat) : Bool :=
  Nat.ble (mass x) 2000000000000 && Nat.ble (price x) 180000000 &&
  Nat.ble (fee x) (mag x) && Nat.ble (mag x) floorMag
def scan : Nat → Nat → Bool :=
  Nat.rec (motive := fun _ => Nat → Bool) (fun _ => true)
    (fun _ recu x => ok x && recu (x >>> 384))
def entry (x i : Nat) := x >>> (384*i)
theorem at_record {n x i : Nat} (h : scan n x = true) (hi : i < n) :
    ok (entry x i) = true := by
  induction n generalizing x i with
  | zero => omega
  | succ n ih =>
    change (ok x && scan n (x >>> 384)) = true at h
    rw [Bool.and_eq_true] at h
    cases i with
    | zero => simpa [entry] using h.1
    | succ i =>
      have e := ih h.2 (Nat.lt_of_succ_lt_succ hi)
      simpa [entry,Nat.shiftRight_add,Nat.mul_succ,add_comm] using e

theorem valid {x : Nat} (h : ok x = true) :
    -(floorMag : Int) ≤ signed x ∧ signed x + (fee x : Int) ≤ 0 ∧
    mass x ≤ 2000000000000 ∧ price x ≤ 180000000 := by
  simp only [ok,Bool.and_eq_true,Nat.ble_eq] at h
  have hc : code x < 2^128 := Nat.mod_lt _ (by decide)
  unfold signed
  unfold mag floorMag at *
  by_cases he : code x = 0
  · simp [he] at h ⊢
    omega
  · rw [Nat.mod_eq_of_lt (show 2^128 - code x < 2^128 by omega)] at h
    split <;> omega

theorem certificate {n x i : Nat} (h : scan n x = true) (hi : i < n) :
    -(floorMag : Int) ≤ signed (entry x i) ∧
    signed (entry x i) + (fee (entry x i) : Int) ≤ 0 :=
  ⟨(valid (at_record h hi)).1,(valid (at_record h hi)).2.1⟩
end ContactsV3.Label
