module

public import WitsBounds.ProfInt

@[expose] public section

namespace Four.Profile
def lowExp (n d : Nat) := S*(256*d-n)^256 / (256*d)^256
def coeff (j : Nat) := j^2*398942*lowExp ((j+1)^2) 3200
def recip (j k : Nat) := lowExp ((j+1)*(k+1)) 2000
def binPay (j k : Nat) :=
  let l := recip j k
  2 * lowExp ((k+1)^2) 5000 * l * S / (S^2+l^2)
def binTotal (j : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => binTotal j n + binPay j n
def sepOK (j : Nat) : Prop :=
  36*(400*1000000*S)*(50*S) < 100*coeff j*binTotal j 175
instance (j : Nat) : Decidable (sepOK j) := by unfold sepOK; infer_instance
end Four.Profile
