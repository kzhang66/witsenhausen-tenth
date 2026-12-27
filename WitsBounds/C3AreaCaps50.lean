module

public import WitsBounds.C3AreaFrontData
public import WitsBounds.C3AreaBatch50
public import WitsBounds.C3AreaBatch60
public import WitsBounds.C3AreaBatch70
public import WitsBounds.C3AreaBatch80
public import WitsBounds.C3AreaBatch90

@[expose] public section

/- AI-assisted. Check the two bounds for every raw state. -/
namespace ContactsV3.Hats.Fast
set_option maxRecDepth 32768
set_option maxHeartbeats 18000000
theorem creditOK50 : Bound frontier 50 row50 :=
  cap_ok (i := 50) (n := 363) (x := Label.raw50) (u := aux50) (by decide +kernel)
theorem creditOK51 : Bound frontier 51 row51 :=
  cap_ok (i := 51) (n := 363) (x := Label.raw51) (u := aux51) (by decide +kernel)
theorem creditOK52 : Bound frontier 52 row52 :=
  cap_ok (i := 52) (n := 363) (x := Label.raw52) (u := aux52) (by decide +kernel)
theorem creditOK53 : Bound frontier 53 row53 :=
  cap_ok (i := 53) (n := 363) (x := Label.raw53) (u := aux53) (by decide +kernel)
theorem creditOK54 : Bound frontier 54 row54 :=
  cap_ok (i := 54) (n := 363) (x := Label.raw54) (u := aux54) (by decide +kernel)
theorem creditOK55 : Bound frontier 55 row55 :=
  cap_ok (i := 55) (n := 363) (x := Label.raw55) (u := aux55) (by decide +kernel)
theorem creditOK56 : Bound frontier 56 row56 :=
  cap_ok (i := 56) (n := 362) (x := Label.raw56) (u := aux56) (by decide +kernel)
theorem creditOK57 : Bound frontier 57 row57 :=
  cap_ok (i := 57) (n := 362) (x := Label.raw57) (u := aux57) (by decide +kernel)
theorem creditOK58 : Bound frontier 58 row58 :=
  cap_ok (i := 58) (n := 362) (x := Label.raw58) (u := aux58) (by decide +kernel)
theorem creditOK59 : Bound frontier 59 row59 :=
  cap_ok (i := 59) (n := 362) (x := Label.raw59) (u := aux59) (by decide +kernel)
theorem creditOK60 : Bound frontier 60 row60 :=
  cap_ok (i := 60) (n := 362) (x := Label.raw60) (u := aux60) (by decide +kernel)
theorem creditOK61 : Bound frontier 61 row61 :=
  cap_ok (i := 61) (n := 362) (x := Label.raw61) (u := aux61) (by decide +kernel)
theorem creditOK62 : Bound frontier 62 row62 :=
  cap_ok (i := 62) (n := 362) (x := Label.raw62) (u := aux62) (by decide +kernel)
theorem creditOK63 : Bound frontier 63 row63 :=
  cap_ok (i := 63) (n := 362) (x := Label.raw63) (u := aux63) (by decide +kernel)
theorem creditOK64 : Bound frontier 64 row64 :=
  cap_ok (i := 64) (n := 362) (x := Label.raw64) (u := aux64) (by decide +kernel)
theorem creditOK65 : Bound frontier 65 row65 :=
  cap_ok (i := 65) (n := 361) (x := Label.raw65) (u := aux65) (by decide +kernel)
theorem creditOK66 : Bound frontier 66 row66 :=
  cap_ok (i := 66) (n := 361) (x := Label.raw66) (u := aux66) (by decide +kernel)
theorem creditOK67 : Bound frontier 67 row67 :=
  cap_ok (i := 67) (n := 361) (x := Label.raw67) (u := aux67) (by decide +kernel)
theorem creditOK68 : Bound frontier 68 row68 :=
  cap_ok (i := 68) (n := 361) (x := Label.raw68) (u := aux68) (by decide +kernel)
theorem creditOK69 : Bound frontier 69 row69 :=
  cap_ok (i := 69) (n := 361) (x := Label.raw69) (u := aux69) (by decide +kernel)
theorem creditOK70 : Bound frontier 70 row70 :=
  cap_ok (i := 70) (n := 361) (x := Label.raw70) (u := aux70) (by decide +kernel)
theorem creditOK71 : Bound frontier 71 row71 :=
  cap_ok (i := 71) (n := 361) (x := Label.raw71) (u := aux71) (by decide +kernel)
theorem creditOK72 : Bound frontier 72 row72 :=
  cap_ok (i := 72) (n := 361) (x := Label.raw72) (u := aux72) (by decide +kernel)
