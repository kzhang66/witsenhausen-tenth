module

public import WitsBounds.C3AreaFrontData
public import WitsBounds.C3AreaBatch3600
public import WitsBounds.C3AreaBatch3610
public import WitsBounds.C3AreaBatch3620
public import WitsBounds.C3AreaBatch3630
public import WitsBounds.C3AreaBatch3640

@[expose] public section

/- AI-assisted. Check the two bounds for every raw state. -/
namespace ContactsV3.Hats.Fast
set_option maxRecDepth 32768
set_option maxHeartbeats 18000000
theorem creditOK3600 : Bound frontier 3600 row3600 :=
  cap_ok (i := 3600) (n := 260) (x := Label.raw3600) (u := aux3600) (by decide +kernel)
theorem creditOK3601 : Bound frontier 3601 row3601 :=
  cap_ok (i := 3601) (n := 260) (x := Label.raw3601) (u := aux3601) (by decide +kernel)
theorem creditOK3602 : Bound frontier 3602 row3602 :=
  cap_ok (i := 3602) (n := 260) (x := Label.raw3602) (u := aux3602) (by decide +kernel)
theorem creditOK3603 : Bound frontier 3603 row3603 :=
  cap_ok (i := 3603) (n := 260) (x := Label.raw3603) (u := aux3603) (by decide +kernel)
theorem creditOK3604 : Bound frontier 3604 row3604 :=
  cap_ok (i := 3604) (n := 260) (x := Label.raw3604) (u := aux3604) (by decide +kernel)
theorem creditOK3605 : Bound frontier 3605 row3605 :=
  cap_ok (i := 3605) (n := 261) (x := Label.raw3605) (u := aux3605) (by decide +kernel)
theorem creditOK3606 : Bound frontier 3606 row3606 :=
  cap_ok (i := 3606) (n := 261) (x := Label.raw3606) (u := aux3606) (by decide +kernel)
theorem creditOK3607 : Bound frontier 3607 row3607 :=
  cap_ok (i := 3607) (n := 261) (x := Label.raw3607) (u := aux3607) (by decide +kernel)
theorem creditOK3608 : Bound frontier 3608 row3608 :=
  cap_ok (i := 3608) (n := 261) (x := Label.raw3608) (u := aux3608) (by decide +kernel)
theorem creditOK3609 : Bound frontier 3609 row3609 :=
  cap_ok (i := 3609) (n := 261) (x := Label.raw3609) (u := aux3609) (by decide +kernel)
theorem creditOK3610 : Bound frontier 3610 row3610 :=
  cap_ok (i := 3610) (n := 261) (x := Label.raw3610) (u := aux3610) (by decide +kernel)
theorem creditOK3611 : Bound frontier 3611 row3611 :=
  cap_ok (i := 3611) (n := 261) (x := Label.raw3611) (u := aux3611) (by decide +kernel)
theorem creditOK3612 : Bound frontier 3612 row3612 :=
  cap_ok (i := 3612) (n := 261) (x := Label.raw3612) (u := aux3612) (by decide +kernel)
theorem creditOK3613 : Bound frontier 3613 row3613 :=
  cap_ok (i := 3613) (n := 261) (x := Label.raw3613) (u := aux3613) (by decide +kernel)
theorem creditOK3614 : Bound frontier 3614 row3614 :=
  cap_ok (i := 3614) (n := 261) (x := Label.raw3614) (u := aux3614) (by decide +kernel)
theorem creditOK3615 : Bound frontier 3615 row3615 :=
  cap_ok (i := 3615) (n := 261) (x := Label.raw3615) (u := aux3615) (by decide +kernel)
theorem creditOK3616 : Bound frontier 3616 row3616 :=
  cap_ok (i := 3616) (n := 261) (x := Label.raw3616) (u := aux3616) (by decide +kernel)
theorem creditOK3617 : Bound frontier 3617 row3617 :=
  cap_ok (i := 3617) (n := 261) (x := Label.raw3617) (u := aux3617) (by decide +kernel)
theorem creditOK3618 : Bound frontier 3618 row3618 :=
  cap_ok (i := 3618) (n := 261) (x := Label.raw3618) (u := aux3618) (by decide +kernel)
theorem creditOK3619 : Bound frontier 3619 row3619 :=
  cap_ok (i := 3619) (n := 261) (x := Label.raw3619) (u := aux3619) (by decide +kernel)
theorem creditOK3620 : Bound frontier 3620 row3620 :=
  cap_ok (i := 3620) (n := 261) (x := Label.raw3620) (u := aux3620) (by decide +kernel)
theorem creditOK3621 : Bound frontier 3621 row3621 :=
  cap_ok (i := 3621) (n := 261) (x := Label.raw3621) (u := aux3621) (by decide +kernel)
theorem creditOK3622 : Bound frontier 3622 row3622 :=
  cap_ok (i := 3622) (n := 261) (x := Label.raw3622) (u := aux3622) (by decide +kernel)
theorem creditOK3623 : Bound frontier 3623 row3623 :=
  cap_ok (i := 3623) (n := 261) (x := Label.raw3623) (u := aux3623) (by decide +kernel)
