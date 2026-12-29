module
public import WitsBounds.C3SegSides
public import WitsBounds.C3ProfBinary
@[expose] public section

/- Kaiqing Zhang, AI-assisted. Verify sparse ordinates and fill the grid below chords. -/
namespace ContactsV3.Bin
open ContactsV3.Hats
set_option maxRecDepth 60000
set_option maxHeartbeats 800000
set_option Elab.async false
noncomputable section
def pick64 (v j : ℕ) := Nat.land (Nat.shiftRight v (Nat.mul 64 j)) 0xffffffffffffffff
theorem pick64_eq (v j : ℕ) : pick64 v j = get v j :=
  Nat.and_two_pow_sub_one_eq_mod (Nat.shiftRight v (Nat.mul 64 j)) 64

def betweenOK (code s j a b u v : ℕ) : Bool :=
  Nat.ble a 640 && Nat.ble b 640 && (a%s == 0) && (b%s == 0) && Nat.ble 1 (u+v) &&
  ((u+v)*(j*j) == u*(a*a)+v*(b*b)) &&
  Nat.ble ((u+v)*pick64 code j) (u*pick64 code a+v*pick64 code b)

def along (code s j a b : ℕ) := betweenOK code s j a b (b*b-j*j) (j*j-a*a)
def sample (gs : List Group) (cs : List (ℕ × ℕ)) (d code s j : ℕ) : Bool :=
  if j%s == 0 then rowOK gs cs d j (pick64 code j)
  else along code s j (j-j%s) (j-j%s+s)
def many (gs : List Group) (cs : List (ℕ × ℕ)) (d code s : ℕ) : ℕ → ℕ → Bool :=
  Nat.rec (motive := fun _ => ℕ → Bool) (fun _ => true)
    (fun _ more j => sample gs cs d code s j && more (j+1))

theorem sample_at {gs : List Group} {cs : List (ℕ × ℕ)} {d code s : ℕ}
    (n j : ℕ) (h : many gs cs d code s n j = true) :
    ∀ k, j ≤ k → k < j+n → sample gs cs d code s k = true := by
  induction n generalizing j with
  | zero => intro k _ _; omega
  | succ n ih =>
    have hh : (sample gs cs d code s j && many gs cs d code s n (j+1)) = true := h
    rw [Bool.and_eq_true] at hh
    intro k h1 h2
    rcases h1.eq_or_lt with h3|h3
    · exact h3 ▸ hh.1
    · exact ih (j+1) hh.2 k h3 (by omega)

