module

public import WitsBounds.C3ProfLedger

@[expose] public section

/- AI-assisted. Finite accounting for the tilted profiles. -/
namespace ContactsV3.Hats
open Four MeasureTheory
open Four.Price (Safe cap)
open Four.Price.Binary (cellF harm_mono)
open ContactsV3.Prof (riskW profile)
noncomputable section
set_option maxHeartbeats 2500000
def GoodPath (q : Allocation) (xs : List ℝ) :=
  xs.Pairwise (fun b a => 445/100 ≤ b-a) ∧
  (∀ a ∈ xs, |a| < 30) ∧ (∀ a ∈ xs, ∀ s ∈ sites, 0 ≤ q a s)
def saved (g : ℝ → ℝ) (q : Allocation) : List ℝ → ℝ
  | [] => 0
  | a::_ => reserveR g q a


def net (q : Allocation) : List ℝ → ℝ → ℝ
  | [], _ => 0
  | [a], p => delta (slot q p a)
  | b::a::xs, p => delta (slot q p b) + actualEdge q a b p + net q (a::xs) p
theorem net_nil (q : Allocation) (p : ℝ) : net q [] p = 0 := by rw [net]
theorem net_single (q : Allocation) (p a : ℝ) :
    net q [a] p = delta (slot q p a) := by rw [net]
theorem net_more (q : Allocation) (p a b : ℝ) (xs : List ℝ) :
    net q (b::a::xs) p = delta (slot q p b) + actualEdge q a b p
      + net q (a::xs) p := by rw [net]

theorem path_tail {q : Allocation} {b : ℝ} {xs : List ℝ} (h : GoodPath q (b::xs)) :
    GoodPath q xs := ⟨(List.pairwise_cons.mp h.1).2,
    fun z hz => h.2.1 z (List.mem_cons_of_mem b hz),
    fun z hz => h.2.2 z (List.mem_cons_of_mem b hz)⟩

theorem saved_nn (g : ℝ → ℝ) {q : Allocation} {xs : List ℝ} (h : GoodPath q xs) :
    0 ≤ saved g q xs := by
  cases xs with
  | nil => exact le_rfl
  | cons a xs =>
    exact mul_nonneg (shares_nn (h.2.2 a List.mem_cons_self))
      (mul_nonneg (by norm_num) (right_nn g a))

theorem path_ordered {q : Allocation} {xs : List ℝ} (h : GoodPath q xs)
    {p : ℝ} (hp : p ∈ Set.Icc (0:ℝ) 1) : Ordered (slots q xs p) := by
  induction xs with
  | nil => exact .nil
  | cons b xs ih =>
    have hb := h.2.1 b List.mem_cons_self
    have hf : Fits (slot q p b) := ⟨idx_le hb hp,h.2.2 b List.mem_cons_self⟩
    cases xs with
    | nil => exact Ordered.single hf
    | cons a xs =>
      have ha := (path_tail h).2.1 a List.mem_cons_self
      have hr := (List.pairwise_cons.mp h.1).1 a List.mem_cons_self
      exact Ordered.more hf (ih (path_tail h)) (idx_gap ha hb hr hp)

theorem path_total (q : Allocation) (xs : List ℝ) (p : ℝ) (s : ℕ) :
    assigned (slots q xs p) s = (xs.map (fun a => q a s)).sum := by
  induction xs with
  | nil => simp [slots,assigned]
  | cons a xs ih => simp only [slots,List.map_cons,assigned,slot,List.sum_cons] at *; rw [ih]


theorem net_ge {q : Allocation} {xs : List ℝ} (h : GoodPath q xs)
    {p : ℝ} (hp : p ∈ Set.Icc (0:ℝ) 1) :
    rounded (slots q xs p) ≤ net q xs p := by
  induction xs with
  | nil => simp [rounded,slots,net]
  | cons b xs ih =>
    cases xs with
    | nil => simp [rounded,slots,net]
    | cons a xs =>
      have ht := path_tail h
      have hb := h.2.1 b List.mem_cons_self
      have hqb := h.2.2 b List.mem_cons_self
      have ha := ht.2.1 a List.mem_cons_self
      have hqa := ht.2.2 a List.mem_cons_self
      have hna : Fits (slot q p a) := ⟨idx_le ha hp,hqa⟩
      have hnb : Fits (slot q p b) := ⟨idx_le hb hp,hqb⟩
      rw [net_more]
      change rounded (slot q p b :: slot q p a :: slots q xs p) ≤ _
      rw [rounded]
      exact add_le_add (add_le_add le_rfl (pair_mono (gap a b p)
        (amount_nn hna) (amount_nn hnb) (amount_le ha hqa hp) (amount_le hb hqb hp))) (ih ht)
theorem net_bound {g : ℝ → ℝ} (hg : Safe g) {q : Allocation} {xs : List ℝ}
    (h : GoodPath q xs) :
    IntervalIntegrable (net q xs) volume 0 1 ∧
    (∫ p in (0:ℝ)..1, net q xs p) + saved g q xs ≤ budget g q xs := by
  induction xs with
  | nil =>
    simp only [show net q [] = fun _ => 0 from funext (net_nil q),saved,budget_nil]
    exact ⟨intervalIntegrable_const,by simp⟩
  | cons b xs ih =>
    have hb := h.2.1 b List.mem_cons_self
    have hqb := h.2.2 b List.mem_cons_self
    obtain ⟨hi,hd⟩ := delta_bound hg q hb hqb
    rw [budget_cons,saved]
    cases xs with
    | nil =>
      refine ⟨by simpa only [show net q [b] = _ from funext (fun p => net_single q p b)] using hi,?_⟩
      simp_rw [net_single,budget_nil,add_zero]
      have hl : 0 ≤ reserveL g q b :=
        mul_nonneg (shares_nn hqb) (mul_nonneg (by norm_num) (left_nn _ _))
      linarith only [hd,hl]
    | cons a xs =>
      have ht := path_tail h
      obtain ⟨hj,hh⟩ := ih ht
      rw [saved] at hh
      have ha := ht.2.1 a List.mem_cons_self
      have hqa := ht.2.2 a List.mem_cons_self
      have hr := (List.pairwise_cons.mp h.1).1 a List.mem_cons_self
      obtain ⟨hk,he⟩ := edge_bound hg q ha hb hqa hqb hr
      rw [show net q (b::a::xs) = _ from funext (fun p => net_more q p a b xs)]
      refine ⟨(hi.add hk).add hj,?_⟩
      rw [intervalIntegral.integral_add (hi.add hk) hj,intervalIntegral.integral_add hi hk]
      linarith only [hh,hd,he]
end
end ContactsV3.Hats
