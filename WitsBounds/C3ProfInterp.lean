module

public import WitsBounds.C3ProfData

@[expose] public section

/- AI-assisted. Any valid interpolation bracket contributes a lower bound. -/
namespace ContactsV3.Hats
def interp (tab : ℕ → ℕ) (p q j : ℕ) :=
  (tab j*((j+1)^2*p-409600*q)+tab (j+1)*(409600*q-j^2*p))/(2*j+1)
def bracketOK (p q j : ℕ) : Prop := j^2*p ≤ 409600*q ∧ 409600*q ≤ (j+1)^2*p
instance (p q j : ℕ) : Decidable (bracketOK p q j) := by unfold bracketOK; infer_instance
def binary (tab : ℕ → ℕ → ℕ) (d p q : ℕ) :=
  if d < 1000 then (Finset.range 640).sup (fun j =>
    if bracketOK (max p q) (min p q) j then interp (tab d) (max p q) (min p q) j else 0)
  else 0

theorem le_binary {tab : ℕ → ℕ → ℕ} {d p q j v : ℕ}
    (hd : d < 1000) (hj : j < 640)
    (hl : j^2*max p q ≤ 409600*min p q) (hu : 409600*min p q ≤ (j+1)^2*max p q)
    (hv : v*(2*j+1) ≤ tab d j*((j+1)^2*max p q-409600*min p q)+
      tab d (j+1)*(409600*min p q-j^2*max p q)) :
    v ≤ binary tab d p q := by
  rw [binary,if_pos hd]
  apply le_trans _ (Finset.le_sup (f:=fun k =>
    if bracketOK (max p q) (min p q) k then interp (tab d) (max p q) (min p q) k else 0)
    (Finset.mem_range.mpr hj))
  simp only [if_pos (show bracketOK (max p q) (min p q) j from ⟨hl,hu⟩)]
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 2*j+1)).mpr hv
end ContactsV3.Hats
