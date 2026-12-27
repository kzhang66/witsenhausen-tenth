module

public import WitsBounds.C3AreaOver

@[expose] public section

/- AI-assisted. A lower bound on the overlap as both prices decrease.
   On the two outer intervals the active lobe stays fixed for every
   state of the rectangle. The inner intervals only use monotonicity. -/
namespace ContactsV3.Hats.Check
open Fast Finset
set_option maxHeartbeats 2600000
set_option maxRecDepth 16384

theorem gradient {l L : ℕ} (hl : l ≤ L) (i s : ℕ) :
    poly i s L + 39999900*((L:ℤ)-l) ≤ poly i s l := by
  have hy : (Y L:ℤ) ≤ Y l := by
    have ht : l*2475/1000000 ≤ L*2475/1000000 := Nat.div_le_div_right (Nat.mul_le_mul_right 2475 hl)
    unfold Y
    omega
  unfold poly
  linarith only [mul_le_mul_of_nonneg_right hy (sq_nonneg (20*((s:ℤ)-i)+J i))]

theorem fall {l L : ℕ} (hl : l ≤ L) (i s : ℕ) : poly i s L ≤ poly i s l := by
  have h := gradient hl i s
  omega

theorem prefix_z {M : Moments} (hm : Aligned M) {b : ℕ} (hb : b ≤ 6001) :
    M.z b = ∑ s ∈ range b, units s := by
  suffices ∀ n, terms M 0 n = true → ∀ k ≤ n, M.z k = ∑ s ∈ range k, units s from
    this _ hm.steps _ hb
  intro n h
  induction n with
  | zero =>
    intro k hk
    rw [show k = 0 by omega]
    simp [hm.base.1]
  | succ n ih =>
    rw [terms,Nat.zero_add,Bool.and_eq_true] at h
    intro k hk
    rcases hk.eq_or_lt with rfl|hk
    · have hx := h.1
      simp only [Fast.next,Bool.and_eq_true,beq_iff_eq] at hx
      rw [sum_range_succ,hx.1.1,ih h.2 _ le_rfl]
    · exact ih h.2 _ (by omega)

