module

public import WitsBounds.C3Binary

@[expose] public section

/- AI-assisted. Bin ordinates can be lowered by the untrusted exporter. -/
namespace ContactsV3.Bin
open ContactsV3.Hats
set_option maxRecDepth 30000
def check (d : ℕ) (cs : List (ℕ × ℕ)) (j : ℕ) : List ℕ → Bool
  | [] => true
  | v::vs => Nat.ble v (entry d cs j) && check d cs (j+1) vs
theorem check_le (d : ℕ) (cs : List (ℕ × ℕ)) (vs : List ℕ) (j : ℕ) (h : check d cs j vs = true)
    (k v : ℕ) (hk : vs[k]? = some v) : v ≤ entry d cs (j+k) := by
  induction vs generalizing j k with
  | nil => simp at hk
  | cons x xs ih =>
    simp only [check,Bool.and_eq_true,Nat.ble_eq] at h
    cases k with
    | zero =>
      have he : x = v := by simpa using hk
      exact he ▸ h.1
    | succ k =>
      rw [List.getElem?_cons_succ] at hk
      rw [show j+k.succ = j+1+k by omega]
      exact ih _ h.2 _ hk
def Certified (d : ℕ) (vs : List ℕ) : Prop :=
  vs.length = 641 ∧ ∀ j v : ℕ, vs[j]? = some v → (v:ℝ) ≤ pair d 1 (ratio j)
theorem certify (d : ℕ) (cs : List (ℕ × ℕ)) (vs : List ℕ)
    (hd : d < 1000) (hc : cells d 1200 = cs) (hl : vs.length = 641) (h : check d cs 0 vs = true) :
    Certified d vs := by
  subst cs
  refine ⟨hl,?_⟩
  intro j v hv
  exact entry_le hd (by simpa using check_le d _ vs _ h j v hv)
end ContactsV3.Bin
