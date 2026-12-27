module

public import WitsBounds.C3ProfInterp
public import WitsBounds.C3ProfReceiver

@[expose] public section

/- AI-assisted. Every candidate under a supporting plane stays below the
   continuous pair cost. No uniqueness assumption on the mass bracket. -/
namespace ContactsV3.Hats
open Four
open Four.Price (Supported supported_add supported_cell)
open Four.Price.Binary (cellF)
noncomputable section
set_option maxHeartbeats 2300000
set_option maxRecDepth 16384

theorem support_scale {f : ℝ → ℝ → ℝ} (hf : Supported f) {c : ℝ} (hc : 0 ≤ c) :
    Supported (fun x y => c*f x y) := by
  intro p q hp hq
  obtain ⟨r,s,hr,hs,h1,h2⟩ := hf p q hp hq
  refine ⟨c*r,c*s,by positivity,by positivity,?_,?_⟩
  · dsimp only
    linarith only [mul_le_mul_of_nonneg_left h1 hc]
  · intro a b ha hb
    dsimp only
    linarith only [mul_le_mul_of_nonneg_left (h2 _ _ ha hb) hc]

theorem support_flip {f : ℝ → ℝ → ℝ} (hf : Supported f) :
    Supported (fun x y => f y x) := by
  intro p q hp hq
  obtain ⟨r,s,hr,hs,h1,h2⟩ := hf q p hq hp
  exact ⟨s,r,hs,hr,by rw [add_comm]; exact h1,fun a b ha hb =>
    by rw [add_comm]; exact h2 _ _ hb ha⟩

theorem support_zero : Supported (fun _ _ => 0) := by
  intro x y _ _
  exact ⟨0,0,le_rfl,le_rfl,by simp,by simp⟩

theorem support_item (d i : ℕ) : Supported (item d i) := by
  unfold item
  by_cases h : d < 1000
  · simp only [if_pos h]
    apply support_scale _ (sq_nonneg _)
    simp only [div_eq_inv_mul]
    unfold cellF
    exact supported_cell _ _ _ (by positivity) (Nat.cast_nonneg _) (Nat.cast_nonneg _)
  · simp only [if_neg h]
    exact support_zero

theorem pair_support (d : ℕ) : Supported (pair d) := by
  have h (i : ℕ) : Supported (part d i) := by
    induction i with
    | zero =>
      rw [show part d 0 = fun _ _ => 0 by funext x y;rw [part]]
      exact support_zero
    | succ i ih =>
      rw [show part d (i+1) = fun x y => part d i x y + discount d i*paired d i x y by
        funext x y;rw [part]]
      exact supported_add ih (support_scale (supported_add (support_item d i)
        (support_flip (support_item d i))) (disc_nn d i))
  rw [show pair d = fun x y => (10^9/400)*part d 1200 x y by funext x y;unfold pair;ring]
  exact support_scale (h _) (by positivity)

theorem pair_nn (d : ℕ) {p q : ℝ} (hp : 0 ≤ p) (hq : 0 ≤ q) : 0 ≤ pair d p q := by
  obtain ⟨r,s,hr,hs,h,_⟩ := pair_support d p q hp hq
  exact (show 0 ≤ r*p+s*q by positivity).trans h

theorem interp_sound {tab : ℕ → ℕ} {d p q j : ℕ}
    (h : ∀ k ≤ 640, (tab k:ℝ) ≤ pair d 1 ((k:ℝ)^2/640^2))
    (hj : j < 640) (hk : bracketOK p q j) :
    (interp tab p q j:ℝ) ≤ pair d p q := by
  obtain ⟨r,s,_,_,h1,h2⟩ := pair_support d p q (Nat.cast_nonneg _) (Nat.cast_nonneg _)
  have hm (k : ℕ) (h' : k ≤ 640) := (h k h').trans
    (h2 1 ((k:ℝ)^2/640^2) (by norm_num) (by positivity))
  let A := (j+1)^2*p-409600*q
  let B := 409600*q-j^2*p
  have hh : (interp tab p q j:ℝ)*(2*(j:ℝ)+1) ≤ (tab j:ℝ)*A+tab (j+1)*B := by
    unfold interp
    exact_mod_cast Nat.div_mul_le_self (tab j*A+tab (j+1)*B) (2*j+1)
  apply le_trans _ h1
  apply le_of_mul_le_mul_right _ (show 0 < 2*(j:ℝ)+1 by positivity)
  apply (hh.trans (add_le_add (mul_le_mul_of_nonneg_right (hm j hj.le) (Nat.cast_nonneg A))
    (mul_le_mul_of_nonneg_right (hm (j+1) hj) (Nat.cast_nonneg B)))).trans
  unfold A B
  rw [Nat.cast_sub hk.2,Nat.cast_sub hk.1]
  push_cast
  exact le_of_eq (by ring)

theorem binary_sound {tab : ℕ → ℕ → ℕ}
    (hgrid : ∀ d j : ℕ, 445 ≤ d → d < 1000 → j ≤ 640 →
      (tab d j:ℝ) ≤ pair d 1 ((j:ℝ)^2/640^2))
    (hsym : ∀ (d : ℕ) (x y : ℝ), pair d x y = pair d y x)
    (d p q : ℕ) (hd : 445 ≤ d) : (binary tab d p q:ℝ) ≤ pair d p q := by
  unfold binary
  split
  · rename_i h
    generalize hm : max p q = m
    generalize hn : min p q = n
    have he : pair d m n = pair d p q := by
      subst m n
      rcases le_total p q with ht|ht
      · rw [max_eq_right ht,min_eq_left ht,hsym]
      · rw [max_eq_left ht,min_eq_right ht]
    rw [← he]
    apply le_trans (b := (⌊pair d m n⌋₊:ℝ)) _ (Nat.floor_le (pair_nn _ (by positivity) (by positivity)))
    apply Nat.cast_le.mpr
    apply Finset.sup_le
    intro j hj
    split
    · exact Nat.le_floor (interp_sound (fun k hk => hgrid d k hd h hk)
        (Finset.mem_range.mp hj) (by assumption))
    · exact Nat.zero_le _
  · rw [Nat.cast_zero]
    exact pair_nn _ (by positivity) (by positivity)

end
end ContactsV3.Hats
