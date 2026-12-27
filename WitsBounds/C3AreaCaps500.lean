module

public import WitsBounds.C3AreaFrontData
public import WitsBounds.C3AreaBatch500
public import WitsBounds.C3AreaBatch510
public import WitsBounds.C3AreaBatch520
public import WitsBounds.C3AreaBatch530
public import WitsBounds.C3AreaBatch540

@[expose] public section

/- AI-assisted. Check the two bounds for every raw state. -/
namespace ContactsV3.Hats.Fast
set_option maxRecDepth 32768
set_option maxHeartbeats 18000000
theorem creditOK500 : Bound frontier 500 row500 :=
  cap_ok (i := 500) (n := 333) (x := Label.raw500) (u := aux500) (by decide +kernel)
theorem creditOK501 : Bound frontier 501 row501 :=
  cap_ok (i := 501) (n := 333) (x := Label.raw501) (u := aux501) (by decide +kernel)
theorem creditOK502 : Bound frontier 502 row502 :=
  cap_ok (i := 502) (n := 333) (x := Label.raw502) (u := aux502) (by decide +kernel)
theorem creditOK503 : Bound frontier 503 row503 :=
  cap_ok (i := 503) (n := 333) (x := Label.raw503) (u := aux503) (by decide +kernel)
theorem creditOK504 : Bound frontier 504 row504 :=
  cap_ok (i := 504) (n := 333) (x := Label.raw504) (u := aux504) (by decide +kernel)
theorem creditOK505 : Bound frontier 505 row505 :=
  cap_ok (i := 505) (n := 333) (x := Label.raw505) (u := aux505) (by decide +kernel)
theorem creditOK506 : Bound frontier 506 row506 :=
  cap_ok (i := 506) (n := 333) (x := Label.raw506) (u := aux506) (by decide +kernel)
theorem creditOK507 : Bound frontier 507 row507 :=
  cap_ok (i := 507) (n := 333) (x := Label.raw507) (u := aux507) (by decide +kernel)
theorem creditOK508 : Bound frontier 508 row508 :=
  cap_ok (i := 508) (n := 333) (x := Label.raw508) (u := aux508) (by decide +kernel)
theorem creditOK509 : Bound frontier 509 row509 :=
  cap_ok (i := 509) (n := 333) (x := Label.raw509) (u := aux509) (by decide +kernel)
theorem creditOK510 : Bound frontier 510 row510 :=
  cap_ok (i := 510) (n := 333) (x := Label.raw510) (u := aux510) (by decide +kernel)
theorem creditOK511 : Bound frontier 511 row511 :=
  cap_ok (i := 511) (n := 333) (x := Label.raw511) (u := aux511) (by decide +kernel)
theorem creditOK512 : Bound frontier 512 row512 :=
  cap_ok (i := 512) (n := 333) (x := Label.raw512) (u := aux512) (by decide +kernel)
theorem creditOK513 : Bound frontier 513 row513 :=
  cap_ok (i := 513) (n := 333) (x := Label.raw513) (u := aux513) (by decide +kernel)
theorem creditOK514 : Bound frontier 514 row514 :=
  cap_ok (i := 514) (n := 333) (x := Label.raw514) (u := aux514) (by decide +kernel)
theorem creditOK515 : Bound frontier 515 row515 :=
  cap_ok (i := 515) (n := 333) (x := Label.raw515) (u := aux515) (by decide +kernel)
theorem creditOK516 : Bound frontier 516 row516 :=
  cap_ok (i := 516) (n := 333) (x := Label.raw516) (u := aux516) (by decide +kernel)
theorem creditOK517 : Bound frontier 517 row517 :=
  cap_ok (i := 517) (n := 332) (x := Label.raw517) (u := aux517) (by decide +kernel)
theorem creditOK518 : Bound frontier 518 row518 :=
  cap_ok (i := 518) (n := 332) (x := Label.raw518) (u := aux518) (by decide +kernel)
theorem creditOK519 : Bound frontier 519 row519 :=
  cap_ok (i := 519) (n := 332) (x := Label.raw519) (u := aux519) (by decide +kernel)
theorem creditOK520 : Bound frontier 520 row520 :=
  cap_ok (i := 520) (n := 332) (x := Label.raw520) (u := aux520) (by decide +kernel)
theorem creditOK521 : Bound frontier 521 row521 :=
  cap_ok (i := 521) (n := 332) (x := Label.raw521) (u := aux521) (by decide +kernel)
theorem creditOK522 : Bound frontier 522 row522 :=
  cap_ok (i := 522) (n := 332) (x := Label.raw522) (u := aux522) (by decide +kernel)
