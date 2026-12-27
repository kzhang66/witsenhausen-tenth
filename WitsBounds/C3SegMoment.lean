module
public import WitsBounds.C3Grid
public import WitsBounds.RawOps
@[expose] public section
/-! AI-assisted. A lower bound for the row sums through moments. The two halves of the cell `(a,b)` add up to
`J(N+J)(a+b)/(N²+J²+r N J)` with `r=(a²+b²)/(a b)`. Neighbouring cells have ratios below a common `C/F`, and
`1/(D-e n) ≥ ∑ e^k n^k/D^(k+1)` has only nonnegative terms, so that every rounding down keeps a lower bound. -/
namespace ContactsV3.Bin
open ContactsV3.Hats
open Four.Price.Binary (cellF cell_symm harm_mono)
open Four.Price (harm)
set_option maxHeartbeats 3000000
set_option maxRecDepth 16384

def bump (e C : ℕ) : List ℕ → ℕ → List ℕ :=
  List.rec (motive := fun _ => ℕ → List ℕ) (fun _ => []) (fun m _ r p => (m+p) :: r (p*e/C))
def bumpIf (F C a b ab R : ℕ) (M : List ℕ) : List ℕ :=
  bif Nat.ble 1 ab && Nat.ble R C then bump (C-R) C M ((a+b)*1048576) else M
def above (F a b ab : ℕ) : ℕ := (F*(a*a+b*b)+ab-1)/ab
def moments (F C : ℕ) : List (ℕ × ℕ) → List ℕ → List ℕ :=
  List.rec (motive := fun _ => List ℕ → List ℕ) (fun M => M)
    (fun c _ r M => r (bumpIf F C c.1 c.2 (c.1*c.2) (above F c.1 c.2 (c.1*c.2)) M))
def horner (t : ℕ) : List ℕ → ℕ :=
  List.rec (motive := fun _ => ℕ) 0 (fun m _ h => m + (h*t) >>> 64)

noncomputable section
def V (q : ℝ) : List ℕ → ℝ
  | [] => 0
  | m::ms => m + q*V q ms
theorem V_nn {q : ℝ} (hq : 0 ≤ q) (M : List ℕ) : 0 ≤ V q M := by
  induction M with
  | nil => exact le_rfl
  | cons m ms ih => unfold V; positivity
theorem horner_le {q : ℝ} {t : ℕ} (ht : (t:ℝ) ≤ q*2^64) (M : List ℕ) : (horner t M:ℝ) ≤ V q M := by
  have hq : 0 ≤ q := by
    have : (0:ℝ) ≤ q*2^64 := (Nat.cast_nonneg t).trans ht
    linarith
  induction M with
  | nil => simp [horner,V]
  | cons m ms ih =>
    change ((m + (horner t ms*t) >>> 64 : ℕ):ℝ) ≤ m + q*V q ms
    rw [Nat.shiftRight_eq_div_pow]
    push_cast
    have h : (((horner t ms*t)/2^64 : ℕ):ℝ) ≤ (horner t ms:ℝ)*t/2^64 := by
      refine Nat.cast_div_le.trans (le_of_eq ?_); push_cast; ring
    have h2 : (horner t ms:ℝ)*t ≤ V q ms*(q*2^64) := mul_le_mul ih ht (Nat.cast_nonneg _) (V_nn hq _)
    have h3 : (horner t ms:ℝ)*t/2^64 ≤ q*V q ms := by
      rw [div_le_iff₀ (by positivity)]; linarith
    push_cast at h
    linarith
