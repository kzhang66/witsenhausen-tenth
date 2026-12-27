module

public import WitsBounds.C3ProfTest
public import WitsBounds.C3ProfIntegral
public import WitsBounds.C3ProfBins

@[expose] public section

/- AI-assisted. Cover all displacement and risk values. -/
namespace ContactsV3.Prof
open Real MeasureTheory Four
open Four.Profile (tilt)
noncomputable section
set_option maxHeartbeats 2500000
set_option maxRecDepth 12000

theorem strip0 {d : ℝ} (hd : 0 < d) (hD : d ≤ 70/100) :
    ∃ a b r : ℕ, claim a b 0 15 r ∧ (a:ℝ)/2000 ≤ d ∧ d ≤ (b:ℝ)/2000 := by
  by_cases h87 : d ≤ (87:ℝ)/2000
  · exact ⟨0,87,256,cell0W0,by norm_num; exact hd.le,by push_cast; exact h87⟩
  by_cases h109 : d ≤ (109:ℝ)/2000
  · exact ⟨87,109,256,cell87W0,by push_cast; linarith only [h87],by push_cast; exact h109⟩
  by_cases h114 : d ≤ (114:ℝ)/2000
  · exact ⟨109,114,256,cell109W0,by push_cast; linarith only [h109],by push_cast; exact h114⟩
  by_cases h117 : d ≤ (117:ℝ)/2000
  · exact ⟨114,117,256,cell114W0,by push_cast; linarith only [h114],by push_cast; exact h117⟩
  by_cases h118 : d ≤ (118:ℝ)/2000
  · exact ⟨117,118,249,cell117W0,by push_cast; linarith only [h117],by push_cast; exact h118⟩
  by_cases h120 : d ≤ (120:ℝ)/2000
  · exact ⟨118,120,245,cell118W0,by push_cast; linarith only [h118],by push_cast; exact h120⟩
  by_cases h122 : d ≤ (122:ℝ)/2000
  · exact ⟨120,122,237,cell120W0,by push_cast; linarith only [h120],by push_cast; exact h122⟩
  by_cases h125 : d ≤ (125:ℝ)/2000
  · exact ⟨122,125,230,cell122W0,by push_cast; linarith only [h122],by push_cast; exact h125⟩
  by_cases h131 : d ≤ (131:ℝ)/2000
  · exact ⟨125,131,219,cell125W0,by push_cast; linarith only [h125],by push_cast; exact h131⟩
  by_cases h175 : d ≤ (175:ℝ)/2000
  · exact ⟨131,175,199,cell131W0,by push_cast; linarith only [h131],by push_cast; exact h175⟩
  by_cases h350 : d ≤ (350:ℝ)/2000
  · exact ⟨175,350,112,cell175W0,by push_cast; linarith only [h175],by push_cast; exact h350⟩
  by_cases h700 : d ≤ (700:ℝ)/2000
  · exact ⟨350,700,28,cell350W0,by push_cast; linarith only [h350],by push_cast; exact h700⟩
  by_cases h1050 : d ≤ (1050:ℝ)/2000
  · exact ⟨700,1050,7,cell700W0,by push_cast; linarith only [h700],by push_cast; exact h1050⟩
  exact ⟨1050,1400,4,cell1050W0,by push_cast; linarith only [h1050],by push_cast; linarith only [hD]⟩

theorem strip15 {d : ℝ} (hd : 0 < d) (hD : d ≤ 70/100) :
    ∃ a b r : ℕ, claim a b 15 80 r ∧ (a:ℝ)/2000 ≤ d ∧ d ≤ (b:ℝ)/2000 := by
  by_cases h87 : d ≤ (87:ℝ)/2000
  · exact ⟨0,87,319,cell0W15,by norm_num; exact hd.le,by push_cast; exact h87⟩
  by_cases h131 : d ≤ (131:ℝ)/2000
  · exact ⟨87,131,319,cell87W15,by push_cast; linarith only [h87],by push_cast; exact h131⟩
  by_cases h175 : d ≤ (175:ℝ)/2000
  · exact ⟨131,175,199,cell131W15,by push_cast; linarith only [h131],by push_cast; exact h175⟩
  by_cases h350 : d ≤ (350:ℝ)/2000
  · exact ⟨175,350,112,cell175W15,by push_cast; linarith only [h175],by push_cast; exact h350⟩
  by_cases h700 : d ≤ (700:ℝ)/2000
  · exact ⟨350,700,28,cell350W15,by push_cast; linarith only [h350],by push_cast; exact h700⟩
  by_cases h1050 : d ≤ (1050:ℝ)/2000
  · exact ⟨700,1050,7,cell700W15,by push_cast; linarith only [h700],by push_cast; exact h1050⟩
  exact ⟨1050,1400,4,cell1050W15,by push_cast; linarith only [h1050],by push_cast; linarith only [hD]⟩

