module

public import WitsBounds.C3ProfComplete
public import WitsBounds.C3ProfPaths
public import WitsBounds.C3ProfSource
public import WitsBounds.C3ProfUnits
public import WitsBounds.LBMoment
public import WitsBounds.ContactK1

@[expose] public section

/- AI-assisted. Global reduction through a finite minimizing assignment.
   The precise hypotheses are the witness checks in LocalBook and the binary bound. -/
namespace ContactsV3.Hats
open Four MeasureTheory
open Four.Price (Safe cap clip safe_clip)
open ContactsV3.Prof (profile)
open ContactsV3.Anchor (finite_centers centers apart)
open scoped ENNReal
noncomputable section
set_option maxHeartbeats 3500000
set_option maxRecDepth 16384

def roster (g : ℝ → ℝ) (hg : Safe g) :=
  (finite_centers hg).toFinset.sort (· ≥ ·)
theorem roster_mem {g : ℝ → ℝ} (hg : Safe g) (a : ℝ) :
    a ∈ roster g hg ↔ a ∈ centers g := by simp [roster]
theorem roster_gap {g : ℝ → ℝ} (hg : Safe g) :
    (roster g hg).Pairwise (fun b a => 445/100 ≤ b-a) := by
  have h : (roster g hg).Pairwise (· > ·) := (Finset.sortedGT_sort _).pairwise
  apply h.imp_of_mem
  intro b a hb ha hab
  have he := apart hg ((roster_mem hg a).mp ha).1 ((roster_mem hg b).mp hb).1 hab.ne
  rw [abs_of_pos (sub_pos.mpr hab)] at he
  linarith
theorem choice_at (g : ℝ → ℝ) (xs : List ℝ) (hn : xs.Nodup) (s : ℕ) :
    ∃ (v : ℝ) (q : ℝ → ℝ), v ≤ cap ∧
      (∀ a ∈ xs, v ≤ profile g a (site s)) ∧ (∀ a ∈ xs, 0 ≤ q a) ∧
      (xs.map q).sum ≤ mass s ∧
      mass s*cap + (xs.map (fun a => q a * (profile g a (site s)-cap))).sum ≤ mass s*v := by
  classical
  have hm := mass_nonneg s
  by_cases h : ∀ a ∈ xs, cap ≤ profile g a (site s)
  · exact ⟨cap,fun _ => 0,le_rfl,h,fun _ _ => le_rfl,
      by rw [← List.sum_toFinset _ hn]; simpa using hm,
      by rw [← List.sum_toFinset _ hn]; simp⟩
  push_neg at h
  obtain ⟨b,hb,hb'⟩ := h
  obtain ⟨a,ha,he⟩ := Finset.exists_min_image xs.toFinset (fun a => profile g a (site s))
    ⟨b,List.mem_toFinset.mpr hb⟩
  refine ⟨profile g a (site s),fun c => if a = c then mass s else 0,
    (he b (List.mem_toFinset.mpr hb)).trans hb'.le, fun c hc => he c (List.mem_toFinset.mpr hc),
    fun c _ => by dsimp only; split <;> first | exact hm | exact le_rfl,?_,?_⟩
  · rw [← List.sum_toFinset _ hn,Finset.sum_ite_eq,if_pos ha]
  · rw [← List.sum_toFinset _ hn]
    simp only [ite_mul,zero_mul,Finset.sum_ite_eq,if_pos ha]
    exact le_of_eq (by ring)

theorem debit_total (g : ℝ → ℝ) (xs : List ℝ) (q : Allocation) (v : ℕ → ℝ)
    (hu : ∀ s ∈ sites, (xs.map (fun a => q a s)).sum ≤ mass s)
    (hv : ∀ s ∈ sites,
      mass s*cap + (xs.map (fun a => record g q a s)).sum ≤ mass s*v s) :
    180000000*999999427198 + budget g q xs ≤
      10^21*((∑ s ∈ sites, mass s/10^12*v s)+1/4000000) := by
  have aux (S : Finset ℕ) (hu : ∀ s ∈ S, (xs.map (fun a => q a s)).sum ≤ mass s)
      (hv : ∀ s ∈ S, mass s*cap + (xs.map (fun a => record g q a s)).sum ≤ mass s*v s) :
      180000000*(∑ s ∈ S, mass s) + (∑ s ∈ S, (xs.map (fun a => debit g q a s)).sum) ≤
        10^21*(∑ s ∈ S, mass s/10^12*v s) + 250*(∑ s ∈ S, mass s) := by
    rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum,← Finset.sum_add_distrib,← Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro s hs
    unfold debit
    rw [List.sum_map_add,List.sum_map_mul_left,List.sum_map_mul_left]
    have h := hv s hs
    unfold cap at h
    linarith only [h,hu s hs]
  have h := aux sites hu hv
  rw [mass_sum] at h
  unfold budget
  linarith only [h]


