module

public import WitsBounds.C3AnchorRoot
public import WitsBounds.C3AnchorSep
public import Mathlib.MeasureTheory.Order.Group.Lattice

@[expose] public section

/- AI-assisted. Coverage, uniqueness and separation of the tilted anchors. -/
namespace ContactsV3.Anchor
open Four Four.Price Four.Post MeasureTheory Set
noncomputable section
set_option maxHeartbeats 1300000
variable {g : ℝ → ℝ}

theorem risk_nn (g : ℝ → ℝ) (v : ℝ) : 0 ≤ R0 g v :=
  integral_nonneg fun _ => mul_nonneg (noise_pos _).le (sq_nonneg _)

theorem component_radius (hg : Safe g) {v b : ℝ} (hv : R0 g v < cap)
    (hb : critical g b) (hd : |v-b| ≤ 13/10) :
    |v-b| < 63/100 :=
  near (smooth hg) hd (risk_nn g b) (hb.1.trans (by norm_num [c,cap])) hv hb.2

theorem locate (hg : Safe g) {v : ℝ} (hv : R0 g v < cap) :
    ∃ a, Tilted g a ∧ |v-a| < 70/100 := by
  obtain ⟨b,hb,hd⟩ := Four.Price.locate hg hv
  have h := component_radius hg hv hb (by linarith)
  obtain ⟨a,ha,ht⟩ := recenter hg hb
  rw [abs_sub_comm] at ha
  exact ⟨a,ht,by linarith [abs_sub_le v b a]⟩

theorem apart_right (hg : Safe g) {a b : ℝ}
    (ha : Tilted g a) (hb : Tilted g b) (h : a < b) : 89/20 < b-a := by
  have hp : R1 g b ≤ R1 g a := by
    rw [ha.2,hb.2]
    exact mul_le_mul_of_nonpos_left (monotone_u h.le) (by norm_num [K])
  have h1 := separate_short (smooth hg) h (ha.1.trans (by norm_num [c]))
    (hb.1.trans (by norm_num [c])) hp
  by_contra! h2
  linarith only [separated h1.le h2, binary_bound hg a b,ha.1,hb.1]

theorem apart (hg : Safe g) {a b : ℝ}
    (ha : Tilted g a) (hb : Tilted g b) (hn : a ≠ b) : 89/20 < |b-a| := by
  rcases lt_or_gt_of_ne hn with h|h
  · rw [abs_of_pos (sub_pos.mpr h)]
    exact apart_right hg ha hb h
  · rw [abs_sub_comm,abs_of_pos (sub_pos.mpr h)]
    exact apart_right hg hb ha h

theorem unique (hg : Safe g) {v : ℝ} (hv : R0 g v < cap) :
    ∃! a, Tilted g a ∧ |v-a| < 70/100 := by
  obtain ⟨a,ha,hd⟩ := locate hg hv
  refine ⟨a,⟨ha,hd⟩,?_⟩
  rintro b ⟨hb,he⟩
  by_contra hn
  rw [abs_sub_comm] at hd
  linarith only [apart hg hb ha hn,hd,he,abs_sub_le a v b]

theorem one_per_component (hg : Safe g) {v : ℝ} (hv : R0 g v < cap) :
    ∃! a, Tilted g a ∧
      ∀ w ∈ connectedComponentIn {x | R0 g x < cap} v, |w-a| < 70/100 := by
  let S := {x | R0 g x < cap}
  have hv' : v ∈ connectedComponentIn S v := mem_connectedComponentIn hv
  obtain ⟨b,hb,hd⟩ := Four.Price.locate hg hv
  obtain ⟨a,ha,ht⟩ := recenter hg hb
  rw [abs_sub_comm] at ha
  refine ⟨a,⟨ht,?_⟩,?_⟩
  · intro w hw
    have hr : |w-b| ≤ 13/10 := by
      by_contra! hh
      have hc : Continuous (fun t : ℝ => |t-b|) :=
        (continuous_id.sub continuous_const).abs
      obtain ⟨t,ht',he⟩ := isPreconnected_connectedComponentIn.intermediate_value
        hv' hw hc.continuousOn (show (13:ℝ)/10 ∈ Icc |v-b| |w-b| from ⟨by linarith,hh.le⟩)
      have htlow : R0 g t < cap := connectedComponentIn_subset S v ht'
      change |t-b| = 13/10 at he
      linarith only [he,component_radius hg htlow hb he.le]
    have hlow : R0 g w < cap := connectedComponentIn_subset S v hw
    linarith only [component_radius hg hlow hb hr,ha,abs_sub_le w b a]
  · rintro a' ⟨ht',hall⟩
    have hdist := hall v hv'
    by_contra hn
    have hba := component_radius hg hv hb (by linarith)
    have hva := abs_sub_le v b a
    rw [abs_sub_comm v a] at hva
    linarith only [apart hg ht' ht hn,hdist,hba,hva,ha,abs_sub_le a v a']

def centers (g : ℝ → ℝ) := {a : ℝ | Tilted g a ∧ |a| < 30}

theorem finite_centers (hg : Safe g) : (centers g).Finite := by
  apply Set.Finite.of_finite_image (f := fun a : ℝ => ⌊a⌋)
  · apply (Set.finite_Icc (-30 : ℤ) 30).subset
    rintro _ ⟨a,ha,rfl⟩
    have hs := abs_lt.mp ha.2
    constructor
    · exact Int.le_floor.mpr (by push_cast; linarith)
    · exact Int.floor_le_floor (show a ≤ (30:ℤ) by push_cast; linarith) |>.trans (by simp)
  · intro a ha b hb he
    change ⌊a⌋ = ⌊b⌋ at he
    by_contra hn
    have hx := apart hg ha.1 hb.1 hn
    have h1 := Int.floor_le a
    have h2 := Int.lt_floor_add_one a
    rw [he] at h1 h2
    rw [lt_abs] at hx
    rcases hx with hx|hx <;> linarith [Int.floor_le b,Int.lt_floor_add_one b]

theorem offer_anchor (hg : Safe g) {x v : ℝ} (hx : |x| ≤ 25)
    (h : K*(v-x)^2 + R0 g v < cap) :
    ∃ a ∈ centers g, |v-a| < 70/100 := by
  have hv := lt_of_le_of_lt (le_add_of_nonneg_left
    (mul_nonneg (show (0:ℝ) ≤ K by norm_num [K]) (sq_nonneg _))) h
  obtain ⟨a,ha,hd⟩ := locate hg hv
  refine ⟨a,⟨ha,?_⟩,hd⟩
  have hvx : |v-x| < 43/10 := by
    unfold K cap at h
    by_contra! hh
    have he := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 43/10) hh 2
    rw [sq_abs] at he
    linarith only [h,he,risk_nn g v]
  rw [abs_sub_comm] at hd
  linarith only [abs_sub_abs_le_abs_sub a v,abs_sub_abs_le_abs_sub v x,hx,hd,hvx]

end
end ContactsV3.Anchor
