module

public import WitsBounds.C3ProfMini
public import WitsBounds.C3AreaSums

@[expose] public section

/- AI-assisted. Stream multiple variable-length trees in one unsigned
   natural. Coverage theorems retain exact half-open endpoints. -/
namespace ContactsV3.Hats.Check
open Fast
noncomputable section
set_option maxRecDepth 16384
set_option maxHeartbeats 1600000

def single (V : ℕ → Vec) (tab : ℕ → ℕ) (d i c : ℕ) : Bool :=
  check sums i (i+d) tab (V i) (V (i+d))
    (unpack sums i (i+d) tab (V i) (V (i+d)) c) 0 (V i).n 0 (V (i+d)).n

def batch (V : ℕ → Vec) (tab : ℕ → ℕ) (d : ℕ) : ℕ → ℕ → ℕ → Bool :=
  Nat.rec (motive:=fun _ => ℕ → ℕ → Bool) (fun _ _ => true)
    (fun _ more i z =>
      let m := z % 1048576
      single V tab d i (read z 20 m) && more (i+1) (z >>> (20+m)))

def Range (P : ℕ → Prop) (a b : ℕ) := ∀ i, a ≤ i → i < b → P i
def Mark (V : ℕ → Vec) (T : ℕ → ℕ → ℕ) (d i : ℕ) :=
  ∃ c, single V (T d) d i c = true
def Run (V : ℕ → Vec) (T : ℕ → ℕ → ℕ) (d a b : ℕ) := Range (Mark V T d) a b

theorem merge {P : ℕ → Prop} {a b c : ℕ} (l : Range P a b) (r : Range P b c) :
    Range P a c := by
  intro i hi hj
  rcases lt_or_ge i b with h|h
  · exact l i hi h
  · exact r i h hj

theorem one {P : ℕ → Prop} {a : ℕ} (h : P a) : Range P a (a+1) := by
  intro i hi hj
  rwa [show i = a by omega]

theorem batch_ok (V : ℕ → Vec) (T : ℕ → ℕ → ℕ) (d i n z : ℕ)
    (h : batch V (T d) d n i z = true) : Run V T d i (i+n) := by
  induction n generalizing i z with
  | zero => intro j hj hj';omega
  | succ n ih =>
    change (single V (T d) d i (read z 20 (z%1048576)) &&
      batch V (T d) d n (i+1) (z >>> (20+z%1048576))) = true at h
    rw [Bool.and_eq_true] at h
    rw [show i+n.succ = i+1+n by omega]
    exact merge (one (P:=Mark V T d) (a:=i) ⟨_,h.1⟩) (ih _ _ h.2)

theorem mark_ok {V : ℕ → Vec} {T : ℕ → ℕ → ℕ} {i d : ℕ} (h : Mark V T d i)
    (ht : Table d (T d)) {xs ys : List State}
    (hv : Authentic (V i) xs) (hw : Authentic (V (i+d)) ys)
    (hd : 445 ≤ d) (hj : i+d ≤ 6000) : ∀ x ∈ xs, ∀ y ∈ ys, Paid i (i+d) x y := by
  obtain ⟨c,hc⟩ := h
  exact full alignment (Nat.add_le_add_left hd i) hj (by rw [Nat.add_sub_cancel_left]; exact ht)
    hv hw (tree:=unpack sums i (i+d) (T d) (V i) (V (i+d)) c) hc

end
end ContactsV3.Hats.Check
