module

public import WitsBounds.C3ProfBinary
public import WitsBounds.C3Binary
public import WitsBounds.PriceRect

@[expose] public section

/- AI-assisted. Exact integer witnesses for rectangular pair charges.
   A supporting plane of the true pair verifies an entire rectangle
   from the two extremal ratios. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxHeartbeats 1600000
set_option maxRecDepth 16384

def weight (d p q : ℕ) := ⌊pair d p q⌋₊
theorem weight_bound (d p q : ℕ) (_ : 445 ≤ d) :
    (weight d p q:ℝ) ≤ pair d p q :=
  Nat.floor_le (pair_nn _ (by positivity) (by positivity))

def Table (d : ℕ) (tab : ℕ → ℕ) : Prop :=
  ∀ j ≤ 640, (tab j:ℝ) ≤ pair d 1 ((j:ℝ)^2/640^2)

def quote (t : ℕ → ℕ) (p q k b : ℕ) : Bool :=
  if b == 0 then true else
    let x := max p q
    let y := min p q
    Nat.ble k 639 && Nat.ble (k*k*x) (409600*y) &&
    Nat.ble (409600*y) ((k+1)*(k+1)*x) &&
    Nat.ble b (interp t x y k)

theorem quote_ok {d : ℕ} {t : ℕ → ℕ} (ht : Table d t) {p q k b : ℕ}
    (h : quote t p q k b = true) : (b:ℝ) ≤ pair d p q := by
  unfold quote at h
  split at h
  · rename_i e
    rw [beq_iff_eq] at e
    rw [e,Nat.cast_zero]
    exact pair_nn d (by positivity) (by positivity)
  simp only [Bool.and_eq_true,Nat.ble_eq] at h
  have he : pair d (max p q : ℕ) (min p q : ℕ) = pair d p q := by
    rcases le_total p q with h'|h'
    · rw [max_eq_right h',min_eq_left h',Bin.symmetric]
    · rw [max_eq_left h',min_eq_right h']
  rw [← he]
  exact (Nat.cast_le.mpr h.2).trans (interp_sound ht (by omega)
    (by simpa only [bracketOK,pow_two] using And.intro h.1.1.2 h.1.2))

def cone (t : ℕ → ℕ) (p P q Q r s j k : ℕ) : Bool :=
  Nat.ble (p*q+1) (P*Q) && quote t p Q j (r*p+s*Q) && quote t P q k (r*P+s*q)

theorem cone_ok {d : ℕ} {t : ℕ → ℕ} (ht : Table d t) {p P q Q x y r s j k : ℕ}
    (h : cone t p P q Q r s j k = true) (h1 : p ≤ x) (h2 : x ≤ P)
    (h3 : q ≤ y) (h4 : y ≤ Q) : r*x+s*y ≤ weight d x y := by
  simp only [cone,Bool.and_eq_true,Nat.ble_eq] at h
  have ha := quote_ok ht h.1.2
  have hb := quote_ok ht h.2
  have hc : p*q < P*Q := h.1.1
  apply Nat.le_floor
  push_cast at ha hb ⊢
  exact Four.Price.cone_plane (pair_support d) (Nat.cast_nonneg p) (Nat.cast_nonneg q)
    (Nat.cast_le.mpr h1) (Nat.cast_le.mpr h2) (Nat.cast_le.mpr h3) (Nat.cast_le.mpr h4)
    (sub_pos.mpr (by exact_mod_cast hc)) ha hb

theorem flat_ok {d : ℕ} {t : ℕ → ℕ} (ht : Table d t) {p q x y j b : ℕ}
    (h : quote t p q j b = true) (h1 : p ≤ x) (h2 : q ≤ y) : b ≤ weight d x y :=
  Nat.le_floor ((quote_ok ht h).trans (pair_mono d (Nat.cast_nonneg p) (Nat.cast_nonneg q)
    (Nat.cast_le.mpr h1) (Nat.cast_le.mpr h2)))

end
end ContactsV3.Hats.Check
