module

public import WitsBounds.C3AreaFrontData
public import WitsBounds.C3AreaBatch100
public import WitsBounds.C3AreaBatch110
public import WitsBounds.C3AreaBatch120
public import WitsBounds.C3AreaBatch130
public import WitsBounds.C3AreaBatch140

@[expose] public section

/- AI-assisted. Check the two bounds for every raw state. -/
namespace ContactsV3.Hats.Fast
set_option maxRecDepth 32768
set_option maxHeartbeats 18000000
theorem creditOK100 : Bound frontier 100 row100 :=
  cap_ok (i := 100) (n := 358) (x := Label.raw100) (u := aux100) (by decide +kernel)
theorem creditOK101 : Bound frontier 101 row101 :=
  cap_ok (i := 101) (n := 358) (x := Label.raw101) (u := aux101) (by decide +kernel)
theorem creditOK102 : Bound frontier 102 row102 :=
  cap_ok (i := 102) (n := 358) (x := Label.raw102) (u := aux102) (by decide +kernel)
theorem creditOK103 : Bound frontier 103 row103 :=
  cap_ok (i := 103) (n := 358) (x := Label.raw103) (u := aux103) (by decide +kernel)
theorem creditOK104 : Bound frontier 104 row104 :=
  cap_ok (i := 104) (n := 358) (x := Label.raw104) (u := aux104) (by decide +kernel)
theorem creditOK105 : Bound frontier 105 row105 :=
  cap_ok (i := 105) (n := 358) (x := Label.raw105) (u := aux105) (by decide +kernel)
theorem creditOK106 : Bound frontier 106 row106 :=
  cap_ok (i := 106) (n := 358) (x := Label.raw106) (u := aux106) (by decide +kernel)
theorem creditOK107 : Bound frontier 107 row107 :=
  cap_ok (i := 107) (n := 357) (x := Label.raw107) (u := aux107) (by decide +kernel)
theorem creditOK108 : Bound frontier 108 row108 :=
  cap_ok (i := 108) (n := 357) (x := Label.raw108) (u := aux108) (by decide +kernel)
theorem creditOK109 : Bound frontier 109 row109 :=
  cap_ok (i := 109) (n := 357) (x := Label.raw109) (u := aux109) (by decide +kernel)
theorem creditOK110 : Bound frontier 110 row110 :=
  cap_ok (i := 110) (n := 357) (x := Label.raw110) (u := aux110) (by decide +kernel)
theorem creditOK111 : Bound frontier 111 row111 :=
  cap_ok (i := 111) (n := 357) (x := Label.raw111) (u := aux111) (by decide +kernel)
theorem creditOK112 : Bound frontier 112 row112 :=
  cap_ok (i := 112) (n := 357) (x := Label.raw112) (u := aux112) (by decide +kernel)
theorem creditOK113 : Bound frontier 113 row113 :=
  cap_ok (i := 113) (n := 357) (x := Label.raw113) (u := aux113) (by decide +kernel)
theorem creditOK114 : Bound frontier 114 row114 :=
  cap_ok (i := 114) (n := 357) (x := Label.raw114) (u := aux114) (by decide +kernel)
theorem creditOK115 : Bound frontier 115 row115 :=
  cap_ok (i := 115) (n := 357) (x := Label.raw115) (u := aux115) (by decide +kernel)
theorem creditOK116 : Bound frontier 116 row116 :=
  cap_ok (i := 116) (n := 357) (x := Label.raw116) (u := aux116) (by decide +kernel)
theorem creditOK117 : Bound frontier 117 row117 :=
  cap_ok (i := 117) (n := 357) (x := Label.raw117) (u := aux117) (by decide +kernel)
theorem creditOK118 : Bound frontier 118 row118 :=
  cap_ok (i := 118) (n := 356) (x := Label.raw118) (u := aux118) (by decide +kernel)
theorem creditOK119 : Bound frontier 119 row119 :=
  cap_ok (i := 119) (n := 356) (x := Label.raw119) (u := aux119) (by decide +kernel)
theorem creditOK120 : Bound frontier 120 row120 :=
  cap_ok (i := 120) (n := 356) (x := Label.raw120) (u := aux120) (by decide +kernel)
theorem creditOK121 : Bound frontier 121 row121 :=
  cap_ok (i := 121) (n := 356) (x := Label.raw121) (u := aux121) (by decide +kernel)
theorem creditOK122 : Bound frontier 122 row122 :=
  cap_ok (i := 122) (n := 356) (x := Label.raw122) (u := aux122) (by decide +kernel)
theorem creditOK123 : Bound frontier 123 row123 :=
  cap_ok (i := 123) (n := 356) (x := Label.raw123) (u := aux123) (by decide +kernel)
