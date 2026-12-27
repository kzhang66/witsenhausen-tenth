module

public import WitsBounds.C3ProfBinary
public import WitsBounds.C3ProfSchedule

@[expose] public section

/- AI-assisted. From local integer checks to every fractional assignment. -/
namespace ContactsV3.Bell
open ContactsV3.Hats
noncomputable section
set_option maxHeartbeats 3000000
set_option maxRecDepth 16384

def decode (a : State) : Knot :=
  ⟨a.p,a.lam,a.pen,-(a.credit:ℝ)/40000000⟩

def allowed (g : LocalBook) (i : ℕ) (a : Knot) :=
  i ≤ 6000 ∧ ∃ x ∈ g.rows i, a = decode x

theorem decode_pos {g : LocalBook} {i : ℕ} {a : Knot} (ha : allowed g i a) :
    0 ≤ a.p := by
  obtain ⟨_,x,_,rfl⟩ := ha
  exact Nat.cast_nonneg _

theorem link_real {a b : State} (hl : link a b = true) :
    (decode a).p < (decode b).p ∧ (decode b).lam ≤ (decode a).lam ∧
    ((decode b).p-(decode a).p)*((decode a).lam-(decode b).lam)/4 ≤ (decode a).pen ∧
    ((decode b).p-(decode a).p)*((decode a).lam-(decode b).lam)/4 ≤ (decode b).pen := by
  simp only [link,decide_eq_true_eq] at hl
  obtain ⟨h1,h2,h3,h4⟩ := hl
  unfold Knot.lam decode
  simp only
  refine ⟨by exact_mod_cast h1,by exact_mod_cast h2,?_,?_⟩ <;>
    rw [← Nat.cast_sub h1.le,← Nat.cast_sub h2,div_le_iff₀ (by norm_num : (0:ℝ)<4),mul_comm _ (4:ℝ)]
  · exact_mod_cast h3
  · exact_mod_cast h4

theorem chain_ready (ok : ℕ → Knot → Prop) {i : ℕ} {a : State} {xs : List State}
    (h : chain a xs = true) (ho : ∀ x ∈ a::xs, ok i (decode x)) :
    Schedule ok i (decode a) := by
  induction xs generalizing a with
  | nil =>
    simp only [chain,beq_iff_eq] at h
    exact .last (ho a List.mem_cons_self) (by simp [decode,Knot.lam,h]) (Nat.cast_nonneg _)
  | cons b xs ih =>
    simp only [chain,Bool.and_eq_true] at h
    obtain ⟨h1,h2,h3,h4⟩ := link_real h.1
    exact .link (ho a List.mem_cons_self) h1 h2 h3 h4
      (ih h.2 (fun x hx => ho x (List.mem_cons_of_mem a hx)))

theorem fee_eq (i : ℕ) (a : State) :
    40000000*fee mass i (decode a) = (due i a:ℝ) := by
  unfold fee lobe mass decode Knot.lam due area
  push_cast
  rw [mul_add,mul_add,Finset.mul_sum]
  have he : (∑ s ∈ sites, (40000000:ℝ)*((units s:ℝ)*((lobeN i s a.lam:ℝ)/40000000))) =
      ∑ s ∈ sites, (units s:ℝ)*(lobeN i s a.lam:ℝ) := by
    apply Finset.sum_congr rfl
    intro s _
    ring
  rw [he];ring

theorem over_eq (i j : ℕ) (a b : State) :
    40000000*ov mass i j (decode a) (decode b) = (over i j a.lam b.lam:ℝ) := by
  unfold ov lobe mass decode over
  rw [Finset.mul_sum]
  push_cast
  apply Finset.sum_congr rfl
  intro s _
  try dsimp only
  rw [min_div_div_right (by norm_num : (0:ℝ) ≤ 40000000)]
  ring

