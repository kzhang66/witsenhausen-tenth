module

public import WitsBounds.C3ProfData

@[expose] public section

/- AI-assisted. Exact integer prefix quadrature for the tilted lobes. -/
namespace ContactsV3.Hats.Fast
open Finset
set_option maxHeartbeats 1600000

structure Moments where
  z : ℕ → ℕ
  p : ℕ → ℕ
  q : ℕ → ℕ

def next (M : Moments) (s : ℕ) : Bool :=
  (M.z (s+1) == M.z s + units s) &&
  (M.p (s+1) == M.p s + units s*s) &&
  (M.q (s+1) == M.q s + units s*s*s)

def terms (M : Moments) (a : ℕ) : ℕ → Bool
  | 0 => true
  | n+1 => next M (a+n) && terms M a n

theorem join (M : Moments) (a n : ℕ) (h : terms M 0 a = true)
    (hn : terms M a n = true) : terms M 0 (a+n) = true := by
  induction n with
  | zero => exact h
  | succ n ih =>
    rw [terms, Bool.and_eq_true] at hn
    rw [Nat.add_succ, terms, Nat.zero_add, Bool.and_eq_true]
    exact ⟨hn.1,ih hn.2⟩

structure Aligned (M : Moments) : Prop where
  base : M.z 0 = 0 ∧ M.p 0 = 0 ∧ M.q 0 = 0
  steps : terms M 0 6001 = true

def c0 (i l : ℕ) : ℤ := 7200000000000000-(l:ℤ)*39999900 + Y l*(J i)^2
def c1 (i l : ℕ) : ℤ := 40*J i*Y l
def c2 (l : ℕ) : ℤ := 400*(Y l:ℤ)-40000000000

theorem coord (i s l : ℕ) :
    poly i s l = c0 i l + c1 i l*((s:ℤ)-i) + c2 l*((s:ℤ)-i)^2 := by
  unfold poly c0 c1 c2
  ring

def amount (M : Moments) (i l n : ℕ) : ℤ :=
  c0 i l*M.z n + c1 i l*((M.p n:ℤ)-i*(M.z n:ℤ)) +
    c2 l*((M.q n:ℤ)-2*(i:ℤ)*M.p n+(i:ℤ)^2*M.z n)

variable {M : Moments}

theorem sum_aux {n : ℕ} (hb : M.z 0 = 0 ∧ M.p 0 = 0 ∧ M.q 0 = 0)
    (ht : terms M 0 n = true) (i l : ℕ) :
    amount M i l n = ∑ s ∈ range n, (units s:ℤ) * poly i s l := by
  induction n with
  | zero => simp [amount, hb.1, hb.2.1, hb.2.2]
  | succ n ih =>
    rw [terms,Bool.and_eq_true,Nat.zero_add] at ht
    have he := ht.1
    simp only [next,Bool.and_eq_true,beq_iff_eq] at he
    rw [sum_range_succ, ← ih ht.2, coord]
    unfold amount
    rw [he.1.1, he.1.2, he.2]
    push_cast
    ring

theorem amount_sum (ha : Aligned M) {n : ℕ} (hn : n ≤ 6001) (i l : ℕ) :
    amount M i l n = ∑ s ∈ range n, (units s:ℤ) * poly i s l := by
  have aux (m : ℕ) (h : terms M 0 m = true) (hl : n ≤ m) : terms M 0 n = true := by
    induction m with
    | zero => rwa [show n = 0 by omega]
    | succ m ih =>
      rcases Nat.eq_or_lt_of_le hl with rfl|hl
      · exact h
      · rw [terms,Bool.and_eq_true] at h
        exact ih h.2 (by omega)
  exact sum_aux ha.base (aux _ ha.steps hn) i l

def span (M : Moments) (i l a b : ℕ) := amount M i l b - amount M i l a

theorem span_sum (ha : Aligned M) {a b : ℕ} (hab : a ≤ b) (hb : b ≤ 6001) (i l : ℕ) :
    span M i l a b = ∑ s ∈ Finset.Ico a b, (units s:ℤ) * poly i s l := by
  rw [span, amount_sum ha hb, amount_sum ha (hab.trans hb), sum_Ico_eq_sub _ hab]

end ContactsV3.Hats.Fast
