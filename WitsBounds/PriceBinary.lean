module

public import WitsBounds.PriceInputs

@[expose] public section

/- AI-assisted. Reusable kernel checker and its soundness theorem for a
discounted binary row. All cell endpoints come from the analytic pdf formula. -/
namespace Four.Price.Binary
noncomputable section
set_option maxRecDepth 16384
set_option maxHeartbeats 1500000

def wt (q : ℕ) : ℕ :=
  if q < 300 then 100 else if q < 400 then 650 else if q < 450 then 900 else
  if q < 500 then 970 else if q < 580 then 996 else 1000

def side (q : ℕ) : ℕ :=
  if q < 2 then 0 else
    (2 * pdf q * pdf (q+1) * wt (q-2)) / ((pdf q + pdf (q+1)) * 1000)

abbrev Cell := ℕ × ℕ

def cells (d : ℕ) : ℕ → List Cell
  | 0 => []
  | i+1 => (side (2*d+i-600),side (2*d+599-i)) :: cells d i

def term (a b j : ℕ) : ℕ :=
  let q := b*j/147456
  a*q/(a+q)

def acc (j : ℕ) : List Cell → ℕ
  | [] => 0
  | c::cs => (term c.1 c.2 j + term c.2 c.1 j) + acc j cs

def num (d : ℕ) := d*d*2498*1000000000
def den : ℕ := 50*50*50*50*200*10000000000000000

def entry (d : ℕ) (cs : List Cell) (j : ℕ) : ℕ :=
  acc (j*j) cs * num d / den

def check (d : ℕ) (cs : List Cell) (j : ℕ) : List ℕ → Bool
  | [] => true
  | v::vs => (v == entry d cs j) && check d cs (j+1) vs

def cellF (a b : ℕ) (x y : ℝ) : ℝ := harm (a*x) (b*y)
def form : List Cell → ℝ → ℝ → ℝ
  | [], _, _ => 0
  | c::cs, x, y => (cellF c.1 c.2 x y + cellF c.2 c.1 x y) + form cs x y

def exact (d : ℕ) (x y : ℝ) := form (cells d 600) x y * num d / den

theorem cell_supported (a b : ℕ) : Supported (cellF a b) := by
  have h := supported_cell 1 (a:ℝ) (b:ℝ) zero_le_one (by positivity) (by positivity)
  simp only [one_mul] at h
  exact h

theorem form_supported (cs : List Cell) : Supported (form cs) := by
  induction cs with
  | nil =>
    intro p q _ _
    exact ⟨0,0,le_rfl,le_rfl,by simp [form],by simp [form]⟩
  | cons c cs ih =>
    exact supported_add (supported_add (cell_supported c.1 c.2) (cell_supported c.2 c.1)) ih

theorem exact_supported (d : ℕ) : Supported (exact d) := by
  intro p q hp hq
  obtain ⟨r,s,hr,hs,h1,h2⟩ := form_supported (cells d 600) _ _ hp hq
  refine ⟨r*num d/den,s*num d/den,by positivity,by positivity,?_,?_⟩
  · unfold exact
    refine le_trans ?_ (div_le_div_of_nonneg_right
      (mul_le_mul_of_nonneg_right h1 (Nat.cast_nonneg _)) (Nat.cast_nonneg _))
    exact le_of_eq (by ring)
  · intro a b ha hb
    unfold exact
    refine le_trans (div_le_div_of_nonneg_right
      (mul_le_mul_of_nonneg_right (h2 _ _ ha hb) (Nat.cast_nonneg _)) (Nat.cast_nonneg _)) ?_
    exact le_of_eq (by ring)

theorem cell_symm (a b : ℕ) (x y : ℝ) : cellF a b x y = cellF b a y x := by
  unfold cellF harm
  rw [mul_comm _ ((b:ℝ)*y),add_comm]

