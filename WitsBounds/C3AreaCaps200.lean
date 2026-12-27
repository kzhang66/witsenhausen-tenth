module

public import WitsBounds.C3AreaFrontData
public import WitsBounds.C3AreaBatch200
public import WitsBounds.C3AreaBatch210
public import WitsBounds.C3AreaBatch220
public import WitsBounds.C3AreaBatch230
public import WitsBounds.C3AreaBatch240

@[expose] public section

/- AI-assisted. Check the two bounds for every raw state. -/
namespace ContactsV3.Hats.Fast
set_option maxRecDepth 32768
set_option maxHeartbeats 18000000
theorem creditOK200 : Bound frontier 200 row200 :=
  cap_ok (i := 200) (n := 350) (x := Label.raw200) (u := aux200) (by decide +kernel)
theorem creditOK201 : Bound frontier 201 row201 :=
  cap_ok (i := 201) (n := 350) (x := Label.raw201) (u := aux201) (by decide +kernel)
theorem creditOK202 : Bound frontier 202 row202 :=
  cap_ok (i := 202) (n := 350) (x := Label.raw202) (u := aux202) (by decide +kernel)
theorem creditOK203 : Bound frontier 203 row203 :=
  cap_ok (i := 203) (n := 350) (x := Label.raw203) (u := aux203) (by decide +kernel)
theorem creditOK204 : Bound frontier 204 row204 :=
  cap_ok (i := 204) (n := 350) (x := Label.raw204) (u := aux204) (by decide +kernel)
theorem creditOK205 : Bound frontier 205 row205 :=
  cap_ok (i := 205) (n := 350) (x := Label.raw205) (u := aux205) (by decide +kernel)
theorem creditOK206 : Bound frontier 206 row206 :=
  cap_ok (i := 206) (n := 350) (x := Label.raw206) (u := aux206) (by decide +kernel)
theorem creditOK207 : Bound frontier 207 row207 :=
  cap_ok (i := 207) (n := 350) (x := Label.raw207) (u := aux207) (by decide +kernel)
theorem creditOK208 : Bound frontier 208 row208 :=
  cap_ok (i := 208) (n := 350) (x := Label.raw208) (u := aux208) (by decide +kernel)
theorem creditOK209 : Bound frontier 209 row209 :=
  cap_ok (i := 209) (n := 350) (x := Label.raw209) (u := aux209) (by decide +kernel)
theorem creditOK210 : Bound frontier 210 row210 :=
  cap_ok (i := 210) (n := 349) (x := Label.raw210) (u := aux210) (by decide +kernel)
theorem creditOK211 : Bound frontier 211 row211 :=
  cap_ok (i := 211) (n := 349) (x := Label.raw211) (u := aux211) (by decide +kernel)
theorem creditOK212 : Bound frontier 212 row212 :=
  cap_ok (i := 212) (n := 349) (x := Label.raw212) (u := aux212) (by decide +kernel)
theorem creditOK213 : Bound frontier 213 row213 :=
  cap_ok (i := 213) (n := 349) (x := Label.raw213) (u := aux213) (by decide +kernel)
theorem creditOK214 : Bound frontier 214 row214 :=
  cap_ok (i := 214) (n := 349) (x := Label.raw214) (u := aux214) (by decide +kernel)
theorem creditOK215 : Bound frontier 215 row215 :=
  cap_ok (i := 215) (n := 349) (x := Label.raw215) (u := aux215) (by decide +kernel)
theorem creditOK216 : Bound frontier 216 row216 :=
  cap_ok (i := 216) (n := 349) (x := Label.raw216) (u := aux216) (by decide +kernel)
theorem creditOK217 : Bound frontier 217 row217 :=
  cap_ok (i := 217) (n := 349) (x := Label.raw217) (u := aux217) (by decide +kernel)
theorem creditOK218 : Bound frontier 218 row218 :=
  cap_ok (i := 218) (n := 349) (x := Label.raw218) (u := aux218) (by decide +kernel)
theorem creditOK219 : Bound frontier 219 row219 :=
  cap_ok (i := 219) (n := 349) (x := Label.raw219) (u := aux219) (by decide +kernel)
theorem creditOK220 : Bound frontier 220 row220 :=
  cap_ok (i := 220) (n := 349) (x := Label.raw220) (u := aux220) (by decide +kernel)
theorem creditOK221 : Bound frontier 221 row221 :=
  cap_ok (i := 221) (n := 349) (x := Label.raw221) (u := aux221) (by decide +kernel)
theorem creditOK222 : Bound frontier 222 row222 :=
  cap_ok (i := 222) (n := 349) (x := Label.raw222) (u := aux222) (by decide +kernel)