def cert (g : LocalBook)
    (sound : ∀ d p q : ℕ, 445 ≤ d → (g.binary d p q:ℝ) ≤ pair d p q) : Certificate where
  u := mass
  ok := allowed g
  edge i j a b := pair (j-i) a.p b.p
  floor := -(minCredit:ℝ)/40000000
  empty := by norm_num [minCredit]
  start := by
    intro i a ha
    obtain ⟨hi,x,hx,rfl⟩ := ha
    have hh : (due i x:ℝ) ≤ x.credit := by
      exact_mod_cast (g.prices i hi x hx).trans (g.limits i hi x hx).1
    change -(x.credit:ℝ)/40000000 + fee mass i (decode x) ≤ 0
    linarith only [hh,fee_eq i x]
  stop := by
    intro i a ha
    obtain ⟨hi,x,hx,rfl⟩ := ha
    exact div_le_div_of_nonneg_right (neg_le_neg (by exact_mod_cast (g.limits i hi x hx).2))
      (by norm_num)
  step := by
    intro i j hg a ha b hb
    obtain ⟨hi,x,hx,rfl⟩ := ha
    obtain ⟨hj,y,hy,rfl⟩ := hb
    have hh : (x.credit:ℝ)+y.fee ≤ y.credit+(over i j x.lam y.lam:ℝ)+
        40000000*(g.binary (j-i) x.p y.p:ℝ) := by exact_mod_cast g.step i j hg hj x hx y hy
    have hf : (due j y:ℝ) ≤ y.fee := by exact_mod_cast g.prices j hj y hy
    change -(y.credit:ℝ)/40000000 + fee mass j (decode y) ≤ -(x.credit:ℝ)/40000000 +
      ov mass i j (decode x) (decode y) + pair (j-i) x.p y.p
    linarith only [hh,hf,fee_eq j y,over_eq i j x y,sound (j-i) x.p y.p (by omega)]

theorem cert_ready (g : LocalBook)
    (sound : ∀ d p q : ℕ, 445 ≤ d → (g.binary d p q:ℝ) ≤ pair d p q) :
    Ready (cert g sound) := by
  intro i hi
  have h := g.schedules i hi
  cases he : g.rows i with
  | nil => rw [he] at h;cases h
  | cons a xs =>
    rw [he,ready,Bool.and_eq_true,beq_iff_eq] at h
    exact ⟨decode a,by simp [decode,h.1],chain_ready _ h.2 fun x hx =>
      ⟨hi,x,by rwa [he],rfl⟩⟩

theorem cert_bridge (g : LocalBook)
    (sound : ∀ d p q : ℕ, 445 ≤ d → (g.binary d p q:ℝ) ≤ pair d p q) :
    Bridge (cert g sound) edge := by
  intro x y hx hy _ _
  have hp : 0 ≤ used x := amount_nn (z:=erase x) ⟨hx.left.1,hx.qty⟩
  have hq : 0 ≤ used y := amount_nn (z:=erase y) ⟨hy.left.1,hy.qty⟩
  obtain ⟨r,s,hr,hs,h1,h2⟩ := pair_support (y.i-x.i) (used x) (used y) hp hq
  exact ⟨r,s,hr,hs,h1,fun _ ha _ hb => h2 _ _ (decode_pos (g:=g) ha) (decode_pos (g:=g) hb)⟩

end
end ContactsV3.Bell

namespace ContactsV3.Hats
open ContactsV3.Bell
theorem complete_assignment (g : LocalBook)
    (sound : ∀ d p q : ℕ, 445 ≤ d → (g.binary d p q:ℝ) ≤ pair d p q)
    {xs : List Slot} (ho : Ordered xs) (hu : ∀ s ∈ sites, assigned xs s ≤ mass s) :
    (-5107833281566799875814815788:ℝ) ≤ 40000000*rounded xs := by
  obtain ⟨f,hf,hf'⟩ := selector (cert_ready g sound)
  have hv := select_valid hf hf' (cert_bridge g sound) ho
  have h := path_lower hv (fun s hs => by rw [selected_total f hf];exact hu s hs)
  rw [selected_cost f hf] at h
  change -(minCredit:ℝ)/40000000 ≤ rounded xs at h
  unfold minCredit at h
  push_cast at h
  linarith only [h]
end ContactsV3.Hats
