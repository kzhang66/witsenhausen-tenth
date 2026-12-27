module

public import WitsBounds.C3ProfMass
public import WitsBounds.C3Prof
public import WitsBounds.TiltedRisk
public import WitsBounds.DitherCov

@[expose] public section

/- AI-assisted. Shared-threshold rounding. -/
namespace ContactsV3.Hats
open MeasureTheory
noncomputable section
set_option maxHeartbeats 1600000

def idx (a p : ℝ) := ⌊a*100+3000+p⌋₊
def gap (a b p : ℝ) := idx b p - idx a p

theorem idx_floor {a p : ℝ} (ha : |a| < 30) (hp : p ∈ Set.Icc (0:ℝ) 1) :
    (idx a p : ℝ) ≤ a*100+3000+p ∧ a*100+3000+p < (idx a p:ℝ)+1 :=
  ⟨Nat.floor_le (by linarith [(abs_lt.mp ha).1,hp.1]),Nat.lt_floor_add_one _⟩

theorem idx_le {a p : ℝ} (ha : |a| < 30) (hp : p ∈ Set.Icc (0:ℝ) 1) :
    idx a p ≤ 6000 := by
  have h : idx a p < 6001 := by
    exact_mod_cast (show (idx a p:ℝ) < 6001 by linarith [(idx_floor ha hp).1,(abs_lt.mp ha).2,hp.2])
  omega

theorem idx_gap {a b p : ℝ} (ha : |a| < 30) (hb : |b| < 30)
    (hr : 445/100 ≤ b-a) (hp : p ∈ Set.Icc (0:ℝ) 1) :
    idx a p + 445 ≤ idx b p := by
  have h : idx a p + 444 < idx b p := by
    exact_mod_cast (show (idx a p:ℝ) + 444 < idx b p by
      linarith [(idx_floor ha hp).1,(idx_floor hb hp).2])
  omega

theorem idx_integral (F : ℕ → ℝ) {a : ℝ} (ha : |a| < 30) :
    IntervalIntegrable (fun p => F (idx a p)) volume 0 1 ∧
    (∫ p in (0:ℝ)..1, F (idx a p)) =
      (1-(a*100+3000-idx a 0))*F (idx a 0)+(a*100+3000-idx a 0)*F (idx a 0+1) := by
  obtain ⟨hl,hu⟩ := idx_floor ha (Set.left_mem_Icc.mpr zero_le_one)
  let t := 1-(a*100+3000-idx a 0)
  have h0 : 0 ≤ t := by unfold t; linarith
  have h1 : t ≤ 1 := by unfold t; linarith
  obtain ⟨hi,hf⟩ := Four.Post.piece h0 (fun p => F (idx a p)) (fun _ => F (idx a 0))
    continuous_const (by
      intro p hp
      apply congrArg F
      exact (Nat.floor_eq_iff (by linarith [hp.1,(abs_lt.mp ha).1] : 0 ≤ a*100+3000+p)).mpr
        ⟨by linarith [hp.1],by unfold t at hp; linarith [hp.2]⟩)
  obtain ⟨hj,hg⟩ := Four.Post.piece h1 (fun p => F (idx a p)) (fun _ => F (idx a 0+1))
    continuous_const (by
      intro p hp
      apply congrArg F
      apply (Nat.floor_eq_iff (by linarith [hp.1,(abs_lt.mp ha).1] : 0 ≤ a*100+3000+p)).mpr
      push_cast
      unfold t at hp
      constructor <;> linarith [hp.1,hp.2])
  refine ⟨hi.trans hj,?_⟩
  rw [← intervalIntegral.integral_add_adjacent_intervals hi hj,hf,hg,
    intervalIntegral.integral_const,intervalIntegral.integral_const,smul_eq_mul,smul_eq_mul]
  unfold t; ring

theorem idx_mean {a : ℝ} (ha : |a| < 30) :
    IntervalIntegrable (fun p => (idx a p:ℝ)) volume 0 1 ∧
    (∫ p in (0:ℝ)..1, (idx a p:ℝ)) = a*100+3000 := by
  obtain ⟨hi,hf⟩ := idx_integral (fun i => (i:ℝ)) ha
  refine ⟨hi,hf.trans ?_⟩
  push_cast; ring

theorem gap_two {a b p : ℝ} (ha : |a| < 30) (hb : |b| < 30)
    (hr : 445/100 ≤ b-a) (hp : p ∈ Set.Icc (0:ℝ) 1) :
    gap a b p = ⌊(b-a)*100⌋₊ ∨ gap a b p = ⌊(b-a)*100⌋₊+1 := by
  let d := ⌊(b-a)*100⌋₊
  have hl : (d:ℝ) ≤ (b-a)*100 := Nat.floor_le (by linarith)
  have hu : (b-a)*100 < (d:ℝ)+1 := Nat.lt_floor_add_one _
  have h0 : d + idx a p < idx b p+1 := by
    exact_mod_cast (show (d:ℝ) + idx a p < idx b p+1 by
      linarith [(idx_floor ha hp).1,(idx_floor hb hp).2])
  have h1 : idx b p < d + idx a p + 2 := by
    exact_mod_cast (show (idx b p:ℝ) < d + idx a p + 2 by
      linarith [(idx_floor ha hp).2,(idx_floor hb hp).1])
  unfold gap
  omega

theorem gap_integral (F : ℕ → ℝ) {a b : ℝ} (ha : |a| < 30) (hb : |b| < 30)
    (hr : 445/100 ≤ b-a) :
    let d := ⌊(b-a)*100⌋₊
    let t := (b-a)*100-d
    IntervalIntegrable (fun p => F (gap a b p)) volume 0 1 ∧
    (∫ p in (0:ℝ)..1, F (gap a b p)) = (1-t)*F d+t*F (d+1) := by
  intro d t
  let G := fun p => F d + (F (d+1)-F d)*(((idx b p:ℝ)-idx a p)-d)
  have hG : Set.EqOn (fun p => F (gap a b p)) G (Set.uIcc (0:ℝ) 1) := by
    rw [Set.uIcc_of_le zero_le_one]
    intro p hp
    have he : (gap a b p:ℝ) = (idx b p:ℝ)-idx a p :=
      Nat.cast_sub (by have h := idx_gap ha hb hr hp; omega)
    dsimp only [G]
    rw [← he]
    have h : gap a b p = d ∨ gap a b p = d+1 := gap_two ha hb hr hp
    rcases h with h|h <;> rw [h] <;> push_cast <;> ring
  obtain ⟨hi,hf⟩ := idx_mean ha
  obtain ⟨hj,hg⟩ := idx_mean hb
  have hk := (hj.sub hi).sub (intervalIntegrable_const (c := (d:ℝ)))
  have hm := hk.const_mul (F (d+1)-F d)
  have hn : IntervalIntegrable G volume 0 1 := intervalIntegrable_const.add hm
  constructor
  · apply hn.congr
    intro p hp
    exact (hG (Set.uIoc_subset_uIcc hp)).symm
  rw [intervalIntegral.integral_congr hG]
  unfold G
  rw [intervalIntegral.integral_add intervalIntegrable_const hm,
    intervalIntegral.integral_const_mul,intervalIntegral.integral_sub (hj.sub hi) intervalIntegrable_const,
    intervalIntegral.integral_sub hj hi,hg,hf,intervalIntegral.integral_const,
    intervalIntegral.integral_const,smul_eq_mul,smul_eq_mul]
  unfold t
  ring
end
end ContactsV3.Hats
