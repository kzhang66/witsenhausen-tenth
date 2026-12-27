module

public import WitsBounds.C3ProfDP

@[expose] public section

/- AI-assisted. Interpolate mass and price in the integer witness. -/
namespace ContactsV3.Bell
open Four
open ContactsV3.Hats
noncomputable section
set_option maxHeartbeats 2200000
set_option maxRecDepth 16384

inductive Schedule (ok : ℕ → Knot → Prop) (i : ℕ) : Knot → Prop
  | last {a : _} : ok i a → a.lam = 0 → 0 ≤ a.pen → Schedule ok i a
  | link {a b : _} : ok i a → a.p < b.p → b.lam ≤ a.lam →
      (b.p-a.p)*(a.lam-b.lam)/4 ≤ a.pen →
      (b.p-a.p)*(a.lam-b.lam)/4 ≤ b.pen →
      Schedule ok i b → Schedule ok i a

theorem first_ok {ok : ℕ → Knot → Prop} {i : ℕ} {a : Knot} (h : Schedule ok i a) :
    ok i a := by
  cases h with
  | last ha _ _ => exact ha
  | link ha _ _ _ _ _ => exact ha

def erase (x : Node) : Slot := ⟨x.i,x.qty⟩
theorem interpolate {ok : ℕ → Knot → Prop} {z : Slot} {a : Knot} (h : Schedule ok z.i a)
    (hq : ∀ s ∈ sites, 0 ≤ z.qty s) (hp : a.p ≤ amount z) :
    ∃ n : Node, Legal ok n ∧ erase n = z := by
  induction h with
  | @last a ha hl hpen =>
    refine ⟨⟨z.i,z.qty,a,a,0⟩, ⟨ha,ha,le_rfl,zero_le_one,hq,le_rfl,le_rfl,?_,?_,?_⟩,rfl⟩
    · simpa [discount] using hpen
    · simpa [discount] using hpen
    · exact Or.inr (by simpa [avg,hl,used,amount,scaleR] using hp)
  | @link a b ha hab hl hA hB hs ih =>
    by_cases hq' : b.p ≤ amount z
    · exact ih hq'
    let t := (amount z - a.p)/(b.p - a.p)
    have hd := sub_pos.mpr hab
    have ht : 0 ≤ t := div_nonneg (sub_nonneg.mpr hp) hd.le
    have ht' : t ≤ 1 := (div_le_one hd).mpr (sub_le_sub_right (le_of_not_ge hq') _)
    refine ⟨⟨z.i,z.qty,a,b,t⟩, ⟨ha,first_ok hs,ht,ht',hq,hab.le,hl,hA,hB,Or.inl ?_⟩,rfl⟩
    change amount z = (1-t)*a.p+t*b.p
    unfold t
    field_simp
    try ring

def Ready (c : Certificate) := ∀ i ≤ 6000, ∃ a : Knot, a.p = 0 ∧ Schedule c.ok i a
def plain (z : Slot) : Node := ⟨z.i,z.qty,⟨0,0,0,0⟩,⟨0,0,0,0⟩,0⟩

theorem selector {c : Certificate} (hc : Ready c) :
    ∃ f : Slot → Node, (∀ z, erase (f z) = z) ∧ ∀ z, Fits z → Legal c.ok (f z) := by
  classical
  have h : ∀ z : Slot, ∃ n : Node, erase n = z ∧ (Fits z → Legal c.ok n) := by
    intro z
    by_cases hz : Fits z
    · obtain ⟨a,ha,hs⟩ := hc z.i hz.1
      have hp : a.p ≤ amount z := ha.trans_le (amount_nn hz)
      obtain ⟨n,hn,he⟩ := interpolate hs hz.2 hp
      exact ⟨n,he,fun _ => hn⟩
    · exact ⟨plain z,rfl,fun h => (hz h).elim⟩
  exact ⟨fun z => Classical.choose (h z),fun z => (Classical.choose_spec (h z)).1,
    fun z => (Classical.choose_spec (h z)).2⟩

def liftCost (f : Slot → Slot → ℝ) (x y : Node) : ℝ := f (erase x) (erase y)

def Bridge (c : Certificate) (f : Slot → Slot → ℝ) : Prop :=
  ∀ x y : Node, Legal c.ok x → Legal c.ok y → x.i + 445 ≤ y.i → y.i ≤ 6000 →
    PairPlane c (liftCost f) x y

theorem ordered_head {x : Slot} {xs : List Slot} (h : Ordered (x::xs)) : Fits x := by
  cases h with
  | single h => exact h
  | more h _ _ => exact h

theorem select_valid {c : Certificate} {cost : Slot → Slot → ℝ} {xs : List Slot}
    {f : Slot → Node} (hf : ∀ z, erase (f z) = z)
    (hl : ∀ z, Fits z → Legal c.ok (f z)) (hb : Bridge c cost) (h : Ordered xs) :
    Valid c (liftCost cost) (xs.map f) := by
  have hi (z : Slot) : (f z).i = z.i := congrArg Slot.i (hf z)
  induction h with
  | nil => exact Valid.nil
  | single hx => exact Valid.single (hl _ hx)
  | @more x y xs hy hx hg ih =>
    have hgap : (f x).i + 445 ≤ (f y).i := by rw [hi,hi]; exact hg
    exact Valid.more (hl y hy) ih hgap
      (hb _ _ (hl x (ordered_head hx)) (hl y hy) hgap ((hi y).trans_le hy.1))

theorem selected_cost (f : Slot → Node)
    (hf : ∀ z, erase (f z) = z) (xs : List Slot) :
    pathCost (liftCost edge) (xs.map f) = rounded xs := by
  have hd (x : Slot) : excess (f x) = delta x := by
    have hi : (f x).i = x.i := congrArg Slot.i (hf x)
    have hq : (f x).qty = x.qty := congrArg Slot.qty (hf x)
    simp only [excess,delta,base,hi,hq]
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases xs with
    | nil => exact hd x
    | cons y ys =>
      simp only [List.map_cons] at ih ⊢
      rw [pathCost,rounded,hd,ih]
      simp only [liftCost,hf]

theorem selected_total (f : Slot → Node) (hf : ∀ z, erase (f z) = z)
    (xs : List Slot) (s : ℕ) : total (xs.map f) s = assigned xs s := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hq : (f x).qty = x.qty := congrArg Slot.qty (hf x)
    rw [List.map_cons,total,assigned,hq,ih]

end
end ContactsV3.Bell
