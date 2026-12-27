module

public import WitsBounds.C3AreaFrontData
public import WitsBounds.C3AreaBatch400
public import WitsBounds.C3AreaBatch410
public import WitsBounds.C3AreaBatch420
public import WitsBounds.C3AreaBatch430
public import WitsBounds.C3AreaBatch440

@[expose] public section

/- AI-assisted. Check the two bounds for every raw state. -/
namespace ContactsV3.Hats.Fast
set_option maxRecDepth 32768
set_option maxHeartbeats 18000000
theorem creditOK400 : Bound frontier 400 row400 :=
  cap_ok (i := 400) (n := 338) (x := Label.raw400) (u := aux400) (by decide +kernel)
theorem creditOK401 : Bound frontier 401 row401 :=
  cap_ok (i := 401) (n := 338) (x := Label.raw401) (u := aux401) (by decide +kernel)
theorem creditOK402 : Bound frontier 402 row402 :=
  cap_ok (i := 402) (n := 338) (x := Label.raw402) (u := aux402) (by decide +kernel)
theorem creditOK403 : Bound frontier 403 row403 :=
  cap_ok (i := 403) (n := 338) (x := Label.raw403) (u := aux403) (by decide +kernel)
theorem creditOK404 : Bound frontier 404 row404 :=
  cap_ok (i := 404) (n := 338) (x := Label.raw404) (u := aux404) (by decide +kernel)
theorem creditOK405 : Bound frontier 405 row405 :=
  cap_ok (i := 405) (n := 338) (x := Label.raw405) (u := aux405) (by decide +kernel)
theorem creditOK406 : Bound frontier 406 row406 :=
  cap_ok (i := 406) (n := 338) (x := Label.raw406) (u := aux406) (by decide +kernel)
theorem creditOK407 : Bound frontier 407 row407 :=
  cap_ok (i := 407) (n := 338) (x := Label.raw407) (u := aux407) (by decide +kernel)
theorem creditOK408 : Bound frontier 408 row408 :=
  cap_ok (i := 408) (n := 338) (x := Label.raw408) (u := aux408) (by decide +kernel)
theorem creditOK409 : Bound frontier 409 row409 :=
  cap_ok (i := 409) (n := 338) (x := Label.raw409) (u := aux409) (by decide +kernel)
theorem creditOK410 : Bound frontier 410 row410 :=
  cap_ok (i := 410) (n := 338) (x := Label.raw410) (u := aux410) (by decide +kernel)
theorem creditOK411 : Bound frontier 411 row411 :=
  cap_ok (i := 411) (n := 338) (x := Label.raw411) (u := aux411) (by decide +kernel)
theorem creditOK412 : Bound frontier 412 row412 :=
  cap_ok (i := 412) (n := 338) (x := Label.raw412) (u := aux412) (by decide +kernel)
theorem creditOK413 : Bound frontier 413 row413 :=
  cap_ok (i := 413) (n := 338) (x := Label.raw413) (u := aux413) (by decide +kernel)
theorem creditOK414 : Bound frontier 414 row414 :=
  cap_ok (i := 414) (n := 337) (x := Label.raw414) (u := aux414) (by decide +kernel)
theorem creditOK415 : Bound frontier 415 row415 :=
  cap_ok (i := 415) (n := 337) (x := Label.raw415) (u := aux415) (by decide +kernel)
theorem creditOK416 : Bound frontier 416 row416 :=
  cap_ok (i := 416) (n := 337) (x := Label.raw416) (u := aux416) (by decide +kernel)
theorem creditOK417 : Bound frontier 417 row417 :=
  cap_ok (i := 417) (n := 337) (x := Label.raw417) (u := aux417) (by decide +kernel)
theorem creditOK418 : Bound frontier 418 row418 :=
  cap_ok (i := 418) (n := 337) (x := Label.raw418) (u := aux418) (by decide +kernel)
theorem creditOK419 : Bound frontier 419 row419 :=
  cap_ok (i := 419) (n := 337) (x := Label.raw419) (u := aux419) (by decide +kernel)
theorem creditOK420 : Bound frontier 420 row420 :=
  cap_ok (i := 420) (n := 337) (x := Label.raw420) (u := aux420) (by decide +kernel)
theorem creditOK421 : Bound frontier 421 row421 :=
  cap_ok (i := 421) (n := 337) (x := Label.raw421) (u := aux421) (by decide +kernel)
theorem creditOK422 : Bound frontier 422 row422 :=
  cap_ok (i := 422) (n := 337) (x := Label.raw422) (u := aux422) (by decide +kernel)
theorem creditOK423 : Bound frontier 423 row423 :=
  cap_ok (i := 423) (n := 337) (x := Label.raw423) (u := aux423) (by decide +kernel)