theorem creditOK223 : Bound frontier 223 row223 :=
  cap_ok (i := 223) (n := 349) (x := Label.raw223) (u := aux223) (by decide +kernel)
theorem creditOK224 : Bound frontier 224 row224 :=
  cap_ok (i := 224) (n := 349) (x := Label.raw224) (u := aux224) (by decide +kernel)
theorem creditOK225 : Bound frontier 225 row225 :=
  cap_ok (i := 225) (n := 348) (x := Label.raw225) (u := aux225) (by decide +kernel)
theorem creditOK226 : Bound frontier 226 row226 :=
  cap_ok (i := 226) (n := 348) (x := Label.raw226) (u := aux226) (by decide +kernel)
theorem creditOK227 : Bound frontier 227 row227 :=
  cap_ok (i := 227) (n := 348) (x := Label.raw227) (u := aux227) (by decide +kernel)
theorem creditOK228 : Bound frontier 228 row228 :=
  cap_ok (i := 228) (n := 348) (x := Label.raw228) (u := aux228) (by decide +kernel)
theorem creditOK229 : Bound frontier 229 row229 :=
  cap_ok (i := 229) (n := 348) (x := Label.raw229) (u := aux229) (by decide +kernel)
theorem creditOK230 : Bound frontier 230 row230 :=
  cap_ok (i := 230) (n := 348) (x := Label.raw230) (u := aux230) (by decide +kernel)
theorem creditOK231 : Bound frontier 231 row231 :=
  cap_ok (i := 231) (n := 348) (x := Label.raw231) (u := aux231) (by decide +kernel)
theorem creditOK232 : Bound frontier 232 row232 :=
  cap_ok (i := 232) (n := 348) (x := Label.raw232) (u := aux232) (by decide +kernel)
theorem creditOK233 : Bound frontier 233 row233 :=
  cap_ok (i := 233) (n := 348) (x := Label.raw233) (u := aux233) (by decide +kernel)
theorem creditOK234 : Bound frontier 234 row234 :=
  cap_ok (i := 234) (n := 348) (x := Label.raw234) (u := aux234) (by decide +kernel)
theorem creditOK235 : Bound frontier 235 row235 :=
  cap_ok (i := 235) (n := 348) (x := Label.raw235) (u := aux235) (by decide +kernel)
theorem creditOK236 : Bound frontier 236 row236 :=
  cap_ok (i := 236) (n := 348) (x := Label.raw236) (u := aux236) (by decide +kernel)
theorem creditOK237 : Bound frontier 237 row237 :=
  cap_ok (i := 237) (n := 348) (x := Label.raw237) (u := aux237) (by decide +kernel)
theorem creditOK238 : Bound frontier 238 row238 :=
  cap_ok (i := 238) (n := 348) (x := Label.raw238) (u := aux238) (by decide +kernel)
theorem creditOK239 : Bound frontier 239 row239 :=
  cap_ok (i := 239) (n := 348) (x := Label.raw239) (u := aux239) (by decide +kernel)
theorem creditOK240 : Bound frontier 240 row240 :=
  cap_ok (i := 240) (n := 347) (x := Label.raw240) (u := aux240) (by decide +kernel)
theorem creditOK241 : Bound frontier 241 row241 :=
  cap_ok (i := 241) (n := 347) (x := Label.raw241) (u := aux241) (by decide +kernel)
theorem creditOK242 : Bound frontier 242 row242 :=
  cap_ok (i := 242) (n := 347) (x := Label.raw242) (u := aux242) (by decide +kernel)
theorem creditOK243 : Bound frontier 243 row243 :=
  cap_ok (i := 243) (n := 347) (x := Label.raw243) (u := aux243) (by decide +kernel)
theorem creditOK244 : Bound frontier 244 row244 :=
  cap_ok (i := 244) (n := 347) (x := Label.raw244) (u := aux244) (by decide +kernel)
theorem creditOK245 : Bound frontier 245 row245 :=
  cap_ok (i := 245) (n := 347) (x := Label.raw245) (u := aux245) (by decide +kernel)
theorem creditOK246 : Bound frontier 246 row246 :=
  cap_ok (i := 246) (n := 347) (x := Label.raw246) (u := aux246) (by decide +kernel)
theorem creditOK247 : Bound frontier 247 row247 :=
  cap_ok (i := 247) (n := 347) (x := Label.raw247) (u := aux247) (by decide +kernel)
theorem creditOK248 : Bound frontier 248 row248 :=
  cap_ok (i := 248) (n := 347) (x := Label.raw248) (u := aux248) (by decide +kernel)
theorem creditOK249 : Bound frontier 249 row249 :=
  cap_ok (i := 249) (n := 347) (x := Label.raw249) (u := aux249) (by decide +kernel)
end ContactsV3.Hats.Fast