theorem boosted {M : Moments} (hm : Aligned M) {a b c d : ℕ}
    (hac : a ≤ c) (hcd : c ≤ d) (hdb : d ≤ b) (hb : b ≤ 6001)
    (i l m : ℕ) (f : ℕ → ℕ)
    (h : ∀ s ∈ Ico a b, poly i s l ≤ f s)
    (h' : ∀ s ∈ Ico c d, poly i s l + 39999900*(m:ℤ) ≤ f s) :
    span M i l a b + (((M.z d:ℤ)-M.z c)*39999900)*m ≤
      ((∑ s ∈ Ico a b, units s * f s : ℕ):ℤ) := by
  rw [span_sum hm (by omega) hb,prefix_z hm (by omega : d ≤ 6001),prefix_z hm (by omega : c ≤ 6001)]
  push_cast
  rw [← sum_Ico_eq_sub _ hcd,sum_mul,sum_mul,add_comm,← le_sub_iff_add_le,← sum_sub_distrib]
  have hs : Ico c d ⊆ Ico a b := by
    intro s hs
    rw [mem_Ico] at *
    exact ⟨hac.trans hs.1,hs.2.trans_le hdb⟩
  refine le_trans ?_ (sum_le_sum_of_subset_of_nonneg hs ?_)
  · apply sum_le_sum
    intro s hs
    rw [mul_assoc,← mul_sub]
    exact mul_le_mul_of_nonneg_left (by linarith only [h' s hs]) (by positivity)
  · intro s hs _
    exact sub_nonneg.mpr (mul_le_mul_of_nonneg_left (h s hs) (by positivity))

structure Fan where
  l : ℕ
  h : ℕ
  k : ℕ
  g : ℕ
  z : ℕ
  a : ℕ
  A : ℕ
  b : ℕ
  B : ℕ
  o : ℕ
  U : ℕ
  V : ℕ

def Good (M : Moments) (i j : ℕ) (w : Fan) : Prop :=
  w.l ≤ w.h ∧ w.h ≤ w.k ∧ w.k ≤ w.g ∧ w.g ≤ w.z ∧ w.z ≤ 6001 ∧
  (w.l = w.h ∨ poly j (w.h-1) w.B ≤ poly i (w.h-1) w.a) ∧
  (w.l = w.k ∨ poly j (w.k-1) w.b ≤ poly i (w.k-1) w.a) ∧
  (w.k = w.z ∨ poly i w.k w.a ≤ poly j w.k w.b) ∧
  (w.g = w.z ∨ poly i w.g w.A ≤ poly j w.g w.b) ∧
  (w.o:ℤ) ≤ span M j w.b w.l w.k + span M i w.a w.k w.z ∧
  (w.U:ℤ) ≤ ((M.z w.z:ℤ)-M.z w.g)*39999900 ∧
  (w.V:ℤ) ≤ ((M.z w.h:ℤ)-M.z w.l)*39999900

instance (M : Moments) (i j : ℕ) (w : Fan) : Decidable (Good M i j w) := by
  unfold Good
  infer_instance

theorem dominates {x y m : ℤ} (h : m ≤ x) (h' : m ≤ y) :
    m ≤ ((min x.toNat y.toNat:ℕ):ℤ) := by omega

theorem fan_ok {M : Moments} (hm : Aligned M) {i j : ℕ}
    (hij : i+445 ≤ j) (hj : j ≤ 6000) {w : Fan} (hw : Good M i j w) {x y : ℕ}
    (h1 : w.A ≤ x) (h2 : x ≤ w.a) (h3 : w.B ≤ y) (h4 : y ≤ w.b) :
    w.o+w.U*(w.a-x)+w.V*(w.b-y) ≤ over i j x y := by
  obtain ⟨hl,hh,hk,hg,hz,hB,hb,ha,hA,ho,hU,hV⟩ := hw
  let f := fun s => min (lobeN i s x) (lobeN j s y)
  have left := boosted hm le_rfl hl hh (hk.trans (hg.trans hz)) j w.b (w.b-y) f (by
    intro s hs
    rw [mem_Ico] at hs
    have ht := cross_mono (x:=s) (y:=w.k-1) hij hj (by omega) (by omega) w.a w.b
    have he := hb.resolve_left (by omega)
    unfold f lobeN
    have hi := fall h2 i s
    have hj' := fall h4 j s
    exact dominates ((sub_nonneg.mp ((sub_nonneg.mpr he).trans ht)).trans hi) hj') (by
    intro s hs
    rw [mem_Ico] at hs
    have ht := cross_mono (x:=s) (y:=w.h-1) hij hj (by omega) (by omega) w.a w.B
    have he := hB.resolve_left (by omega)
    unfold f lobeN
    have hi := fall h2 i s
    have hj' := fall h3 j s
    have hq := gradient h4 j s
    rw [Int.ofNat_sub h4]
    exact dominates ((hq.trans hj').trans ((sub_nonneg.mp ((sub_nonneg.mpr he).trans ht)).trans hi)) hq)
  have right := boosted hm hk hg le_rfl hz i w.a (w.a-x) f (by
    intro s hs
    rw [mem_Ico] at hs
    have ht := cross_mono (x:=w.k) (y:=s) hij hj (by omega) (by omega) w.a w.b
    have he := ha.resolve_left (by omega)
    unfold f lobeN
    have hi := fall h2 i s
    have hj' := fall h4 j s
    exact dominates hi ((sub_nonpos.mp (ht.trans (sub_nonpos.mpr he))).trans hj')) (by
    intro s hs
    rw [mem_Ico] at hs
    have ht := cross_mono (x:=w.g) (y:=s) hij hj (by omega) (by omega) w.A w.b
    have he := hA.resolve_left (by omega)
    unfold f lobeN
    have hi := fall h1 i s
    have hj' := fall h4 j s
    have hq := gradient h2 i s
    rw [Int.ofNat_sub h2]
    exact dominates hq ((hq.trans hi).trans ((sub_nonpos.mp (ht.trans (sub_nonpos.mpr he))).trans hj')))
  have ht := add_le_add left right
  rw [← Int.natCast_add,sum_Ico_consecutive (fun s => units s*f s) (hl.trans hh) (hk.trans hg)] at ht
  have hs : Ico w.l w.z ⊆ sites := fun _ h => mem_range.mpr ((mem_Ico.mp h).2.trans_le hz)
  refine le_trans ?_ (sum_le_sum_of_subset_of_nonneg (f:=fun s => units s*f s) hs
    (fun _ _ _ => Nat.zero_le _))
  apply Int.ofNat_le.mp
  simp only [Int.natCast_add,Int.natCast_mul]
  linarith only [ht,ho,mul_le_mul_of_nonneg_right hU (Int.natCast_nonneg (w.a-x)),
    mul_le_mul_of_nonneg_right hV (Int.natCast_nonneg (w.b-y))]

end ContactsV3.Hats.Check
