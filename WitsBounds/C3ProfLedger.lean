module

public import WitsBounds.C3ProfReceiver
public import WitsBounds.C3ProfRound

@[expose] public section

/- AI-assisted. Finite accounting for the tilted profiles. -/
namespace ContactsV3.Hats
open Four MeasureTheory
open Four.Price (Safe cap)
open Four.Price.Binary (cellF harm_mono)
open ContactsV3.Prof (riskW profile)
noncomputable section
set_option maxHeartbeats 2500000
set_option maxRecDepth 16384

theorem item_mono (d i : ℕ) {x y X Y : ℝ}
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hu : x ≤ X) (hv : y ≤ Y) :
    item d i x y ≤ item d i X Y := by
  unfold item
  split
  · apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
    apply div_le_div_of_nonneg_right _ (by positivity)
    unfold cellF
    apply harm_mono (by positivity) (by positivity)
    · exact mul_le_mul_of_nonneg_left hu (Nat.cast_nonneg _)
    · exact mul_le_mul_of_nonneg_left hv (Nat.cast_nonneg _)
  · exact le_rfl

theorem pair_mono (d : ℕ) {x y X Y : ℝ}
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hu : x ≤ X) (hv : y ≤ Y) :
    pair d x y ≤ pair d X Y := by
  have h (i : ℕ) : part d i x y ≤ part d i X Y := by
    induction i with
    | zero => rw [part,part]
    | succ i ih =>
      rw [part,part]
      exact add_le_add ih (mul_le_mul_of_nonneg_left (add_le_add
        (item_mono d i hx hy hu hv) (item_mono d i hy hx hv hu)) (disc_nn d i))
  exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right (h 1200) (by norm_num)) (by norm_num)

structure Slot where
  i : ℕ
  qty : ℕ → ℝ

def Fits (z : Slot) := z.i ≤ 6000 ∧ ∀ s ∈ sites, 0 ≤ z.qty s
inductive Ordered : List Slot → Prop
  | nil : Ordered []
  | single {z : _} : Fits z → Ordered [z]
  | more {x y xs : _} : Fits y → Ordered (x::xs) → x.i + 445 ≤ y.i → Ordered (y::x::xs)

def assigned : List Slot → ℕ → ℝ
  | [], _ => 0
  | z::zs, s => z.qty s + assigned zs s

def delta (z : Slot) := ∑ s ∈ sites, z.qty s * (10^9*(move (site z.i) (site s)-cap))
def amount (z : Slot) := ∑ s ∈ sites, z.qty s * reduced (site z.i) (site s)
def edge (x y : Slot) := pair (y.i-x.i) (amount x) (amount y)
def rounded : List Slot → ℝ
  | [] => 0
  | [x] => delta x
  | y::x::xs => delta y + edge x y + rounded (x::xs)
abbrev Allocation := ℝ → ℕ → ℝ
def shares (q : Allocation) (a : ℝ) := ∑ s ∈ sites, q a s * mult a (site s)
def slot (q : Allocation) (p a : ℝ) : Slot := ⟨idx a p,q a⟩
def slots (q : Allocation) (xs : List ℝ) (p : ℝ) := xs.map (slot q p)
def record (g : ℝ → ℝ) (q : Allocation) (a : ℝ) (s : ℕ) :=
  q a s * (profile g a (site s)-cap)
def debit (g : ℝ → ℝ) (q : Allocation) (a : ℝ) (s : ℕ) :=
  10^9*record g q a s+250*q a s
def budget (g : ℝ → ℝ) (q : Allocation) (xs : List ℝ) :=
  ∑ s ∈ sites, (xs.map (fun a => debit g q a s)).sum
def reserveR (g : ℝ → ℝ) (q : Allocation) (a : ℝ) := shares q a * (10^9 * right g a)
def reserveL (g : ℝ → ℝ) (q : Allocation) (a : ℝ) := shares q a * (10^9 * left g a)

theorem budget_nil (g : ℝ → ℝ) (q : Allocation) : budget g q [] = 0 := by
  simp [budget]

