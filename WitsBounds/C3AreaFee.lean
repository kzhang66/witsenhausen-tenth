module

public import WitsBounds.C3AreaMom

@[expose] public section

/- AI-assisted. Two adjacent sign changes certify the exact positive span.
The cap arithmetic here is entirely integral. -/
namespace ContactsV3.Hats.Fast
open Finset
set_option maxHeartbeats 2000000

theorem middle {i l x y z : ℕ} (hxy : x ≤ y) (hyz : y ≤ z)
    (hx : 0 < poly i x l) (hz : 0 < poly i z l) : 0 < poly i y l := by
  rcases hxy.eq_or_lt with rfl|hxy
  · exact hx
  have hu : 0 < (y:ℤ)-x := by omega
  have hv : 0 ≤ (z:ℤ)-y := by omega
  have hw : 0 < (z:ℤ)-x := by omega
  have hc : c2 l ≤ 0 := by unfold c2 Y; omega
  have hp : 0 < (z-(x:ℤ))*poly i y l := by
    rw [coord] at hx hz ⊢
    linarith only [mul_pos hu hz,mul_nonneg hv hx.le,
      mul_nonpos_of_nonpos_of_nonneg hc (mul_nonneg (mul_nonneg hu.le hv) hw.le)]
  exact pos_of_mul_pos_right hp hw.le

def cuts (i l a b : ℕ) : Prop :=
  a < b ∧ b ≤ 6001 ∧ 0 < poly i a l ∧ 0 < poly i (b-1) l ∧
    (a = 0 ∨ poly i (a-1) l ≤ 0) ∧ (b = 6001 ∨ poly i b l ≤ 0)

instance (i l a b : ℕ) : Decidable (cuts i l a b) := by unfold cuts; infer_instance

theorem cuts_iff {i l a b s : ℕ} (h : cuts i l a b) (hs : s ∈ sites) :
    0 < poly i s l ↔ s ∈ Finset.Ico a b := by
  obtain ⟨hab,hb,ha,hb',hl,hr⟩ := h
  rw [mem_Ico]
  rw [sites,mem_range] at hs
  constructor
  · intro hp
    constructor
    · by_contra! he
      exact not_lt_of_ge (hl.resolve_left (by omega)) (middle (by omega) (by omega) hp ha)
    · by_contra! he
      exact not_lt_of_ge (hr.resolve_left (by omega)) (middle (by omega) (by omega) hb' hp)
  · rintro ⟨ha',hb''⟩
    exact middle ha' (by omega) ha hb'

theorem exact_area {M : Moments} (ha : Aligned M) {i l a b : ℕ} (h : cuts i l a b) :
    area i l = (span M i l a b).toNat := by
  have hs : Finset.Ico a b ⊆ sites := fun s h' =>
    mem_range.mpr (lt_of_lt_of_le (mem_Ico.mp h').2 h.2.1)
  have he : (area i l : ℤ) = span M i l a b := by
    rw [area,← sum_subset hs (by
      intro s h' hn
      have hz := not_lt.mp (mt (cuts_iff h h').mp hn)
      simp [lobeN,Int.toNat_of_nonpos hz]),span_sum ha h.1.le h.2.1]
    push_cast
    apply sum_congr rfl
    intro s h'
    have hp := (cuts_iff h (hs h')).mpr h'
    rw [lobeN, Int.toNat_of_nonneg hp.le]
  rw [← he,Int.toNat_natCast]

def feeOK (M : Moments) (i : ℕ) (x : State) (a b : ℕ) : Bool :=
  decide (cuts i x.lam a b) &&
    Nat.ble ((span M i x.lam a b).toNat + 40000000*(x.p*x.lam+x.pen)) x.fee

theorem fee_sound {M : Moments} (ha : Aligned M) {i a b : ℕ} {x : State}
    (hf : feeOK M i x a b = true) : due i x ≤ x.fee := by
  rw [feeOK,Bool.and_eq_true,decide_eq_true_eq,Nat.ble_eq] at hf
  rw [due,exact_area ha hf.1]
  exact hf.2

end ContactsV3.Hats.Fast