theorem creditOK3624 : Bound frontier 3624 row3624 :=
  cap_ok (i := 3624) (n := 261) (x := Label.raw3624) (u := aux3624) (by decide +kernel)
theorem creditOK3625 : Bound frontier 3625 row3625 :=
  cap_ok (i := 3625) (n := 261) (x := Label.raw3625) (u := aux3625) (by decide +kernel)
theorem creditOK3626 : Bound frontier 3626 row3626 :=
  cap_ok (i := 3626) (n := 261) (x := Label.raw3626) (u := aux3626) (by decide +kernel)
theorem creditOK3627 : Bound frontier 3627 row3627 :=
  cap_ok (i := 3627) (n := 261) (x := Label.raw3627) (u := aux3627) (by decide +kernel)
theorem creditOK3628 : Bound frontier 3628 row3628 :=
  cap_ok (i := 3628) (n := 262) (x := Label.raw3628) (u := aux3628) (by decide +kernel)
theorem creditOK3629 : Bound frontier 3629 row3629 :=
  cap_ok (i := 3629) (n := 262) (x := Label.raw3629) (u := aux3629) (by decide +kernel)
theorem creditOK3630 : Bound frontier 3630 row3630 :=
  cap_ok (i := 3630) (n := 262) (x := Label.raw3630) (u := aux3630) (by decide +kernel)
theorem creditOK3631 : Bound frontier 3631 row3631 :=
  cap_ok (i := 3631) (n := 262) (x := Label.raw3631) (u := aux3631) (by decide +kernel)
theorem creditOK3632 : Bound frontier 3632 row3632 :=
  cap_ok (i := 3632) (n := 262) (x := Label.raw3632) (u := aux3632) (by decide +kernel)
theorem creditOK3633 : Bound frontier 3633 row3633 :=
  cap_ok (i := 3633) (n := 262) (x := Label.raw3633) (u := aux3633) (by decide +kernel)
theorem creditOK3634 : Bound frontier 3634 row3634 :=
  cap_ok (i := 3634) (n := 262) (x := Label.raw3634) (u := aux3634) (by decide +kernel)
theorem creditOK3635 : Bound frontier 3635 row3635 :=
  cap_ok (i := 3635) (n := 262) (x := Label.raw3635) (u := aux3635) (by decide +kernel)
theorem creditOK3636 : Bound frontier 3636 row3636 :=
  cap_ok (i := 3636) (n := 262) (x := Label.raw3636) (u := aux3636) (by decide +kernel)
theorem creditOK3637 : Bound frontier 3637 row3637 :=
  cap_ok (i := 3637) (n := 262) (x := Label.raw3637) (u := aux3637) (by decide +kernel)
theorem creditOK3638 : Bound frontier 3638 row3638 :=
  cap_ok (i := 3638) (n := 262) (x := Label.raw3638) (u := aux3638) (by decide +kernel)
theorem creditOK3639 : Bound frontier 3639 row3639 :=
  cap_ok (i := 3639) (n := 262) (x := Label.raw3639) (u := aux3639) (by decide +kernel)
theorem creditOK3640 : Bound frontier 3640 row3640 :=
  cap_ok (i := 3640) (n := 262) (x := Label.raw3640) (u := aux3640) (by decide +kernel)
theorem creditOK3641 : Bound frontier 3641 row3641 :=
  cap_ok (i := 3641) (n := 262) (x := Label.raw3641) (u := aux3641) (by decide +kernel)
theorem creditOK3642 : Bound frontier 3642 row3642 :=
  cap_ok (i := 3642) (n := 262) (x := Label.raw3642) (u := aux3642) (by decide +kernel)
theorem creditOK3643 : Bound frontier 3643 row3643 :=
  cap_ok (i := 3643) (n := 262) (x := Label.raw3643) (u := aux3643) (by decide +kernel)
theorem creditOK3644 : Bound frontier 3644 row3644 :=
  cap_ok (i := 3644) (n := 262) (x := Label.raw3644) (u := aux3644) (by decide +kernel)
theorem creditOK3645 : Bound frontier 3645 row3645 :=
  cap_ok (i := 3645) (n := 262) (x := Label.raw3645) (u := aux3645) (by decide +kernel)
theorem creditOK3646 : Bound frontier 3646 row3646 :=
  cap_ok (i := 3646) (n := 262) (x := Label.raw3646) (u := aux3646) (by decide +kernel)
theorem creditOK3647 : Bound frontier 3647 row3647 :=
  cap_ok (i := 3647) (n := 262) (x := Label.raw3647) (u := aux3647) (by decide +kernel)
theorem creditOK3648 : Bound frontier 3648 row3648 :=
  cap_ok (i := 3648) (n := 262) (x := Label.raw3648) (u := aux3648) (by decide +kernel)
theorem creditOK3649 : Bound frontier 3649 row3649 :=
  cap_ok (i := 3649) (n := 262) (x := Label.raw3649) (u := aux3649) (by decide +kernel)
end ContactsV3.Hats.Fast
