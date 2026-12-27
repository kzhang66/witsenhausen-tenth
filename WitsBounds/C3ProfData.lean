module

public import WitsBounds.C3ProfMass

@[expose] public section

/- AI-assisted. Local interfaces to the integer price witness. -/
namespace ContactsV3.Hats

structure State where
  p : ℕ
  lam : ℕ
  pen : ℕ
  credit : ℕ
  fee : ℕ

def J (i : ℕ) : ℤ := 3*max (-1000) (min 1000 ((i:ℤ)-3000))
def Y (lam : ℕ) : ℕ := 1008000 - lam*2475/1000000
def poly (i s lam : ℕ) : ℤ :=
  7200000000000000-(lam:ℤ)*39999900 +
    Y lam*(20*((s:ℤ)-i)+J i)^2-40000000000*((s:ℤ)-i)^2
def lobeN (i s lam : ℕ) := (poly i s lam).toNat
def area (i lam : ℕ) := ∑ s ∈ sites, units s*lobeN i s lam
def over (i j l m : ℕ) := ∑ s ∈ sites, units s*min (lobeN i s l) (lobeN j s m)
def due (i : ℕ) (a : State) := area i a.lam + 40000000*(a.p*a.lam+a.pen)

def link (a b : State) : Bool :=
  decide (a.p < b.p ∧ b.lam ≤ a.lam ∧
    (b.p-a.p)*(a.lam-b.lam) ≤ 4*a.pen ∧ (b.p-a.p)*(a.lam-b.lam) ≤ 4*b.pen)
def chain (a : State) : List State → Bool
  | [] => a.lam == 0
  | b::bs => link a b && chain b bs
def ready : List State → Bool
  | [] => false
  | a::as => (a.p == 0) && chain a as

def minCredit := 5107833281566799875814815788
structure LocalBook where
  rows : ℕ → List State
  binary : ℕ → ℕ → ℕ → ℕ
  schedules : ∀ i ≤ 6000, ready (rows i) = true
  prices : ∀ i ≤ 6000, ∀ a ∈ rows i, due i a ≤ a.fee
  limits : ∀ i ≤ 6000, ∀ a ∈ rows i, a.fee ≤ a.credit ∧ a.credit ≤ minCredit
  step : ∀ i j, i+445 ≤ j → j ≤ 6000 → ∀ a ∈ rows i, ∀ b ∈ rows j,
    a.credit + b.fee ≤ b.credit + over i j a.lam b.lam + 40000000*binary (j-i) a.p b.p
end ContactsV3.Hats