theorem creditOK424 : Bound frontier 424 row424 :=
  cap_ok (i := 424) (n := 337) (x := Label.raw424) (u := aux424) (by decide +kernel)
theorem creditOK425 : Bound frontier 425 row425 :=
  cap_ok (i := 425) (n := 337) (x := Label.raw425) (u := aux425) (by decide +kernel)
theorem creditOK426 : Bound frontier 426 row426 :=
  cap_ok (i := 426) (n := 337) (x := Label.raw426) (u := aux426) (by decide +kernel)
theorem creditOK427 : Bound frontier 427 row427 :=
  cap_ok (i := 427) (n := 337) (x := Label.raw427) (u := aux427) (by decide +kernel)
theorem creditOK428 : Bound frontier 428 row428 :=
  cap_ok (i := 428) (n := 337) (x := Label.raw428) (u := aux428) (by decide +kernel)
theorem creditOK429 : Bound frontier 429 row429 :=
  cap_ok (i := 429) (n := 337) (x := Label.raw429) (u := aux429) (by decide +kernel)
theorem creditOK430 : Bound frontier 430 row430 :=
  cap_ok (i := 430) (n := 337) (x := Label.raw430) (u := aux430) (by decide +kernel)
theorem creditOK431 : Bound frontier 431 row431 :=
  cap_ok (i := 431) (n := 337) (x := Label.raw431) (u := aux431) (by decide +kernel)
theorem creditOK432 : Bound frontier 432 row432 :=
  cap_ok (i := 432) (n := 337) (x := Label.raw432) (u := aux432) (by decide +kernel)
theorem creditOK433 : Bound frontier 433 row433 :=
  cap_ok (i := 433) (n := 337) (x := Label.raw433) (u := aux433) (by decide +kernel)
theorem creditOK434 : Bound frontier 434 row434 :=
  cap_ok (i := 434) (n := 336) (x := Label.raw434) (u := aux434) (by decide +kernel)
theorem creditOK435 : Bound frontier 435 row435 :=
  cap_ok (i := 435) (n := 336) (x := Label.raw435) (u := aux435) (by decide +kernel)
theorem creditOK436 : Bound frontier 436 row436 :=
  cap_ok (i := 436) (n := 336) (x := Label.raw436) (u := aux436) (by decide +kernel)
theorem creditOK437 : Bound frontier 437 row437 :=
  cap_ok (i := 437) (n := 336) (x := Label.raw437) (u := aux437) (by decide +kernel)
theorem creditOK438 : Bound frontier 438 row438 :=
  cap_ok (i := 438) (n := 336) (x := Label.raw438) (u := aux438) (by decide +kernel)
theorem creditOK439 : Bound frontier 439 row439 :=
  cap_ok (i := 439) (n := 336) (x := Label.raw439) (u := aux439) (by decide +kernel)
theorem creditOK440 : Bound frontier 440 row440 :=
  cap_ok (i := 440) (n := 336) (x := Label.raw440) (u := aux440) (by decide +kernel)
theorem creditOK441 : Bound frontier 441 row441 :=
  cap_ok (i := 441) (n := 336) (x := Label.raw441) (u := aux441) (by decide +kernel)
theorem creditOK442 : Bound frontier 442 row442 :=
  cap_ok (i := 442) (n := 336) (x := Label.raw442) (u := aux442) (by decide +kernel)
theorem creditOK443 : Bound frontier 443 row443 :=
  cap_ok (i := 443) (n := 336) (x := Label.raw443) (u := aux443) (by decide +kernel)
theorem creditOK444 : Bound frontier 444 row444 :=
  cap_ok (i := 444) (n := 336) (x := Label.raw444) (u := aux444) (by decide +kernel)
theorem creditOK445 : Bound frontier 445 row445 :=
  cap_ok (i := 445) (n := 336) (x := Label.raw445) (u := aux445) (by decide +kernel)
theorem creditOK446 : Bound frontier 446 row446 :=
  cap_ok (i := 446) (n := 336) (x := Label.raw446) (u := aux446) (by decide +kernel)
theorem creditOK447 : Bound frontier 447 row447 :=
  cap_ok (i := 447) (n := 336) (x := Label.raw447) (u := aux447) (by decide +kernel)
theorem creditOK448 : Bound frontier 448 row448 :=
  cap_ok (i := 448) (n := 336) (x := Label.raw448) (u := aux448) (by decide +kernel)
theorem creditOK449 : Bound frontier 449 row449 :=
  cap_ok (i := 449) (n := 336) (x := Label.raw449) (u := aux449) (by decide +kernel)
end ContactsV3.Hats.Fast