theorem creditOK523 : Bound frontier 523 row523 :=
  cap_ok (i := 523) (n := 332) (x := Label.raw523) (u := aux523) (by decide +kernel)
theorem creditOK524 : Bound frontier 524 row524 :=
  cap_ok (i := 524) (n := 332) (x := Label.raw524) (u := aux524) (by decide +kernel)
theorem creditOK525 : Bound frontier 525 row525 :=
  cap_ok (i := 525) (n := 332) (x := Label.raw525) (u := aux525) (by decide +kernel)
theorem creditOK526 : Bound frontier 526 row526 :=
  cap_ok (i := 526) (n := 332) (x := Label.raw526) (u := aux526) (by decide +kernel)
theorem creditOK527 : Bound frontier 527 row527 :=
  cap_ok (i := 527) (n := 332) (x := Label.raw527) (u := aux527) (by decide +kernel)
theorem creditOK528 : Bound frontier 528 row528 :=
  cap_ok (i := 528) (n := 332) (x := Label.raw528) (u := aux528) (by decide +kernel)
theorem creditOK529 : Bound frontier 529 row529 :=
  cap_ok (i := 529) (n := 332) (x := Label.raw529) (u := aux529) (by decide +kernel)
theorem creditOK530 : Bound frontier 530 row530 :=
  cap_ok (i := 530) (n := 332) (x := Label.raw530) (u := aux530) (by decide +kernel)
theorem creditOK531 : Bound frontier 531 row531 :=
  cap_ok (i := 531) (n := 332) (x := Label.raw531) (u := aux531) (by decide +kernel)
theorem creditOK532 : Bound frontier 532 row532 :=
  cap_ok (i := 532) (n := 332) (x := Label.raw532) (u := aux532) (by decide +kernel)
theorem creditOK533 : Bound frontier 533 row533 :=
  cap_ok (i := 533) (n := 332) (x := Label.raw533) (u := aux533) (by decide +kernel)
theorem creditOK534 : Bound frontier 534 row534 :=
  cap_ok (i := 534) (n := 332) (x := Label.raw534) (u := aux534) (by decide +kernel)
theorem creditOK535 : Bound frontier 535 row535 :=
  cap_ok (i := 535) (n := 332) (x := Label.raw535) (u := aux535) (by decide +kernel)
theorem creditOK536 : Bound frontier 536 row536 :=
  cap_ok (i := 536) (n := 332) (x := Label.raw536) (u := aux536) (by decide +kernel)
theorem creditOK537 : Bound frontier 537 row537 :=
  cap_ok (i := 537) (n := 332) (x := Label.raw537) (u := aux537) (by decide +kernel)
theorem creditOK538 : Bound frontier 538 row538 :=
  cap_ok (i := 538) (n := 332) (x := Label.raw538) (u := aux538) (by decide +kernel)
theorem creditOK539 : Bound frontier 539 row539 :=
  cap_ok (i := 539) (n := 331) (x := Label.raw539) (u := aux539) (by decide +kernel)
theorem creditOK540 : Bound frontier 540 row540 :=
  cap_ok (i := 540) (n := 331) (x := Label.raw540) (u := aux540) (by decide +kernel)
theorem creditOK541 : Bound frontier 541 row541 :=
  cap_ok (i := 541) (n := 331) (x := Label.raw541) (u := aux541) (by decide +kernel)
theorem creditOK542 : Bound frontier 542 row542 :=
  cap_ok (i := 542) (n := 331) (x := Label.raw542) (u := aux542) (by decide +kernel)
theorem creditOK543 : Bound frontier 543 row543 :=
  cap_ok (i := 543) (n := 331) (x := Label.raw543) (u := aux543) (by decide +kernel)
theorem creditOK544 : Bound frontier 544 row544 :=
  cap_ok (i := 544) (n := 331) (x := Label.raw544) (u := aux544) (by decide +kernel)
theorem creditOK545 : Bound frontier 545 row545 :=
  cap_ok (i := 545) (n := 331) (x := Label.raw545) (u := aux545) (by decide +kernel)
theorem creditOK546 : Bound frontier 546 row546 :=
  cap_ok (i := 546) (n := 331) (x := Label.raw546) (u := aux546) (by decide +kernel)
theorem creditOK547 : Bound frontier 547 row547 :=
  cap_ok (i := 547) (n := 331) (x := Label.raw547) (u := aux547) (by decide +kernel)
theorem creditOK548 : Bound frontier 548 row548 :=
  cap_ok (i := 548) (n := 331) (x := Label.raw548) (u := aux548) (by decide +kernel)
theorem creditOK549 : Bound frontier 549 row549 :=
  cap_ok (i := 549) (n := 331) (x := Label.raw549) (u := aux549) (by decide +kernel)
end ContactsV3.Hats.Fast
