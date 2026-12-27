module

public import WitsBounds.C3AreaFrontData
public import WitsBounds.C3AreaBatch300
public import WitsBounds.C3AreaBatch310
public import WitsBounds.C3AreaBatch320
public import WitsBounds.C3AreaBatch330
public import WitsBounds.C3AreaBatch340

@[expose] public section

/- AI-assisted. Check the two bounds for every raw state. -/
namespace ContactsV3.Hats.Fast
set_option maxRecDepth 32768
set_option maxHeartbeats 18000000
theorem creditOK300 : Bound frontier 300 row300 :=
  cap_ok (i := 300) (n := 344) (x := Label.raw300) (u := aux300) (by decide +kernel)
theorem creditOK301 : Bound frontier 301 row301 :=
  cap_ok (i := 301) (n := 344) (x := Label.raw301) (u := aux301) (by decide +kernel)
theorem creditOK302 : Bound frontier 302 row302 :=
  cap_ok (i := 302) (n := 344) (x := Label.raw302) (u := aux302) (by decide +kernel)
theorem creditOK303 : Bound frontier 303 row303 :=
  cap_ok (i := 303) (n := 344) (x := Label.raw303) (u := aux303) (by decide +kernel)
theorem creditOK304 : Bound frontier 304 row304 :=
  cap_ok (i := 304) (n := 344) (x := Label.raw304) (u := aux304) (by decide +kernel)
theorem creditOK305 : Bound frontier 305 row305 :=
  cap_ok (i := 305) (n := 343) (x := Label.raw305) (u := aux305) (by decide +kernel)
theorem creditOK306 : Bound frontier 306 row306 :=
  cap_ok (i := 306) (n := 343) (x := Label.raw306) (u := aux306) (by decide +kernel)
theorem creditOK307 : Bound frontier 307 row307 :=
  cap_ok (i := 307) (n := 343) (x := Label.raw307) (u := aux307) (by decide +kernel)
theorem creditOK308 : Bound frontier 308 row308 :=
  cap_ok (i := 308) (n := 343) (x := Label.raw308) (u := aux308) (by decide +kernel)
theorem creditOK309 : Bound frontier 309 row309 :=
  cap_ok (i := 309) (n := 343) (x := Label.raw309) (u := aux309) (by decide +kernel)
theorem creditOK310 : Bound frontier 310 row310 :=
  cap_ok (i := 310) (n := 343) (x := Label.raw310) (u := aux310) (by decide +kernel)
theorem creditOK311 : Bound frontier 311 row311 :=
  cap_ok (i := 311) (n := 343) (x := Label.raw311) (u := aux311) (by decide +kernel)
theorem creditOK312 : Bound frontier 312 row312 :=
  cap_ok (i := 312) (n := 343) (x := Label.raw312) (u := aux312) (by decide +kernel)
theorem creditOK313 : Bound frontier 313 row313 :=
  cap_ok (i := 313) (n := 343) (x := Label.raw313) (u := aux313) (by decide +kernel)
theorem creditOK314 : Bound frontier 314 row314 :=
  cap_ok (i := 314) (n := 343) (x := Label.raw314) (u := aux314) (by decide +kernel)
theorem creditOK315 : Bound frontier 315 row315 :=
  cap_ok (i := 315) (n := 343) (x := Label.raw315) (u := aux315) (by decide +kernel)
theorem creditOK316 : Bound frontier 316 row316 :=
  cap_ok (i := 316) (n := 343) (x := Label.raw316) (u := aux316) (by decide +kernel)
theorem creditOK317 : Bound frontier 317 row317 :=
  cap_ok (i := 317) (n := 343) (x := Label.raw317) (u := aux317) (by decide +kernel)
theorem creditOK318 : Bound frontier 318 row318 :=
  cap_ok (i := 318) (n := 343) (x := Label.raw318) (u := aux318) (by decide +kernel)
theorem creditOK319 : Bound frontier 319 row319 :=
  cap_ok (i := 319) (n := 343) (x := Label.raw319) (u := aux319) (by decide +kernel)
theorem creditOK320 : Bound frontier 320 row320 :=
  cap_ok (i := 320) (n := 343) (x := Label.raw320) (u := aux320) (by decide +kernel)
theorem creditOK321 : Bound frontier 321 row321 :=
  cap_ok (i := 321) (n := 343) (x := Label.raw321) (u := aux321) (by decide +kernel)
theorem creditOK322 : Bound frontier 322 row322 :=
  cap_ok (i := 322) (n := 342) (x := Label.raw322) (u := aux322) (by decide +kernel)
theorem creditOK323 : Bound frontier 323 row323 :=
  cap_ok (i := 323) (n := 342) (x := Label.raw323) (u := aux323) (by decide +kernel)
