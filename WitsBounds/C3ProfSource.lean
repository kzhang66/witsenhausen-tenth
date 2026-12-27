module

public import WitsBounds.C3ProfFourier
public import WitsBounds.C3ProfMass
public import WitsBounds.C3Prof
public import WitsBounds.LBSort

@[expose] public section

/- AI-assisted. Source discretization at k=0.1 including the first allowance. -/
namespace ContactsV3.Hats
open Four
open Four.Price (K cap clip)
open MeasureTheory ProbabilityTheory Finset
open scoped ENNReal
noncomputable section
set_option maxHeartbeats 3000000


theorem bracket {x : ℝ} (hx : |x| ≤ 2501/100) :
    ∃ n : ℕ, n ∈ sites ∧ n+1 ∈ sites ∧ ∃ t : ℝ, 0 ≤ t ∧ t < 1 ∧ x = site n+t/100 := by
  rw [abs_le] at hx
  let n := ⌊x*100+3000⌋₊
  have hl : (n:ℝ) ≤ x*100+3000 := Nat.floor_le (by linarith [hx.1])
  have hh : x*100+3000 < (n:ℝ)+1 := Nat.lt_floor_add_one _
  have hu : n ≤ 5999 := by exact_mod_cast (show (n:ℝ) ≤ 5999 by linarith [hx.2])
  refine ⟨n,mem_range.mpr (by omega),mem_range.mpr (by omega),
    x*100+3000-n,by linarith,by linarith,?_⟩
  unfold site; ring

