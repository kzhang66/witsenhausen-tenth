module

public import Std

@[expose] public section

/- AI-assisted. Exact integer envelopes for the curvature bins.
   The source coordinate cells are paired around zero. -/
namespace Four.Profile

def S : Nat := 10000000000
def W (j : Nat) := if j<150 then 900 else if j<200 then 350 else
  if j<225 then 100 else if j<250 then 30 else if j<290 then 4 else 0

def tiny (j : Nat) := 398943 * 10000 * 5120000^256 / (5120000+j^2)^256 + 1

def lo (a b j : Nat) (s : Bool) := if s then 4*j+a else 4*j-b
def hi (a b j : Nat) (s : Bool) :=
  if s then 4*j+4+b else max (4*j+4-a) (b-4*j)
def neg (b j : Nat) (s : Bool) := if s then 4*j+4+b else b-4*j
def T (b j : Nat) (s : Bool) := 160000+b*neg b j s

def eBase (a b j : Nat) (s : Bool) :=
  if s then 40960000+a*(4*j+a) else 40960000-b*(4*j+4-a)
def U (a b j : Nat) (s : Bool) := S * 40960000^256 / (eBase a b j s)^256 + 1
def D (a b j : Nat) (s : Bool) :=
  80*W j*T b j s + (lo a b j s)^2*b^2 - b^2*T b j s
def num (a b j : Nat) (s : Bool) :=
  tiny j * (hi a b j s)^2 * (S+U a b j s)^4 * b^2 * T b j s
def denom (a b j : Nat) (s : Bool) := 1280000*S^4*D a b j s
def cost (a b j : Nat) (s : Bool) := num a b j s / denom a b j s + 1
def pair (a b j : Nat) := cost a b j false + cost a b j true

def checkCell (a b j : Nat) (s : Bool) :=
  decide (0 < eBase a b j s) && decide (0 < D a b j s)

def charge (a b : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => charge a b n + pair a b n

def safe (a b : Nat) : Nat → Bool
  | 0 => true
  | n+1 => safe a b n && checkCell a b n false && checkCell a b n true

def p (a : Nat) := if a ≤ 8 then 4000 else 854
def q (a : Nat) := if a ≤ 8 then 41 else a

def claim (a b : Nat) : Prop :=
  a<b ∧ b≤132 ∧ safe a b 900 = true ∧
  (charge a b 900 + 1000000) * (400000*q a^2) + (100*S)*(3959*p a^2)
    ≤ (100*S)*(400000*q a^2 + 4000*(p a-q a)^2)

instance (a b : Nat) : Decidable (claim a b) := by unfold claim; infer_instance

end Four.Profile