theorem creditOK324 : Bound frontier 324 row324 :=
  cap_ok (i := 324) (n := 342) (x := Label.raw324) (u := aux324) (by decide +kernel)
theorem creditOK325 : Bound frontier 325 row325 :=
  cap_ok (i := 325) (n := 342) (x := Label.raw325) (u := aux325) (by decide +kernel)
theorem creditOK326 : Bound frontier 326 row326 :=
  cap_ok (i := 326) (n := 342) (x := Label.raw326) (u := aux326) (by decide +kernel)
theorem creditOK327 : Bound frontier 327 row327 :=
  cap_ok (i := 327) (n := 342) (x := Label.raw327) (u := aux327) (by decide +kernel)
theorem creditOK328 : Bound frontier 328 row328 :=
  cap_ok (i := 328) (n := 342) (x := Label.raw328) (u := aux328) (by decide +kernel)
theorem creditOK329 : Bound frontier 329 row329 :=
  cap_ok (i := 329) (n := 342) (x := Label.raw329) (u := aux329) (by decide +kernel)
theorem creditOK330 : Bound frontier 330 row330 :=
  cap_ok (i := 330) (n := 342) (x := Label.raw330) (u := aux330) (by decide +kernel)
theorem creditOK331 : Bound frontier 331 row331 :=
  cap_ok (i := 331) (n := 342) (x := Label.raw331) (u := aux331) (by decide +kernel)
theorem creditOK332 : Bound frontier 332 row332 :=
  cap_ok (i := 332) (n := 342) (x := Label.raw332) (u := aux332) (by decide +kernel)
theorem creditOK333 : Bound frontier 333 row333 :=
  cap_ok (i := 333) (n := 342) (x := Label.raw333) (u := aux333) (by decide +kernel)
theorem creditOK334 : Bound frontier 334 row334 :=
  cap_ok (i := 334) (n := 342) (x := Label.raw334) (u := aux334) (by decide +kernel)
theorem creditOK335 : Bound frontier 335 row335 :=
  cap_ok (i := 335) (n := 342) (x := Label.raw335) (u := aux335) (by decide +kernel)
theorem creditOK336 : Bound frontier 336 row336 :=
  cap_ok (i := 336) (n := 342) (x := Label.raw336) (u := aux336) (by decide +kernel)
theorem creditOK337 : Bound frontier 337 row337 :=
  cap_ok (i := 337) (n := 342) (x := Label.raw337) (u := aux337) (by decide +kernel)
theorem creditOK338 : Bound frontier 338 row338 :=
  cap_ok (i := 338) (n := 342) (x := Label.raw338) (u := aux338) (by decide +kernel)
theorem creditOK339 : Bound frontier 339 row339 :=
  cap_ok (i := 339) (n := 341) (x := Label.raw339) (u := aux339) (by decide +kernel)
theorem creditOK340 : Bound frontier 340 row340 :=
  cap_ok (i := 340) (n := 341) (x := Label.raw340) (u := aux340) (by decide +kernel)
theorem creditOK341 : Bound frontier 341 row341 :=
  cap_ok (i := 341) (n := 341) (x := Label.raw341) (u := aux341) (by decide +kernel)
theorem creditOK342 : Bound frontier 342 row342 :=
  cap_ok (i := 342) (n := 341) (x := Label.raw342) (u := aux342) (by decide +kernel)
theorem creditOK343 : Bound frontier 343 row343 :=
  cap_ok (i := 343) (n := 341) (x := Label.raw343) (u := aux343) (by decide +kernel)
theorem creditOK344 : Bound frontier 344 row344 :=
  cap_ok (i := 344) (n := 341) (x := Label.raw344) (u := aux344) (by decide +kernel)
theorem creditOK345 : Bound frontier 345 row345 :=
  cap_ok (i := 345) (n := 341) (x := Label.raw345) (u := aux345) (by decide +kernel)
theorem creditOK346 : Bound frontier 346 row346 :=
  cap_ok (i := 346) (n := 341) (x := Label.raw346) (u := aux346) (by decide +kernel)
theorem creditOK347 : Bound frontier 347 row347 :=
  cap_ok (i := 347) (n := 341) (x := Label.raw347) (u := aux347) (by decide +kernel)
theorem creditOK348 : Bound frontier 348 row348 :=
  cap_ok (i := 348) (n := 341) (x := Label.raw348) (u := aux348) (by decide +kernel)
theorem creditOK349 : Bound frontier 349 row349 :=
  cap_ok (i := 349) (n := 341) (x := Label.raw349) (u := aux349) (by decide +kernel)
end ContactsV3.Hats.Fast
