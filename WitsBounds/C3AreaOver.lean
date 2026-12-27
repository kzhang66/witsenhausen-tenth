module

public import WitsBounds.C3AreaMom

@[expose] public section

/- AI-assisted. An integer crossing certificate for overlap.
The difference of the tilted quadratics is monotone on all 6001 sites.
No condition on signs or support is needed for a lower bound. -/
namespace ContactsV3.Hats.Fast
open Finset
set_option maxHeartbeats 2000000

def changeY (i x y l : ℕ) : ℤ :=
  Y l * (20*(20*((x:ℤ)+y-2*i)+2*J i))

theorem changeY_bounds {i x y : ℕ} (hi : i ≤ 6000) (hx : x ≤ 6000) (hy : y ≤ 6000) (l : ℕ) :
    -5000000000000 ≤ changeY i x y l ∧ changeY i x y l ≤ 5000000000000 := by
  have h : -3000 ≤ J i ∧ J i ≤ 3000 := by unfold J; omega
  have hb : (Y l:ℤ) ≤ 1008000 := by unfold Y; omega
  have hu : 20*(20*((x:ℤ)+y-2*i)+2*J i) ≤ 4920000 := by omega
  have hv : -4920000 ≤ 20*(20*((x:ℤ)+y-2*i)+2*J i) := by omega
  have hp : 0 ≤ (Y l:ℤ) := by omega
  unfold changeY
  constructor <;> linarith only [mul_le_mul_of_nonneg_left hu hp,mul_le_mul_of_nonneg_left hv hp,hb]

theorem diff (i x y l : ℕ) :
    poly i y l - poly i x l = ((y:ℤ)-x) *
      (changeY i x y l - 40000000000*((x:ℤ)+y-2*i)) := by
  unfold poly changeY
  ring

theorem cross_mono {i j x y : ℕ} (hij : i+445 ≤ j) (hj : j ≤ 6000)
    (hxy : x ≤ y) (hy : y ≤ 6000) (l m : ℕ) :
    poly i y l - poly j y m ≤ poly i x l - poly j x m := by
  have ha := (changeY_bounds (i := i) (by omega) (hxy.trans hy) hy l).2
  have hb := (changeY_bounds hj (hxy.trans hy) hy m).1
  have hc : changeY i x y l - 40000000000*((x:ℤ)+y-2*i) ≤
      changeY j x y m - 40000000000*((x:ℤ)+y-2*j) := by omega
  have ht := mul_le_mul_of_nonneg_left hc (show 0 ≤ (y:ℤ)-x by omega)
  rw [← diff, ← diff] at ht
  omega

def cross (i j l m a k b : ℕ) : Prop :=
  a ≤ k ∧ k ≤ b ∧ b ≤ 6001 ∧
    (a = k ∨ poly j (k-1) m ≤ poly i (k-1) l) ∧
    (k = b ∨ poly i k l ≤ poly j k m)

instance (i j l m a k b : ℕ) : Decidable (cross i j l m a k b) := by unfold cross; infer_instance

def overLB (M : Moments) (i j l m a k b : ℕ) : ℕ :=
  if cross i j l m a k b then (span M j m a k + span M i l k b).toNat else 0

theorem LEleft {x y : ℤ} (h : y ≤ x) : y ≤ (min x.toNat y.toNat : ℕ) := by omega

theorem LEright {x y : ℤ} (h : x ≤ y) : x ≤ (min x.toNat y.toNat : ℕ) := by omega

theorem LEspan {x : ℤ} {y z : ℕ} (h : x ≤ y) (h' : y ≤ z) : x.toNat ≤ z := by omega

theorem over_sound {M : Moments} (hm : Aligned M) {i j : ℕ}
    (hij : i+445 ≤ j) (hj : j ≤ 6000) (l m a k b : ℕ) :
    overLB M i j l m a k b ≤ over i j l m := by
  unfold overLB
  split
  case isFalse => exact Nat.zero_le _
  case isTrue h =>
    obtain ⟨ha,hk,hb,hl,hr⟩ := h
    let f := fun s => units s * min (lobeN i s l) (lobeN j s m)
    have left : span M j m a k ≤ ((∑ s ∈ Finset.Ico a k, f s : ℕ) : ℤ) := by
      rw [span_sum hm ha (hk.trans hb)]
      push_cast
      apply sum_le_sum
      intro s hs
      rw [mem_Ico] at hs
      have hh := cross_mono (x := s) (y := k-1) hij hj (by omega) (by omega) l m
      have hh' := hl.resolve_left (by omega)
      unfold f lobeN
      rw [Int.natCast_mul]
      apply mul_le_mul_of_nonneg_left _ (by omega)
      apply LEleft
      exact sub_nonneg.mp ((sub_nonneg.mpr hh').trans hh)
    have right : span M i l k b ≤ ((∑ s ∈ Finset.Ico k b, f s : ℕ) : ℤ) := by
      rw [span_sum hm hk hb]
      push_cast
      apply sum_le_sum
      intro s hs
      rw [mem_Ico] at hs
      have hh := cross_mono (x := k) (y := s) hij hj hs.1 (by omega) l m
      have hh' := hr.resolve_left (by omega)
      unfold f lobeN
      rw [Int.natCast_mul]
      apply mul_le_mul_of_nonneg_left _ (by omega)
      apply LEright
      exact sub_nonpos.mp (hh.trans (sub_nonpos.mpr hh'))
    have hh := add_le_add left right
    rw [← Int.natCast_add, sum_Ico_consecutive f ha hk] at hh
    have hs : Finset.Ico a b ⊆ sites := fun s h' =>
      mem_range.mpr (lt_of_lt_of_le (mem_Ico.mp h').2 hb)
    have ht : (∑ s ∈ Finset.Ico a b, f s) ≤ over i j l m :=
      sum_le_sum_of_subset_of_nonneg hs (fun _ _ _ => Nat.zero_le _)
    exact LEspan hh ht

end ContactsV3.Hats.Fast
