module

public import WitsBounds.C3AreaFrontData
public import WitsBounds.C3AreaBatch6000

@[expose] public section

/- AI-assisted. Check the two bounds for every raw state. -/
namespace ContactsV3.Hats.Fast
set_option maxRecDepth 32768
set_option maxHeartbeats 18000000
theorem creditOK6000 : Bound frontier 6000 row6000 :=
  cap_ok (i := 6000) (n := 370) (x := Label.raw6000) (u := aux6000) (by decide +kernel)
end ContactsV3.Hats.Fast
