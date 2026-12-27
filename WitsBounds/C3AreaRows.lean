module

public import WitsBounds.C3AreaFee
public import WitsBounds.C3AreaOver
public import WitsBounds.C3Label

@[expose] public section

/- AI-assisted. Read 384-bit WITSPRC3 records from the label audit.
The separate 106-bit witness carries penalty and both signed-lobe cuts. -/
namespace ContactsV3.Hats.Fast
set_option maxHeartbeats 1500000
set_option maxRecDepth 16384

def state (x u : ℕ) : State :=
  ⟨Label.mass x, Label.price x, u % 2^80, Label.mag x, Label.fee x⟩

def start (u : ℕ) := (u >>> 80) % 8192
def stop (u : ℕ) := (u >>> 93) % 8192

def decode : ℕ → ℕ → ℕ → List State :=
  Nat.rec (motive := fun _ => ℕ → ℕ → List State) (fun _ _ => [])
    (fun _ more x u => state x u :: more (x >>> 384) (u >>> 106))

def atIndex (x u k : ℕ) := state (Label.entry x k) (u >>> (106*k))

theorem read_entry {x u k n : ℕ} (hk : k < n) :
    (decode n x u)[k]? = some (atIndex x u k) := by
  induction n generalizing x u k with
  | zero => omega
  | succ n ih =>
    change (state x u :: decode n (x >>> 384) (u >>> 106))[k]? = _
    cases k with
    | zero => simp [atIndex, Label.entry]
    | succ k =>
      rw [List.getElem?_cons_succ, ih (Nat.lt_of_succ_lt_succ hk)]
      simp [atIndex,Label.entry,Nat.shiftRight_add,Nat.mul_succ,add_comm]

theorem index_iff {x u n : ℕ} {z : State} :
    z ∈ decode n x u ↔ ∃ k < n, z = atIndex x u k := by
  constructor
  · have hl : ∀ n x u, (decode n x u).length = n := by
      intro a
      induction a with
      | zero => intros; rfl
      | succ a ih =>
        intro b c
        change (state b c :: decode a (b >>> 384) (c >>> 106)).length = _
        rw [List.length_cons,ih]
    intro h
    obtain ⟨k,hk⟩ := List.mem_iff_getElem?.mp h
    have he : k < n := by rw [← hl n x u]; exact List.getElem?_eq_some_iff.mp hk |>.choose
    rw [read_entry he] at hk
    exact ⟨k,he,(Option.some.inj hk).symm⟩
  · rintro ⟨k,hk,rfl⟩
    exact List.mem_iff_getElem?.mpr ⟨k,read_entry hk⟩

theorem limits {n x u : ℕ} (h : Label.scan n x = true) :
    ∀ z ∈ decode n x u, z.fee ≤ z.credit ∧ z.credit ≤ minCredit := by
  intro z hz
  obtain ⟨k,hk,rfl⟩ := index_iff.mp hz
  have he := Label.at_record h hk
  simp only [Label.ok,Bool.and_eq_true,Nat.ble_eq] at he
  exact ⟨he.1.2,he.2⟩

def scanFees (M : Moments) (i : ℕ) : ℕ → ℕ → ℕ → Bool :=
  Nat.rec (motive := fun _ => ℕ → ℕ → Bool) (fun _ _ => true)
    (fun _ more x u => feeOK M i (state x u) (start u) (stop u) &&
      more (x >>> 384) (u >>> 106))

theorem prices {M : Moments} (ha : Aligned M) {i n x u : ℕ}
    (h : scanFees M i n x u = true) : ∀ z ∈ decode n x u, due i z ≤ z.fee := by
  induction n generalizing x u with
  | zero => simp [decode]
  | succ n ih =>
    change (feeOK M i (state x u) (start u) (stop u) &&
      scanFees M i n (x >>> 384) (u >>> 106)) = true at h
    rw [Bool.and_eq_true] at h
    intro z hz
    change z ∈ state x u :: decode n (x >>> 384) (u >>> 106) at hz
    rcases List.mem_cons.mp hz with rfl|ht
    · exact fee_sound ha h.1
    · exact ih h.2 z ht

structure Valid (i : ℕ) (xs : List State) : Prop where
  schedules : ready xs = true
  prices : ∀ z ∈ xs, due i z ≤ z.fee
  limits : ∀ z ∈ xs, z.fee ≤ z.credit ∧ z.credit ≤ minCredit

theorem valid {M : Moments} (ha : Aligned M) {i n x u : ℕ}
    (hs : Label.scan n x = true) (hr : ready (decode n x u) = true)
    (hf : scanFees M i n x u = true) : Valid i (decode n x u) :=
  ⟨hr, prices ha hf, limits hs⟩

theorem paid {M : Moments} (ha : Aligned M) {i j : ℕ} (hij : i+445 ≤ j)
    (hj : j ≤ 6000) {x y : State} {a k b B : ℕ}
    (h : x.credit + y.fee ≤ y.credit + overLB M i j x.lam y.lam a k b + 40000000*B) :
    x.credit + y.fee ≤ y.credit + over i j x.lam y.lam + 40000000*B :=
  h.trans (Nat.add_le_add_right (Nat.add_le_add_left (over_sound ha hij hj _ _ a k b) _) _)

def book (rows : ℕ → List State) (binary : ℕ → ℕ → ℕ → ℕ)
    (ok : ∀ i ≤ 6000, Valid i (rows i))
    (step : ∀ i j, i+445 ≤ j → j ≤ 6000 → ∀ a ∈ rows i, ∀ b ∈ rows j,
      a.credit + b.fee ≤ b.credit + over i j a.lam b.lam + 40000000*binary (j-i) a.p b.p) :
    LocalBook :=
  ⟨rows,binary,fun i h => (ok i h).schedules,fun i h => (ok i h).prices,
    fun i h => (ok i h).limits,step⟩
end ContactsV3.Hats.Fast