theorem geo {P q r : ℝ} (h : 0 < 1-r*q) : P + q*(P*r/(1-r*q)) = P/(1-r*q) := by
  have h' := h.ne'
  have hc : P*r/(1-r*q)*(1-r*q) = P*r := div_mul_cancel₀ _ h'
  rw [eq_div_iff h']
  linear_combination q*hc
theorem bump_le {q : ℝ} (hq : 0 ≤ q) {e C : ℕ} (hr : (e:ℝ)/C*q < 1) (M : List ℕ) (p : ℕ) {P : ℝ} (hp : (p:ℝ) ≤ P) :
    V q (bump e C M p) ≤ V q M + P/(1-(e:ℝ)/C*q) := by
  have h1 : 0 < 1-(e:ℝ)/C*q := by linarith
  induction M generalizing p P with
  | nil =>
    change (0:ℝ) ≤ 0 + _
    have : 0 ≤ P := (Nat.cast_nonneg p).trans hp
    positivity
  | cons m ms ih =>
    change ((m+p:ℕ):ℝ) + q*V q (bump e C ms (p*e/C)) ≤ m + q*V q ms + _
    have hn : ((p*e/C : ℕ):ℝ) ≤ P*((e:ℝ)/C) := by
      refine Nat.cast_div_le.trans ?_
      push_cast; rw [mul_div_assoc]
      exact mul_le_mul_of_nonneg_right hp (by positivity)
    have hh := mul_le_mul_of_nonneg_left (ih _ hn) hq
    have he : P + q*(P*((e:ℝ)/C)/(1-(e:ℝ)/C*q)) = P/(1-(e:ℝ)/C*q) := geo h1
    push_cast
    linarith

/-- both halves of a cell, with `x = J/409600` -/
def both (J : ℕ) (c : ℕ × ℕ) : ℝ := harm c.1 (c.2*(J/409600)) + harm c.2 (c.1*(J/409600))
theorem both_nn (J : ℕ) (c : ℕ × ℕ) : 0 ≤ both J c := by unfold both harm; positivity
def den (F C J : ℕ) : ℕ := F*(167772160000+J*J) + C*(409600*J)

theorem both_ge {F C J a b R : ℕ} (hF : 0 < F) (ha : 0 < a) (hb : 0 < b)
    (hR : (F:ℝ)*(a*a+b*b)/(a*b) ≤ R) (hC : R ≤ C) :
    (((C-R:ℕ):ℝ)/C*((C*(409600*J):ℕ)/(den F C J:ℕ)) < 1) ∧
    ((J*(409600+J)*F:ℕ):ℝ)/((den F C J:ℕ)*1048576) *
      (((a+b)*1048576:ℕ)/(1-((C-R:ℕ):ℝ)/C*((C*(409600*J):ℕ)/(den F C J:ℕ)))) ≤ both J (a,b) := by
  have hF' : (0:ℝ) < F := Nat.cast_pos.mpr hF
  have ha' : (0:ℝ) < a := Nat.cast_pos.mpr ha
  have hb' : (0:ℝ) < b := Nat.cast_pos.mpr hb
  have hJ : (0:ℝ) ≤ J := Nat.cast_nonneg J
  have hr : 0 < (R:ℝ) := lt_of_lt_of_le (by positivity) hR
  have hc : (R:ℝ) ≤ C := Nat.cast_le.mpr hC
  have hc' : (0:ℝ) < C := hr.trans_le hc
  have hD : (0:ℝ) < F*(167772160000+J*J) + C*(409600*J) := by positivity
  have hv : (0:ℝ) < F*(167772160000+J*J) + R*(409600*J) := by positivity
  unfold den
  push_cast [Nat.cast_sub hC]
  have key : 1-((C:ℝ)-R)/C*((C*(409600*J))/(F*(167772160000+J*J) + C*(409600*J))) =
      (F*(167772160000+J*J) + R*(409600*J))/(F*(167772160000+J*J) + C*(409600*J)) := by
    field_simp; ring
  constructor
  · have : 0 < 1-((C:ℝ)-R)/C*((C*(409600*J))/(F*(167772160000+J*J) + C*(409600*J))) := by
      rw [key]; positivity
    linarith
  rw [key]
  have e1 : (J:ℝ)*(409600+J)*F/((F*(167772160000+J*J) + C*(409600*J))*1048576) *
      (((a:ℝ)+b)*1048576/((F*(167772160000+J*J) + R*(409600*J))/(F*(167772160000+J*J) + C*(409600*J)))) =
      J*(409600+J)*F*(a+b)/(F*(167772160000+J*J) + R*(409600*J)) := by field_simp
  have e2 : both J (a,b) = J*(409600+J)*F*(a+b)/
      (F*(167772160000+J*J) + ((F:ℝ)*(a*a+b*b)/(a*b))*(409600*J)) := by
    unfold both harm
    rcases hJ.eq_or_lt with h|h
    · simp [← h]
    have h1 : (0:ℝ) < a + b*(J/409600) := by positivity
    have h2 : (0:ℝ) < b + a*(J/409600) := by positivity
    have h3 : (0:ℝ) < F*(167772160000+J*J) + ((F:ℝ)*(a*a+b*b)/(a*b))*(409600*J) := by positivity
    rw [div_add_div _ _ h1.ne' h2.ne',div_eq_div_iff (by positivity) h3.ne']
    field_simp
    ring
  rw [e1,e2]
  apply div_le_div_of_nonneg_left (by positivity) (by positivity)
  have := mul_le_mul_of_nonneg_right hR (show (0:ℝ) ≤ 409600*J by positivity)
  linarith

theorem moments_le {F C J : ℕ} (hF : 0 < F) (L : List (ℕ × ℕ)) (M : List ℕ) :
    ((J*(409600+J)*F:ℕ):ℝ)/((den F C J:ℕ)*1048576) *
      V ((C*(409600*J):ℕ)/(den F C J:ℕ)) (moments F C L M) ≤
    ((J*(409600+J)*F:ℕ):ℝ)/((den F C J:ℕ)*1048576) *
      V ((C*(409600*J):ℕ)/(den F C J:ℕ)) M + (L.map (both J)).sum := by
  induction L generalizing M with
  | nil => simp [moments]
  | cons c L ih =>
    change _ * V _ (moments F C L (bumpIf F C c.1 c.2 (c.1*c.2) (above F c.1 c.2 (c.1*c.2)) M)) ≤ _
    rw [List.map_cons,List.sum_cons]
    refine (ih _).trans ?_
    unfold bumpIf
    cases h : (Nat.ble 1 (c.1*c.2) && Nat.ble (above F c.1 c.2 (c.1*c.2)) C) with
    | false => simp only [Bool.cond_false]; linarith [both_nn J c]
    | true =>
      simp only [Bool.cond_true]
      rw [Bool.and_eq_true,Nat.ble_eq,Nat.ble_eq] at h
      have ha : 0 < c.1 := Nat.pos_of_ne_zero (by rintro h0; simp [h0] at h)
      have hb : 0 < c.2 := Nat.pos_of_ne_zero (by rintro h0; simp [h0] at h)
      have hR : (F:ℝ)*(c.1*c.1+c.2*c.2)/(c.1*c.2) ≤ (above F c.1 c.2 (c.1*c.2) : ℕ) := by
        rw [div_le_iff₀ (by positivity)]
        have : F*(c.1*c.1+c.2*c.2) ≤ above F c.1 c.2 (c.1*c.2) * (c.1*c.2) := by
          unfold above
          have hq := Nat.div_add_mod (F*(c.1*c.1+c.2*c.2)+c.1*c.2-1) (c.1*c.2)
          have hm := Nat.mod_lt (F*(c.1*c.1+c.2*c.2)+c.1*c.2-1) h.1
          rw [Nat.mul_comm] at hq
          omega
        exact_mod_cast this
      obtain ⟨h1,h2⟩ := both_ge (J:=J) hF ha hb hR h.2
      have h3 := bump_le (show (0:ℝ) ≤ (C*(409600*J):ℕ)/(den F C J:ℕ) by positivity) h1 M
        ((c.1+c.2)*1048576) (P := (((c.1+c.2)*1048576:ℕ):ℝ)) le_rfl
      have h4 := (mul_le_mul_of_nonneg_left h3
        (show (0:ℝ) ≤ ((J*(409600+J)*F:ℕ):ℝ)/((den F C J:ℕ)*1048576) by positivity)).trans_eq (mul_add _ _ _)
      have h5 : _ ≤ both J c := h2
      linarith
end

structure Group where
  F : ℕ
  C : ℕ
  len : ℕ
  M : List ℕ

def groupAt (F J n D : ℕ) (C : ℕ) (M : List ℕ) : ℕ :=
  J*(409600+J)*F*horner (C*n*18446744073709551616/D) M / (D*1048576)
def total (J : ℕ) : List Group → ℕ :=
  List.rec (motive := fun _ => ℕ) 0
    (fun g _ r => groupAt g.F J (409600*J) (den g.F g.C J) g.C g.M + r)
def same : List ℕ → List ℕ → Bool :=
  List.rec (motive := fun _ => List ℕ → Bool)
    (List.rec (motive := fun _ => Bool) true (fun _ _ _ => false))
    (fun x _ r => List.rec (motive := fun _ => Bool) false (fun y ys _ => Nat.beq x y && r ys))
theorem same_eq {xs ys : List ℕ} (h : same xs ys = true) : xs = ys := by
  induction xs generalizing ys with
  | nil => cases ys with
    | nil => rfl
    | cons y ys => exact absurd h (by simp [same])
  | cons x xs ih => cases ys with
    | nil => exact absurd h (by simp [same])
    | cons y ys =>
      have h' : (Nat.beq x y && same xs ys) = true := h
      rw [Bool.and_eq_true,Nat.beq_eq] at h'
      rw [h'.1,ih h'.2]
def zeros : List ℕ → List ℕ := List.map (fun _ => 0)
theorem V_zeros (q : ℝ) (M : List ℕ) : V q (zeros M) = 0 := by
  induction M with
  | nil => rfl
  | cons m ms ih => change ((0:ℕ):ℝ)+q*V q (zeros ms) = 0; rw [ih]; simp
/-- every group is a run of consecutive cells with these moments -/
def grouped : List Group → List (ℕ × ℕ) → Bool
  | [], _ => true
  | g::gs, cs => Nat.ble 1 g.F && same (moments g.F g.C (cs.take g.len) (zeros g.M)) g.M &&
      grouped gs (cs.drop g.len)

theorem total_le (J : ℕ) {gs : List Group} {cs : List (ℕ × ℕ)} (h : grouped gs cs = true) :
    (total J gs:ℝ) ≤ (cs.map (both J)).sum := by
  induction gs generalizing cs with
  | nil =>
    change ((0:ℕ):ℝ) ≤ _
    rw [Nat.cast_zero]
    exact List.sum_nonneg (by simp only [List.mem_map]; rintro _ ⟨c,_,rfl⟩; exact both_nn J c)
  | cons g gs ih =>
    rw [grouped,Bool.and_eq_true,Bool.and_eq_true,Nat.ble_eq] at h
    change ((groupAt g.F J (409600*J) (den g.F g.C J) g.C g.M + total J gs : ℕ):ℝ) ≤ _
    rw [← List.take_append_drop g.len cs,List.map_append,List.sum_append,Nat.cast_add]
    refine add_le_add ?_ (ih h.2)
    have hm := moments_le (J:=J) (C:=g.C) h.1.1 (cs.take g.len) (zeros g.M)
    rw [same_eq h.1.2,V_zeros,mul_zero,zero_add] at hm
    refine le_trans ?_ hm
    unfold groupAt
    refine Nat.cast_div_le.trans ?_
    have ht : ((g.C*(409600*J)*18446744073709551616/den g.F g.C J : ℕ):ℝ) ≤
        ((g.C*(409600*J):ℕ):ℝ)/(den g.F g.C J:ℕ)*2^64 := by
      refine Nat.cast_div_le.trans (le_of_eq ?_); push_cast; ring
    have hh := horner_le ht g.M
    rw [Nat.cast_mul (J*(409600+J)*g.F),mul_div_right_comm]
    push_cast at hh ⊢
    exact mul_le_mul_of_nonneg_left hh (by positivity)

theorem both_le (d i j : ℕ) (a b : ℕ) :
    both (j*j) (lower d i a,lower d i b) ≤
      discount d i * (cellF (side a) (side b) 1 (ratio j) + cellF (side b) (side a) 1 (ratio j)) := by
  have hx : ((j*j:ℕ):ℝ)/409600 = ratio j := by unfold ratio; push_cast; ring
  have hn : 0 ≤ ratio j := by unfold ratio; positivity
  have one (a b : ℕ) : harm (lower d i a) (lower d i b*ratio j) ≤
      discount d i * cellF (side a) (side b) 1 (ratio j) := by
    rw [← scaled _ _ _ _ _ (disc_nn d i),mul_one]
    exact harm_mono (by positivity) (by positivity) (lower_le d i a)
      (mul_le_mul_of_nonneg_right (lower_le d i b) hn)
  unfold both
  rw [hx,mul_add]
  exact add_le_add (one a b) (one b a)

theorem sumR_le {d : ℕ} (hd : d < 1000) (n j : ℕ) :
    ((cells d n).map (both (j*j))).sum * ((d:ℝ)/100)^2 /10^16 ≤ part d n 1 (ratio j) := by
  induction n with
  | zero => simp [cells,part]
  | succ i ih =>
    rw [cells,part_step,List.map_cons,List.sum_cons,paired,item,item,if_pos hd,if_pos hd]
    have he := both_le d i j (2*d+i-1200) (2*d+1199-i)
    rw [cell_symm (side (2*d+1199-i))] at he
    linarith only [ih,mul_le_mul_of_nonneg_right he (sq_nonneg ((d:ℝ)/100))]

def rowOK (gs : List Group) (cs : List (ℕ × ℕ)) (d j v : ℕ) : Bool :=
  or (Nat.ble (v*40000000000000000000000) (total (j*j) gs*(d*d*1000000000))) (Nat.ble v (entry d cs j))
def rowsOK (gs : List Group) (cs : List (ℕ × ℕ)) (d code : ℕ) : ℕ → ℕ → Bool :=
  Nat.rec (motive := fun _ => ℕ → Bool) (fun _ => true)
    (fun _ more j => rowOK gs cs d j (get code j) && more (j+1))

theorem rowOK_le {gs : List Group} {d j v : ℕ} (hd : d < 1000) (hg : grouped gs (cells d 1200) = true)
    (h : rowOK gs (cells d 1200) d j v = true) : (v:ℝ) ≤ pair d 1 (ratio j) := by
  unfold rowOK at h
  rw [Bool.or_eq_true,Nat.ble_eq,Nat.ble_eq] at h
  rcases h with h|h
  · have h1 : (v:ℝ)*40000000000000000000000 ≤ total (j*j) gs*(d*d*1000000000) := by exact_mod_cast h
    have h2 := mul_le_mul_of_nonneg_right (total_le (j*j) hg) (show (0:ℝ) ≤ d*d*1000000000 by positivity)
    have h3 := sumR_le hd 1200 j
    unfold pair
    linarith
  · exact entry_le hd h
theorem rowsOK_le {gs : List Group} {d code : ℕ} (hd : d < 1000) (hg : grouped gs (cells d 1200) = true)
    (n j : ℕ) (h : rowsOK gs (cells d 1200) d code n j = true) :
    ∀ k, j ≤ k → k < j+n → (get code k:ℝ) ≤ pair d 1 (ratio k) := by
  induction n generalizing j with
  | zero => intro k _ _; omega
  | succ n ih =>
    have h' : (rowOK gs (cells d 1200) d j (get code j) && rowsOK gs (cells d 1200) d code n (j+1)) = true := h
    rw [Bool.and_eq_true] at h'
    intro k h1 h2
    rcases h1.eq_or_lt with h3|h3
    · exact h3 ▸ rowOK_le hd hg h'.1
    · exact ih (j+1) h'.2 k h3 (by omega)

#raw grouped rowsOK cells stop
/-- one distance: the cells, their moments, and all 641 ordinates -/
def quickPiece (d code : ℕ) (cs : List (ℕ × ℕ)) (gs : List Group) (hd : Nat.ble (d+1) 1000 = true)
    (hc : cells.raw d 1200 = cs) (hg : grouped.raw gs cs = true)
    (h : rowsOK.raw gs cs d code 641 0 = true) : Grid d (d+1) where
  data _ := code
  sound i ha hb j hj := by
    obtain rfl : i = d := by omega
    rw [cells.raw_eq] at hc
    subst cs
    rw [grouped.raw_eq] at hg
    rw [rowsOK.raw_eq] at h
    exact rowsOK_le (Nat.ble_eq.mp hd) hg 641 0 h j (Nat.zero_le _) (by omega)
end ContactsV3.Bin
