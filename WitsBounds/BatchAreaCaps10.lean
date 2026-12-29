module

public import WitsBounds.C3AreaFrontData
public import WitsBounds.BatchAreaBatch18

@[expose] public section

section


/- AI-assisted. Check the two bounds for every raw state. -/
namespace ContactsV3.Hats.Fast
set_option maxRecDepth 32768
set_option maxHeartbeats 18000000
theorem creditOK6000 : Bound frontier 6000 row6000 :=
  cap_ok (i := 6000) (n := 8) (x := raw6000) (u := aux6000) (by decide +kernel)
#print axioms creditOK6000
end ContactsV3.Hats.Fast

end
