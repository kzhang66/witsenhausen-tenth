module

public import WitsBounds.C3AreaRows

@[expose] public section

/- AI-assisted. Balanced interval assembly, avoiding a linear 6001-way
lookup when a transition proof asks for a particular label row. -/
namespace ContactsV3.Hats.Fast

structure Band (lo hi : ℕ) where
  rows : ℕ → List State
  good : ∀ i, lo ≤ i → i < hi → Valid i (rows i)

def single (i : ℕ) {xs : List State} (h : Valid i xs) : Band i (i+1) :=
  ⟨fun _ => xs,fun j hj hj' => (show j = i by omega).symm ▸ h⟩

def unite {a b d : ℕ} (l : Band a b) (r : Band b d) : Band a d where
  rows i := if i < b then l.rows i else r.rows i
  good i ha hd := by
    split
    · exact l.good i ha (by assumption)
    · exact r.good i (by omega) hd

def finish (u : Band 0 6001) (binary : ℕ → ℕ → ℕ → ℕ)
    (step : ∀ i j, i+445 ≤ j → j ≤ 6000 → ∀ a ∈ u.rows i, ∀ b ∈ u.rows j,
      a.credit + b.fee ≤ b.credit + over i j a.lam b.lam + 40000000*binary (j-i) a.p b.p) :
    LocalBook :=
  book u.rows binary (fun i hi => u.good i zero_le (by omega)) step
end ContactsV3.Hats.Fast