theorem budget_cons (g : ℝ → ℝ) (q : Allocation) (a : ℝ) (xs : List ℝ) :
    budget g q (a::xs) = (∑ s ∈ sites, debit g q a s) + budget g q xs := by
  simp only [budget,List.map_cons,List.sum_cons,Finset.sum_add_distrib]


theorem shares_nn {q : Allocation} {a : ℝ} (hq : ∀ s ∈ sites, 0 ≤ q a s) :
    0 ≤ shares q a := by
  apply Finset.sum_nonneg
  intro i hi
  exact mul_nonneg (hq i hi) (by unfold mult TiltedRisk.rho TiltedRisk.ell; positivity)

theorem amount_nn {z : Slot} (hz : Fits z) : 0 ≤ amount z :=
  Finset.sum_nonneg (fun s hs => mul_nonneg (hz.2 s hs) (reduced_nn _ _))

theorem amount_le {q : Allocation} {a p : ℝ} (ha : |a| < 30)
    (hq : ∀ s ∈ sites, 0 ≤ q a s) (hp : p ∈ Set.Icc (0:ℝ) 1) :
    amount (slot q p a) ≤ shares q a :=
  Finset.sum_le_sum (fun s hs => mul_le_mul_of_nonneg_left (reduced_le (site s) ha hp) (hq s hs))
theorem delta_bound {g : ℝ → ℝ} (hg : Safe g) (q : Allocation) {a : ℝ}
    (ha : |a| < 30) (hq : ∀ s ∈ sites, 0 ≤ q a s) :
    IntervalIntegrable (fun p => delta (slot q p a)) volume 0 1 ∧
    (∫ p in (0:ℝ)..1, delta (slot q p a)) + reserveR g q a + reserveL g q a ≤
      ∑ s ∈ sites, debit g q a s := by
  refine ⟨(idx_integral (fun i => delta ⟨i,q a⟩) ha).1,?_⟩
  let F := fun s p => q a s*(10^9*(move (site (idx a p)) (site s)-cap))
  have hi (s : ℕ) (_ : s ∈ sites) : IntervalIntegrable (F s) volume 0 1 :=
    (idx_integral (fun i => q a s*(10^9*(move (site i) (site s)-cap))) ha).1
  change (∫ p in (0:ℝ)..1, ∑ s ∈ sites, F s p)+_+_ ≤ _
  rw [intervalIntegral.integral_finsetSum hi]
  unfold reserveR reserveL shares
  rw [Finset.sum_mul,Finset.sum_mul,← Finset.sum_add_distrib,← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro s hs
  unfold F debit record
  have hi := (idx_integral (fun i => move (site i) (site s)) ha).1
  rw [intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul,
    intervalIntegral.integral_sub hi intervalIntegrable_const,intervalIntegral.integral_const,
    sub_zero,one_smul,profile_eq,← split_W hg a]
  linarith only [mul_le_mul_of_nonneg_left (move_mean (site s) ha) (hq s hs)]


def actualEdge (q : Allocation) (a b p : ℝ) := pair (gap a b p) (shares q a) (shares q b)
theorem edge_bound {g : ℝ → ℝ} (hg : Safe g) (q : Allocation) {a b : ℝ}
    (ha : |a| < 30) (hb : |b| < 30)
    (hqa : ∀ s ∈ sites, 0 ≤ q a s) (hqb : ∀ s ∈ sites, 0 ≤ q b s) (hr : 445/100 ≤ b-a) :
    IntervalIntegrable (fun p => actualEdge q a b p) volume 0 1 ∧
    (∫ p in (0:ℝ)..1, actualEdge q a b p) ≤
      reserveR g q a + reserveL g q b := by
  let F := fun d => pair d (shares q a) (shares q b)
  refine ⟨(gap_integral F ha hb hr).1,?_⟩
  have hh := pair_bound hg (shares_nn hqa) (shares_nn hqb) ha hb hr
  change (∫ p in (0:ℝ)..1, F (gap a b p))/10^9 ≤ shares q a*right g a+shares q b*left g b at hh
  change (∫ p in (0:ℝ)..1, F (gap a b p)) ≤ _
  unfold reserveR reserveL
  linarith only [hh]
end
end ContactsV3.Hats
