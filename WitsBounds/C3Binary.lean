module

public import WitsBounds.C3ProfLedger

@[expose] public section

/- AI-assisted. Exact integer reduction of the two discounted half-cells. -/
namespace ContactsV3.Bin
open ContactsV3.Hats
open Four.Price.Binary (cellF cell_symm harm_mono)
open Four.Price (harm)
noncomputable section
set_option maxHeartbeats 3000000
set_option maxRecDepth 16384
def ratio (j : ℕ) : ℝ := (j:ℝ)^2/640^2
def lower (d i q : ℕ) := side q * disc d i / 80000000000
def cells (d : ℕ) : ℕ → List (ℕ × ℕ)
  | 0 => []
  | i+1 => (lower d i (2*d+i-1200),lower d i (2*d+1199-i)) :: cells d i
def term (a b j : ℕ) : ℕ :=
  let q := b*j/409600
  a*q/(a+q)
def acc (j : ℕ) : List (ℕ × ℕ) → ℕ :=
  List.rec (motive := fun _ => ℕ) 0
    (fun c _ r => term c.1 c.2 j + term c.2 c.1 j + r)
def entry (d : ℕ) (cs : List (ℕ × ℕ)) (j : ℕ) :=
  acc (j*j) cs * (d*d*1000000000) / 40000000000000000000000

theorem lower_le (d i q : ℕ) :
    (lower d i q:ℝ) ≤ discount d i * side q := by
  unfold lower discount
  refine le_trans Nat.cast_div_le ?_
  push_cast; exact le_of_eq (by ring)

theorem scaled (a b : ℕ) (x y t : ℝ) (ht : 0 ≤ t) :
    harm (t*a*x) (t*b*y) = t*cellF a b x y := by
  unfold cellF harm
  rw [mul_assoc t (a:ℝ),mul_assoc t (b:ℝ),← mul_add]
  rcases ht.eq_or_lt with h|h
  · simp [← h]
  · rw [mul_div_assoc',show t*(a*x)*(t*(b*y)) = t*(t*(a*x*(b*y))) by ring,
        mul_div_mul_left _ _ h.ne']

theorem term_le (d i a b j : ℕ) :
    (term (lower d i a) (lower d i b) (j*j):ℝ) ≤
      discount d i * cellF (side a) (side b) 1 (ratio j) := by
  let x := lower d i a
  let q := lower d i b*(j*j)/409600
  have hy : (q:ℝ) ≤ discount d i * side b * ratio j := by
    refine le_trans Nat.cast_div_le ?_
    rw [Nat.cast_mul,Nat.cast_mul]
    refine le_trans ?_ (mul_le_mul_of_nonneg_right (lower_le d i b)
      (show 0 ≤ ratio j by unfold ratio;positivity))
    unfold ratio
    push_cast; exact le_of_eq (by ring)
  have ht : (term x (lower d i b) (j*j):ℝ) ≤ harm x q := by
    change ((↑(x*q/(x+q))) : ℝ) ≤ harm x q
    refine le_trans Nat.cast_div_le ?_
    rw [Nat.cast_mul,Nat.cast_add,harm]
  rw [← scaled _ _ _ _ _ (disc_nn d i),mul_one]
  exact ht.trans (harm_mono (by positivity) (by positivity) (lower_le d i a) hy)

theorem sum_le {d : ℕ} (hd : d < 1000) (n j : ℕ) :
    (acc (j*j) (cells d n):ℝ) * ((d:ℝ)/100)^2 /10^16 ≤ part d n 1 (ratio j) := by
  induction n with
  | zero => simp [cells,acc,part]
  | succ i ih =>
    rw [cells,part_step]
    change ((↑(term _ _ (j*j) + term _ _ (j*j) + acc (j*j) (cells d i))):ℝ)*_/_ ≤ _
    rw [Nat.cast_add,Nat.cast_add,paired,item,item,if_pos hd,if_pos hd]
    have he := add_le_add (term_le d i (2*d+i-1200) (2*d+1199-i) j)
      (term_le d i (2*d+1199-i) (2*d+i-1200) j)
    rw [cell_symm (side (2*d+1199-i))] at he
    linarith only [ih,mul_le_mul_of_nonneg_right he (sq_nonneg ((d:ℝ)/100))]

theorem entry_le {d j v : ℕ} (hd : d < 1000) (hv : v ≤ entry d (cells d 1200) j) :
    (v:ℝ) ≤ pair d 1 (ratio j) := by
  refine (Nat.cast_le.mpr hv).trans ?_
  unfold entry pair
  refine le_trans Nat.cast_div_le ?_
  push_cast
  linarith only [sum_le hd 1200 j]
theorem symmetric (d : ℕ) (x y : ℝ) : pair d x y = pair d y x := by
  have he (n : ℕ) : part d n x y = part d n y x := by
    induction n with
    | zero => rw [part,part]
    | succ n ih => rw [part_step,part_step,ih,paired,paired,add_comm (item d n x y)]
  rw [pair,pair,he]
end
end ContactsV3.Bin
