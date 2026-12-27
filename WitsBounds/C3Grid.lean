module

public import WitsBounds.C3Bins

@[expose] public section

/- AI-assisted. Kernel checked segments and packed ordinate lookups. -/
namespace ContactsV3.Bin
open ContactsV3.Hats
theorem concat (d : ℕ) (cs : List (ℕ × ℕ)) (xs ys : List ℕ) (j k : ℕ)
    (h : check d cs j xs = true) (e : j + xs.length = k)
    (g : check d cs k ys = true) : check d cs j (xs ++ ys) = true := by
  induction xs generalizing j with
  | nil => simp at e; exact e.symm ▸ g
  | cons x xs ih =>
    simp only [check,Bool.and_eq_true] at h
    simp only [List.cons_append,check,Bool.and_eq_true]
    exact ⟨h.1,ih _ h.2 (by simp at e; omega)⟩

def get (v j : ℕ) := (v >>> (64*j)) % 18446744073709551616
def agrees (v : ℕ) (j : ℕ) : List ℕ → Bool
  | [] => true
  | x::xs => Nat.beq x (get v j) && agrees v (j+1) xs
theorem agrees_get {v j : ℕ} {xs : List ℕ} (h : agrees v j xs = true)
    (i : ℕ) (hi : i < xs.length) : xs[i]? = some (get v (j+i)) := by
  induction xs generalizing j i with
  | nil => simp at hi
  | cons x xs ih =>
    simp only [agrees,Bool.and_eq_true,Nat.beq_eq] at h
    cases i with
    | zero => simp [h.1]
    | succ i =>
      rw [List.getElem?_cons_succ, show j+i.succ = j+1+i by omega]
      exact ih h.2 i (by simpa using hi)

structure Grid (lo hi : ℕ) where
  data : ℕ → ℕ
  sound : ∀ d, lo ≤ d → d < hi → ∀ j : ℕ, j ≤ 640 → (get (data d) j:ℝ) ≤ pair d 1 (ratio j)
def piece (d v : ℕ) {xs : List ℕ} (hc : Certified d xs)
    (h : agrees v 0 xs = true) : Grid d (d+1) where
  data _ := v
  sound i ha hb j hj := by
    obtain rfl : i = d := by omega
    exact hc.2 j _ (by simpa using agrees_get h j (by rw [hc.1]; omega))
def combine {a b c : ℕ} (l : Grid a b) (r : Grid b c) : Grid a c where
  data i := if i < b then l.data i else r.data i
  sound i ha hc := by
    split
    · exact l.sound i ha (by assumption)
    · exact r.sound i (by omega) hc
end ContactsV3.Bin
