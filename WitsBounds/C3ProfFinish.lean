module

public import WitsBounds.C3ProfAtlas
public import WitsBounds.C3ProfGlobal
public import WitsBounds.C3AreaBand
public import WitsBounds.C3AreaRuns

@[expose] public section

/- AI-assisted. Assembly of the packed certificates, including all
   transitions outside the short-distance search via the prefix proof. -/
namespace ContactsV3.Hats.Check
open Fast
noncomputable section
set_option maxRecDepth 16384
set_option maxHeartbeats 2000000

def Listed (P : ℕ → Prop) (xs : List (ℕ × ℕ)) :=
  ∀ r ∈ xs, Range P r.1 r.2

theorem nil {P : ℕ → Prop} : Listed P [] := by simp [Listed]

theorem cons {P : ℕ → Prop} {xs : List (ℕ × ℕ)} {a b : ℕ}
    (h : Range P a b) (t : Listed P xs) : Listed P ((a,b)::xs) := by
  intro r hr
  rcases List.mem_cons.mp hr with rfl|he
  · exact h
  · exact t r he

def Included (V : ℕ → Vec) (T : ℕ → ℕ → ℕ) (d : ℕ) :=
  Listed (Mark V T d) (runs d)

theorem included {V : ℕ → Vec} {T : ℕ → ℕ → ℕ} {d : ℕ} {xs : List (ℕ × ℕ)}
    (h : Listed (Mark V T d) xs) (he : runs d = xs) : Included V T d :=
  by unfold Included; rwa [he]

def Represent (V : ℕ → Vec) (b : Band 0 6001) (i : ℕ) := Authentic (V i) (b.rows i)

theorem assembly {V : ℕ → Vec} {T : ℕ → ℕ → ℕ} (b : Band 0 6001)
    (grid : ∀ d, 445 ≤ d → d < 1000 → Table d (T d))
    (auth : Range (Represent V b) 0 6001)
    (skip : ∀ i j, i+445 ≤ j → j ≤ 6000 → i < front j →
      ∀ x ∈ b.rows i, ∀ y ∈ b.rows j, x.credit + y.fee ≤ y.credit)
    (tree : Range (Included V T) 445 1000) :
    (523036481898:ℝ)/10^13 < (Four.optimum (1/10)).toReal := by
  have step (i j : ℕ) (hij : i+445 ≤ j) (hj : j ≤ 6000) :
      ∀ x ∈ b.rows i, ∀ y ∈ b.rows j, Paid i j x y := by
    rcases lt_or_ge i (front j) with h|h
    · intro x hx y hy
      exact (skip i j hij hj h x hx y hy).trans (by omega)
    have hd : 445 ≤ j-i := by omega
    have hu := short_gap i j hij hj h
    have he : i+(j-i) = j := by omega
    obtain ⟨r,hr,ha,hb⟩ := covers (j-i) i hd hu (by omega) (by rwa [he])
    have ht := tree (j-i) hd hu r hr i ha hb
    have hv := auth i zero_le (by omega)
    have hw := auth (i+(j-i)) zero_le (by omega)
    have hh := mark_ok ht (grid (j-i) hd hu) hv hw hd (by omega)
    rwa [he] at hh
  exact fromBook (Fast.finish b weight step) weight_bound

end
end ContactsV3.Hats.Check
