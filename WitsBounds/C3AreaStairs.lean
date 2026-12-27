module

public import WitsBounds.C3AreaFrontData

@[expose] public section

/- AI-assisted. The active right indices shrink as the gap increases.
Only the indices leaving the cover require explicit comparison. -/
namespace ContactsV3.Hats.Fast
set_option maxHeartbeats 1200000
abbrev Bands := List (ℕ × ℕ)
def Within (j : ℕ) (xs : Bands) : Prop := ∃ r ∈ xs, r.1 ≤ j ∧ j < r.2

def below (d a : ℕ) : ℕ → Bool
  | 0 => true
  | n+1 => Nat.ble (a+n+1) (d+front (a+n)) && below d a n

theorem below_ok {d a n j : ℕ} (h : below d a n = true)
    (ha : a ≤ j) (hb : j < a+n) : j < d+front j := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [below,Bool.and_eq_true,Nat.ble_eq] at h
    by_cases he : j = a+n
    · rw [he]; exact h.1
    exact ih h.2 (by omega)

def shrink (d a b : ℕ) : Bands → Bool
  | [] => below d a (b-a)
  | (l,r)::ys => below d a (min b l-a) && shrink d (max r a) b ys

theorem shrink_ok {d a b j : ℕ} {xs : Bands}
    (h : shrink d a b xs = true) (ha : a ≤ j) (hb : j < b) (hc : d+front j ≤ j) :
    Within j xs := by
  induction xs generalizing a with
  | nil => exact (not_lt_of_ge hc (below_ok h ha (by omega))).elim
  | cons z ys ih =>
    obtain ⟨l,r⟩ := z
    rw [shrink,Bool.and_eq_true] at h
    have he : l ≤ j := by
      by_contra! hh
      exact not_lt_of_ge hc (below_ok h.1 ha (by omega))
    by_cases ht : j < r
    · exact ⟨(l,r),List.mem_cons_self,he,ht⟩
    obtain ⟨p,hp,hm⟩ := ih h.2 (by omega)
    exact ⟨p,List.mem_cons_of_mem _ hp,hm⟩

def stairs (d : ℕ) (prev : Bands) : List Bands → Bool
  | [] => true
  | xs::rest => (prev.all (fun r => shrink d r.1 r.2 xs)) && stairs (d+1) xs rest

theorem stairs_ok {d j : ℕ} {prev : Bands} {all : List Bands}
    (h : stairs d prev all = true) (hj : Within j prev)
    (k : ℕ) (hk : k < all.length) (hc : d+k+front j ≤ j) :
    Within j (all[k]?.getD []) := by
  induction all generalizing d prev k with
  | nil => simp at hk
  | cons xs ys ih =>
    rw [stairs,Bool.and_eq_true,List.all_eq_true] at h
    obtain ⟨r,hr,ha,hb⟩ := hj
    have he := shrink_ok (h.1 r hr) ha hb (show d+front j ≤ j by omega)
    cases k with
    | zero => exact he
    | succ k =>
      rw [List.length_cons] at hk
      exact ih h.2 he k (by omega) (by omega)

def translate (xs : List Bands) (d : ℕ) : Bands :=
  (xs[d-445]?.getD []).map fun r => (r.1-d,r.2-d)

theorem translation {all : List Bands} (h : stairs 445 [(0,6001)] all = true)
    (hn : all.length = 555) (d i : ℕ) (hd : 445 ≤ d) (hd' : d < 1000)
    (hi : i+d ≤ 6000) (hc : front (i+d) ≤ i) : Within i (translate all d) := by
  have he : Within (i+d) [(0,6001)] := ⟨(0,6001),List.mem_cons_self,Nat.zero_le _,by dsimp; omega⟩
  obtain ⟨r,hr,ha,hb⟩ := stairs_ok h he (d-445) (by omega) (by omega)
  exact ⟨(r.1-d,r.2-d),List.mem_map.mpr ⟨r,hr,rfl⟩,by dsimp; omega,by dsimp; omega⟩

end ContactsV3.Hats.Fast