theorem between_sound {code s j a b u v d : ℕ}
    (e : ∀ i, i ≤ 640 → i%s = 0 → (get code i:ℝ) ≤ pair d 1 (ratio i))
    (h : betweenOK code s j a b u v = true) : (get code j:ℝ) ≤ pair d 1 (ratio j) := by
  simp only [betweenOK, Bool.and_eq_true, Nat.ble_eq, beq_iff_eq, pick64_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨ha,hb⟩,ha'⟩,hb'⟩,hp⟩,he⟩,hq⟩ := h
  have pos : (0:ℝ) < (u:ℝ)+v := by exact_mod_cast (show 0 < u+v by omega)
  have mix : ((u:ℝ)+v) * ((j:ℝ)*j) = u*((a:ℝ)*a)+v*((b:ℝ)*b) := by exact_mod_cast he
  obtain ⟨r,t,_,_,h1,h2⟩ := pair_support d 1 (ratio j) (by norm_num) (by unfold ratio; positivity)
  have f (i : ℕ) (hi : i ≤ 640) (hi' : i%s = 0) :=
    (e i hi hi').trans (h2 1 (ratio i) (by norm_num) (by unfold ratio; positivity))
  apply le_trans _ h1
  apply le_of_mul_le_mul_left _ pos
  calc
    _ ≤ (u:ℝ)*get code a + (v:ℝ)*get code b := by exact_mod_cast hq
    _ ≤ (u:ℝ)*(r*1+t*ratio a)+(v:ℝ)*(r*1+t*ratio b) :=
      add_le_add (mul_le_mul_of_nonneg_left (f a ha ha') (by positivity))
        (mul_le_mul_of_nonneg_left (f b hb hb') (by positivity))
    _ = _ := by
      unfold ratio
      linear_combination (-t / 640^2) * mix

theorem sample_sound {gs : List Group} {cs : List (ℕ × ℕ)} {d code s : ℕ}
    (ht0 : ∀ k, rowOK gs cs d k (get code k) = true → (get code k:ℝ) ≤ pair d 1 (ratio k))
    (h : many gs cs d code s 641 0 = true) (j : ℕ) (hj : j ≤ 640) :
    (get code j:ℝ) ≤ pair d 1 (ratio j) := by
    have hcheck (k : ℕ) (hk : k ≤ 640) := sample_at 641 0 h k (Nat.zero_le _) (by omega)
    have hmain (k : ℕ) (hk : k ≤ 640) (e : k%s = 0) : (get code k:ℝ) ≤ pair d 1 (ratio k) := by
      have ht := hcheck k hk
      rw [sample, ite_eq_left (beq_iff_eq.mpr e), pick64_eq] at ht
      exact ht0 k ht
    by_cases e : j%s = 0
    · exact hmain j hj e
    have ht := hcheck j hj
    rw [sample, ite_eq_right (mt beq_iff_eq.mp e), along] at ht
    exact between_sound (a:=j-j%s) (b:=j-j%s+s) (u:=(j-j%s+s)*(j-j%s+s)-j*j) (v:=j*j-(j-j%s)*(j-j%s)) hmain ht

#raw many stop
theorem at_cells (d : ℕ) (cs : List (ℕ × ℕ)) (hd : d < 1000)
    (hc : cellsOK.raw d cs = true) : cells d 1200 = cs := by
  rw [cellsOK.raw_eq] at hc
  have he := sameCells_eq hc
  rw [cellsT_eq hd le_rfl] at he
  exact he
theorem at_group (gs : List Group) (cs : List (ℕ × ℕ)) (d : ℕ)
    (hd : d < 1000) (he : cells d 1200 = cs) (hg : grouped gs cs = true) (k v : ℕ)
    (hk : rowOK gs cs d k v = true) : (v:ℝ) ≤ pair d 1 (ratio k) := by
  subst cs
  exact @rowOK_le gs d k v hd hg hk
theorem at_grid (gs : List Group) (cs : List (ℕ × ℕ)) (d code s : ℕ) (hd : d < 1000)
    (hc : cellsOK.raw d cs = true) (hg : grouped.raw gs cs = true)
    (h : many.raw gs cs d code s 641 0 = true) :
    ∀ j, j ≤ 640 → (get code j:ℝ) ≤ pair d 1 (ratio j) := by
  rw [grouped.raw_eq] at hg
  rw [many.raw_eq] at h
  exact @sample_sound gs cs d code s (fun k => at_group gs cs d hd (at_cells d cs hd hc) hg k (get code k)) h
def sparsePiece (d code s : ℕ) (cs : List (ℕ × ℕ)) (gs : List Group) (hd : Nat.ble (d+1) 1000 = true)
    (hc : cellsOK.raw d cs = true) (hg : grouped.raw gs cs = true)
    (h : many.raw gs cs d code s 641 0 = true) : Grid d (d+1) where
  data _ := code
  sound i ha hb j hj := by
    have hei : i = d := Nat.le_antisymm (Nat.le_of_lt_succ hb) ha
    rw [hei]
    exact at_grid gs cs d code s (Nat.ble_eq.mp hd) hc hg h j hj

def zeroPiece (d : ℕ) : Grid d (d+1) where
  data _ := 0
  sound i _ _ j _ := by
    rw [show get 0 j = 0 by simp [get,Nat.shiftRight_eq_div_pow], Nat.cast_zero]
    exact pair_nn i (by norm_num) (by unfold ratio; positivity)
end
end ContactsV3.Bin