theorem creditOK124 : Bound frontier 124 row124 :=
  cap_ok (i := 124) (n := 356) (x := Label.raw124) (u := aux124) (by decide +kernel)
theorem creditOK125 : Bound frontier 125 row125 :=
  cap_ok (i := 125) (n := 356) (x := Label.raw125) (u := aux125) (by decide +kernel)
theorem creditOK126 : Bound frontier 126 row126 :=
  cap_ok (i := 126) (n := 356) (x := Label.raw126) (u := aux126) (by decide +kernel)
theorem creditOK127 : Bound frontier 127 row127 :=
  cap_ok (i := 127) (n := 356) (x := Label.raw127) (u := aux127) (by decide +kernel)
theorem creditOK128 : Bound frontier 128 row128 :=
  cap_ok (i := 128) (n := 356) (x := Label.raw128) (u := aux128) (by decide +kernel)
theorem creditOK129 : Bound frontier 129 row129 :=
  cap_ok (i := 129) (n := 356) (x := Label.raw129) (u := aux129) (by decide +kernel)
theorem creditOK130 : Bound frontier 130 row130 :=
  cap_ok (i := 130) (n := 355) (x := Label.raw130) (u := aux130) (by decide +kernel)
theorem creditOK131 : Bound frontier 131 row131 :=
  cap_ok (i := 131) (n := 355) (x := Label.raw131) (u := aux131) (by decide +kernel)
theorem creditOK132 : Bound frontier 132 row132 :=
  cap_ok (i := 132) (n := 355) (x := Label.raw132) (u := aux132) (by decide +kernel)
theorem creditOK133 : Bound frontier 133 row133 :=
  cap_ok (i := 133) (n := 355) (x := Label.raw133) (u := aux133) (by decide +kernel)
theorem creditOK134 : Bound frontier 134 row134 :=
  cap_ok (i := 134) (n := 355) (x := Label.raw134) (u := aux134) (by decide +kernel)
theorem creditOK135 : Bound frontier 135 row135 :=
  cap_ok (i := 135) (n := 355) (x := Label.raw135) (u := aux135) (by decide +kernel)
theorem creditOK136 : Bound frontier 136 row136 :=
  cap_ok (i := 136) (n := 355) (x := Label.raw136) (u := aux136) (by decide +kernel)
theorem creditOK137 : Bound frontier 137 row137 :=
  cap_ok (i := 137) (n := 355) (x := Label.raw137) (u := aux137) (by decide +kernel)
theorem creditOK138 : Bound frontier 138 row138 :=
  cap_ok (i := 138) (n := 355) (x := Label.raw138) (u := aux138) (by decide +kernel)
theorem creditOK139 : Bound frontier 139 row139 :=
  cap_ok (i := 139) (n := 355) (x := Label.raw139) (u := aux139) (by decide +kernel)
theorem creditOK140 : Bound frontier 140 row140 :=
  cap_ok (i := 140) (n := 355) (x := Label.raw140) (u := aux140) (by decide +kernel)
theorem creditOK141 : Bound frontier 141 row141 :=
  cap_ok (i := 141) (n := 355) (x := Label.raw141) (u := aux141) (by decide +kernel)
theorem creditOK142 : Bound frontier 142 row142 :=
  cap_ok (i := 142) (n := 354) (x := Label.raw142) (u := aux142) (by decide +kernel)
theorem creditOK143 : Bound frontier 143 row143 :=
  cap_ok (i := 143) (n := 354) (x := Label.raw143) (u := aux143) (by decide +kernel)
theorem creditOK144 : Bound frontier 144 row144 :=
  cap_ok (i := 144) (n := 354) (x := Label.raw144) (u := aux144) (by decide +kernel)
theorem creditOK145 : Bound frontier 145 row145 :=
  cap_ok (i := 145) (n := 354) (x := Label.raw145) (u := aux145) (by decide +kernel)
theorem creditOK146 : Bound frontier 146 row146 :=
  cap_ok (i := 146) (n := 354) (x := Label.raw146) (u := aux146) (by decide +kernel)
theorem creditOK147 : Bound frontier 147 row147 :=
  cap_ok (i := 147) (n := 354) (x := Label.raw147) (u := aux147) (by decide +kernel)
theorem creditOK148 : Bound frontier 148 row148 :=
  cap_ok (i := 148) (n := 354) (x := Label.raw148) (u := aux148) (by decide +kernel)
theorem creditOK149 : Bound frontier 149 row149 :=
  cap_ok (i := 149) (n := 354) (x := Label.raw149) (u := aux149) (by decide +kernel)
end ContactsV3.Hats.Fast