theorem creditOK73 : Bound frontier 73 row73 :=
  cap_ok (i := 73) (n := 361) (x := Label.raw73) (u := aux73) (by decide +kernel)
theorem creditOK74 : Bound frontier 74 row74 :=
  cap_ok (i := 74) (n := 361) (x := Label.raw74) (u := aux74) (by decide +kernel)
theorem creditOK75 : Bound frontier 75 row75 :=
  cap_ok (i := 75) (n := 360) (x := Label.raw75) (u := aux75) (by decide +kernel)
theorem creditOK76 : Bound frontier 76 row76 :=
  cap_ok (i := 76) (n := 360) (x := Label.raw76) (u := aux76) (by decide +kernel)
theorem creditOK77 : Bound frontier 77 row77 :=
  cap_ok (i := 77) (n := 360) (x := Label.raw77) (u := aux77) (by decide +kernel)
theorem creditOK78 : Bound frontier 78 row78 :=
  cap_ok (i := 78) (n := 360) (x := Label.raw78) (u := aux78) (by decide +kernel)
theorem creditOK79 : Bound frontier 79 row79 :=
  cap_ok (i := 79) (n := 360) (x := Label.raw79) (u := aux79) (by decide +kernel)
theorem creditOK80 : Bound frontier 80 row80 :=
  cap_ok (i := 80) (n := 360) (x := Label.raw80) (u := aux80) (by decide +kernel)
theorem creditOK81 : Bound frontier 81 row81 :=
  cap_ok (i := 81) (n := 360) (x := Label.raw81) (u := aux81) (by decide +kernel)
theorem creditOK82 : Bound frontier 82 row82 :=
  cap_ok (i := 82) (n := 360) (x := Label.raw82) (u := aux82) (by decide +kernel)
theorem creditOK83 : Bound frontier 83 row83 :=
  cap_ok (i := 83) (n := 360) (x := Label.raw83) (u := aux83) (by decide +kernel)
theorem creditOK84 : Bound frontier 84 row84 :=
  cap_ok (i := 84) (n := 360) (x := Label.raw84) (u := aux84) (by decide +kernel)
theorem creditOK85 : Bound frontier 85 row85 :=
  cap_ok (i := 85) (n := 359) (x := Label.raw85) (u := aux85) (by decide +kernel)
theorem creditOK86 : Bound frontier 86 row86 :=
  cap_ok (i := 86) (n := 359) (x := Label.raw86) (u := aux86) (by decide +kernel)
theorem creditOK87 : Bound frontier 87 row87 :=
  cap_ok (i := 87) (n := 359) (x := Label.raw87) (u := aux87) (by decide +kernel)
theorem creditOK88 : Bound frontier 88 row88 :=
  cap_ok (i := 88) (n := 359) (x := Label.raw88) (u := aux88) (by decide +kernel)
theorem creditOK89 : Bound frontier 89 row89 :=
  cap_ok (i := 89) (n := 359) (x := Label.raw89) (u := aux89) (by decide +kernel)
theorem creditOK90 : Bound frontier 90 row90 :=
  cap_ok (i := 90) (n := 359) (x := Label.raw90) (u := aux90) (by decide +kernel)
theorem creditOK91 : Bound frontier 91 row91 :=
  cap_ok (i := 91) (n := 359) (x := Label.raw91) (u := aux91) (by decide +kernel)
theorem creditOK92 : Bound frontier 92 row92 :=
  cap_ok (i := 92) (n := 359) (x := Label.raw92) (u := aux92) (by decide +kernel)
theorem creditOK93 : Bound frontier 93 row93 :=
  cap_ok (i := 93) (n := 359) (x := Label.raw93) (u := aux93) (by decide +kernel)
theorem creditOK94 : Bound frontier 94 row94 :=
  cap_ok (i := 94) (n := 359) (x := Label.raw94) (u := aux94) (by decide +kernel)
theorem creditOK95 : Bound frontier 95 row95 :=
  cap_ok (i := 95) (n := 359) (x := Label.raw95) (u := aux95) (by decide +kernel)
theorem creditOK96 : Bound frontier 96 row96 :=
  cap_ok (i := 96) (n := 358) (x := Label.raw96) (u := aux96) (by decide +kernel)
theorem creditOK97 : Bound frontier 97 row97 :=
  cap_ok (i := 97) (n := 358) (x := Label.raw97) (u := aux97) (by decide +kernel)
theorem creditOK98 : Bound frontier 98 row98 :=
  cap_ok (i := 98) (n := 358) (x := Label.raw98) (u := aux98) (by decide +kernel)
theorem creditOK99 : Bound frontier 99 row99 :=
  cap_ok (i := 99) (n := 358) (x := Label.raw99) (u := aux99) (by decide +kernel)
end ContactsV3.Hats.Fast
