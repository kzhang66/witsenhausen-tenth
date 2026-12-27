module

public import WitsBounds.C3AreaBand

@[expose] public section

/- AI-assisted. Prefix elimination of centers with sufficiently small credit. -/
namespace ContactsV3.Hats.Fast
set_option maxHeartbeats 1000000

structure Frontier where
  cap : ℕ → ℕ
  start : ℕ → ℕ

def sorted (f : Frontier) (a : ℕ) : ℕ → Bool
  | 0 => true
  | k+1 =>
    Nat.ble (f.cap (a+k)) (f.cap (a+k+1)) &&
      Nat.ble (f.start (a+k)) (a+k) &&
      Nat.ble (a+k+1) (f.start (a+k)+1000) && sorted f a k

theorem stack (f : Frontier) (a n : ℕ) (h : sorted f 0 a = true)
    (hn : sorted f a n = true) : sorted f 0 (a+n) = true := by
  induction n with
  | zero => exact h
  | succ n ih =>
    rw [sorted,Bool.and_eq_true] at hn
    rw [Nat.add_succ, sorted, Nat.zero_add, Bool.and_eq_true]
    exact ⟨hn.1,ih hn.2⟩

theorem entrywise {f : Frontier} {n : ℕ} (h : sorted f 0 n = true)
    (i : ℕ) (hi : i < n) :
    f.cap i ≤ f.cap (i+1) ∧ f.start i ≤ i ∧ i+1 ≤ f.start i+1000 := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [sorted,Nat.zero_add,Bool.and_eq_true,Nat.ble_eq] at h
    rcases Nat.eq_or_lt_of_le (show i ≤ n by omega) with rfl|hl
    · exact ⟨h.1.1.1,h.1.1.2,h.1.2⟩
    · exact ih h.2 hl

theorem monotone_cap {f : Frontier} (h : sorted f 0 6001 = true)
    {i j : ℕ} (hij : i ≤ j) (hj : j ≤ 6001) : f.cap i ≤ f.cap j := by
  induction j with
  | zero => rw [show i = 0 by omega]
  | succ j ih =>
    rcases Nat.eq_or_lt_of_le hij with rfl|hl
    · exact le_rfl
    · exact (ih (by omega) (by omega)).trans (entrywise h j (by omega)).1

def checkCap (A B : ℕ) : ℕ → ℕ → Bool :=
  Nat.rec (motive := fun _ => ℕ → Bool) (fun _ => true)
    (fun _ more x =>
      Nat.ble (Label.mag x) A && Nat.ble (B + Label.fee x) (Label.mag x) && more (x >>> 384))

def Bound (f : Frontier) (i : ℕ) (xs : List State) : Prop :=
  ∀ z ∈ xs, z.credit ≤ f.cap (i+1) ∧ f.cap (f.start i) + z.fee ≤ z.credit

theorem cap_ok {f : Frontier} {i n x u : ℕ}
    (h : checkCap (f.cap (i+1)) (f.cap (f.start i)) n x = true) : Bound f i (decode n x u) := by
  induction n generalizing x u with
  | zero => simp [Bound,decode]
  | succ n ih =>
    change (Nat.ble (Label.mag x) (f.cap (i+1)) &&
      Nat.ble (f.cap (f.start i)+Label.fee x) (Label.mag x) &&
      checkCap (f.cap (i+1)) (f.cap (f.start i)) n (x >>> 384)) = true at h
    simp only [Bool.and_eq_true,Nat.ble_eq] at h
    intro z hz
    change z ∈ state x u :: decode n (x >>> 384) (u >>> 106) at hz
    rcases List.mem_cons.mp hz with rfl|ht
    · exact h.1
    · exact ih (u := u >>> 106) h.2 z ht

def BoundBand (f : Frontier) {a b : ℕ} (q : Band a b) : Prop :=
  ∀ i, a ≤ i → i < b → Bound f i (q.rows i)

theorem single_bound {f : Frontier} {i : ℕ} {xs : List State} (v : Valid i xs)
    (h : Bound f i xs) : BoundBand f (single i v) := by
  intro j h1 h2
  rw [show j=i by omega]
  exact h

theorem unite_bound {f : Frontier} {a b d : ℕ} {l : Band a b} {r : Band b d}
    (hl : BoundBand f l) (hr : BoundBand f r) : BoundBand f (unite l r) := by
  intro i h1 h2
  simp only [unite]
  split
  · exact hl i h1 (by assumption)
  · exact hr i (by omega) h2

theorem skip {f : Frontier} (h : sorted f 0 6001 = true) {q : Band 0 6001}
    (hu : BoundBand f q) (i j : ℕ) (hj : j ≤ 6000) (hf : i < f.start j) :
    ∀ x ∈ q.rows i, ∀ y ∈ q.rows j, x.credit + y.fee ≤ y.credit := by
  intro x hx y hy
  have hl := (entrywise h j (by omega)).2.1
  have he := (hu i (by omega) (by omega) x hx).1
  have hp := monotone_cap h (show i+1 ≤ f.start j by omega) (by omega)
  exact (Nat.add_le_add_right (he.trans hp) y.fee).trans (hu j (by omega) (by omega) y hy).2

end ContactsV3.Hats.Fast