theorem form_symm (cs : List Cell) (x y : ℝ) : form cs x y = form cs y x := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    rw [form,form,ih,cell_symm c.1 c.2 x y,cell_symm c.2 c.1 x y,add_comm (cellF _ _ y x)]

theorem term_bound (a b j : ℕ) : (term a b (j*j) : ℝ) ≤ cellF a b 1 (ratio j) := by
  let n := b*(j*j)/147456
  have hn : (n:ℝ) ≤ b * ratio j := by
    unfold n
    refine le_trans Nat.cast_div_le ?_
    push_cast
    unfold ratio
    exact le_of_eq (by ring)
  have h0 : (term a b (j*j) : ℝ) ≤ harm a n := by
    change ((↑(a*n/(a+n))) : ℝ) ≤ harm a n
    refine le_trans Nat.cast_div_le ?_
    rw [Nat.cast_mul,Nat.cast_add,harm]
  have hf := supported_cell 1 1 1 zero_le_one zero_le_one zero_le_one
  obtain ⟨r,s,hr,hs,h1,h2⟩ := hf a (b * ratio j) (by positivity) (mul_nonneg (Nat.cast_nonneg b) (by unfold ratio; positivity))
  have h := (h2 a n (Nat.cast_nonneg _) (Nat.cast_nonneg _)).trans
    ((add_le_add le_rfl (mul_le_mul_of_nonneg_left hn hs)).trans h1)
  simp only [one_mul] at h
  simpa only [cellF,mul_one] using h0.trans h

theorem acc_bound (cs : List Cell) (j : ℕ) :
    (acc (j*j) cs : ℝ) ≤ form cs 1 (ratio j) := by
  induction cs with
  | nil => simp [acc,form]
  | cons c cs ih =>
    rw [acc,form,Nat.cast_add,Nat.cast_add]
    exact add_le_add (add_le_add (term_bound _ _ _) (term_bound _ _ _)) ih

theorem entry_bound (d j : ℕ) : (entry d (cells d 600) j : ℝ) ≤ exact d 1 (ratio j) := by
  unfold entry exact
  refine le_trans Nat.cast_div_le ?_
  rw [Nat.cast_mul]
  exact div_le_div_of_nonneg_right
    (mul_le_mul_of_nonneg_right (acc_bound _ _) (Nat.cast_nonneg _)) (Nat.cast_nonneg _)

theorem check_entry (d : ℕ) (cs : List Cell) (vs : List ℕ) (j : ℕ) (h : check d cs j vs = true)
    (k v : ℕ) (hk : vs[k]? = some v) : v = entry d cs (j+k) := by
  induction vs generalizing j k with
  | nil => simp at hk
  | cons x xs ih =>
    simp only [check,Bool.and_eq_true,beq_iff_eq] at h
    cases k with
    | zero => simpa [← h.1] using (List.getElem?_cons_zero ▸ hk : some x = some v).symm
    | succ k =>
      rw [List.getElem?_cons_succ] at hk
      rw [show j+k.succ = j+1+k by omega]
      exact ih _ h.2 _ hk

def Certified (d : ℕ) (vs : List ℕ) : Prop :=
  vs.length = 385 ∧ ∀ j v : ℕ, vs[j]? = some v →
    (v:ℝ) ≤ exact d 1 (ratio j) ∧ (v:ℝ) ≤ exact d (ratio j) 1

theorem certify (d : ℕ) (cs : List Cell) (vs : List ℕ)
    (hc : cells d 600 = cs) (hl : vs.length = 385) (h : check d cs 0 vs = true) :
    Certified d vs := by
  subst cs
  refine ⟨hl,?_⟩
  intro j v hv
  have e := check_entry d _ vs _ h j v hv
  rw [Nat.zero_add] at e
  rw [e]
  refine ⟨entry_bound d j,?_⟩
  unfold exact
  rw [form_symm]
  exact entry_bound d j

end
end Four.Price.Binary
