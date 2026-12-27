module

public import WitsBounds.PriceHatMass
public import WitsBounds.LBSort

@[expose] public section

/- AI-assisted. Source discretization at k=0.1 including the first allowance. -/
namespace Four.Price.Hats
open MeasureTheory ProbabilityTheory Finset
open scoped ENNReal
noncomputable section
set_option maxHeartbeats 3000000


theorem bracket {x : ℝ} (hx : x ∈ band) :
    ∃ n : ℕ, n ∈ sites ∧ n+1 ∈ sites ∧ ∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ x = site n+t/50 := by
  let n := ⌊x*50+1500⌋₊
  have hl : (n:ℝ) ≤ x*50+1500 := Nat.floor_le (by linarith [hx.1])
  have hh : x*50+1500 < (n:ℝ)+1 := Nat.lt_floor_add_one _
  have hu : n ≤ 2999 := by exact_mod_cast (show (n:ℝ) ≤ 2999 by linarith [hx.2])
  refine ⟨n,mem_range.mpr (by omega),mem_range.mpr (by omega),
    x*50+1500-n,by linarith,by linarith,?_⟩
  unfold site; ring

theorem two (v : ℕ → ℝ) {n : ℕ} (hn : n ∈ sites) (hn' : n+1 ∈ sites)
    {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1) :
    (∑ i ∈ sites, shape i (site n+t/50)*v i) = (1-t)*v n+t*v (n+1) := by
  have hs : ({n,n+1}:Finset ℕ) ⊆ sites := by
    intro i hi
    simp only [mem_insert, mem_singleton] at hi
    rcases hi with rfl|rfl
    · exact hn
    · exact hn'
  have he (i : ℕ) : shape i (site n+t/50) = max 0 (1-|(n:ℝ)+t-i|) := by
    unfold shape site
    rw [show ((n:ℝ)-1500)/50+t/50-((i:ℝ)-1500)/50 = ((n:ℝ)+t-i)/50 by ring,
      abs_div,abs_of_pos (by norm_num : (0:ℝ)<50),mul_div_cancel₀ _ (by norm_num : (50:ℝ) ≠ 0)]
  rw [← Finset.sum_subset hs,Finset.sum_pair (by omega : n ≠ n+1),he,he,Nat.cast_add,Nat.cast_one,
    add_sub_cancel_left,abs_of_nonneg ht,max_eq_right (by linarith : 0 ≤ 1-t),
    show (n:ℝ)+t-(n+1)=t-1 by ring,abs_of_nonpos (by linarith : t-1 ≤ 0),
    show 1- -(t-1)=t by ring,max_eq_right ht]
  intro i _ hi
  rw [he]
  have hb : 1 ≤ |(n:ℝ)+t-i| := by
    simp only [mem_insert,mem_singleton] at hi
    rcases (show i+1 ≤ n ∨ n+2 ≤ i by omega) with ha|ha
    · have hc : (i:ℝ)+1 ≤ n := by exact_mod_cast ha
      exact le_trans (by linarith) (le_abs_self _)
    · have hc : (n:ℝ)+2 ≤ i := by exact_mod_cast ha
      exact le_trans (by linarith) (neg_le_abs _)
  rw [max_eq_left (sub_nonpos.mpr hb),zero_mul]

def tested (v : ℕ → ℝ) (g : ℝ → ℝ) : Prop :=
  ∀ s ∈ sites, ∀ u, ENNReal.ofReal (v s) ≤ offer (1/100) (risk g) (site s) u

theorem point {v : ℕ → ℝ} {g : ℝ → ℝ} (hd : tested v g)
    (f : ℝ → ℝ) {x : ℝ} (hx : x ∈ band) :
    ENNReal.ofReal (∑ i ∈ sites, shape i x*v i) ≤
      charge (1/100) f g x + ENNReal.ofReal (1/1000000) := by
  by_cases hr : risk g (f x) = ⊤
  · simp [charge,hr]
  let r := (risk g (f x)).toReal
  have hr' : 0 ≤ r := ENNReal.toReal_nonneg
  have hv (s : ℕ) (hs : s ∈ sites) : v s ≤ 1/100*(f x-site s)^2 + r := by
    rw [← ENNReal.ofReal_le_ofReal_iff (by positivity),
      ENNReal.ofReal_add (by positivity) hr', show ENNReal.ofReal r = _ from ENNReal.ofReal_toReal hr]
    exact hd s hs _
  obtain ⟨n,hn,hn',t,ht,ht',he⟩ := bracket hx
  have hh := hv (n+1) hn'
  rw [show site (n+1)=site n+1/50 by unfold site; push_cast; ring] at hh
  have hb := source_interpolation (f x) (site n) t r _ _ ht ht' (hv n hn) hh
  rw [← he,sub_le_iff_le_add] at hb
  have hi := two v hn hn' ht ht'
  rw [← he] at hi
  rw [hi]
  apply le_trans (ENNReal.ofReal_le_ofReal hb)
  apply le_trans ENNReal.ofReal_add_le
  rw [ENNReal.ofReal_add (mul_nonneg (by norm_num : (0:ℝ) ≤ 1/100) (sq_nonneg (f x-x))) hr', show ENNReal.ofReal r = _ from ENNReal.ofReal_toReal hr]
  exact le_rfl

theorem measured_sum (S : Finset ℕ) (v : ℕ → ℝ) (hv : ∀ s ∈ S, 0 ≤ v s) (x : ℝ) :
    ∑ i ∈ S, measured i x * ENNReal.ofReal (v i) ≤
      ENNReal.ofReal (density x) * ENNReal.ofReal (∑ i ∈ S, shape i x*v i) := by
  have he : ENNReal.ofReal (∑ i ∈ S, shape i x*v i) =
      ∑ i ∈ S, ENNReal.ofReal (shape i x*v i) :=
    ENNReal.ofReal_sum_of_nonneg (fun i hi => mul_nonneg (shape_nn _ _) (hv i hi))
  rw [he]
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  rw [measured,ENNReal.ofReal_mul (density_pos _).le,
    ENNReal.ofReal_mul (shape_nn _ _),mul_assoc]

theorem source (v : ℕ → ℝ) (hv : ∀ s ∈ sites, 0 ≤ v s) (g : ℝ → ℝ)
    (hd : tested v g) (f : ℝ → ℝ) :
    ENNReal.ofReal (∑ s ∈ sites, mass s/10^12*v s) ≤
      (∫⁻ x in band, ENNReal.ofReal (density x)*charge (1/100) f g x) +
        ENNReal.ofReal (1/1000000) := by
  let C := ENNReal.ofReal (1/1000000)
  have hm : (∫⁻ x in band, ENNReal.ofReal (density x) * C) ≤ C := by
    apply le_trans (b := ∫⁻ x, ENNReal.ofReal (density x) * C)
    · simpa using lintegral_mono_set (μ := volume) (f := fun x => ENNReal.ofReal (density x)*C)
        (Set.subset_univ band)
    simp_rw [source_eq,mul_comm _ C]
    rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    change C * (∫⁻ x, gaussianPDF 0 25 x) ≤ C
    rw [lintegral_gaussianPDF_eq_one _ (by norm_num),mul_one]
  apply le_trans _ (add_le_add le_rfl hm)
  rw [← lintegral_add_right _ (show Measurable (fun x => ENNReal.ofReal (density x)*C)
    by unfold density noise; fun_prop)]
  rw [ENNReal.ofReal_sum_of_nonneg (fun i hi =>
    mul_nonneg (div_nonneg (mass_nonneg i) (by positivity)) (hv i hi))]
  apply le_trans (b := ∑ s ∈ sites, ∫⁻ x in band, measured s x * ENNReal.ofReal (v s))
  · apply Finset.sum_le_sum
    intro i hi
    rw [ENNReal.ofReal_mul (div_nonneg (mass_nonneg i) (by positivity))]
    simp_rw [mul_comm _ (ENNReal.ofReal (v i))]
    rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    exact mul_le_mul' le_rfl (mass_lower i)
  rw [← lintegral_finsetSum sites (f := fun s x => measured s x*ENNReal.ofReal (v s))
    (by intros; unfold measured density noise shape; fun_prop)]
  apply lintegral_mono_ae
  filter_upwards [ae_restrict_mem measurableSet_Icc] with x hx
  have hp := mul_le_mul' (le_refl (ENNReal.ofReal (density x))) (point hd f hx)
  rw [mul_add] at hp
  apply le_trans _ hp
  exact measured_sum sites v hv x

theorem source_menu (v : ℕ → ℝ) (hv : ∀ s ∈ sites, 0 ≤ v s) (g : ℝ → ℝ)
    (hd : ∀ s ∈ sites, |site s| ≤ 25 → ∀ u, ENNReal.ofReal (v s) ≤ offer (1/100) (risk g) (site s) u)
    (f : ℝ → ℝ) :
    ENNReal.ofReal (∑ s ∈ sites, mass s/10^12*v s) ≤
      (∫⁻ x in band, ENNReal.ofReal (density x)*charge (1/100) f g x) +
        ENNReal.ofReal (1/1000000) := by
  let V := fun s => if |site s| ≤ 25 then v s else 0
  have hn (s) (hs : s ∈ sites) : 0 ≤ V s := by unfold V; split; exact hv s hs; exact le_rfl
  have ht : tested V g := by
    intro s hs u
    unfold V
    split
    · exact hd s hs (by assumption) u
    · simp
  have he (s : ℕ) : mass s/10^12 * v s = mass s/10^12 * V s := by
    by_cases h : 250 ≤ s ∧ s ≤ 2750
    · have h1 : (250:ℝ) ≤ s := by exact_mod_cast h.1
      have h2 : (s:ℝ) ≤ 2750 := by exact_mod_cast h.2
      have hh : |site s| ≤ 25 := by unfold site; rw [abs_le]; constructor <;> linarith
      simp only [V,if_pos hh]
    · simp [mass,units,h]
  simp_rw [he]
  exact source V hn g ht f
end
end Four.Price.Hats
