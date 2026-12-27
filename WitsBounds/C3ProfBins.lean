module

public import WitsBounds.C3ProfInt

@[expose] public section

/- AI-assisted. Exhaustive integer checks on all 29 rectangles. -/
namespace ContactsV3.Prof
set_option maxHeartbeats 50000000
set_option maxRecDepth 32768
theorem cell0W0 : claim 0 87 0 15 256 := by decide +kernel
theorem cell87W0 : claim 87 109 0 15 256 := by decide +kernel
theorem cell109W0 : claim 109 114 0 15 256 := by decide +kernel
theorem cell114W0 : claim 114 117 0 15 256 := by decide +kernel
theorem cell117W0 : claim 117 118 0 15 249 := by decide +kernel
theorem cell118W0 : claim 118 120 0 15 245 := by decide +kernel
theorem cell120W0 : claim 120 122 0 15 237 := by decide +kernel
theorem cell122W0 : claim 122 125 0 15 230 := by decide +kernel
theorem cell125W0 : claim 125 131 0 15 219 := by decide +kernel
theorem cell131W0 : claim 131 175 0 15 199 := by decide +kernel
theorem cell175W0 : claim 175 350 0 15 112 := by decide +kernel
theorem cell350W0 : claim 350 700 0 15 28 := by decide +kernel
theorem cell700W0 : claim 700 1050 0 15 7 := by decide +kernel
theorem cell1050W0 : claim 1050 1400 0 15 4 := by decide +kernel
theorem cell0W15 : claim 0 87 15 80 319 := by decide +kernel
theorem cell87W15 : claim 87 131 15 80 319 := by decide +kernel
theorem cell131W15 : claim 131 175 15 80 199 := by decide +kernel
theorem cell175W15 : claim 175 350 15 80 112 := by decide +kernel
theorem cell350W15 : claim 350 700 15 80 28 := by decide +kernel
theorem cell700W15 : claim 700 1050 15 80 7 := by decide +kernel
theorem cell1050W15 : claim 1050 1400 15 80 4 := by decide +kernel
theorem cell0W80 : claim 0 43 80 190 480 := by decide +kernel
theorem cell43W80 : claim 43 87 80 190 480 := by decide +kernel
theorem cell87W80 : claim 87 131 80 190 420 := by decide +kernel
theorem cell131W80 : claim 131 175 80 190 199 := by decide +kernel
theorem cell175W80 : claim 175 350 80 190 112 := by decide +kernel
theorem cell350W80 : claim 350 700 80 190 28 := by decide +kernel
theorem cell700W80 : claim 700 1050 80 190 7 := by decide +kernel
theorem cell1050W80 : claim 1050 1400 80 190 4 := by decide +kernel
end ContactsV3.Prof