theorem two (v : ℕ → ℝ) {n : ℕ} (hn : n ∈ sites) (hn' : n+1 ∈ sites)
    {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1) :
    (∑ i ∈ sites, shape i (site n+t/100)*v i) = (1-t)*v n+t*v (n+1) := by
  have hs : ({n,n+1}:Finset ℕ) ⊆ sites := by
    intro i hi
    simp only [mem_insert, mem_singleton] at hi
    rcases hi with rfl|rfl
    · exact hn
    · exact hn'
  have he (i : ℕ) : shape i (site n+t/100) = max 0 (1-|(n:ℝ)+t-i|) := by
    unfold shape site
    rw [show ((n:ℝ)-3000)/100+t/100-((i:ℝ)-3000)/100 = ((n:ℝ)+t-i)/100 by ring,
      abs_div,abs_of_pos (by norm_num : (0:ℝ)<100),mul_div_cancel₀ _ (by norm_num : (100:ℝ) ≠ 0)]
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
    (f : ℝ → ℝ) {x : ℝ} (hx : |x| ≤ 2501/100) :
    ENNReal.ofReal (∑ i ∈ sites, shape i x*v i) ≤
      charge (1/100) f g x + ENNReal.ofReal (error x) := by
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
  rw [show site (n+1)=site n+1/100 by unfold site; push_cast; ring] at hh
  have hp : phase x = t := by
    unfold phase
    rw [show 100*x=t+↑((n:ℤ)-3000) by rw [he];unfold site;push_cast;ring,
      Int.fract_add_intCast]
    exact Int.fract_eq_self.mpr ⟨ht,ht'⟩
  have hb : (1-t)*v n+t*v (n+1) ≤ 1/100*(f x-x)^2+r+error x := by
    unfold error remainder
    rw [hp]
    have hz := mul_le_mul_of_nonneg_left (hv n hn) (sub_nonneg.mpr ht'.le)
    have ht1 := mul_le_mul_of_nonneg_left hh ht
    have hi : (f x-x)^2=(f x-(site n+t/100))^2 := by rw [← he]
    linarith only [hz,ht1,hi]
  have hi := two v hn hn' ht ht'.le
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


theorem source_nonneg (v : ℕ → ℝ) (hv : ∀ s ∈ sites, 0 ≤ v s)
    (hz : ∀ s ∈ sites, 25 < |site s| → v s = 0) (g : ℝ → ℝ)
    (hd : tested v g) (f : ℝ → ℝ) :
    ENNReal.ofReal (∑ s ∈ sites, mass s/10^12*v s) ≤
      cost (1/100) f g + ENNReal.ofReal (1/6000000) := by
  apply le_trans _ (add_le_add le_rfl debit_bound)
  have hm : Measurable (fun x => ENNReal.ofReal (density x)*ENNReal.ofReal (error x)) := by
    have he : Measurable error := measurable_const.mul rem_meas
    unfold density noise
    fun_prop
  unfold cost
  rw [← lintegral_add_right _ hm]
  rw [ENNReal.ofReal_sum_of_nonneg (fun i hi =>
    mul_nonneg (div_nonneg (mass_nonneg i) (by positivity)) (hv i hi))]
  apply le_trans (b := ∑ s ∈ sites, ∫⁻ x, measured s x * ENNReal.ofReal (v s))
  · apply Finset.sum_le_sum
    intro i _
    rw [ENNReal.ofReal_mul (div_nonneg (mass_nonneg i) (by positivity))]
    simp_rw [mul_comm _ (ENNReal.ofReal (v i))]
    rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    exact mul_le_mul' le_rfl (mass_lower i)
  rw [← lintegral_finsetSum sites (f := fun s x => measured s x*ENNReal.ofReal (v s))
    (by intros; unfold measured density noise shape; fun_prop)]
  apply lintegral_mono
  intro x
  apply (measured_sum sites v hv x).trans
  by_cases hx : |x| ≤ 2501/100
  · have hp := mul_le_mul' (le_refl (ENNReal.ofReal (density x))) (point hd f hx)
    rw [mul_add] at hp
    exact hp
  · have h0 : (∑ i ∈ sites, shape i x*v i) = 0 := by
      apply Finset.sum_eq_zero
      intro i hi
      rcases lt_or_ge 25 |site i| with h|h
      · rw [hz i hi h,mul_zero]
      · have hs : 1-100*|x-site i| ≤ 0 := by
          linarith [abs_sub_abs_le_abs_sub x (site i)]
        rw [shape,max_eq_left hs,zero_mul]
    rw [h0,ENNReal.ofReal_zero,mul_zero]
    exact bot_le

theorem source (v : ℕ → ℝ) (g : ℝ → ℝ)
    (hd : ∀ s ∈ sites, |site s| ≤ 25 → ∀ u, ENNReal.ofReal (v s) ≤ offer (1/100) (risk g) (site s) u)
    (f : ℝ → ℝ) :
    ENNReal.ofReal (∑ s ∈ sites, mass s/10^12*v s) ≤
      cost (1/100) f g + ENNReal.ofReal (1/6000000) := by
  let V := fun s => if |site s| ≤ 25 then max (v s) 0 else 0
  have hn (s) (_ : s ∈ sites) : 0 ≤ V s := by unfold V; split; exact le_max_right _ _; exact le_rfl
  have hz (s) (_ : s ∈ sites) (h : 25 < |site s|) : V s = 0 := if_neg (not_le.mpr h)
  have ht : tested V g := by
    intro s hs u
    unfold V
    split
    · rcases le_total 0 (v s) with h|h
      · rw [max_eq_left h]
        exact hd s hs (by assumption) u
      · rw [max_eq_right h,ENNReal.ofReal_zero];exact bot_le
    · simp
  apply le_trans _ (source_nonneg V hn hz g ht f)
  apply ENNReal.ofReal_le_ofReal
  apply Finset.sum_le_sum
  intro s _
  by_cases h : 500 ≤ s ∧ s ≤ 5500
  · have h1 : (500:ℝ) ≤ s := by exact_mod_cast h.1
    have h2 : (s:ℝ) ≤ 5500 := by exact_mod_cast h.2
    have hh : |site s| ≤ 25 := by unfold site; rw [abs_le]; constructor <;> linarith
    unfold V
    rw [if_pos hh]
    exact mul_le_mul_of_nonneg_left (le_max_left _ _) (div_nonneg (mass_nonneg s) (by positivity))
  · simp [mass,units,h]

theorem hat_menu (v : ℕ → ℝ) {g : ℝ → ℝ} (hg : Measurable g)
    (hc : ∀ s ∈ sites, |site s| ≤ 25 → v s ≤ cap)
    (hm : ∀ s ∈ sites, |site s| ≤ 25 → ∀ a ∈ Anchor.centers (clip g),
      v s ≤ Prof.profile (clip g) a (site s)) (f : ℝ → ℝ) :
    ENNReal.ofReal (∑ s ∈ sites, mass s/10^12*v s) ≤
      cost (1/100) f g + ENNReal.ofReal (1/6000000) :=
  source v g (fun s hs h => Prof.site_lower hg h (hc s hs h) (hm s hs h)) f
end
end ContactsV3.Hats