theorem list_bound (book : LocalBook)
    (sound : ∀ d p q : ℕ, 445 ≤ d → (book.binary d p q:ℝ) ≤ pair d p q)
    {g : ℝ → ℝ} (hg : Safe g) (xs : List ℝ)
    (q : Allocation) (h : GoodPath q xs)
    (hu : ∀ s ∈ sites, (xs.map (fun a => q a s)).sum ≤ mass s)
    (v : ℕ → ℝ) (hv : ∀ s ∈ sites,
      mass s*cap + (xs.map (fun a => record g q a s)).sum ≤ mass s*v s) :
    ContactK1.pathValue + 1/6000000 ≤ ∑ s ∈ sites, mass s/10^12*v s := by
  obtain ⟨hi,he⟩ := net_bound hg h
  let L : ℝ := -5107833281566799875814815788/40000000
  have hl (p : ℝ) (hp : p ∈ Set.Icc (0:ℝ) 1) : L ≤ net q xs p := by
    have hb := complete_assignment book sound (path_ordered h hp) (by
      intro s hs
      rw [path_total]
      exact hu s hs)
    apply le_trans _ (net_ge h hp)
    unfold L
    linarith only [hb]
  have hm := intervalIntegral.integral_mono_on zero_le_one (intervalIntegrable_const (c := L)) hi hl
  rw [intervalIntegral.integral_const,sub_zero,one_smul] at hm
  have hd := debit_total g xs q v hu hv
  unfold L at hm
  unfold ContactK1.pathValue
  linarith only [he,hm,hd,saved_nn g h]

theorem global_cost (book : LocalBook)
    (sound : ∀ d p q : ℕ, 445 ≤ d → (book.binary d p q:ℝ) ≤ pair d p q)
    (f g : ℝ → ℝ) (hg : Measurable g) :
    ENNReal.ofReal ContactK1.pathValue ≤ cost (1/100) f g := by
  have hc := safe_clip hg
  let xs := roster (clip g) hc
  have hn : xs.Nodup := Finset.sort_nodup _ _
  choose v q hv using choice_at (clip g) xs hn
  have hs := hat_menu v hg (fun s _ _ => (hv s).1) (fun s _ _ a ha =>
    (hv s).2.1 a ((roster_mem hc a).mpr ha)) f
  have hi := list_bound book sound hc xs (fun a s => q s a)
    ⟨roster_gap hc,fun a ha => ((roster_mem hc a).mp ha).2,
      fun a ha s _ => (hv s).2.2.1 a ha⟩ (fun s _ => (hv s).2.2.2.1)
      v (fun s _ => (hv s).2.2.2.2)
  apply ENNReal.le_of_add_le_add_right (ENNReal.ofReal_ne_top (r := (1:ℝ)/6000000))
  rw [← ENNReal.ofReal_add (by norm_num [ContactK1.pathValue]) (by norm_num)]
  exact (ENNReal.ofReal_le_ofReal hi).trans hs

theorem fromBook (book : LocalBook)
    (sound : ∀ d p q : ℕ, 445 ≤ d → (book.binary d p q:ℝ) ≤ pair d p q) :
    (523036481898:ℝ)/10^13 < (optimum (1/10)).toReal := by
  have h : ENNReal.ofReal ContactK1.pathValue ≤ optimum (1/10) := by
    refine le_iInf fun f => le_iInf fun hf => le_iInf fun g => le_iInf fun hg => ?_
    rw [expected_eq _ _ _ hf hg,show ((1:ℝ)/10)^2=1/100 by norm_num]
    exact global_cost book sound _ _ hg
  have he := (ENNReal.ofReal_le_iff_le_toReal (finite_optimum _).ne).mp h
  exact lt_of_lt_of_le (by norm_num [ContactK1.pathValue]) he

theorem fromTable (book : LocalBook) (tab : ℕ → ℕ → ℕ)
    (hb : book.binary = binary tab)
    (hgrid : ∀ d j : ℕ, 445 ≤ d → d < 1000 → j ≤ 640 →
      (tab d j:ℝ) ≤ pair d 1 ((j:ℝ)^2/640^2))
    (hsym : ∀ (d : ℕ) (x y : ℝ), pair d x y = pair d y x) :
    (523036481898:ℝ)/10^13 < (optimum (1/10)).toReal :=
  fromBook book (by rw [hb]; exact binary_sound hgrid hsym)

end
end ContactsV3.Hats
