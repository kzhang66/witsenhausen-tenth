module

public import WitsBounds.ProfInt

@[expose] public section

/- AI-assisted. Integer certificates for the adjusted risk. -/
namespace ContactsV3.Prof
open Four.Profile (S)
def W (j : Nat) := if j<150 then 990 else if j<200 then 950 else
  if j<230 then 780 else if j<260 then 380 else if j<285 then 110 else
  if j<310 then 13 else if j<340 then 2 else 0

def den0 := 6*320000^3
def poly (j : Nat) := den0+6*320000^2*j^2+3*320000*j^4+j^6
def tiny (j : Nat) := 398943*10000*den0^16/(poly j)^16+1
def lo (a b j : Nat) (s : Bool) := if s then 40*j+a else 40*j-b
def hi (a b j : Nat) (s : Bool) :=
  if s then 40*j+40+b else max (40*j+40-a) (b-40*j)
def neg (b j : Nat) (s : Bool) := if s then 40*j+40+b else b-40*j
def T (b j : Nat) (s : Bool) := 16000000+b*neg b j s

def eBase (a b j : Nat) (s : Bool) :=
  if s then 4096000000+a*(40*j+a) else 4096000000-b*(40*j+40-a)
def U (a b j : Nat) (s : Bool) := S * 4096000000^256 / (eBase a b j s)^256 + 1

def D (a b j r : Nat) (s : Bool) :=
  50000*(8000*W j*T b j s + (lo a b j s)^2*b^2) - (50000+r*(1000-W j))*b^2*T b j s
def num (a b j : Nat) (s : Bool) :=
  tiny j * (hi a b j s)^2 * (S+U a b j s)^4 * b^2 * T b j s
def denom (a b j r : Nat) (s : Bool) := 2560*S^4*D a b j r s
def cost (a b j r : Nat) (s : Bool) := num a b j s / denom a b j r s + 1
def pair (a b r j : Nat) := cost a b j r false + cost a b j r true

def checkCell (a b j r : Nat) (s : Bool) :=
  decide (0 < eBase a b j s) && decide (0 < D a b j r s)

def charge (a b r : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => charge a b r n + pair a b r n

def safe (a b r : Nat) : Nat → Bool
  | 0 => true
  | n+1 => safe a b r n && checkCell a b n r false && checkCell a b n r true

def coef (i : Nat) := 2016-5*i
def atPeak (a i : Nat) := decide (200000*a ≤ 11680*coef i)
def p (a i : Nat) := if atPeak a i then 200000 else 11680
def q (a i : Nat) := if atPeak a i then coef i else a

def checkEnd (a r i c : Nat) : Prop :=
  let x := p a i
  let y := q a i
  (c+1000000)*(20000000*y^2)+(100*S)*(400000*x*y) ≤
    (100*S)*((20200000+200*r*i)*y^2+coef i*x^2)
instance (a r i c : Nat) : Decidable (checkEnd a r i c) := by unfold checkEnd; infer_instance

def claim (a b l h r : Nat) : Prop :=
  b≤1400 ∧ r≤500 ∧ l≤h ∧ h≤190 ∧ safe a b r 900 = true ∧
  checkEnd a r l (charge a b r 900) ∧ checkEnd a r h (charge a b r 900)
instance (a b l h r : Nat) : Decidable (claim a b l h r) := by unfold claim; infer_instance

end ContactsV3.Prof