theorem strip80 {d : ℝ} (hd : 0 < d) (hD : d ≤ 70/100) :
    ∃ a b r : ℕ, claim a b 80 190 r ∧ (a:ℝ)/2000 ≤ d ∧ d ≤ (b:ℝ)/2000 := by
  by_cases h43 : d ≤ (43:ℝ)/2000
  · exact ⟨0,43,480,cell0W80,by norm_num; exact hd.le,by push_cast; exact h43⟩
  by_cases h87 : d ≤ (87:ℝ)/2000
  · exact ⟨43,87,480,cell43W80,by push_cast; linarith only [h43],by push_cast; exact h87⟩
  by_cases h131 : d ≤ (131:ℝ)/2000
  · exact ⟨87,131,420,cell87W80,by push_cast; linarith only [h87],by push_cast; exact h131⟩
  by_cases h175 : d ≤ (175:ℝ)/2000
  · exact ⟨131,175,199,cell131W80,by push_cast; linarith only [h131],by push_cast; exact h175⟩
  by_cases h350 : d ≤ (350:ℝ)/2000
  · exact ⟨175,350,112,cell175W80,by push_cast; linarith only [h175],by push_cast; exact h350⟩
  by_cases h700 : d ≤ (700:ℝ)/2000
  · exact ⟨350,700,28,cell350W80,by push_cast; linarith only [h350],by push_cast; exact h700⟩
  by_cases h1050 : d ≤ (1050:ℝ)/2000
  · exact ⟨700,1050,7,cell700W80,by push_cast; linarith only [h700],by push_cast; exact h1050⟩
  exact ⟨1050,1400,4,cell1050W80,by push_cast; linarith only [h1050],by push_cast; linarith only [hD]⟩

theorem bin {d w : ℝ} (hd : 0 < d) (hD : d ≤ 70/100)
    (hw : 0 ≤ w) (hW : w ≤ 19/100) :
    ∃ a b l h r : ℕ, claim a b l h r ∧ (a:ℝ)/2000 ≤ d ∧ d ≤ (b:ℝ)/2000 ∧
      (l:ℝ)/1000 ≤ w ∧ w ≤ (h:ℝ)/1000 := by
  by_cases h1 : w ≤ 15/1000
  · obtain ⟨a,b,r,c,hx,hy⟩ := strip0 hd hD
    exact ⟨a,b,0,15,r,c,hx,hy,by simpa using hw,by push_cast; exact h1⟩
  by_cases h2 : w ≤ 80/1000
  · obtain ⟨a,b,r,c,hx,hy⟩ := strip15 hd hD
    exact ⟨a,b,15,80,r,c,hx,hy,by push_cast; linarith,by push_cast; exact h2⟩
  obtain ⟨a,b,r,c,hx,hy⟩ := strip80 hd hD
  exact ⟨a,b,80,190,r,c,hx,hy,by push_cast; linarith,by push_cast; linarith⟩

theorem curvature {d w : ℝ} (hd : 0 < d) (hD : d ≤ 70/100)
    (hw : 0 ≤ w) (hW : w ≤ 19/100) :
    ∃ r : ℕ, (∀ z, 0 < tilt d z-d*z-amp r d*weight z) ∧ Integrable (loss r d) ∧
      ∀ y : ℝ, d*y ≤ 584/100 →
        obj w y ≤ 1-(∫ z, loss r d z)+(r:ℝ)/100*w := by
  obtain ⟨a,b,l,h,r,hc,ha,hb,hl,hh⟩ := bin hd hD hw hW
  obtain ⟨hp,hi,hu⟩ := sum_line hd ha hb hD hc.2.1 hc.2.2.2.2.1
  refine ⟨r,hp,hi,?_⟩
  intro y hy
  have hm : (a:ℝ)*y ≤ 11680 := by
    rcases le_total 0 y with h|h
    · linarith only [hy,mul_le_mul_of_nonneg_right ha h]
    · exact (mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg _) h).trans (by norm_num)
  linarith only [test_ok hc hl hh hm,hu]

theorem flipped (r : ℕ) (d z : ℝ) :
    tilt (-d) (-z) = tilt d z ∧ amp r (-d) = amp r d ∧ weight (-z) = weight z ∧
    loss r (-d) (-z) = loss r d z := by
  simp [tilt,amp,weight,loss,ratio,noise]

theorem signed {d w : ℝ} (hd : d ≠ 0) (hD : |d| ≤ 70/100)
    (hw : 0 ≤ w) (hW : w ≤ 19/100) :
    ∃ r : ℕ, (∀ z, 0 < tilt d z-d*z-amp r d*weight z) ∧ Integrable (loss r d) ∧
      ∀ y : ℝ, d*y ≤ 584/100 → -(584/100) ≤ d*y →
        obj w y ≤ 1-(∫ z, loss r d z)+(r:ℝ)/100*w := by
  rcases lt_or_gt_of_ne hd with h|h
  · rw [abs_of_neg h] at hD
    obtain ⟨r,hp,hi,ht⟩ := curvature (neg_pos.mpr h) hD hw hW
    have he : (fun z => loss r (-d) (-z)) = loss r d := funext fun z => (flipped r d z).2.2.2
    have he' := integral_neg_eq_self (μ := volume) (loss r (-d))
    refine ⟨r,?_,by rw [← he]; exact hi.comp_neg,?_⟩
    · intro z
      have hz := hp (-z)
      rwa [(flipped r d z).1,(flipped r d z).2.1,(flipped r d z).2.2.1,neg_mul_neg] at hz
    · intro y _ hy
      have hz := ht y (by linarith)
      rw [← he'] at hz
      simpa only [(flipped r d _).2.2.2] using hz
  · rw [abs_of_pos h] at hD
    obtain ⟨r,hp,hi,ht⟩ := curvature h hD hw hW
    exact ⟨r,hp,hi,fun y hy _ => ht y hy⟩

end
end ContactsV3.Prof
