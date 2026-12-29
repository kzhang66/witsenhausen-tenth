module

public import WitsBounds.C3FastArea
public import WitsBounds.C3AreaRows
public import WitsBounds.C3AreaSums

@[expose] public section

section


/- AI-assisted. Each cut and penalty is checked against the original labels. -/
namespace ContactsV3.Hats.Fast
set_option maxHeartbeats 20000000
set_option maxRecDepth 32768
def raw5600 : ℕ := 0xffffffffef7ee7b5a7cd0d62470aa34700000000000004a61f09f5e2880eea2100000000000000000000000000769b19ffffffffef7ee7b5a7cd0d62470aa347000000000000041c481e5b85b462c29f0000000003f6111c00000000003335a0ffffffffef7ee7b5a7cd0d62470aa34700000000000000d2ad3a8d110633ff44000000000aba95000000000000000000
theorem checked5600 : Label.scan 3 raw5600 = true := by decide +kernel
def aux5600 : ℕ := 0x2ee34370000000042be1b98888fb9a523c000000015a91308ca282bdb5d60000000056a44c2328a0
def row5600 := decode 3 raw5600 aux5600
theorem quick5600 : rowQuick 5600 2 raw5600 aux5600 = true := by decide +kernel
theorem schedule5600 : ready row5600 = true := (rowQuick_ok quick5600).1
theorem fees5600 : scanFees sums 5600 3 raw5600 aux5600 = true := (rowQuick_ok quick5600).2
theorem rowOK5600 : Valid 5600 row5600 := valid alignment checked5600 schedule5600 fees5600
def raw5601 : ℕ := 0xffffffffef7ee7b0db6e0562e83c95bb00000000000004a293cbfe3af3587f1c00000000000000000000000000757843ffffffffef7ee7b0db6e0562e83c95bb000000000000041a291a824c80f903f60000000003f61c13000000000032b80dffffffffef7ee7b0db6e0562e83c95bb00000000000000d0447fc1c0586c46d6000000000aba95000000000000000000
theorem checked5601 : Label.scan 3 raw5601 = true := by decide +kernel
def aux5601 : ℕ := 0x2ee343800000000421b29f78b01b9ad24000000001573d2d2e7c0ebdd5d70000000055cf4b4b9f03
def row5601 := decode 3 raw5601 aux5601
theorem quick5601 : rowQuick 5601 2 raw5601 aux5601 = true := by decide +kernel
theorem schedule5601 : ready row5601 = true := (rowQuick_ok quick5601).1
theorem fees5601 : scanFees sums 5601 3 raw5601 aux5601 = true := (rowQuick_ok quick5601).2
theorem rowOK5601 : Valid 5601 row5601 := valid alignment checked5601 schedule5601 fees5601
def raw5602 : ℕ := 0xffffffffef7ee7ac1d06c5ba6d28625b000000000000049f0c16e20c01eee6f1000000000000000000000000007457f6ffffffffef7ee7ac1d06c5ba6d28625b00000000000004180a6cad37f0677ef50000000003f6270a0000000000323b93ffffffffef7ee7ac1d06c5ba6d28625b00000000000000cde2039073ef05068c000000000aba95000000000000000000
theorem checked5602 : Label.scan 3 raw5602 = true := by decide +kernel
def aux5602 : ℕ := 0x2ee3439000000004179a1428c38b9b52440000000153f0a22ed646bdf5d80000000054fc288bb591
def row5602 := decode 3 raw5602 aux5602
theorem quick5602 : rowQuick 5602 2 raw5602 aux5602 = true := by decide +kernel
theorem schedule5602 : ready row5602 = true := (rowQuick_ok quick5602).1
theorem fees5602 : scanFees sums 5602 3 raw5602 aux5602 = true := (rowQuick_ok quick5602).2
theorem rowOK5602 : Valid 5602 row5602 := valid alignment checked5602 schedule5602 fees5602
def raw5603 : ℕ := 0xffffffffef7ee7a7efcb5d10e9b48528000000000000049b0491ebb39ed3107f00000000000000000000000000733a2cffffffffef7ee7a7efcb5d10e9b48528000000000000041568bda439de4694560000000003f63201000000000031c02fffffffffef7ee7a7efcb5d10e9b4852800000000000000cbcf0d9ded731ada9a000000000aba95000000000000000000
theorem checked5603 : Label.scan 3 raw5603 = true := by decide +kernel
def aux5603 : ℕ := 0x2ee343a0000000040d97e8cb900b9bd2480000000150ab7b1c6cd6be15d900000000542adec71b35
def row5603 := decode 3 raw5603 aux5603
theorem quick5603 : rowQuick 5603 2 raw5603 aux5603 = true := by decide +kernel
theorem schedule5603 : ready row5603 = true := (rowQuick_ok quick5603).1
theorem fees5603 : scanFees sums 5603 3 raw5603 aux5603 = true := (rowQuick_ok quick5603).2
theorem rowOK5603 : Valid 5603 row5603 := valid alignment checked5603 schedule5603 fees5603
def raw5604 : ℕ := 0xffffffffef7ee7a3e404e529b373e5030000000000000496ecceed6be143e1fc00000000000000000000000000721ee0ffffffffef7ee7a3e404e529b373e5030000000000000412b3a1517c3e3260050000000003f63cf900000000003145deffffffffef7ee7a3e404e529b373e50300000000000000c9cd768f6f80b3e1e9000000000aba95000000000000000000
theorem checked5604 : Label.scan 3 raw5604 = true := by decide +kernel
def aux5604 : ℕ := 0x2ee343b00000000403abff6e2bdb9c524c000000014d6da3553916be35da00000000535b68d54e45
def row5604 := decode 3 raw5604 aux5604
theorem quick5604 : rowQuick 5604 2 raw5604 aux5604 = true := by decide +kernel
theorem schedule5604 : ready row5604 = true := (rowQuick_ok quick5604).1
theorem fees5604 : scanFees sums 5604 3 raw5604 aux5604 = true := (rowQuick_ok quick5604).2
theorem rowOK5604 : Valid 5604 row5604 := valid alignment checked5604 schedule5604 fees5604
def raw5605 : ℕ := 0xffffffffef7ee7a047fcc35602edf76f000000000000049276660868e0f6b1c10000000000000000000000000071060effffffffef7ee7a047fcc35602edf76f000000000000040f9cb303c25f1ec5fb0000000003f647f0000000000030cc9effffffffef7ee7a047fcc35602edf76f00000000000000c8092150cc2c992008000000000aba95000000000000000000
theorem checked5605 : Label.scan 3 raw5605 = true := by decide +kernel
def aux5605 : ℕ := 0x2ee343c000000003f9d6370fa40b9cd250000000014a370d904fe2be55db00000000528dc36413f8
def row5605 := decode 3 raw5605 aux5605
theorem quick5605 : rowQuick 5605 2 raw5605 aux5605 = true := by decide +kernel
theorem schedule5605 : ready row5605 = true := (rowQuick_ok quick5605).1
theorem fees5605 : scanFees sums 5605 3 raw5605 aux5605 = true := (rowQuick_ok quick5605).2
theorem rowOK5605 : Valid 5605 row5605 := valid alignment checked5605 schedule5605 fees5605
def raw5606 : ℕ := 0xffffffffef7ee79ae028ab363c595364000000000000048fdcc296fd1416a2cb000000000000000000000000007036cbffffffffef7ee79ae028ab363c595364000000000000040e5f69f41cdb467eab0000000003f652e7000000000030546effffffffef7ee79ae028ab363c59536400000000000000c541f6d83ca7f6665d000000000aba95000000000000000000
theorem checked5606 : Label.scan 3 raw5606 = true := by decide +kernel
def aux5606 : ℕ := 0x2ee343d000000003f47d32142fbb9d5254000000014707b2b49ac2be75dc0000000051c1ecad26b0
def row5606 := decode 3 raw5606 aux5606
theorem quick5606 : rowQuick 5606 2 raw5606 aux5606 = true := by decide +kernel
theorem schedule5606 : ready row5606 = true := (rowQuick_ok quick5606).1
theorem fees5606 : scanFees sums 5606 3 raw5606 aux5606 = true := (rowQuick_ok quick5606).2
theorem rowOK5606 : Valid 5606 row5606 := valid alignment checked5606 schedule5606 fees5606
def raw5607 : ℕ := 0xffffffffef7ee79537f2b7103c8ba4ae000000000000048d944be6bbbe6bb81c000000000000000000000000006f222bffffffffef7ee79537f2b7103c8ba4ae000000000000040d70315842414b5dd00000000003f65dde00000000002fdd4affffffffef7ee79537f2b7103c8ba4ae00000000000000c254e069fb17b95ac8000000000aba95000000000000000000
theorem checked5607 : Label.scan 3 raw5607 = true := by decide +kernel
def aux5607 : ℕ := 0x2ee343e000000003eac81865e08b9dd2580000000143df778e49d6be95dd0000000050f7dde39275
def row5607 := decode 3 raw5607 aux5607
theorem quick5607 : rowQuick 5607 2 raw5607 aux5607 = true := by decide +kernel
theorem schedule5607 : ready row5607 = true := (rowQuick_ok quick5607).1
theorem fees5607 : scanFees sums 5607 3 raw5607 aux5607 = true := (rowQuick_ok quick5607).2
theorem rowOK5607 : Valid 5607 row5607 := valid alignment checked5607 schedule5607 fees5607
def raw5608 : ℕ := 0xffffffffef7ee7902197a2efdd45ff8a000000000000048acaa421b141adb6ed000000000000000000000000006e0ff6ffffffffef7ee7902197a2efdd45ff8a000000000000040bfcb9690af58afa9f0000000003f668d500000000002f6731ffffffffef7ee7902197a2efdd45ff8a00000000000000bfb7d98cf8061b5208000000000aba95000000000000000000
theorem checked5608 : Label.scan 3 raw5608 = true := by decide +kernel
def aux5608 : ℕ := 0x2ee343f000000003e1289401cfbb9e525c0000000140be5536c13ebeb5de00000000502f954db04f
def row5608 := decode 3 raw5608 aux5608
theorem quick5608 : rowQuick 5608 2 raw5608 aux5608 = true := by decide +kernel
theorem schedule5608 : ready row5608 = true := (rowQuick_ok quick5608).1
theorem fees5608 : scanFees sums 5608 3 raw5608 aux5608 = true := (rowQuick_ok quick5608).2
theorem rowOK5608 : Valid 5608 row5608 := valid alignment checked5608 schedule5608 fees5608
def raw5609 : ℕ := 0xffffffffef7ee78a861b8015ade07730000000000000048896a1faa745d0ff69000000000000000000000000006d0028ffffffffef7ee78a861b8015ade077300000000000000407e8dd18653cb7d707000000000405a52000000000002e67fdffffffffef7ee78a861b8015ade0773000000000000000bcce3c8448e9e94478000000000aba95000000000000000000
theorem checked5609 : Label.scan 3 raw5609 = true := by decide +kernel
def aux5609 : ℕ := 0x2ee3440000000003ef0812f6f18b9e526800000001373c87943062bed5df000000004dcf21e50c18
def row5609 := decode 3 raw5609 aux5609
theorem quick5609 : rowQuick 5609 2 raw5609 aux5609 = true := by decide +kernel
theorem schedule5609 : ready row5609 = true := (rowQuick_ok quick5609).1
theorem fees5609 : scanFees sums 5609 3 raw5609 aux5609 = true := (rowQuick_ok quick5609).2
theorem rowOK5609 : Valid 5609 row5609 := valid alignment checked5609 schedule5609 fees5609
def raw5610 : ℕ := 0xffffffffef7ee784057ea6590a95b05d000000000000048757cfff6f6fb55f1b000000000000000000000000006bf2bbffffffffef7ee784057ea6590a95b05d0000000000000408031c3d52a0bb5ce7000000000405ad4700000000002df548ffffffffef7ee784057ea6590a95b05d00000000000000b961abbc3df3a0cb23000000000aba95000000000000000000
theorem checked5610 : Label.scan 3 raw5610 = true := by decide +kernel
def aux5610 : ℕ := 0x2ee3441000000003e556d2dc07ab9ed26c000000013439c02a390abef5e0000000004d0e700a8e42
def row5610 := decode 3 raw5610 aux5610
theorem quick5610 : rowQuick 5610 2 raw5610 aux5610 = true := by decide +kernel
theorem schedule5610 : ready row5610 = true := (rowQuick_ok quick5610).1
theorem fees5610 : scanFees sums 5610 3 raw5610 aux5610 = true := (rowQuick_ok quick5610).2
theorem rowOK5610 : Valid 5610 row5610 := valid alignment checked5610 schedule5610 fees5610
def raw5611 : ℕ := 0xffffffffef7ee77deebf2b8005bbe0240000000000000485bfb4191da793402a000000000000000000000000006ae7a8ffffffffef7ee77deebf2b8005bbe0240000000000000407c0d6e666a64f997e000000000405b82500000000002d8393ffffffffef7ee77deebf2b8005bbe02400000000000000b62e979803ffb4c5b3000000000aba95000000000000000000
theorem checked5611 : Label.scan 3 raw5611 = true := by decide +kernel
def aux5611 : ℕ := 0x2ee3442000000003dbbdc4de3c3b9f527000000001313d395de2c6bf15e1000000004c4f4e5778b1
def row5611 := decode 3 raw5611 aux5611
theorem quick5611 : rowQuick 5611 2 raw5611 aux5611 = true := by decide +kernel
theorem schedule5611 : ready row5611 = true := (rowQuick_ok quick5611).1
theorem fees5611 : scanFees sums 5611 3 raw5611 aux5611 = true := (rowQuick_ok quick5611).2
theorem rowOK5611 : Valid 5611 row5611 := valid alignment checked5611 schedule5611 fees5611
def raw5612 : ℕ := 0xffffffffef7ee7785f7062672e5b58960000000000000483b0454cd0d2ea12be0000000000000000000000000069deecffffffffef7ee7785f7062672e5b58960000000000000403dff1443eb0b0d1f1000000000415102800000000002c8cb2ffffffffef7ee7785f7062672e5b589600000000000000b345ebee505a45aa05000000000aba95000000000000000000
theorem checked5612 : Label.scan 3 raw5612 = true := by decide +kernel
def aux5612 : ℕ := 0x2ee3443000000003e95215e9e44b9ed278000000012819f8dc7e32bf35e2000000004a067e371f8c
def row5612 := decode 3 raw5612 aux5612
theorem quick5612 : rowQuick 5612 2 raw5612 aux5612 = true := by decide +kernel
theorem schedule5612 : ready row5612 = true := (rowQuick_ok quick5612).1
theorem fees5612 : scanFees sums 5612 3 raw5612 aux5612 = true := (rowQuick_ok quick5612).2
theorem rowOK5612 : Valid 5612 row5612 := valid alignment checked5612 schedule5612 fees5612
def raw5613 : ℕ := 0xffffffffef7ee7732dbad5b90d3f91ed000000000000048153399cb578c415a80000000000000000000000000068d882ffffffffef7ee7732dbad5b90d3f91ed0000000000000402db53d5e4ba7c86890000000004151aee00000000002c1e45ffffffffef7ee7732dbad5b90d3f91ed00000000000000b0904892becf427573000000000aba95000000000000000000
theorem checked5613 : Label.scan 3 raw5613 = true := by decide +kernel
def aux5613 : ℕ := 0x2ee3444000000003dfaa79815aeb9f527c00000001253a2a0002debf55e300000000494e8a8000b7
def row5613 := decode 3 raw5613 aux5613
theorem quick5613 : rowQuick 5613 2 raw5613 aux5613 = true := by decide +kernel
theorem schedule5613 : ready row5613 = true := (rowQuick_ok quick5613).1
theorem fees5613 : scanFees sums 5613 3 raw5613 aux5613 = true := (rowQuick_ok quick5613).2
theorem rowOK5613 : Valid 5613 row5613 := valid alignment checked5613 schedule5613 fees5613
def raw5614 : ℕ := 0xffffffffef7ee76dc6cf199cc2d0beee000000000000047f3b3e87279b2bcc2c0000000000000000000000000067d464ffffffffef7ee76dc6cf199cc2d0beee000000000000040218c058f5b42840bd00000000041525b400000000002bb0d1ffffffffef7ee76dc6cf199cc2d0beee00000000000000adbac15a63799bcccb000000000aba95000000000000000000
theorem checked5614 : Label.scan 3 raw5614 = true := by decide +kernel
def aux5614 : ℕ := 0x2ee3445000000003d61849f1097b9fd280000000012260db581d0ebf75e400000000489836d60743
def row5614 := decode 3 raw5614 aux5614
theorem quick5614 : rowQuick 5614 2 raw5614 aux5614 = true := by decide +kernel
theorem schedule5614 : ready row5614 = true := (rowQuick_ok quick5614).1
theorem fees5614 : scanFees sums 5614 3 raw5614 aux5614 = true := (rowQuick_ok quick5614).2
theorem rowOK5614 : Valid 5614 row5614 := valid alignment checked5614 schedule5614 fees5614
def raw5615 : ℕ := 0xffffffffef7ee76879c7a209aa388040000000000000047d19173c9457bc72980000000000000000000000000066d28effffffffef7ee76879c7a209aa38804000000000000003fe31ac4e48a0eac717000000000424996700000000002ac203ffffffffef7ee76879c7a209aa38804000000000000000aaf20e83465d5aba1c000000000aba95000000000000000000
theorem checked5615 : Label.scan 3 raw5615 = true := by decide +kernel
def aux5615 : ℕ := 0x2ee3446000000003e361f666ebcb9fd28c0000000119990385e4cebf95e500000000466640e17933
def row5615 := decode 3 raw5615 aux5615
theorem quick5615 : rowQuick 5615 2 raw5615 aux5615 = true := by decide +kernel
theorem schedule5615 : ready row5615 = true := (rowQuick_ok quick5615).1
theorem fees5615 : scanFees sums 5615 3 raw5615 aux5615 = true := (rowQuick_ok quick5615).2
theorem rowOK5615 : Valid 5615 row5615 := valid alignment checked5615 schedule5615 fees5615
def raw5616 : ℕ := 0xffffffffef7ee76382fb9056ccbeb669000000000000047ab04ce52282e55cce0000000000000000000000000065d2fcffffffffef7ee76382fb9056ccbeb66900000000000003fd20d1c13440805a83000000000424a41400000000002a57bcffffffffef7ee76382fb9056ccbeb66900000000000000a8587c7f4d8c6c1118000000000aba95000000000000000000
theorem checked5616 : Label.scan 3 raw5616 = true := by decide +kernel
def aux5616 : ℕ := 0x2ee3447000000003d9c1d26a840ba052900000000116db51b52152bfb5e60000000045b6d46d4854
def row5616 := decode 3 raw5616 aux5616
theorem quick5616 : rowQuick 5616 2 raw5616 aux5616 = true := by decide +kernel
theorem schedule5616 : ready row5616 = true := (rowQuick_ok quick5616).1
theorem fees5616 : scanFees sums 5616 3 raw5616 aux5616 = true := (rowQuick_ok quick5616).2
theorem rowOK5616 : Valid 5616 row5616 := valid alignment checked5616 schedule5616 fees5616
def raw5617 : ℕ := 0xffffffffef7ee75efc3b454cda2767ea0000000000000477e6ed11e4d18774bd0000000000000000000000000064d5a7ffffffffef7ee75efc3b454cda2767ea00000000000003f404e8ff364d44b2f2000000000424aec0000000000029ee64ffffffffef7ee75efc3b454cda2767ea00000000000000a5fce540745a93a38e000000000aba95000000000000000000
theorem checked5617 : Label.scan 3 raw5617 = true := by decide +kernel
def aux5617 : ℕ := 0x2ee3448000000003d0371b23f10ba0d294000000011423cedd7102bfd5e7000000004508f3b75c40
def row5617 := decode 3 raw5617 aux5617
theorem quick5617 : rowQuick 5617 2 raw5617 aux5617 = true := by decide +kernel
theorem schedule5617 : ready row5617 = true := (rowQuick_ok quick5617).1
theorem fees5617 : scanFees sums 5617 3 raw5617 aux5617 = true := (rowQuick_ok quick5617).2
theorem rowOK5617 : Valid 5617 row5617 := valid alignment checked5617 schedule5617 fees5617
def raw5618 : ℕ := 0xffffffffef7ee75af64cbcc3d087ca700000000000000474ac124a031cf204390000000000000000000000000063da8cffffffffef7ee75af64cbcc3d087ca7000000000000003e928e6e6b992367b59000000000424b96d00000000002985f8ffffffffef7ee75af64cbcc3d087ca7000000000000000a3e911272849523eef000000000aba95000000000000000000
theorem checked5618 : Label.scan 3 raw5618 = true := by decide +kernel
def aux5618 : ℕ := 0x2ee3449000000003c6c1d313dc1ba1529800000001117266cb156abff5e800000000445c99b2c55a
def row5618 := decode 3 raw5618 aux5618
theorem quick5618 : rowQuick 5618 2 raw5618 aux5618 = true := by decide +kernel
theorem schedule5618 : ready row5618 = true := (rowQuick_ok quick5618).1
theorem fees5618 : scanFees sums 5618 3 raw5618 aux5618 = true := (rowQuick_ok quick5618).2
theorem rowOK5618 : Valid 5618 row5618 := valid alignment checked5618 schedule5618 fees5618
def raw5619 : ℕ := 0xffffffffef7ee7570c56214f1b636b3a00000000000004716474ea483d4320310000000000000000000000000062e1a5ffffffffef7ee7570c56214f1b636b3a00000000000003de4bfca3aa045994d3000000000424c41a0000000000291e77ffffffffef7ee7570c56214f1b636b3a00000000000000a1e3d02a48623d2181000000000aba95000000000000000000
theorem checked5619 : Label.scan 3 raw5619 = true := by decide +kernel
def aux5619 : ℕ := 0x2ee344a000000003bd61a7142abba1d29c000000010ec712f50eeec015e90000000043b1c4bd43bb
def row5619 := decode 3 raw5619 aux5619
theorem quick5619 : rowQuick 5619 2 raw5619 aux5619 = true := by decide +kernel
theorem schedule5619 : ready row5619 = true := (rowQuick_ok quick5619).1
theorem fees5619 : scanFees sums 5619 3 raw5619 aux5619 = true := (rowQuick_ok quick5619).2
theorem rowOK5619 : Valid 5619 row5619 := valid alignment checked5619 schedule5619 fees5619
def raw5620 : ℕ := 0xffffffffef7ee753892d72e3e9e969cc000000000000046dc51f22cfd4e3191a0000000000000000000000000061eaeeffffffffef7ee753892d72e3e9e969cc00000000000003d3de277bc0db4bdb89000000000424cec7000000000028b7dfffffffffef7ee753892d72e3e9e969cc00000000000000a017e294893956c389000000000aba95000000000000000000
theorem checked5620 : Label.scan 3 raw5620 = true := by decide +kernel
def aux5620 : ℕ := 0x2ee344b000000003b41676a30abba252a0000000010c21c6126aaac035ea00000000430871849aaa
def row5620 := decode 3 raw5620 aux5620
theorem quick5620 : rowQuick 5620 2 raw5620 aux5620 = true := by decide +kernel
theorem schedule5620 : ready row5620 = true := (rowQuick_ok quick5620).1
theorem fees5620 : scanFees sums 5620 3 raw5620 aux5620 = true := (rowQuick_ok quick5620).2
theorem rowOK5620 : Valid 5620 row5620 := valid alignment checked5620 schedule5620 fees5620
def raw5621 : ℕ := 0xffffffffef7ee75082b4d1ba648bd1b50000000000000469b80f39cb85d1dbe80000000000000000000000000060f662ffffffffef7ee75082b4d1ba648bd1b500000000000003c9c87ffa0b3875d348000000000424d974000000000028522effffffffef7ee75082b4d1ba648bd1b5000000000000009e92012893583aa0fe000000000aba95000000000000000000
theorem checked5621 : Label.scan 3 raw5621 = true := by decide +kernel
def aux5621 : ℕ := 0x2ee344c000000003aae010a9ee4ba2d2a400000001098272da8b2ac055eb0000000042609cb6a2ca
def row5621 := decode 3 raw5621 aux5621
theorem quick5621 : rowQuick 5621 2 raw5621 aux5621 = true := by decide +kernel
theorem schedule5621 : ready row5621 = true := (rowQuick_ok quick5621).1
theorem fees5621 : scanFees sums 5621 3 raw5621 aux5621 = true := (rowQuick_ok quick5621).2
theorem rowOK5621 : Valid 5621 row5621 := valid alignment checked5621 schedule5621 fees5621
def raw5622 : ℕ := 0xffffffffef7ee74dea917dc9f997e36b00000000000004654b80ba2f52f8fd4a000000000000000000000000006003fdffffffffef7ee74dea917dc9f997e36b00000000000003bff3453fa7e18759ae000000000424e420000000000027ed61ffffffffef7ee74dea917dc9f997e36b000000000000009d4a3afe2817495b58000000000aba95000000000000000000
theorem checked5622 : Label.scan 3 raw5622 = true := by decide +kernel
def aux5622 : ℕ := 0x2ee344d000000003a1be64570e0ba352a80000000106e9059764e2c075ec0000000041ba4165d938
def row5622 := decode 3 raw5622 aux5622
theorem quick5622 : rowQuick 5622 2 raw5622 aux5622 = true := by decide +kernel
theorem schedule5622 : ready row5622 = true := (rowQuick_ok quick5622).1
theorem fees5622 : scanFees sums 5622 3 raw5622 aux5622 = true := (rowQuick_ok quick5622).2
theorem rowOK5622 : Valid 5622 row5622 := valid alignment checked5622 schedule5622 fees5622
def raw5623 : ℕ := 0xffffffffef7ee74a7b27a1d7d04613990000000000000461c4efc9d7b05f2def000000000000000000000000005f13bbffffffffef7ee74a7b27a1d7d046139900000000000003b4fd77156995c370b6000000000424eecd0000000000278979ffffffffef7ee74a7b27a1d7d0461399000000000000009b86527555d8545a48000000000aba95000000000000000000
theorem checked5623 : Label.scan 3 raw5623 = true := by decide +kernel
def aux5623 : ℕ := 0x2ee344e00000000398b1212c4b7ba3d2ac0000000104558471d91ec095ed000000004115611c7647
def row5623 := decode 3 raw5623 aux5623
theorem quick5623 : rowQuick 5623 2 raw5623 aux5623 = true := by decide +kernel
theorem schedule5623 : ready row5623 = true := (rowQuick_ok quick5623).1
theorem fees5623 : scanFees sums 5623 3 raw5623 aux5623 = true := (rowQuick_ok quick5623).2
theorem rowOK5623 : Valid 5623 row5623 := valid alignment checked5623 schedule5623 fees5623
def raw5624 : ℕ := 0xffffffffef7ee745972a40ff984e611e000000000000045fc189df316cc4d54f000000000000000000000000005e2596ffffffffef7ee745972a40ff984e611e00000000000003a33843722862c232780000000004347d99000000000026af20ffffffffef7ee745972a40ff984e611e0000000000000098eb98304d22dadb1f000000000aba95000000000000000000
theorem checked5624 : Label.scan 3 raw5624 = true := by decide +kernel
def aux5624 : ℕ := 0x2ee344f000000003a4e477d5aa2ba352b400000000fc5df40c55e2c0b5ee000000003f177d031578
def row5624 := decode 3 raw5624 aux5624
theorem quick5624 : rowQuick 5624 2 raw5624 aux5624 = true := by decide +kernel
theorem schedule5624 : ready row5624 = true := (rowQuick_ok quick5624).1
theorem fees5624 : scanFees sums 5624 3 raw5624 aux5624 = true := (rowQuick_ok quick5624).2
theorem rowOK5624 : Valid 5624 row5624 := valid alignment checked5624 schedule5624 fees5624
def raw5625 : ℕ := 0xffffffffef7ee740fbd9c72093a5c542000000000000045d83ef18b308cafda5000000000000000000000000005d749cffffffffef7ee740fbd9c72093a5c5420000000000000398694cc187a7aae223000000000434882d0000000000264e22ffffffffef7ee740fbd9c72093a5c542000000000000009678e07b26e2f770b1000000000aba95000000000000000000
theorem checked5625 : Label.scan 3 raw5625 = true := by decide +kernel
def aux5625 : ℕ := 0x2ee34500000000039fac3baa4ddba3d2b800000000f9e39d07fe0ac0d5ef000000003e78e741ff82
def row5625 := decode 3 raw5625 aux5625
theorem quick5625 : rowQuick 5625 2 raw5625 aux5625 = true := by decide +kernel
theorem schedule5625 : ready row5625 = true := (rowQuick_ok quick5625).1
theorem fees5625 : scanFees sums 5625 3 raw5625 aux5625 = true := (rowQuick_ok quick5625).2
theorem rowOK5625 : Valid 5625 row5625 := valid alignment checked5625 schedule5625 fees5625
def raw5626 : ℕ := 0xffffffffef7ee73c22e434f06179e4d0000000000000045b92554775ddf700dd000000000000000000000000005c8a10ffffffffef7ee73c22e434f06179e4d0000000000000038dadbced35bf53c93700000000043492c0000000000025ee00ffffffffef7ee73c22e434f06179e4d00000000000000093e1194057031de71c000000000aba95000000000000000000
theorem checked5626 : Label.scan 3 raw5626 = true := by decide +kernel
def aux5626 : ℕ := 0x2ee3451000000003969d04d8b00ba452bc00000000f76ee9578002c0f5f0000000003ddbba55e000
def row5626 := decode 3 raw5626 aux5626
theorem quick5626 : rowQuick 5626 2 raw5626 aux5626 = true := by decide +kernel
theorem schedule5626 : ready row5626 = true := (rowQuick_ok quick5626).1
theorem fees5626 : scanFees sums 5626 3 raw5626 aux5626 = true := (rowQuick_ok quick5626).2
theorem rowOK5626 : Valid 5626 row5626 := valid alignment checked5626 schedule5626 fees5626
def raw5627 : ℕ := 0xffffffffef7ee737bd395fa4b361465b00000000000004593bac492daa0f61e5000000000000000000000000005ba195ffffffffef7ee737bd395fa4b361465b000000000000037cb07d8eb2bb0fe4200000000004443d390000000000251adfffffffffef7ee737bd395fa4b361465b000000000000009189f9a87bd202f0e2000000000aba95000000000000000000
theorem checked5627 : Label.scan 3 raw5627 = true := by decide +kernel
def aux5627 : ℕ := 0x2ee3452000000003a28eaa55722ba452c800000000efc855c3ac5ec115f1000000003bf21570eb17
def row5627 := decode 3 raw5627 aux5627
theorem quick5627 : rowQuick 5627 2 raw5627 aux5627 = true := by decide +kernel
theorem schedule5627 : ready row5627 = true := (rowQuick_ok quick5627).1
theorem fees5627 : scanFees sums 5627 3 raw5627 aux5627 = true := (rowQuick_ok quick5627).2
theorem rowOK5627 : Valid 5627 row5627 := valid alignment checked5627 schedule5627 fees5627
def raw5628 : ℕ := 0xffffffffef7ee733cfaed3a7e87d639b00000000000004567b00711015f541bc000000000000000000000000005abb27ffffffffef7ee733cfaed3a7e87d639b0000000000000372bc27afacabf8502300000000044447b4000000000024bd90ffffffffef7ee733cfaed3a7e87d639b000000000000008f768b340b1bbf90ad000000000aba95000000000000000000
theorem checked5628 : Label.scan 3 raw5628 = true := by decide +kernel
def aux5628 : ℕ := 0x2ee345300000000399735d9cbcbba4d2cc00000000ed6bd84c96c2c135f2000000003b5af61325b0
def row5628 := decode 3 raw5628 aux5628
theorem quick5628 : rowQuick 5628 2 raw5628 aux5628 = true := by decide +kernel
theorem schedule5628 : ready row5628 = true := (rowQuick_ok quick5628).1
theorem fees5628 : scanFees sums 5628 3 raw5628 aux5628 = true := (rowQuick_ok quick5628).2
theorem rowOK5628 : Valid 5628 row5628 := valid alignment checked5628 schedule5628 fees5628
def raw5629 : ℕ := 0xffffffffef7ee72fb86e96441a343d440000000000000453f209e68c6b99d9ff0000000000000000000000000059d6c2ffffffffef7ee72fb86e96441a343d44000000000000036887299a4810be361e000000000444522e0000000000246113ffffffffef7ee72fb86e96441a343d44000000000000008d49a92f527b12a73a000000000aba95000000000000000000
theorem checked5629 : Label.scan 3 raw5629 = true := by decide +kernel
def aux5629 : ℕ := 0x2ee3454000000003906c9f24cddba552d000000000eb14afa0879ac155f3000000003ac52be821e6
def row5629 := decode 3 raw5629 aux5629
theorem quick5629 : rowQuick 5629 2 raw5629 aux5629 = true := by decide +kernel
theorem schedule5629 : ready row5629 = true := (rowQuick_ok quick5629).1
theorem fees5629 : scanFees sums 5629 3 raw5629 aux5629 = true := (rowQuick_ok quick5629).2
theorem rowOK5629 : Valid 5629 row5629 := valid alignment checked5629 schedule5629 fees5629
def raw5630 : ℕ := 0xffffffffef7ee72bd16f59b43a16ee07000000000000045146b55c722a248b990000000000000000000000000058f461ffffffffef7ee72bd16f59b43a16ee07000000000000035eb8c79cad3c3b0fa30000000004445ca80000000000240568ffffffffef7ee72bd16f59b43a16ee07000000000000008b37382a24dc5709e4000000000aba95000000000000000000
theorem checked5630 : Label.scan 3 raw5630 = true := by decide +kernel
def aux5630 : ℕ := 0x2ee3455000000003877a1b093daba5d2d400000000e8c2db809bc2c175f4000000003a30b6e026f0
def row5630 := decode 3 raw5630 aux5630
theorem quick5630 : rowQuick 5630 2 raw5630 aux5630 = true := by decide +kernel
theorem schedule5630 : ready row5630 = true := (rowQuick_ok quick5630).1
theorem fees5630 : scanFees sums 5630 3 raw5630 aux5630 = true := (rowQuick_ok quick5630).2
theorem rowOK5630 : Valid 5630 row5630 := valid alignment checked5630 schedule5630 fees5630
def raw5631 : ℕ := 0xffffffffef7ee7285ee56eb996c9bad9000000000000044e34b085964f66964500000000000000000000000000581400ffffffffef7ee7285ee56eb996c9bad900000000000003553d7ac7ee6af786d80000000004446723000000000023aa8cffffffffef7ee7285ee56eb996c9bad9000000000000008966ca5f611f40ee7a000000000aba95000000000000000000
theorem checked5631 : Label.scan 3 raw5631 = true := by decide +kernel
def aux5631 : ℕ := 0x2ee34560000000037e9bc1a05b7ba652d800000000e676484cd6dec195f500000000399d921335b7
def row5631 := decode 3 raw5631 aux5631
theorem quick5631 : rowQuick 5631 2 raw5631 aux5631 = true := by decide +kernel
theorem schedule5631 : ready row5631 = true := (rowQuick_ok quick5631).1
theorem fees5631 : scanFees sums 5631 3 raw5631 aux5631 = true := (rowQuick_ok quick5631).2
theorem rowOK5631 : Valid 5631 row5631 := valid alignment checked5631 schedule5631 fees5631
def raw5632 : ℕ := 0xffffffffef7ee7255ee2c3f417aeed63000000000000044abdcc6fc73e7c0b650000000000000000000000000057359affffffffef7ee7255ee2c3f417aeed630000000000000345b2786613b81494ee0000000004542d14000000000022e23dffffffffef7ee7255ee2c3f417aeed630000000000000087d7836e0173dcecd9000000000aba95000000000000000000
theorem checked5632 : Label.scan 3 raw5632 = true := by decide +kernel
def aux5632 : ℕ := 0x2ee34570000000038a081507711ba5d2e000000000e2820541dc46c1b5f60000000037d06edf46cf
def row5632 := decode 3 raw5632 aux5632
theorem quick5632 : rowQuick 5632 2 raw5632 aux5632 = true := by decide +kernel
theorem schedule5632 : ready row5632 = true := (rowQuick_ok quick5632).1
theorem fees5632 : scanFees sums 5632 3 raw5632 aux5632 = true := (rowQuick_ok quick5632).2
theorem rowOK5632 : Valid 5632 row5632 := valid alignment checked5632 schedule5632 fees5632
def raw5633 : ℕ := 0xffffffffef7ee7223d5d76dd3ff790fd000000000000044775f472424a1587b80000000000000000000000000056592bffffffffef7ee7223d5d76dd3ff790fd000000000000033c7190b0ae8fa39b8600000000045437750000000000228a11ffffffffef7ee7223d5d76dd3ff790fd000000000000008633c10dbfd57c5b4d000000000aba95000000000000000000
theorem checked5633 : Label.scan 3 raw5633 = true := by decide +kernel
def aux5633 : ℕ := 0x2ee3458000000003811e56d0f39ba652e400000000e04795b43ce6c1d5f700000000374301ebc90f
def row5633 := decode 3 raw5633 aux5633
theorem quick5633 : rowQuick 5633 2 raw5633 aux5633 = true := by decide +kernel
theorem schedule5633 : ready row5633 = true := (rowQuick_ok quick5633).1
theorem fees5633 : scanFees sums 5633 3 raw5633 aux5633 = true := (rowQuick_ok quick5633).2
theorem rowOK5633 : Valid 5633 row5633 := valid alignment checked5633 schedule5633 fees5633
def raw5634 : ℕ := 0xffffffffef7ee71f3f8fc07266ab9e98000000000000044417d3256085b806bf00000000000000000000000000557eafffffffffef7ee71f3f8fc07266ab9e980000000000000333654bb9822d78b90900000000045441d600000000002232acffffffffef7ee71f3f8fc07266ab9e980000000000000084a3a623f735b264ca000000000aba95000000000000000000
theorem checked5634 : Label.scan 3 raw5634 = true := by decide +kernel
def aux5634 : ℕ := 0x2ee34590000000037848b8a9361ba6d2e800000000de122e2a4d86c1f5f80000000036b6d524850e
def row5634 := decode 3 raw5634 aux5634
theorem quick5634 : rowQuick 5634 2 raw5634 aux5634 = true := by decide +kernel
theorem schedule5634 : ready row5634 = true := (rowQuick_ok quick5634).1
theorem fees5634 : scanFees sums 5634 3 raw5634 aux5634 = true := (rowQuick_ok quick5634).2
theorem rowOK5634 : Valid 5634 row5634 := valid alignment checked5634 schedule5634 fees5634
def raw5635 : ℕ := 0xffffffffef7ee71c96a4f675704be2ea00000000000004407220cfa95f47f83e0000000000000000000000000054a621ffffffffef7ee71c96a4f675704be2ea000000000000032ab018408662d705410000000004544c37000000000021dc0dffffffffef7ee71c96a4f675704be2ea000000000000008343e07721c75e55be000000000aba95000000000000000000
theorem checked5635 : Label.scan 3 raw5635 = true := by decide +kernel
def aux5635 : ℕ := 0x2ee345a0000000036f86f5dd693ba752ec00000000dbe1bd775a4ec215f900000000362be6e9db8e
def row5635 := decode 3 raw5635 aux5635
theorem quick5635 : rowQuick 5635 2 raw5635 aux5635 = true := by decide +kernel
theorem schedule5635 : ready row5635 = true := (rowQuick_ok quick5635).1
theorem fees5635 : scanFees sums 5635 3 raw5635 aux5635 = true := (rowQuick_ok quick5635).2
theorem rowOK5635 : Valid 5635 row5635 := valid alignment checked5635 schedule5635 fees5635
def raw5636 : ℕ := 0xffffffffef7ee719d7422be166a9b41c000000000000043cf01b661ba70bfc160000000000000000000000000053cf7fffffffffef7ee719d7422be166a9b41c0000000000000321ce8746fbd280a54300000000045456980000000000218632ffffffffef7ee719d7422be166a9b41c0000000000000081d618e383885b2e26000000000aba95000000000000000000
theorem checked5636 : Label.scan 3 raw5636 = true := by decide +kernel
def aux5636 : ℕ := 0x2ee345b00000000366d90efd8eeba7d2f000000000d9b643bf63bac235fa0000000035a23402a814
def row5636 := decode 3 raw5636 aux5636
theorem quick5636 : rowQuick 5636 2 raw5636 aux5636 = true := by decide +kernel
theorem schedule5636 : ready row5636 = true := (rowQuick_ok quick5636).1
theorem fees5636 : scanFees sums 5636 3 raw5636 aux5636 = true := (rowQuick_ok quick5636).2
theorem rowOK5636 : Valid 5636 row5636 := valid alignment checked5636 schedule5636 fees5636
def raw5637 : ℕ := 0xffffffffef7ee7172eb0f85bcc8680710000000000000439645d4dc3b5fc92d30000000000000000000000000052fac2ffffffffef7ee7172eb0f85bcc86807100000000000003193b47e49782efedea00000000045460f8000000000021311affffffffef7ee7172eb0f85bcc868071000000000000008074ab16d01b346909000000000aba95000000000000000000
theorem checked5637 : Label.scan 3 raw5637 = true := by decide +kernel
def aux5637 : ℕ := 0x2ee345c0000000035e3e9be96b0ba852f400000000d78fa6fa5ac2c255fb000000003519bad7b434
def row5637 := decode 3 raw5637 aux5637
theorem quick5637 : rowQuick 5637 2 raw5637 aux5637 = true := by decide +kernel
theorem schedule5637 : ready row5637 = true := (rowQuick_ok quick5637).1
theorem fees5637 : scanFees sums 5637 3 raw5637 aux5637 = true := (rowQuick_ok quick5637).2
theorem rowOK5637 : Valid 5637 row5637 := valid alignment checked5637 schedule5637 fees5637
def raw5638 : ℕ := 0xffffffffef7ee7145470bcc700ee0d520000000000000436174cf1c2701b2a1c000000000000000000000000005227e9ffffffffef7ee7145470bcc700ee0d52000000000000030fc7ccfd630a1db2210000000004546b59000000000020dcc3ffffffffef7ee7145470bcc700ee0d52000000000000007ef54c21b0f6a680da000000000aba95000000000000000000
theorem checked5638 : Label.scan 3 raw5638 = true := by decide +kernel
def aux5638 : ℕ := 0x2ee345d00000000355b7b01008eba8d2f800000000d56dec04023ac275fc000000003492781f4f8e
def row5638 := decode 3 raw5638 aux5638
theorem quick5638 : rowQuick 5638 2 raw5638 aux5638 = true := by decide +kernel
theorem schedule5638 : ready row5638 = true := (rowQuick_ok quick5638).1
theorem fees5638 : scanFees sums 5638 3 raw5638 aux5638 = true := (rowQuick_ok quick5638).2
theorem rowOK5638 : Valid 5638 row5638 := valid alignment checked5638 schedule5638 fees5638
def raw5639 : ℕ := 0xffffffffef7ee70e398badf4bab99ae7000000000000043617c1eb40817b1380000000000000000000000000005156eeffffffffef7ee70e398badf4bab99ae700000000000002ff5b6d250de1eadafc0000000004644c8f0000000000202258ffffffffef7ee70e398badf4bab99ae7000000000000007b8e06880d619f6e5f000000000aba95000000000000000000
theorem checked5639 : Label.scan 3 raw5639 = true := by decide +kernel
def aux5639 : ℕ := 0x2ee345e000000003606666c39f3ba8530400000000d81999b0e7cec295fd0000000032e8ac59fa36
def row5639 := decode 3 raw5639 aux5639
theorem quick5639 : rowQuick 5639 2 raw5639 aux5639 = true := by decide +kernel
theorem schedule5639 : ready row5639 = true := (rowQuick_ok quick5639).1
theorem fees5639 : scanFees sums 5639 3 raw5639 aux5639 = true := (rowQuick_ok quick5639).2
theorem rowOK5639 : Valid 5639 row5639 := valid alignment checked5639 schedule5639 fees5639
def raw5640 : ℕ := 0xffffffffef7ee7083864e0ad3ca82da200000000000004360b3f6a45321d3713000000000000000000000000005087cdffffffffef7ee7083864e0ad3ca82da200000000000002f4fe1e35d9797bd1d500000000046456d600000000001fd083ffffffffef7ee7083864e0ad3ca82da200000000000000783388e48c8a96fe8e000000000aba95000000000000000000
theorem checked5640 : Label.scan 3 raw5640 = true := by decide +kernel
def aux5640 : ℕ := 0x2ee345f00000000357d51cd04f7ba8d30800000000d5f5473413dec2b5fe000000003266b5ee7be0
def row5640 := decode 3 raw5640 aux5640
theorem quick5640 : rowQuick 5640 2 raw5640 aux5640 = true := by decide +kernel
theorem schedule5640 : ready row5640 = true := (rowQuick_ok quick5640).1
theorem fees5640 : scanFees sums 5640 3 raw5640 aux5640 = true := (rowQuick_ok quick5640).2
theorem rowOK5640 : Valid 5640 row5640 := valid alignment checked5640 schedule5640 fees5640
def raw5641 : ℕ := 0xffffffffef7ee7022f1b3d921672a0a50000000000000436134eba7a82854494000000000000000000000000004fba83ffffffffef7ee7022f1b3d921672a0a500000000000002e4e06f4398a4f4220f000000000474514200000000001f1a9effffffffef7ee7022f1b3d921672a0a50000000000000074d20324960975d5b6000000000aba95000000000000000000
theorem checked5641 : Label.scan 3 raw5641 = true := by decide +kernel
def aux5641 : ℕ := 0x2ee3460000000003625ddb92b83ba8d31400000000d89776e4ae0ec2d5ff0000000030ca4d9046d1
def row5641 := decode 3 raw5641 aux5641
theorem quick5641 : rowQuick 5641 2 raw5641 aux5641 = true := by decide +kernel
theorem schedule5641 : ready row5641 = true := (rowQuick_ok quick5641).1
theorem fees5641 : scanFees sums 5641 3 raw5641 aux5641 = true := (rowQuick_ok quick5641).2
theorem rowOK5641 : Valid 5641 row5641 := valid alignment checked5641 schedule5641 fees5641
def raw5642 : ℕ := 0xffffffffef7ee6fc174c80eb626e66aa000000000000043636b035f77e7faae1000000000000000000000000004eef0affffffffef7ee6fc174c80eb626e66aa00000000000002d4e05ab415e9a24a5e0000000004846a1c00000000001e6774ffffffffef7ee6fc174c80eb626e66aa000000000000007165aec41f4b49a871000000000aba95000000000000000000
theorem checked5642 : Label.scan 3 raw5642 = true := by decide +kernel
def aux5642 : ℕ := 0x2ee34610000000036ce17b2bc1aba8531c00000000db385ecaf06ac2f600000000002f36e8a14ad4
def row5642 := decode 3 raw5642 aux5642
theorem quick5642 : rowQuick 5642 2 raw5642 aux5642 = true := by decide +kernel
theorem schedule5642 : ready row5642 = true := (rowQuick_ok quick5642).1
theorem fees5642 : scanFees sums 5642 3 raw5642 aux5642 = true := (rowQuick_ok quick5642).2
theorem rowOK5642 : Valid 5642 row5642 := valid alignment checked5642 schedule5642 fees5642
def raw5643 : ℕ := 0xffffffffef7ee6f65f3bc446230a7da4000000000000043606ca4aab84257196000000000000000000000000004e2561ffffffffef7ee6f65f3bc446230a7da400000000000002c5487117231d8f942c0000000004949ed000000000001db6fcffffffffef7ee6f65f3bc446230a7da4000000000000006e2f51f56f8616865d000000000aba95000000000000000000
theorem checked5643 : Label.scan 3 raw5643 = true := by decide +kernel
def aux5643 : ℕ := 0x2ee3462000000003775dc780204ba8532800000000ddd771e00812c31601000000002dac7b751dd0
def row5643 := decode 3 raw5643 aux5643
theorem quick5643 : rowQuick 5643 2 raw5643 aux5643 = true := by decide +kernel
theorem schedule5643 : ready row5643 = true := (rowQuick_ok quick5643).1
theorem fees5643 : scanFees sums 5643 3 raw5643 aux5643 = true := (rowQuick_ok quick5643).2
theorem rowOK5643 : Valid 5643 row5643 := valid alignment checked5643 schedule5643 fees5643
def raw5644 : ℕ := 0xffffffffef7ee6f107b442981067a502000000000000043582b732f1562ec59c000000000000000000000000004d8e6affffffffef7ee6f107b442981067a50200000000000002b60a06a3fd5c17c55c0000000004a4ef5f00000000001d092effffffffef7ee6f107b442981067a502000000000000006b2f9b3a45a018546c000000000aba95000000000000000000
theorem checked5644 : Label.scan 3 raw5644 = true := by decide +kernel
def aux5644 : ℕ := 0x2ee3463000000003855ea351d51ba7d33400000000e157a8d47546c33602000000002c2ae77cdafc
def row5644 := decode 3 raw5644 aux5644
theorem quick5644 : rowQuick 5644 2 raw5644 aux5644 = true := by decide +kernel
theorem schedule5644 : ready row5644 = true := (rowQuick_ok quick5644).1
theorem fees5644 : scanFees sums 5644 3 raw5644 aux5644 = true := (rowQuick_ok quick5644).2
theorem rowOK5644 : Valid 5644 row5644 := valid alignment checked5644 schedule5644 fees5644
def raw5645 : ℕ := 0xffffffffef7ee6ebefb5d4e97213b4370000000000000434cb61ca7004fb57e3000000000000000000000000004cc7d4ffffffffef7ee6ebefb5d4e97213b43700000000000002acbcb45b25d25af3cf0000000004a4f93d00000000001cbed5ffffffffef7ee6ebefb5d4e97213b4370000000000000068534eac37c6d0deda000000000aba95000000000000000000
theorem checked5645 : Label.scan 3 raw5645 = true := by decide +kernel
def aux5645 : ℕ := 0x2ee34640000000037c620e38af1ba8533800000000df18838e2bc6c35603000000002bb988ba54d0
def row5645 := decode 3 raw5645 aux5645
theorem quick5645 : rowQuick 5645 2 raw5645 aux5645 = true := by decide +kernel
theorem schedule5645 : ready row5645 = true := (rowQuick_ok quick5645).1
theorem fees5645 : scanFees sums 5645 3 raw5645 aux5645 = true := (rowQuick_ok quick5645).2
theorem rowOK5645 : Valid 5645 row5645 := valid alignment checked5645 schedule5645 fees5645
def raw5646 : ℕ := 0xffffffffef7ee6e6c3ab337eac3964d900000000000004343443038d404eab43000000000000000000000000004c0302ffffffffef7ee6e6c3ab337eac3964d9000000000000029dd3ac05309acd94c10000000004b5658b00000000001c154affffffffef7ee6e6c3ab337eac3964d90000000000000065693c1cc64e450539000000000aba95000000000000000000
theorem checked5646 : Label.scan 3 raw5646 = true := by decide +kernel
def aux5646 : ℕ := 0x2ee346500000000386b3d79eababa7d34000000000e1acf5e7aaeac37604000000002a4456cc1435
def row5646 := decode 3 raw5646 aux5646
theorem quick5646 : rowQuick 5646 2 raw5646 aux5646 = true := by decide +kernel
theorem schedule5646 : ready row5646 = true := (rowQuick_ok quick5646).1
theorem fees5646 : scanFees sums 5646 3 raw5646 aux5646 = true := (rowQuick_ok quick5646).2
theorem rowOK5646 : Valid 5646 row5646 := valid alignment checked5646 schedule5646 fees5646
def raw5647 : ℕ := 0xffffffffef7ee6e1df59b4568f9e556e00000000000004336177fd891a1ea197000000000000000000000000004b3ff0ffffffffef7ee6e1df59b4568f9e556e000000000000028f4d6629cfab5380f90000000004c5edb300000000001b6e52ffffffffef7ee6e1df59b4568f9e556e0000000000000062a79148e6b980b6a1000000000aba95000000000000000000
theorem checked5647 : Label.scan 3 raw5647 = true := by decide +kernel
def aux5647 : ℕ := 0x2ee346600000000390fcb4535dfba7534c00000000e43f2d14d77ec396050000000028d7ab57eb2b
def row5647 := decode 3 raw5647 aux5647
theorem quick5647 : rowQuick 5647 2 raw5647 aux5647 = true := by decide +kernel
theorem schedule5647 : ready row5647 = true := (rowQuick_ok quick5647).1
theorem fees5647 : scanFees sums 5647 3 raw5647 aux5647 = true := (rowQuick_ok quick5647).2
theorem rowOK5647 : Valid 5647 row5647 := valid alignment checked5647 schedule5647 fees5647
def raw5648 : ℕ := 0xffffffffef7ee6dd6461f9284cd4bedc00000000000004323147ab76756f29b7000000000000000000000000004a7e9bffffffffef7ee6dd6461f9284cd4bedc000000000000028126c99c707da5c6c80000000004d691b200000000001ac9e7ffffffffef7ee6dd6461f9284cd4bedc0000000000000060225da8695d4f9afd000000000aba95000000000000000000
theorem checked5648 : Label.scan 3 raw5648 = true := by decide +kernel
def aux5648 : ℕ := 0x2ee34670000000039b3c13f664aba7535800000000e6cf04fd992ac3b6060000000027736b50ce59
def row5648 := decode 3 raw5648 aux5648
theorem quick5648 : rowQuick 5648 2 raw5648 aux5648 = true := by decide +kernel
theorem schedule5648 : ready row5648 = true := (rowQuick_ok quick5648).1
theorem fees5648 : scanFees sums 5648 3 raw5648 aux5648 = true := (rowQuick_ok quick5648).2
theorem rowOK5648 : Valid 5648 row5648 := valid alignment checked5648 schedule5648 fees5648
def raw5649 : ℕ := 0xffffffffef7ee6d90363123c584ced4c0000000000000430f2f65746b97a6fd80000000000000000000000000049befeffffffffef7ee6d90363123c584ced4c000000000000027898064662993adf920000000004d69b4100000000001a84ffffffffffef7ee6d90363123c584ced4c000000000000005daad6083d073b09c0000000000aba95000000000000000000
theorem checked5649 : Label.scan 3 raw5649 = true := by decide +kernel
def aux5649 : ℕ := 0x2ee346800000000391fc6d147b0ba7d35c00000000e47f1b451ec2c3d60700000000270db2109051
def row5649 := decode 3 raw5649 aux5649
theorem quick5649 : rowQuick 5649 2 raw5649 aux5649 = true := by decide +kernel
theorem schedule5649 : ready row5649 = true := (rowQuick_ok quick5649).1
theorem fees5649 : scanFees sums 5649 3 raw5649 aux5649 = true := (rowQuick_ok quick5649).2
theorem rowOK5649 : Valid 5649 row5649 := valid alignment checked5649 schedule5649 fees5649
#print axioms rowOK5600
#print axioms rowOK5649
end ContactsV3.Hats.Fast

end

section


/- AI-assisted. Each cut and penalty is checked against the original labels. -/
namespace ContactsV3.Hats.Fast
set_option maxHeartbeats 20000000
set_option maxRecDepth 32768
def raw5650 : ℕ := 0xffffffffef7ee6d49418cf8385f44e4f000000000000042fceb1a8c8e71c628000000000000000000000000000490116ffffffffef7ee6d49418cf8385f44e4f000000000000026ab70297454498d0990000000004e75afd000000000019e4a4ffffffffef7ee6d49418cf8385f44e4f000000000000005b2924457ec77203f4000000000aba95000000000000000000
theorem checked5650 : Label.scan 3 raw5650 = true := by decide +kernel
def aux5650 : ℕ := 0x2ee34690000000039c14c5b4c2bba7536800000000e705316d30aec3f6080000000025b52151b57b
def row5650 := decode 3 raw5650 aux5650
theorem quick5650 : rowQuick 5650 2 raw5650 aux5650 = true := by decide +kernel
theorem schedule5650 : ready row5650 = true := (rowQuick_ok quick5650).1
theorem fees5650 : scanFees sums 5650 3 raw5650 aux5650 = true := (rowQuick_ok quick5650).2
theorem rowOK5650 : Valid 5650 row5650 := valid alignment checked5650 schedule5650 fees5650
def raw5651 : ℕ := 0xffffffffef7ee6d08a994be4d7bba812000000000000042e504a169d122a29f3000000000000000000000000004844e0ffffffffef7ee6d08a994be4d7bba812000000000000025d322f766df3c49b5c0000000004f8369100000000001946bfffffffffef7ee6d08a994be4d7bba8120000000000000058e2362e227fd62674000000000aba95000000000000000000
theorem checked5651 : Label.scan 3 raw5651 = true := by decide +kernel
def aux5651 : ℕ := 0x2ee346a000000003a622e0c39adba6d37000000000e988b830e6b6c41609000000002464aaab73b5
def row5651 := decode 3 raw5651 aux5651
theorem quick5651 : rowQuick 5651 2 raw5651 aux5651 = true := by decide +kernel
theorem schedule5651 : ready row5651 = true := (rowQuick_ok quick5651).1
theorem fees5651 : scanFees sums 5651 3 raw5651 aux5651 = true := (rowQuick_ok quick5651).2
theorem rowOK5651 : Valid 5651 row5651 := valid alignment checked5651 schedule5651 fees5651
def raw5652 : ℕ := 0xffffffffef7ee6cca6a25c7496f7fe63000000000000042cb7e80d0fc30422c200000000000000000000000000478a57ffffffffef7ee6cca6a25c7496f7fe63000000000000025537267276538d7d060000000004f83fe90000000000190582ffffffffef7ee6cca6a25c7496f7fe630000000000000056b00d818ad8016849000000000aba95000000000000000000
theorem checked5652 : Label.scan 3 raw5652 = true := by decide +kernel
def aux5652 : ℕ := 0x2ee346b0000000039cbe7d7d438ba7537400000000e72f9f5f50e2c4360a00000000240681e5ea2c
def row5652 := decode 3 raw5652 aux5652
theorem quick5652 : rowQuick 5652 2 raw5652 aux5652 = true := by decide +kernel
theorem schedule5652 : ready row5652 = true := (rowQuick_ok quick5652).1
theorem fees5652 : scanFees sums 5652 3 raw5652 aux5652 = true := (rowQuick_ok quick5652).2
theorem rowOK5652 : Valid 5652 row5652 := valid alignment checked5652 schedule5652 fees5652
def raw5653 : ℕ := 0xffffffffef7ee6c8a6a5bf05490c7c90000000000000042b47021d030a1c9de40000000000000000000000000046d178ffffffffef7ee6c8a6a5bf05490c7c900000000000000247f6d2559660bca5c800000000050937380000000000186b8affffffffef7ee6c8a6a5bf05490c7c9000000000000000546bb2414c3307ca54000000000aba95000000000000000000
theorem checked5653 : Label.scan 3 raw5653 = true := by decide +kernel
def aux5653 : ℕ := 0x2ee346c000000003a6a4f5a9b84ba6d38000000000e9a93d6a6e12c4560b0000000022c13fa3c974
def row5653 := decode 3 raw5653 aux5653
theorem quick5653 : rowQuick 5653 2 raw5653 aux5653 = true := by decide +kernel
theorem schedule5653 : ready row5653 = true := (rowQuick_ok quick5653).1
theorem fees5653 : scanFees sums 5653 3 raw5653 aux5653 = true := (rowQuick_ok quick5653).2
theorem rowOK5653 : Valid 5653 row5653 := valid alignment checked5653 schedule5653 fees5653
def raw5654 : ℕ := 0xffffffffef7ee6c5092c9978b7f000e00000000000000421ecf4a3617c2e10d600000000000000000000000000461a3fffffffffef7ee6c5092c9978b7f000e00000000000000240629afce3f38a599600000000050940750000000000182c5cffffffffef7ee6c5092c9978b7f000e00000000000000052608ca0248504ab0f000000000aba95000000000000000000
theorem checked5654 : Label.scan 3 raw5654 = true := by decide +kernel
def aux5654 : ℕ := 0x2ee346d0000000039d3971c5e30ba7538400000000e74e5c7178c2c4760c0000000022671cd2917d
def row5654 := decode 3 raw5654 aux5654
theorem quick5654 : rowQuick 5654 2 raw5654 aux5654 = true := by decide +kernel
theorem schedule5654 : ready row5654 = true := (rowQuick_ok quick5654).1
theorem fees5654 : scanFees sums 5654 3 raw5654 aux5654 = true := (rowQuick_ok quick5654).2
theorem rowOK5654 : Valid 5654 row5654 := valid alignment checked5654 schedule5654 fees5654
def raw5655 : ℕ := 0xffffffffef7ee6c0fa5a5bd9973b18a500000000000004155b6d06251ab72161000000000000000000000000004564a9ffffffffef7ee6c0fa5a5bd9973b18a5000000000000023367a554c64556cb3300000000051a537f000000000017963cffffffffef7ee6c0fa5a5bd9973b18a50000000000000050104b41bc6ee413f3000000000aba95000000000000000000
theorem checked5655 : Label.scan 3 raw5655 = true := by decide +kernel
def aux5655 : ℕ := 0x2ee346e000000003a6f822e2fc5ba6d39000000000e9be08b8bf16c4960d00000000212cc6a1fc0f
def row5655 := decode 3 raw5655 aux5655
theorem quick5655 : rowQuick 5655 2 raw5655 aux5655 = true := by decide +kernel
theorem schedule5655 : ready row5655 = true := (rowQuick_ok quick5655).1
theorem fees5655 : scanFees sums 5655 3 raw5655 aux5655 = true := (rowQuick_ok quick5655).2
theorem rowOK5655 : Valid 5655 row5655 := valid alignment checked5655 schedule5655 fees5655
def raw5656 : ℕ := 0xffffffffef7ee6bdfca60f4b7fd9fc960000000000000412c0572852d224a3c700000000000000000000000000461a3fffffffffef7ee6bdfca60f4b7fd9fc96000000000000022f399c892be192dbc500000000052b825e0000000000177b8cffffffffef7ee6bdfca60f4b7fd9fc96000000000000004e61e7c7a848c9f15c000000000aba95000000000000000000
theorem checked5656 : Label.scan 3 raw5656 = true := by decide +kernel
def aux5656 : ℕ := 0x2ee346f000000003c4179318aefba6d39c00000000f105e4c62bbec4b60e0000000020a25d3001a6
def row5656 := decode 3 raw5656 aux5656
theorem quick5656 : rowQuick 5656 2 raw5656 aux5656 = true := by decide +kernel
theorem schedule5656 : ready row5656 = true := (rowQuick_ok quick5656).1
theorem fees5656 : scanFees sums 5656 3 raw5656 aux5656 = true := (rowQuick_ok quick5656).2
theorem rowOK5656 : Valid 5656 row5656 := valid alignment checked5656 schedule5656 fees5656
def raw5657 : ℕ := 0xffffffffef7ee6bacba95ffb68f602a3000000000000040684858d80da48af7e000000000000000000000000004564a9ffffffffef7ee6bacba95ffb68f602a30000000000000222d91fb862362b674700000000053ccd12000000000016e736ffffffffef7ee6bacba95ffb68f602a3000000000000004c938a8fb6b8e6dff2000000000aba95000000000000000000
theorem checked5657 : Label.scan 3 raw5657 = true := by decide +kernel
def aux5657 : ℕ := 0x2ee3470000000003cdf78eb7a46ba653a800000000f37de3ade91ac4d60f000000001f713598fb8d
def row5657 := decode 3 raw5657 aux5657
theorem quick5657 : rowQuick 5657 2 raw5657 aux5657 = true := by decide +kernel
theorem schedule5657 : ready row5657 = true := (rowQuick_ok quick5657).1
theorem fees5657 : scanFees sums 5657 3 raw5657 aux5657 = true := (rowQuick_ok quick5657).2
theorem rowOK5657 : Valid 5657 row5657 := valid alignment checked5657 schedule5657 fees5657
def raw5658 : ℕ := 0xffffffffef7ee6b7f998d3e4aaf3fda000000000000003fa951f4d031003ef250000000000000000000000000044b0b1ffffffffef7ee6b7f998d3e4aaf3fda0000000000000021c0ccb08a7816a417000000000053cd5fb000000000016abd0ffffffffef7ee6b7f998d3e4aaf3fda0000000000000004afcdbfb7fa17e4a26000000000aba95000000000000000000
theorem checked5658 : Label.scan 3 raw5658 = true := by decide +kernel
def aux5658 : ℕ := 0x2ee3471000000003c42003a7f67ba6d3ac00000000f10800e9fd9ec4f610000000001f1f77cc62c4
def row5658 := decode 3 raw5658 aux5658
theorem quick5658 : rowQuick 5658 2 raw5658 aux5658 = true := by decide +kernel
theorem schedule5658 : ready row5658 = true := (rowQuick_ok quick5658).1
theorem fees5658 : scanFees sums 5658 3 raw5658 aux5658 = true := (rowQuick_ok quick5658).2
theorem rowOK5658 : Valid 5658 row5658 := valid alignment checked5658 schedule5658 fees5658
def raw5659 : ℕ := 0xffffffffef7ee6b5701483de22bcea7400000000000003eefa464181618110430000000000000000000000000043fe57ffffffffef7ee6b5701483de22bcea7400000000000002156fa1330d5a56ac8700000000053cdee400000000001670f3ffffffffef7ee6b5701483de22bcea74000000000000004990a5eb7c1fb75f54000000000aba95000000000000000000
theorem checked5659 : Label.scan 3 raw5659 = true := by decide +kernel
def aux5659 : ℕ := 0x2ee3472000000003ba5f027a944ba753b000000000ee97c09ea512c51611000000001ece771a0725
def row5659 := decode 3 raw5659 aux5659
theorem quick5659 : rowQuick 5659 2 raw5659 aux5659 = true := by decide +kernel
theorem schedule5659 : ready row5659 = true := (rowQuick_ok quick5659).1
theorem fees5659 : scanFees sums 5659 3 raw5659 aux5659 = true := (rowQuick_ok quick5659).2
theorem rowOK5659 : Valid 5659 row5659 := valid alignment checked5659 schedule5659 fees5659
def raw5660 : ℕ := 0xffffffffef7ee6b30f5420780fb0af2000000000000003e3294cf18e52ade66300000000000000000000000000434d93ffffffffef7ee6b30f5420780fb0af200000000000000209d6f9d4a67ebd842100000000054e4534000000000015e1bcffffffffef7ee6b30f5420780fb0af2000000000000000483bf7abac08103dbd000000000aba95000000000000000000
theorem checked5660 : Label.scan 3 raw5660 = true := by decide +kernel
def aux5660 : ℕ := 0x2ee3473000000003c3f957336abba6d3bc00000000f0fe55ccdaaec53612000000001daaae5a3974
def row5660 := decode 3 raw5660 aux5660
theorem quick5660 : rowQuick 5660 2 raw5660 aux5660 = true := by decide +kernel
theorem schedule5660 : ready row5660 = true := (rowQuick_ok quick5660).1
theorem fees5660 : scanFees sums 5660 3 raw5660 aux5660 = true := (rowQuick_ok quick5660).2
theorem rowOK5660 : Valid 5660 row5660 := valid alignment checked5660 schedule5660 fees5660
def raw5661 : ℕ := 0xffffffffef7ee6b09731173bc0f56dfb00000000000003d7b81435fb968bf61100000000000000000000000000429e65ffffffffef7ee6b09731173bc0f56dfb00000000000002036940a095f4ea19c200000000054e4e00000000000015a8c7ffffffffef7ee6b09731173bc0f56dfb0000000000000046d848a4e818f051ac000000000aba95000000000000000000
theorem checked5661 : Label.scan 3 raw5661 = true := by decide +kernel
def aux5661 : ℕ := 0x2ee3474000000003ba327be8900ba753c000000000ee8c9efa2402c55613000000001d5d4630cc40
def row5661 := decode 3 raw5661 aux5661
theorem quick5661 : rowQuick 5661 2 raw5661 aux5661 = true := by decide +kernel
theorem schedule5661 : ready row5661 = true := (rowQuick_ok quick5661).1
theorem fees5661 : scanFees sums 5661 3 raw5661 aux5661 = true := (rowQuick_ok quick5661).2
theorem rowOK5661 : Valid 5661 row5661 := valid alignment checked5661 schedule5661 fees5661
def raw5662 : ℕ := 0xffffffffef7ee6ae63c1534775bd417f00000000000003cd7e09ed17d4b14af800000000000000000000000000421a5cffffffffef7ee6ae63c1534775bd417f00000000000001fd3c7728b9be3c077a00000000054e56cd0000000000157055ffffffffef7ee6ae63c1534775bd417f00000000000000459d0fbd234fbb2e86000000000aba95000000000000000000
theorem checked5662 : Label.scan 3 raw5662 = true := by decide +kernel
def aux5662 : ℕ := 0x2ee3475000000003b3f45812067ba7d3c400000000ecfd1604819ec57614000000001d1090957dbc
def row5662 := decode 3 raw5662 aux5662
theorem quick5662 : rowQuick 5662 2 raw5662 aux5662 = true := by decide +kernel
theorem schedule5662 : ready row5662 = true := (rowQuick_ok quick5662).1
theorem fees5662 : scanFees sums 5662 3 raw5662 aux5662 = true := (rowQuick_ok quick5662).2
theorem rowOK5662 : Valid 5662 row5662 := valid alignment checked5662 schedule5662 fees5662
def raw5663 : ℕ := 0xffffffffef7ee6ac449c124a4640cb8600000000000003c26cef2a3441c1dabd00000000000000000000000000416ddfffffffffef7ee6ac449c124a4640cb8600000000000001f2223ca455db6f4eb800000000055fd8b8000000000014e615ffffffffef7ee6ac449c124a4640cb8600000000000000446d3c6fe3afffe25f000000000aba95000000000000000000
theorem checked5663 : Label.scan 3 raw5663 = true := by decide +kernel
def aux5663 : ℕ := 0x2ee3476000000003bd4c222824cba753cc00000000ef53088a0932c59615000000001bf9aace887a
def row5663 := decode 3 raw5663 aux5663
theorem quick5663 : rowQuick 5663 2 raw5663 aux5663 = true := by decide +kernel
theorem schedule5663 : ready row5663 = true := (rowQuick_ok quick5663).1
theorem fees5663 : scanFees sums 5663 3 raw5663 aux5663 = true := (rowQuick_ok quick5663).2
theorem rowOK5663 : Valid 5663 row5663 := valid alignment checked5663 schedule5663 fees5663
def raw5664 : ℕ := 0xffffffffef7ee6aa68647337cdfd901100000000000003b7a24e894fd62908880000000000000000000000000040c2eeffffffffef7ee6aa68647337cdfd901100000000000001ec4e59646bcef69f3c00000000055fe168000000000014af7bffffffffef7ee6aa68647337cdfd90110000000000000043650d41c6168ccae4000000000aba95000000000000000000
theorem checked5664 : Label.scan 3 raw5664 = true := by decide +kernel
def aux5664 : ℕ := 0x2ee3477000000003b38d16b3e6eba7d3d000000000ece345acf9bac5b616000000001bb066ce4c82
def row5664 := decode 3 raw5664 aux5664
theorem quick5664 : rowQuick 5664 2 raw5664 aux5664 = true := by decide +kernel
theorem schedule5664 : ready row5664 = true := (rowQuick_ok quick5664).1
theorem fees5664 : scanFees sums 5664 3 raw5664 aux5664 = true := (rowQuick_ok quick5664).2
theorem rowOK5664 : Valid 5664 row5664 := valid alignment checked5664 schedule5664 fees5664
def raw5665 : ℕ := 0xffffffffef7ee6a8886a8bc4571a2c7a00000000000003ac866533f28767cd7a00000000000000000000000000401986ffffffffef7ee6a8886a8bc4571a2c7a00000000000001e66e87b73fb0817f2400000000055fea19000000000014795fffffffffef7ee6a8886a8bc4571a2c7a000000000000004259df880128b03b7e000000000aba95000000000000000000
theorem checked5665 : Label.scan 3 raw5665 = true := by decide +kernel
def aux5665 : ℕ := 0x2ee3478000000003a9e4587d274ba853d400000000ea79161f49d2c5d617000000001b67cc5e26af
def row5665 := decode 3 raw5665 aux5665
theorem quick5665 : rowQuick 5665 2 raw5665 aux5665 = true := by decide +kernel
theorem schedule5665 : ready row5665 = true := (rowQuick_ok quick5665).1
theorem fees5665 : scanFees sums 5665 3 raw5665 aux5665 = true := (rowQuick_ok quick5665).2
theorem rowOK5665 : Valid 5665 row5665 := valid alignment checked5665 schedule5665 fees5665
def raw5666 : ℕ := 0xffffffffef7ee6a6afb564d016b620a600000000000003a1983166c4374962d6000000000000000000000000003f71a1ffffffffef7ee6a6afb564d016b620a600000000000001e0b28d9d249666598400000000055ff2c900000000001443beffffffffef7ee6a6afb564d016b620a60000000000000041525fc112417590d5000000000aba95000000000000000000
theorem checked5666 : Label.scan 3 raw5666 = true := by decide +kernel
def aux5666 : ℕ := 0x2ee3479000000003a051a61274fba8d3d800000000e81469849d3ec5f618000000001b1fd7813275
def row5666 := decode 3 raw5666 aux5666
theorem quick5666 : rowQuick 5666 2 raw5666 aux5666 = true := by decide +kernel
theorem schedule5666 : ready row5666 = true := (rowQuick_ok quick5666).1
theorem fees5666 : scanFees sums 5666 3 raw5666 aux5666 = true := (rowQuick_ok quick5666).2
theorem rowOK5666 : Valid 5666 row5666 := valid alignment checked5666 schedule5666 fees5666
def raw5667 : ℕ := 0xffffffffef7ee6a49bcd4598ccb009aa0000000000000396dfe0e995b9d111f0000000000000000000000000003ecb3effffffffef7ee6a49bcd4598ccb009aa00000000000001dac9ef8fb6ed819e0a00000000055ffb7a0000000000140e99ffffffffef7ee6a49bcd4598ccb009aa0000000000000040263793fb234459ba000000000aba95000000000000000000
theorem checked5667 : Label.scan 3 raw5667 = true := by decide +kernel
def aux5667 : ℕ := 0x2ee347a00000000396d4d63ab69ba953dc00000000e5b5358eada6c61619000000001ad88980c546
def row5667 := decode 3 raw5667 aux5667
theorem quick5667 : rowQuick 5667 2 raw5667 aux5667 = true := by decide +kernel
theorem schedule5667 : ready row5667 = true := (rowQuick_ok quick5667).1
theorem fees5667 : scanFees sums 5667 3 raw5667 aux5667 = true := (rowQuick_ok quick5667).2
theorem rowOK5667 : Valid 5667 row5667 := valid alignment checked5667 schedule5667 fees5667
def raw5668 : ℕ := 0xffffffffef7ee6a2c3a0219532973bbe000000000000038c84400bb94afb8ef2000000000000000000000000003e2659ffffffffef7ee6a2c3a0219532973bbe00000000000001d06c7b0171b3963f5b00000000057198c50000000000138bbfffffffffef7ee6a2c3a0219532973bbe000000000000003f1d8d4b2341a69e0c000000000aba95000000000000000000
theorem checked5668 : Label.scan 3 raw5668 = true := by decide +kernel
def aux5668 : ℕ := 0x2ee347b0000000039fb2b239a21ba8d3e800000000e7ecac8e6886c6361a0000000019d352b24e42
def row5668 := decode 3 raw5668 aux5668
theorem quick5668 : rowQuick 5668 2 raw5668 aux5668 = true := by decide +kernel
theorem schedule5668 : ready row5668 = true := (rowQuick_ok quick5668).1
theorem fees5668 : scanFees sums 5668 3 raw5668 aux5668 = true := (rowQuick_ok quick5668).2
theorem rowOK5668 : Valid 5668 row5668 := valid alignment checked5668 schedule5668 fees5668
def raw5669 : ℕ := 0xffffffffef7ee6a13c0b0e4571cf68020000000000000382512cdef61ad0d5b9000000000000000000000000003d82efffffffffef7ee6a13c0b0e4571cf680200000000000001cb1116baa02ae13233000000000571a159000000000013585affffffffef7ee6a13c0b0e4571cf6802000000000000003e4539b71d928c339e000000000aba95000000000000000000
theorem checked5669 : Label.scan 3 raw5669 = true := by decide +kernel
def aux5669 : ℕ := 0x2ee347c000000003963120d60b4ba953ec00000000e58c483582d2c6561b00000000198f4133042e
def row5669 := decode 3 raw5669 aux5669
theorem quick5669 : rowQuick 5669 2 raw5669 aux5669 = true := by decide +kernel
theorem schedule5669 : ready row5669 = true := (rowQuick_ok quick5669).1
theorem fees5669 : scanFees sums 5669 3 raw5669 aux5669 = true := (rowQuick_ok quick5669).2
theorem rowOK5669 : Valid 5669 row5669 := valid alignment checked5669 schedule5669 fees5669
def raw5670 : ℕ := 0xffffffffef7ee69fb0369a67ff9fb9fd0000000000000377d452888ca728280c000000000000000000000000003ce0fdffffffffef7ee69fb0369a67ff9fb9fd00000000000001c5a9be4411f4d7dda3000000000571a9ed000000000013256bffffffffef7ee69fb0369a67ff9fb9fd000000000000003d69b7a62a01e7461c000000000aba95000000000000000000
theorem checked5670 : Label.scan 3 raw5670 = true := by decide +kernel
def aux5670 : ℕ := 0x2ee347d0000000038cc563a020bba9d3f000000000e33158e8082ec6761c00000000194bcc773ffd
def row5670 := decode 3 raw5670 aux5670
theorem quick5670 : rowQuick 5670 2 raw5670 aux5670 = true := by decide +kernel
theorem schedule5670 : ready row5670 = true := (rowQuick_ok quick5670).1
theorem fees5670 : scanFees sums 5670 3 raw5670 aux5670 = true := (rowQuick_ok quick5670).2
theorem rowOK5670 : Valid 5670 row5670 := valid alignment checked5670 schedule5670 fees5670
def raw5671 : ℕ := 0xffffffffef7ee69e2792148f3248a320000000000000036dcd600a2f8f40bfa6000000000000000000000000003c407effffffffef7ee69e2792148f3248a32000000000000001c062e0d4f3d2118cb8000000000571b280000000000012f2f2ffffffffef7ee69e2792148f3248a320000000000000003c8f8da0991a71a4b2000000000aba95000000000000000000
theorem checked5671 : Label.scan 3 raw5671 = true := by decide +kernel
def aux5671 : ℕ := 0x2ee347e000000003836f0d78780baa53f400000000e0dbc35e1e02c6961d000000001908f480c740
def row5671 := decode 3 raw5671 aux5671
theorem quick5671 : rowQuick 5671 2 raw5671 aux5671 = true := by decide +kernel
theorem schedule5671 : ready row5671 = true := (rowQuick_ok quick5671).1
theorem fees5671 : scanFees sums 5671 3 raw5671 aux5671 = true := (rowQuick_ok quick5671).2
theorem rowOK5671 : Valid 5671 row5671 := valid alignment checked5671 schedule5671 fees5671
def raw5672 : ℕ := 0xffffffffef7ee69ce3fa5e68436f5dd10000000000000363ecc16d685fcf1955000000000000000000000000003ba172ffffffffef7ee69ce3fa5e68436f5dd100000000000001bb4757423963c27b74000000000571b8ef000000000012c0edffffffffef7ee69ce3fa5e68436f5dd1000000000000003bdeff84ab329940bc000000000aba95000000000000000000
theorem checked5672 : Label.scan 3 raw5672 = true := by decide +kernel
def aux5672 : ℕ := 0x2ee347f0000000037a2cecf8d0bbaad3f800000000de8b3b3e342ec6b61e0000000018c6c0ac9ef0
def row5672 := decode 3 raw5672 aux5672
theorem quick5672 : rowQuick 5672 2 raw5672 aux5672 = true := by decide +kernel
theorem schedule5672 : ready row5672 = true := (rowQuick_ok quick5672).1
theorem fees5672 : scanFees sums 5672 3 raw5672 aux5672 = true := (rowQuick_ok quick5672).2
theorem rowOK5672 : Valid 5672 row5672 := valid alignment checked5672 schedule5672 fees5672
def raw5673 : ℕ := 0xffffffffef7ee69ba5ff6bb20b368b510000000000000359d2b7a1f54c8443af000000000000000000000000003b03d2ffffffffef7ee69ba5ff6bb20b368b5100000000000001b636c75d13a20ea9e7000000000571c1830000000000128f5affffffffef7ee69ba5ff6bb20b368b51000000000000003b3164a827f99f3da1000000000aba95000000000000000000
theorem checked5673 : Label.scan 3 raw5673 = true := by decide +kernel
def aux5673 : ℕ := 0x2ee3480000000003710155e845abab53fc00000000dc40557a116ac6d61f0000000018851a21cb3d
def row5673 := decode 3 raw5673 aux5673
theorem quick5673 : rowQuick 5673 2 raw5673 aux5673 = true := by decide +kernel
theorem schedule5673 : ready row5673 = true := (rowQuick_ok quick5673).1
theorem fees5673 : scanFees sums 5673 3 raw5673 aux5673 = true := (rowQuick_ok quick5673).2
theorem rowOK5673 : Valid 5673 row5673 := valid alignment checked5673 schedule5673 fees5673
def raw5674 : ℕ := 0xffffffffef7ee69a0b99a29c85157145000000000000034fc174f9ae1905aab5000000000000000000000000003a679fffffffffef7ee69a0b99a29c8515714500000000000001b0f2ee4201c8689a74000000000571ca170000000000125e3affffffffef7ee69a0b99a29c85157145000000000000003a4aa9d2d0292124da000000000aba95000000000000000000
theorem checked5674 : Label.scan 3 raw5674 = true := by decide +kernel
def aux5674 : ℕ := 0x2ee348100000000367eae65e285babd40000000000d9fab9978a16c6f6200000000018440c5861b3
def row5674 := decode 3 raw5674 aux5674
theorem quick5674 : rowQuick 5674 2 raw5674 aux5674 = true := by decide +kernel
theorem schedule5674 : ready row5674 = true := (rowQuick_ok quick5674).1
theorem fees5674 : scanFees sums 5674 3 raw5674 aux5674 = true := (rowQuick_ok quick5674).2
theorem rowOK5674 : Valid 5674 row5674 := valid alignment checked5674 schedule5674 fees5674
def raw5675 : ℕ := 0xffffffffef7ee69838fadb6c1ff30af60000000000000345d52e6c7428d519d90000000000000000000000000039ccd2ffffffffef7ee69838fadb6c1ff30af600000000000001a73ec3a1800406e898000000000583828e000000000011e4d5ffffffffef7ee69838fadb6c1ff30af6000000000000003940c9ee57094a0456000000000aba95000000000000000000
theorem checked5675 : Label.scan 3 raw5675 = true := by decide +kernel
def aux5675 : ℕ := 0x2ee3482000000003702005a0a16bab540c00000000dc080168285ac7162100000000175467347837
def row5675 := decode 3 raw5675 aux5675
theorem quick5675 : rowQuick 5675 2 raw5675 aux5675 = true := by decide +kernel
theorem schedule5675 : ready row5675 = true := (rowQuick_ok quick5675).1
theorem fees5675 : scanFees sums 5675 3 raw5675 aux5675 = true := (rowQuick_ok quick5675).2
theorem rowOK5675 : Valid 5675 row5675 := valid alignment checked5675 schedule5675 fees5675
def raw5676 : ℕ := 0xffffffffef7ee6969ba9f44b3ac62d29000000000000033c413731b15c6c352a0000000000000000000000000039336bffffffffef7ee6969ba9f44b3ac62d2900000000000001a2257b18b380a6f68c0000000005838b06000000000011b558ffffffffef7ee6969ba9f44b3ac62d29000000000000003856f16b08f3453ace000000000aba95000000000000000000
theorem checked5676 : Label.scan 3 raw5676 = true := by decide +kernel
def aux5676 : ℕ := 0x2ee34830000000036705546915dbabd41000000000d9c1551a4576c7362200000000171657a4cbfc
def row5676 := decode 3 raw5676 aux5676
theorem quick5676 : rowQuick 5676 2 raw5676 aux5676 = true := by decide +kernel
theorem schedule5676 : ready row5676 = true := (rowQuick_ok quick5676).1
theorem fees5676 : scanFees sums 5676 3 raw5676 aux5676 = true := (rowQuick_ok quick5676).2
theorem rowOK5676 : Valid 5676 row5676 := valid alignment checked5676 schedule5676 fees5676
def raw5677 : ℕ := 0xffffffffef7ee69546039ffa4daf8df80000000000000332da80de64049bc04f00000000000000000000000000389b66ffffffffef7ee69546039ffa4daf8df8000000000000019d492c1761f87f20d5000000000583937d0000000000118647ffffffffef7ee69546039ffa4daf8df80000000000000037988f8b5a5dee2073000000000aba95000000000000000000
theorem checked5677 : Label.scan 3 raw5677 = true := by decide +kernel
def aux5677 : ℕ := 0x2ee34840000000035dffb84c749bac541400000000d77fee131d26c756230000000016d8d5afbf56
def row5677 := decode 3 raw5677 aux5677
theorem quick5677 : rowQuick 5677 2 raw5677 aux5677 = true := by decide +kernel
theorem schedule5677 : ready row5677 = true := (rowQuick_ok quick5677).1
theorem fees5677 : scanFees sums 5677 3 raw5677 aux5677 = true := (rowQuick_ok quick5677).2
theorem rowOK5677 : Valid 5677 row5677 := valid alignment checked5677 schedule5677 fees5677
def raw5678 : ℕ := 0xffffffffef7ee6940579c6cd0f00a1c100000000000003298b92de8a6a74163b000000000000000000000000003804beffffffffef7ee6940579c6cd0f00a1c100000000000001987a191382e04e31c90000000005839bf400000000001157a4ffffffffef7ee6940579c6cd0f00a1c10000000000000036e6a9e1d1b7a8ac22000000000aba95000000000000000000
theorem checked5678 : Label.scan 3 raw5678 = true := by decide +kernel
def aux5678 : ℕ := 0x2ee3485000000003550e97e6eb2bacd41800000000d543a5f9bacac7762400000000169be3e9a7ec
def row5678 := decode 3 raw5678 aux5678
theorem quick5678 : rowQuick 5678 2 raw5678 aux5678 = true := by decide +kernel
theorem schedule5678 : ready row5678 = true := (rowQuick_ok quick5678).1
theorem fees5678 : scanFees sums 5678 3 raw5678 aux5678 = true := (rowQuick_ok quick5678).2
theorem rowOK5678 : Valid 5678 row5678 := valid alignment checked5678 schedule5678 fees5678
def raw5679 : ℕ := 0xffffffffef7ee692f8d87bdd41eca15400000000000003216a9f887420c29dd000000000000000000000000000379251ffffffffef7ee692f8d87bdd41eca1540000000000000193dc534748c63e406b000000000583a46b000000000011296bffffffffef7ee692f8d87bdd41eca1540000000000000036544fa72993a6bfaa000000000aba95000000000000000000
theorem checked5679 : Label.scan 3 raw5679 = true := by decide +kernel
def aux5679 : ℕ := 0x2ee34860000000034f335bccc09bad541c00000000d3ccd6f33026c7962500000000165f7d18dad2
def row5679 := decode 3 raw5679 aux5679
theorem quick5679 : rowQuick 5679 2 raw5679 aux5679 = true := by decide +kernel
theorem schedule5679 : ready row5679 = true := (rowQuick_ok quick5679).1
theorem fees5679 : scanFees sums 5679 3 raw5679 aux5679 = true := (rowQuick_ok quick5679).2
theorem rowOK5679 : Valid 5679 row5679 := valid alignment checked5679 schedule5679 fees5679
def raw5680 : ℕ := 0xffffffffef7ee69230d524955ac4ca0800000000000003186a5fb4b292b608050000000000000000000000000036fe00ffffffffef7ee69230d524955ac4ca08000000000000018f6b5f35440e74e8bf000000000583ace2000000000010fb9effffffffef7ee69230d524955ac4ca080000000000000035ebf63ae4ab8ddf23000000000aba95000000000000000000
theorem checked5680 : Label.scan 3 raw5680 = true := by decide +kernel
def aux5680 : ℕ := 0x2ee348700000000346633537ca1badd42000000000d198cd4df286c7b626000000001623a3d62b21
def row5680 := decode 3 raw5680 aux5680
theorem quick5680 : rowQuick 5680 2 raw5680 aux5680 = true := by decide +kernel
theorem schedule5680 : ready row5680 = true := (rowQuick_ok quick5680).1
theorem fees5680 : scanFees sums 5680 3 raw5680 aux5680 = true := (rowQuick_ok quick5680).2
theorem rowOK5680 : Valid 5680 row5680 := valid alignment checked5680 schedule5680 fees5680
def raw5681 : ℕ := 0xffffffffef7ee6916a7857cf403f4774000000000000030fa4d86891b5f87ae400000000000000000000000000366b06ffffffffef7ee6916a7857cf403f4774000000000000018b0e8962ca435d46df000000000583b55a000000000010ce3affffffffef7ee6916a7857cf403f4774000000000000003584582965fbe51444000000000aba95000000000000000000
theorem checked5681 : Label.scan 3 raw5681 = true := by decide +kernel
def aux5681 : ℕ := 0x2ee34880000000033da775e56eebae542400000000cf69dd795bbac7d6270000000015e854318fe7
def row5681 := decode 3 raw5681 aux5681
theorem quick5681 : rowQuick 5681 2 raw5681 aux5681 = true := by decide +kernel
theorem schedule5681 : ready row5681 = true := (rowQuick_ok quick5681).1
theorem fees5681 : scanFees sums 5681 3 raw5681 aux5681 = true := (rowQuick_ok quick5681).2
theorem rowOK5681 : Valid 5681 row5681 := valid alignment checked5681 schedule5681 fees5681
def raw5682 : ℕ := 0xffffffffef7ee690e221da7c45c933a80000000000000307233014b212b01f030000000000000000000000000035d961ffffffffef7ee690e221da7c45c933a8000000000000018adb286b97893777850000000005720eb7000000000010e4d3ffffffffef7ee690e221da7c45c933a8000000000000003542e14e4bb1ee80ec000000000aba95000000000000000000
theorem checked5682 : Label.scan 3 raw5682 = true := by decide +kernel
def aux5682 : ℕ := 0x2ee348900000000324f7341a561bafd42000000000c93dcd069586c7f62800000000165055bbec8b
def row5682 := decode 3 raw5682 aux5682
theorem quick5682 : rowQuick 5682 2 raw5682 aux5682 = true := by decide +kernel
theorem schedule5682 : ready row5682 = true := (rowQuick_ok quick5682).1
theorem fees5682 : scanFees sums 5682 3 raw5682 aux5682 = true := (rowQuick_ok quick5682).2
theorem rowOK5682 : Valid 5682 row5682 := valid alignment checked5682 schedule5682 fees5682
def raw5683 : ℕ := 0xffffffffef7ee690953c3f90be63d3d700000000000002fee3dfb0aac9e62c430000000000000000000000000035490bffffffffef7ee690953c3f90be63d3d70000000000000186ce83a402b097167b000000000572174a000000000010b78bffffffffef7ee690953c3f90be63d3d700000000000000352620141ecfe4f1f7000000000aba95000000000000000000
theorem checked5683 : Label.scan 3 raw5683 = true := by decide +kernel
def aux5683 : ℕ := 0x2ee348a0000000031c8e7a923c0bb0542400000000c7239ea48f02c8162900000000161462e656f5
def row5683 := decode 3 raw5683 aux5683
theorem quick5683 : rowQuick 5683 2 raw5683 aux5683 = true := by decide +kernel
theorem schedule5683 : ready row5683 = true := (rowQuick_ok quick5683).1
theorem fees5683 : scanFees sums 5683 3 raw5683 aux5683 = true := (rowQuick_ok quick5683).2
theorem rowOK5683 : Valid 5683 row5683 := valid alignment checked5683 schedule5683 fees5683
def raw5684 : ℕ := 0xffffffffef7ee690517da1233b98e42800000000000002f6609e6b1bf687d0510000000000000000000000000034ba04ffffffffef7ee690517da1233b98e4280000000000000182c344440b3d17b4280000000005721fde0000000000108aabffffffffef7ee690517da1233b98e42800000000000000350efa8f9ea971f314000000000aba95000000000000000000
theorem checked5684 : Label.scan 3 raw5684 = true := by decide +kernel
def aux5684 : ℕ := 0x2ee348b00000000314394efb58cbb0d42800000000c50e53bed632c8362a0000000015d8fa2aa46e
def row5684 := decode 3 raw5684 aux5684
theorem quick5684 : rowQuick 5684 2 raw5684 aux5684 = true := by decide +kernel
theorem schedule5684 : ready row5684 = true := (rowQuick_ok quick5684).1
theorem fees5684 : scanFees sums 5684 3 raw5684 aux5684 = true := (rowQuick_ok quick5684).2
theorem rowOK5684 : Valid 5684 row5684 := valid alignment checked5684 schedule5684 fees5684
def raw5685 : ℕ := 0xffffffffef7ee68ffe9a34b3cdf2799800000000000002ee2951f89152694e2f00000000000000000000000000342c47ffffffffef7ee68ffe9a34b3cdf27998000000000000017ec6a48d906eccc8c900000000057228720000000000105e34ffffffffef7ee68ffe9a34b3cdf279980000000000000034ee57c6a2705a6707000000000aba95000000000000000000
theorem checked5685 : Label.scan 3 raw5685 = true := by decide +kernel
def aux5685 : ℕ := 0x2ee348c0000000030bf72e6af1ebb1543000000000c2fdcb9abc7ac8562b00000000159e1cdc8c36
def row5685 := decode 3 raw5685 aux5685
theorem quick5685 : rowQuick 5685 2 raw5685 aux5685 = true := by decide +kernel
theorem schedule5685 : ready row5685 = true := (rowQuick_ok quick5685).1
theorem fees5685 : scanFees sums 5685 3 raw5685 aux5685 = true := (rowQuick_ok quick5685).2
theorem rowOK5685 : Valid 5685 row5685 := valid alignment checked5685 schedule5685 fees5685
def raw5686 : ℕ := 0xffffffffef7ee68fb3c21136772fa81a00000000000002e61a95ad326fa6f04800000000000000000000000000339fd2ffffffffef7ee68fb3c21136772fa81a000000000000017e9c6d083c340a63530000000005609e6600000000001072ecffffffffef7ee68fb3c21136772fa81a0000000000000034d2a12df5613d39ac000000000aba95000000000000000000
theorem checked5686 : Label.scan 3 raw5686 = true := by decide +kernel
def aux5686 : ℕ := 0x2ee348d000000002f49c5fe75e9bb2d42c00000000bd2717f9d7a6c8762c0000000016019a17fa7e
def row5686 := decode 3 raw5686 aux5686
theorem quick5686 : rowQuick 5686 2 raw5686 aux5686 = true := by decide +kernel
theorem schedule5686 : ready row5686 = true := (rowQuick_ok quick5686).1
theorem fees5686 : scanFees sums 5686 3 raw5686 aux5686 = true := (rowQuick_ok quick5686).2
theorem rowOK5686 : Valid 5686 row5686 := valid alignment checked5686 schedule5686 fees5686
def raw5687 : ℕ := 0xffffffffef7ee68f9561e09feec4dd3000000000000002de5a6bdfbbd9ed23c3000000000000000000000000003314a3ffffffffef7ee68f9561e09feec4dd30000000000000017ad8d09c4ac9ab1266000000000560a7160000000000104693ffffffffef7ee68f9561e09feec4dd300000000000000034d297c1f1dbed5a45000000000aba95000000000000000000
theorem checked5687 : Label.scan 3 raw5687 = true := by decide +kernel
def aux5687 : ℕ := 0x2ee348e000000002eca935a8958bb3543000000000bb2a4d6a2562c8962d0000000015c622146658
def row5687 := decode 3 raw5687 aux5687
theorem quick5687 : rowQuick 5687 2 raw5687 aux5687 = true := by decide +kernel
theorem schedule5687 : ready row5687 = true := (rowQuick_ok quick5687).1
theorem fees5687 : scanFees sums 5687 3 raw5687 aux5687 = true := (rowQuick_ok quick5687).2
theorem rowOK5687 : Valid 5687 row5687 := valid alignment checked5687 schedule5687 fees5687
def raw5688 : ℕ := 0xffffffffef7ee68f7701ac6f71a3429b00000000000002d6d5cd8d8bb7eb4e6b00000000000000000000000000328ab7ffffffffef7ee68f7701ac6f71a3429b000000000000017b1d83ebd58c7a82e300000000054f39670000000000105a0effffffffef7ee68f7701ac6f71a3429b0000000000000034d28e718d0db0a4bd000000000aba95000000000000000000
theorem checked5688 : Label.scan 3 raw5688 = true := by decide +kernel
def aux5688 : ℕ := 0x2ee348f000000002d61feef8d40bb4d42c00000000b587fbbe3502c8b62e00000000162770e8b318
def row5688 := decode 3 raw5688 aux5688
theorem quick5688 : rowQuick 5688 2 raw5688 aux5688 = true := by decide +kernel
theorem schedule5688 : ready row5688 = true := (rowQuick_ok quick5688).1
theorem fees5688 : scanFees sums 5688 3 raw5688 aux5688 = true := (rowQuick_ok quick5688).2
theorem rowOK5688 : Valid 5688 row5688 := valid alignment checked5688 schedule5688 fees5688
def raw5689 : ℕ := 0xffffffffef7ee68f58a174a82c67e32300000000000002cef7f1f45b73f023c10000000000000000000000000032020affffffffef7ee68f58a174a82c67e3230000000000000177b745685faa47c7e500000000054f42340000000000102dd6ffffffffef7ee68f58a174a82c67e3230000000000000034d2853cc67043553c000000000aba95000000000000000000
theorem checked5689 : Label.scan 3 raw5689 = true := by decide +kernel
def aux5689 : ℕ := 0x2ee3490000000002ce78fe820a4bb5543000000000b39e3fa08292c8d62f0000000015eb648144a2
def row5689 := decode 3 raw5689 aux5689
theorem quick5689 : rowQuick 5689 2 raw5689 aux5689 = true := by decide +kernel
theorem schedule5689 : ready row5689 = true := (rowQuick_ok quick5689).1
theorem fees5689 : scanFees sums 5689 3 raw5689 aux5689 = true := (rowQuick_ok quick5689).2
theorem rowOK5689 : Valid 5689 row5689 := valid alignment checked5689 schedule5689 fees5689
def raw5690 : ℕ := 0xffffffffef7ee68f0c333a0c9dac925c00000000000002c5fc5dc93258b1d92600000000000000000000000000317a9affffffffef7ee68f0c333a0c9dac925c0000000000000172d02d7e67aee2af9900000000054f4b000000000000100204ffffffffef7ee68f0c333a0c9dac925c0000000000000034b59e93a1a653db46000000000aba95000000000000000000
theorem checked5690 : Label.scan 3 raw5690 = true := by decide +kernel
def aux5690 : ℕ := 0x2ee3491000000002c6e3ca77c80bb5d43400000000b1b8f29df202c8f6300000000015afe3104a00
def row5690 := decode 3 raw5690 aux5690
theorem quick5690 : rowQuick 5690 2 raw5690 aux5690 = true := by decide +kernel
theorem schedule5690 : ready row5690 = true := (rowQuick_ok quick5690).1
theorem fees5690 : scanFees sums 5690 3 raw5690 aux5690 = true := (rowQuick_ok quick5690).2
theorem rowOK5690 : Valid 5690 row5690 := valid alignment checked5690 schedule5690 fees5690
def raw5691 : ℕ := 0xffffffffef7ee68d3e56ff9bac602e6e00000000000002baca995776a6cae7d50000000000000000000000000030f465ffffffffef7ee68d3e56ff9bac602e6e000000000000016da7bcfcbde74624ac00000000054f53cd00000000000fd699ffffffffef7ee68d3e56ff9bac602e6e0000000000000033a6b970f1e01c4801000000000aba95000000000000000000
theorem checked5691 : Label.scan 3 raw5691 = true := by decide +kernel
def aux5691 : ℕ := 0x2ee3492000000002bf601488017bb6543800000000afd80522005ec91631000000001574ede5e65f
def row5691 := decode 3 raw5691 aux5691
theorem quick5691 : rowQuick 5691 2 raw5691 aux5691 = true := by decide +kernel
theorem schedule5691 : ready row5691 = true := (rowQuick_ok quick5691).1
theorem fees5691 : scanFees sums 5691 3 raw5691 aux5691 = true := (rowQuick_ok quick5691).2
theorem rowOK5691 : Valid 5691 row5691 := valid alignment checked5691 schedule5691 fees5691
def raw5692 : ℕ := 0xffffffffef7ee6890b6ffa877a0250ad00000000000002b0d3151b854c2b2c0b00000000000000000000000000306f66ffffffffef7ee6890b6ffa877a0250ad00000000000001606369828c4e677de9000000000572647e00000000000f3202ffffffffef7ee6890b6ffa877a0250ad000000000000003115bfb253a111c5a6000000000aba95000000000000000000
theorem checked5692 : Label.scan 3 raw5692 = true := by decide +kernel
def aux5692 : ℕ := 0x2ee3493000000002d4355b7d1cebb4d44c00000000b50d56df473ac93632000000001410bee9f141
def row5692 := decode 3 raw5692 aux5692
theorem quick5692 : rowQuick 5692 2 raw5692 aux5692 = true := by decide +kernel
theorem schedule5692 : ready row5692 = true := (rowQuick_ok quick5692).1
theorem fees5692 : scanFees sums 5692 3 raw5692 aux5692 = true := (rowQuick_ok quick5692).2
theorem rowOK5692 : Valid 5692 row5692 := valid alignment checked5692 schedule5692 fees5692
def raw5693 : ℕ := 0xffffffffef7ee6851cc1712d01a030e900000000000002a71c2d33bf2a04dbbe000000000000000000000000002feb9dffffffffef7ee6851cc1712d01a030e90000000000000156f387dd1dd7b821590000000005841af000000000000ecc87ffffffffef7ee6851cc1712d01a030e9000000000000002eaddab3f6d7cdafcf000000000aba95000000000000000000
theorem checked5693 : Label.scan 3 raw5693 = true := by decide +kernel
def aux5693 : ℕ := 0x2ee3494000000002dacbc635828bb4545400000000b6b2f18d60a2c956330000000013493577c79c
def row5693 := decode 3 raw5693 aux5693
theorem quick5693 : rowQuick 5693 2 raw5693 aux5693 = true := by decide +kernel
theorem schedule5693 : ready row5693 = true := (rowQuick_ok quick5693).1
theorem fees5693 : scanFees sums 5693 3 raw5693 aux5693 = true := (rowQuick_ok quick5693).2
theorem rowOK5693 : Valid 5693 row5693 := valid alignment checked5693 schedule5693 fees5693
def raw5694 : ℕ := 0xffffffffef7ee681779c54d3152400c7000000000000029d852d7ad71dd23191000000000000000000000000002f6905ffffffffef7ee681779c54d3152400c7000000000000014dc55e1afb9371c770000000000595ed2f00000000000e68b3ffffffffef7ee681779c54d3152400c7000000000000002c729114fb1c3afb4f000000000aba95000000000000000000
theorem checked5694 : Label.scan 3 raw5694 = true := by decide +kernel
def aux5694 : ℕ := 0x2ee3495000000002e1557453e44bb3d46000000000b8555d14f912c97634000000001286ea8f0fc9
def row5694 := decode 3 raw5694 aux5694
theorem quick5694 : rowQuick 5694 2 raw5694 aux5694 = true := by decide +kernel
theorem schedule5694 : ready row5694 = true := (rowQuick_ok quick5694).1
theorem fees5694 : scanFees sums 5694 3 raw5694 aux5694 = true := (rowQuick_ok quick5694).2
theorem rowOK5694 : Valid 5694 row5694 := valid alignment checked5694 schedule5694 fees5694
def raw5695 : ℕ := 0xffffffffef7ee67dc204a0a421549dc70000000000000293ca1a2041b3c6099d000000000000000000000000002ee79dffffffffef7ee67dc204a0a421549dc70000000000000290b860965ba39708b0000000000004bfaf00000000002e71e4ffffffffef7ee67dc204a0a421549dc70000000000000141265c1d7bf17bb2d20000000005b9dcf000000000000dcba6ffffffffef7ee67dc204a0a421549dc7000000000000002a2b46f58c1cd208d9000000000aba95000000000000000000
theorem checked5695 : Label.scan 4 raw5695 = true := by decide +kernel
def aux5695 : ℕ := 0xbb8d2580000000000022f09807aee3497000000002e961ebd4ef0bb2547800000000ba587af53bc2c996350000000011410a4f0298
def row5695 := decode 4 raw5695 aux5695
theorem quick5695 : rowQuick 5695 3 raw5695 aux5695 = true := by decide +kernel
theorem schedule5695 : ready row5695 = true := (rowQuick_ok quick5695).1
theorem fees5695 : scanFees sums 5695 4 raw5695 aux5695 = true := (rowQuick_ok quick5695).2
theorem rowOK5695 : Valid 5695 row5695 := valid alignment checked5695 schedule5695 fees5695
def raw5696 : ℕ := 0xffffffffef7ee67a28b5bdfc021f7664000000000000028b2ae2800b8f3dcfb5000000000000000000000000002e847fffffffffef7ee67a28b5bdfc021f7664000000000000027eeecd729ee9dd931600000000001451ad00000000002cb2a3ffffffffef7ee67a28b5bdfc021f7664000000000000013835bd4f1021dfc7e00000000005cc02af00000000000d6bb4ffffffffef7ee67a28b5bdfc021f76640000000000000027f435a5ce9116b46e000000000aba95000000000000000000
theorem checked5696 : Label.scan 4 raw5696 = true := by decide +kernel
def aux5696 : ℕ := 0xbb8d25c000000000024f9d16daeee3499000000002cb50008b338bb1d48400000000b2d40022cce2c9b63600000000108c2740eefd
def row5696 := decode 4 raw5696 aux5696
theorem quick5696 : rowQuick 5696 3 raw5696 aux5696 = true := by decide +kernel
theorem schedule5696 : ready row5696 = true := (rowQuick_ok quick5696).1
theorem fees5696 : scanFees sums 5696 4 raw5696 aux5696 = true := (rowQuick_ok quick5696).2
theorem rowOK5696 : Valid 5696 row5696 := valid alignment checked5696 schedule5696 fees5696
def raw5697 : ℕ := 0xffffffffef7ee676d3642dd944265da6000000000000028214fe24026274a621000000000000000000000000002e051effffffffef7ee676d3642dd944265da6000000000000026e2a6c69c1a3e511000000000000255a4100000000002b1832ffffffffef7ee676d3642dd944265da6000000000000012f8b6a5d48b51a0cc40000000005de443900000000000d0d58ffffffffef7ee676d3642dd944265da60000000000000025e691125a629f5733000000000aba95000000000000000000
theorem checked5697 : Label.scan 4 raw5697 = true := by decide +kernel
def aux5697 : ℕ := 0xbb8d26000000000006d46251feeee349b000000002afa60eabb4cbb1549000000000abe983aaed32c9d637000000000fdc3d7c37da
def row5697 := decode 4 raw5697 aux5697
theorem quick5697 : rowQuick 5697 3 raw5697 aux5697 = true := by decide +kernel
theorem schedule5697 : ready row5697 = true := (rowQuick_ok quick5697).1
theorem fees5697 : scanFees sums 5697 4 raw5697 aux5697 = true := (rowQuick_ok quick5697).2
theorem rowOK5697 : Valid 5697 row5697 := valid alignment checked5697 schedule5697 fees5697
def raw5698 : ℕ := 0xffffffffef7ee673c548783b8a0028c1000000000000027928805247a420722d000000000000000000000000002d86e5ffffffffef7ee673c548783b8a0028c10000000000000258ceae3c546f028bbd0000000000464197000000000028da0fffffffffef7ee673c548783b8a0028c10000000000000123b915f8025e504593000000000603130000000000000c778fffffffffef7ee673c548783b8a0028c1000000000000002404911bccb478f1bc000000000aba95000000000000000000
theorem checked5698 : Label.scan 4 raw5698 = true := by decide +kernel
def aux5698 : ℕ := 0xbb8d2640000000001487528483eee349f0000000028b70383b9a0baf54a400000000a2dc0e0ee682c9f638000000000eb381fbe780
def row5698 := decode 4 raw5698 aux5698
theorem quick5698 : rowQuick 5698 3 raw5698 aux5698 = true := by decide +kernel
theorem schedule5698 : ready row5698 = true := (rowQuick_ok quick5698).1
theorem fees5698 : scanFees sums 5698 4 raw5698 aux5698 = true := (rowQuick_ok quick5698).2
theorem rowOK5698 : Valid 5698 row5698 := valid alignment checked5698 schedule5698 fees5698
def raw5699 : ℕ := 0xffffffffef7ee670fa35f6cf4b21f661000000000000027076f3b872a5ce2b9a000000000000000000000000002d09d2ffffffffef7ee670fa35f6cf4b21f66100000000000002493fa7857277537fe000000000005bdef70000000000276c1effffffffef7ee670fa35f6cf4b21f661000000000000011b94d7113cadbbce2e000000000615a80400000000000c1ceeffffffffef7ee670fa35f6cf4b21f66100000000000000224bbf5b89e199532d000000000aba95000000000000000000
theorem checked5699 : Label.scan 4 raw5699 = true := by decide +kernel
def aux5699 : ℕ := 0xbb8d268000000000203f32940aeee34a2000000002717670fed5cbaed4b0000000009c5d9c3fb572ca1639000000000e105dc3f892
def row5699 := decode 4 raw5699 aux5699
theorem quick5699 : rowQuick 5699 3 raw5699 aux5699 = true := by decide +kernel
theorem schedule5699 : ready row5699 = true := (rowQuick_ok quick5699).1
theorem fees5699 : scanFees sums 5699 4 raw5699 aux5699 = true := (rowQuick_ok quick5699).2
theorem rowOK5699 : Valid 5699 row5699 := valid alignment checked5699 schedule5699 fees5699
#print axioms rowOK5650
#print axioms rowOK5699
end ContactsV3.Hats.Fast

end

section


/- AI-assisted. Each cut and penalty is checked against the original labels. -/
namespace ContactsV3.Hats.Fast
set_option maxHeartbeats 20000000
set_option maxRecDepth 32768
def raw5700 : ℕ := 0xffffffffef7ee66e6878e5721b6c0ccc0000000000000268067d868ee4274eeb000000000000000000000000002c8de2ffffffffef7ee66e6878e5721b6c0ccc000000000000023acd15c7f98560e13c000000000070f37a0000000000262089ffffffffef7ee66e6878e5721b6c0ccc0000000000000113b00ba7397197056b00000000062858d000000000000bc3d2ffffffffef7ee66e6878e5721b6c0ccc0000000000000020b61deb330caafbf5000000000aba95000000000000000000
theorem checked5700 : Label.scan 4 raw5700 = true := by decide +kernel
def aux5700 : ℕ := 0xbb8d26c0000000002d5f3cb976eee34a40000000025ac9250161fbae54bc0000000096b24940587eca363a000000000d71ee777bd8
def row5700 := decode 4 raw5700 aux5700
theorem quick5700 : rowQuick 5700 3 raw5700 aux5700 = true := by decide +kernel
theorem schedule5700 : ready row5700 = true := (rowQuick_ok quick5700).1
theorem fees5700 : scanFees sums 5700 4 raw5700 aux5700 = true := (rowQuick_ok quick5700).2
theorem rowOK5700 : Valid 5700 row5700 := valid alignment checked5700 schedule5700 fees5700
def raw5701 : ℕ := 0xffffffffef7ee66c17ca9dcf2d641a46000000000000025fcf612478c0ef9a5b000000000000000000000000002c1314ffffffffef7ee66c17ca9dcf2d641a46000000000000022c98abefca323cb5d2000000000087c803000000000024dac0ffffffffef7ee66c17ca9dcf2d641a46000000000000010c0b469b3b1499c5da00000000063b256500000000000b6c38ffffffffef7ee66c17ca9dcf2d641a46000000000000001f48be48441cee99ff000000000aba95000000000000000000
theorem checked5701 : Label.scan 4 raw5701 = true := by decide +kernel
def aux5701 : ℕ := 0xbb8d2700000000003d4586348feee34a700000000243e8dfeee04badd4cc0000000090fa37fbb812ca563b000000000cd822a7b37a
def row5701 := decode 4 raw5701 aux5701
theorem quick5701 : rowQuick 5701 3 raw5701 aux5701 = true := by decide +kernel
theorem schedule5701 : ready row5701 = true := (rowQuick_ok quick5701).1
theorem fees5701 : scanFees sums 5701 4 raw5701 aux5701 = true := (rowQuick_ok quick5701).2
theorem rowOK5701 : Valid 5701 row5701 := valid alignment checked5701 schedule5701 fees5701
def raw5702 : ℕ := 0xffffffffef7ee66a0706dbb49e2220b00000000000000257ce2b215b64e8c49e000000000000000000000000002b9964ffffffffef7ee66a0706dbb49e2220b0000000000000021f5fc8e4f1f21d207d00000000009d3389000000000023b5f8ffffffffef7ee66a0706dbb49e2220b00000000000000104a662168da97b9b3600000000064e0dc200000000000b161affffffffef7ee66a0706dbb49e2220b0000000000000001e03127819bf0b92e7000000000aba95000000000000000000
theorem checked5702 : Label.scan 4 raw5702 = true := by decide +kernel
def aux5702 : ℕ := 0xbb8d2740000000004d80fc338ceee34aa0000000023088f0fa91cbacd4d8000000008c223c3ea472ca763c000000000c42e593c413
def row5702 := decode 4 raw5702 aux5702
theorem quick5702 : rowQuick 5702 3 raw5702 aux5702 = true := by decide +kernel
theorem schedule5702 : ready row5702 = true := (rowQuick_ok quick5702).1
theorem fees5702 : scanFees sums 5702 4 raw5702 aux5702 = true := (rowQuick_ok quick5702).2
theorem rowOK5702 : Valid 5702 row5702 := valid alignment checked5702 schedule5702 fees5702
def raw5703 : ℕ := 0xffffffffef7ee668358463f041351434000000000000024ff5a8b595db70c31c000000000000000000000000002b20cfffffffffef7ee668358463f0413514340000000000000211e1fdff181be83a4c0000000000b59e0f00000000002288bfffffffffef7ee668358463f04135143400000000000000fd7ff278fd44addb14000000000661102100000000000ac174ffffffffef7ee668358463f041351434000000000000001ce4da20a205bff32e000000000aba95000000000000000000
theorem checked5703 : Label.scan 4 raw5703 = true := by decide +kernel
def aux5703 : ℕ := 0xbb8d278000000000618d1aac8f2ee34ad0000000021b44ba11a52bac54e40000000086d12e84694aca963d000000000bb2299c9503
def row5703 := decode 4 raw5703 aux5703
theorem quick5703 : rowQuick 5703 3 raw5703 aux5703 = true := by decide +kernel
theorem schedule5703 : ready row5703 = true := (rowQuick_ok quick5703).1
theorem fees5703 : scanFees sums 5703 4 raw5703 aux5703 = true := (rowQuick_ok quick5703).2
theorem rowOK5703 : Valid 5703 row5703 := valid alignment checked5703 schedule5703 fees5703
def raw5704 : ℕ := 0xffffffffef7ee666a02662e4c2ac7cb600000000000002484ced5a9ad2b0062a000000000000000000000000002aa953ffffffffef7ee666a02662e4c2ac7cb6000000000000020a08980378e281ca0e0000000000b90bd70000000000220e5effffffffef7ee666a02662e4c2ac7cb600000000000000f9dfd747d331fbc6cf000000000661173100000000000aa3a8ffffffffef7ee666a02662e4c2ac7cb6000000000000001bec435064df2fc6a4000000000aba95000000000000000000
theorem checked5704 : Label.scan 4 raw5704 = true := by decide +kernel
def aux5704 : ℕ := 0xbb8d27c00000000063860efaac6ee34ae00000000211d27d0557fbacd4e80000000084749f4155fecab63e000000000b91affad736
def row5704 := decode 4 raw5704 aux5704
theorem quick5704 : rowQuick 5704 3 raw5704 aux5704 = true := by decide +kernel
theorem schedule5704 : ready row5704 = true := (rowQuick_ok quick5704).1
theorem fees5704 : scanFees sums 5704 4 raw5704 aux5704 = true := (rowQuick_ok quick5704).2
theorem rowOK5704 : Valid 5704 row5704 := valid alignment checked5704 schedule5704 fees5704
def raw5705 : ℕ := 0xffffffffef7ee6653e510ef52f6f670e0000000000000240e39e53f9dddfecc7000000000000000000000000002a32efffffffffef7ee6653e510ef52f6f670e00000000000001fdc8a1bff93c9228c10000000000cfa679000000000021042cffffffffef7ee6653e510ef52f6f670e00000000000000f328fb5c5af366668d000000000674370400000000000a514effffffffef7ee6653e510ef52f6f670e000000000000001b13f49dbb33f2ba5e000000000aba95000000000000000000
theorem checked5705 : Label.scan 4 raw5705 = true := by decide +kernel
def aux5705 : ℕ := 0xbb8d280000000000772c8568c2eee34b10000000020056f49ffa3bac54f8000000008015bd27fe8ecad63f000000000b06cf4157b2
def row5705 := decode 4 raw5705 aux5705
theorem quick5705 : rowQuick 5705 3 raw5705 aux5705 = true := by decide +kernel
theorem schedule5705 : ready row5705 = true := (rowQuick_ok quick5705).1
theorem fees5705 : scanFees sums 5705 4 raw5705 aux5705 = true := (rowQuick_ok quick5705).2
theorem rowOK5705 : Valid 5705 row5705 := valid alignment checked5705 schedule5705 fees5705
def raw5706 : ℕ := 0xffffffffef7ee6641463fc6a86edee4a0000000000000238ec6e05022bdfa1630000000000000000000000000029bd9effffffffef7ee6641463fc6a86edee4a00000000000001f600e43afc3e4786410000000000d348940000000000208e42ffffffffef7ee6641463fc6a86edee4a00000000000000efe6e8ac8a682e1d6a0000000006743df600000000000a349fffffffffef7ee6641463fc6a86edee4a000000000000001a5edf961157404b4a000000000aba95000000000000000000
theorem checked5706 : Label.scan 4 raw5706 = true := by decide +kernel
def aux5706 : ℕ := 0xbb8d284000000000794a3754132ee34b2000000001f73684dd3dabacd4fc000000007dcda1374f6acaf640000000000ae815f085ce
def row5706 := decode 4 raw5706 aux5706
theorem quick5706 : rowQuick 5706 3 raw5706 aux5706 = true := by decide +kernel
theorem schedule5706 : ready row5706 = true := (rowQuick_ok quick5706).1
theorem fees5706 : scanFees sums 5706 4 raw5706 aux5706 = true := (rowQuick_ok quick5706).2
theorem rowOK5706 : Valid 5706 row5706 := valid alignment checked5706 schedule5706 fees5706
def raw5707 : ℕ := 0xffffffffef7ee661bd1f3bb71958b88c0000000000000230cd3c868b876f5e5f0000000000000000000000000029495fffffffffef7ee661bd1f3bb71958b88c00000000000001e7c91750bb0308ee320000000000f0e48f00000000001f64dcffffffffef7ee661bd1f3bb71958b88c00000000000000e89eec55745eb7456c000000000687796f000000000009e483ffffffffef7ee661bd1f3bb71958b88c0000000000000018e7c433a35bb9ee63000000000aba95000000000000000000
theorem checked5707 : Label.scan 4 raw5707 = true := by decide +kernel
def aux5707 : ℕ := 0xbb8d28800000000094f0fdb5132ee34b5000000001e09dc8a7078babd5080000000078277229c1e2cb1641000000000a62e8b34fcd
def row5707 := decode 4 raw5707 aux5707
theorem quick5707 : rowQuick 5707 3 raw5707 aux5707 = true := by decide +kernel
theorem schedule5707 : ready row5707 = true := (rowQuick_ok quick5707).1
theorem fees5707 : scanFees sums 5707 4 raw5707 aux5707 = true := (rowQuick_ok quick5707).2
theorem rowOK5707 : Valid 5707 row5707 := valid alignment checked5707 schedule5707 fees5707
def raw5708 : ℕ := 0xffffffffef7ee65f41c2047442837eda000000000000022894c79161150dbf680000000000000000000000000028d631ffffffffef7ee65f41c2047442837eda00000000000001d51c5a70bfb4ec644e000000000124b37200000000001dc0feffffffffef7ee65f41c2047442837eda00000000000000de38247812d1a4ee400000000006ae3d1d00000000000962acffffffffef7ee65f41c2047442837eda0000000000000017585d19bc74aabb09000000000aba95000000000000000000
theorem checked5708 : Label.scan 4 raw5708 = true := by decide +kernel
def aux5708 : ℕ := 0xbb8d28c000000000cabf2ee19baee34bb000000001c3241fdb8b2ba9d5200000000070c907f6e2cacb364200000000097fa23abca1
def row5708 := decode 4 raw5708 aux5708
theorem quick5708 : rowQuick 5708 3 raw5708 aux5708 = true := by decide +kernel
theorem schedule5708 : ready row5708 = true := (rowQuick_ok quick5708).1
theorem fees5708 : scanFees sums 5708 4 raw5708 aux5708 = true := (rowQuick_ok quick5708).2
theorem rowOK5708 : Valid 5708 row5708 := valid alignment checked5708 schedule5708 fees5708
def raw5709 : ℕ := 0xffffffffef7ee65cc9d2284451d4ad810000000000000220bf564598afa3b2cb00000000000000000000000000286410ffffffffef7ee65cc9d2284451d4ad8100000000000001c770ebaaf665542348000000000144b7b200000000001cb039ffffffffef7ee65cc9d2284451d4ad8100000000000000d7268c070b529b355a0000000006c1cc0300000000000915e1ffffffffef7ee65cc9d2284451d4ad810000000000000015ca0344974fd94849000000000aba95000000000000000000
theorem checked5709 : Label.scan 4 raw5709 = true := by decide +kernel
def aux5709 : ℕ := 0xbb8d290000000000ed801cdbc82ee34be000000001ae5e8cead76ba9552c000000006b97a33ab5dacb56430000000009057dc299d8
def row5709 := decode 4 raw5709 aux5709
theorem quick5709 : rowQuick 5709 3 raw5709 aux5709 = true := by decide +kernel
theorem schedule5709 : ready row5709 = true := (rowQuick_ok quick5709).1
theorem fees5709 : scanFees sums 5709 4 raw5709 aux5709 = true := (rowQuick_ok quick5709).2
theorem rowOK5709 : Valid 5709 row5709 := valid alignment checked5709 schedule5709 fees5709
def raw5710 : ℕ := 0xffffffffef7ee65a60ee55c853213f270000000000000218b2669706fdbad7a10000000000000000000000000027f2f9ffffffffef7ee65a60ee55c853213f2700000000000001b50a6c7ad1ddaba73600000000017d749300000000001b2757ffffffffef7ee65a60ee55c853213f2700000000000000ccff7564e5fcb706f00000000006e936e7000000000008986cffffffffef7ee65a60ee55c853213f2700000000000000144436281f5b460f54000000000aba95000000000000000000
theorem checked5710 : Label.scan 4 raw5710 = true := by decide +kernel
def aux5710 : ℕ := 0xbb8d294000000001310e3b8560aee34c40000000019269a677ec7ba7554400000000649a699dfb1ecb7644000000000834373ea2a3
def row5710 := decode 4 raw5710 aux5710
theorem quick5710 : rowQuick 5710 3 raw5710 aux5710 = true := by decide +kernel
theorem schedule5710 : ready row5710 = true := (rowQuick_ok quick5710).1
theorem fees5710 : scanFees sums 5710 4 raw5710 aux5710 = true := (rowQuick_ok quick5710).2
theorem rowOK5710 : Valid 5710 row5710 := valid alignment checked5710 schedule5710 fees5710
def raw5711 : ℕ := 0xffffffffef7ee657efec1cb96e2c74210000000000000210fdc20636df6a7c03000000000000000000000000002782ebffffffffef7ee657efec1cb96e2c742100000000000001a6e93bd74d3ce2c5590000000001a407ad00000000001a1555ffffffffef7ee657efec1cb96e2c742100000000000000c620c066999ac151fb0000000006fd19370000000000084edaffffffffef7ee657efec1cb96e2c74210000000000000012b8092835008ea2e3000000000aba95000000000000000000
theorem checked5711 : Label.scan 4 raw5711 = true := by decide +kernel
def aux5711 : ℕ := 0xbb8d298000000001608312a2862ee34c80000000017c3e7e18a54ba65554000000005f0f9f862952cb96450000000007c4b256a9cb
def row5711 := decode 4 raw5711 aux5711
theorem quick5711 : rowQuick 5711 3 raw5711 aux5711 = true := by decide +kernel
theorem schedule5711 : ready row5711 = true := (rowQuick_ok quick5711).1
theorem fees5711 : scanFees sums 5711 4 raw5711 aux5711 = true := (rowQuick_ok quick5711).2
theorem rowOK5711 : Valid 5711 row5711 := valid alignment checked5711 schedule5711 fees5711
def raw5712 : ℕ := 0xffffffffef7ee655ba0bec756d708b1100000000000002097dffa9981cffe94b000000000000000000000000002713e3ffffffffef7ee655ba0bec756d708b110000000000000195171adefd2476c31e0000000001e1248c000000000018a685ffffffffef7ee655ba0bec756d708b1100000000000000bc52de7b3a007ad8890000000007252b4c000000000007d5abffffffffef7ee655ba0bec756d708b11000000000000001150f4b9c3adad6eca000000000aba95000000000000000000
theorem checked5712 : Label.scan 4 raw5712 = true := by decide +kernel
def aux5712 : ℕ := 0xbb8d29c000000001b1d8ce3076aee34cf0000000016230b5a6fe0ba4556c00000000588c2d69bf82cbb646000000000704e66b17cf
def row5712 := decode 4 raw5712 aux5712
theorem quick5712 : rowQuick 5712 3 raw5712 aux5712 = true := by decide +kernel
theorem schedule5712 : ready row5712 = true := (rowQuick_ok quick5712).1
theorem fees5712 : scanFees sums 5712 4 raw5712 aux5712 = true := (rowQuick_ok quick5712).2
theorem rowOK5712 : Valid 5712 row5712 := valid alignment checked5712 schedule5712 fees5712
def raw5713 : ℕ := 0xffffffffef7ee653bf05d565ebda60240000000000000202c08911bed6c8288d0000000000000000000000000026be10ffffffffef7ee653bf05d565ebda6024000000000000018842e4c0a841107dd0000000000206a1ee000000000017b7caffffffffef7ee653bf05d565ebda602400000000000000b5edef4b1f7a37562600000000073961020000000000078f3bffffffffef7ee653bf05d565ebda602400000000000000100ef3bc65a8e8bc11000000000aba95000000000000000000
theorem checked5713 : Label.scan 4 raw5713 = true := by decide +kernel
def aux5713 : ℕ := 0xbb8d2a0000000001e70328ddb16ee34d30000000014ffb19cf70bba3557c0000000053fec673dc2ecbd64700000000069f99b0f763
def row5713 := decode 4 raw5713 aux5713
theorem quick5713 : rowQuick 5713 3 raw5713 aux5713 = true := by decide +kernel
theorem schedule5713 : ready row5713 = true := (rowQuick_ok quick5713).1
theorem fees5713 : scanFees sums 5713 4 raw5713 aux5713 = true := (rowQuick_ok quick5713).2
theorem rowOK5713 : Valid 5713 row5713 := valid alignment checked5713 schedule5713 fees5713
def raw5714 : ℕ := 0xffffffffef7ee651fd6fb2d50fbbdc2a00000000000001fb959f155c15f1d7ec000000000000000000000000002650caffffffffef7ee651fd6fb2d50fbbdc2a000000000000017ba28a6d5e11f00a5f00000000022d75f4000000000016cd6dffffffffef7ee651fd6fb2d50fbbdc2a00000000000000afc27e5677411fce8b00000000074db2790000000000074a10ffffffffef7ee651fd6fb2d50fbbdc2a000000000000000ef144d5a2a99087f0000000000aba95000000000000000000
theorem checked5714 : Label.scan 4 raw5714 = true := by decide +kernel
def aux5714 : ℕ := 0xbb8d2a40000000021c7f72bb5a6ee34d70000000013e139de42d5ba2558c000000004f84e7790b56cbf64800000000063df87e8b9c
def row5714 := decode 4 raw5714 aux5714
theorem quick5714 : rowQuick 5714 3 raw5714 aux5714 = true := by decide +kernel
theorem schedule5714 : ready row5714 = true := (rowQuick_ok quick5714).1
theorem fees5714 : scanFees sums 5714 4 raw5714 aux5714 = true := (rowQuick_ok quick5714).2
theorem rowOK5714 : Valid 5714 row5714 := valid alignment checked5714 schedule5714 fees5714
def raw5715 : ℕ := 0xffffffffef7ee6506de541e12f02633600000000000001f436b487df88dba1090000000000000000000000000025e485ffffffffef7ee6506de541e12f026336000000000000016a323a7303b669d9dc000000000273197b0000000000157113ffffffffef7ee6506de541e12f02633600000000000000a6a62f3cea5a7b72f2000000000776a35a000000000006d6d3ffffffffef7ee6506de541e12f026336000000000000000df343594ed1c101d5000000000aba95000000000000000000
theorem checked5715 : Label.scan 4 raw5715 = true := by decide +kernel
def aux5715 : ℕ := 0xbb8d2a800000000284c636399caee34de00000000124dbb012770ba055a4000000004936ec049dc2cc164900000000059549b93bf5
def row5715 := decode 4 raw5715 aux5715
theorem quick5715 : rowQuick 5715 3 raw5715 aux5715 = true := by decide +kernel
theorem schedule5715 : ready row5715 = true := (rowQuick_ok quick5715).1
theorem fees5715 : scanFees sums 5715 4 raw5715 aux5715 = true := (rowQuick_ok quick5715).2
theorem rowOK5715 : Valid 5715 row5715 := valid alignment checked5715 schedule5715 fees5715
def raw5716 : ℕ := 0xffffffffef7ee64e2b9bff5891f120eb00000000000001ecb193e7b6812d74cd0000000000000000000000000025793cffffffffef7ee64e2b9bff5891f120eb000000000000015c36fff57f7a07fdc00000000002a3ba8e000000000014792effffffffef7ee64e2b9bff5891f120eb00000000000000a048f707d0f504c1aa00000000078b483200000000000694aaffffffffef7ee64e2b9bff5891f120eb000000000000000c8039e0469bd7545c000000000aba95000000000000000000
theorem checked5716 : Label.scan 4 raw5716 = true := by decide +kernel
def aux5716 : ℕ := 0xbb8d2ac000000002cdf886233c6ee34e4000000001108bcb7c624b9f55b4000000004422f2df1892cc364a00000000053d50a90633
def row5716 := decode 4 raw5716 aux5716
theorem quick5716 : rowQuick 5716 3 raw5716 aux5716 = true := by decide +kernel
theorem schedule5716 : ready row5716 = true := (rowQuick_ok quick5716).1
theorem fees5716 : scanFees sums 5716 4 raw5716 aux5716 = true := (rowQuick_ok quick5716).2
theorem rowOK5716 : Valid 5716 row5716 := valid alignment checked5716 schedule5716 fees5716
def raw5717 : ℕ := 0xffffffffef7ee64c03758af7ae83779b00000000000001e579c9338b0e49dd2e00000000000000000000000000250ef0ffffffffef7ee64c03758af7ae83779b000000000000014c8c03b7ce19d54dd20000000002e2f60300000000001357b8ffffffffef7ee64c03758af7ae83779b0000000000000096fa46fe91cadfc29a0000000007b4e0350000000000062571ffffffffef7ee64c03758af7ae83779b000000000000000b1d21b55e58eec1d9000000000aba95000000000000000000
theorem checked5717 : Label.scan 4 raw5717 = true := by decide +kernel
def aux5717 : ℕ := 0xbb8d2b000000000332335b4f5aaee34ea000000000fe6ce9fedf8b9cd5d0000000003f9b3a7fb7e2cc564b0000000004a4d95a0927
def row5717 := decode 4 raw5717 aux5717
theorem quick5717 : rowQuick 5717 3 raw5717 aux5717 = true := by decide +kernel
theorem schedule5717 : ready row5717 = true := (rowQuick_ok quick5717).1
theorem fees5717 : scanFees sums 5717 4 raw5717 aux5717 = true := (rowQuick_ok quick5717).2
theorem rowOK5717 : Valid 5717 row5717 := valid alignment checked5717 schedule5717 fees5717
def raw5718 : ℕ := 0xffffffffef7ee64a141ef0c397cfce7c00000000000001de66eb0b63e2e89bf00000000000000000000000000024a59dffffffffef7ee64a141ef0c397cfce7c000000000000013aff1b01662acba09b0000000003326fab0000000000120e29ffffffffef7ee64a141ef0c397cfce7c000000000000008de4ed16d6927289c10000000007dee7b8000000000005b872ffffffffef7ee64a141ef0c397cfce7c0000000000000009de10bd23bc5f1e14000000000aba95000000000000000000
theorem checked5718 : Label.scan 4 raw5718 = true := by decide +kernel
def aux5718 : ℕ := 0xbb8d2b4000000003b700cbe767eee34f3000000000edc032f9d9fb9a55ec0000000039a63bc2224ecc764c0000000004166331ba84
def row5718 := decode 4 raw5718 aux5718
theorem quick5718 : rowQuick 5718 3 raw5718 aux5718 = true := by decide +kernel
theorem schedule5718 : ready row5718 = true := (rowQuick_ok quick5718).1
theorem fees5718 : scanFees sums 5718 4 raw5718 aux5718 = true := (rowQuick_ok quick5718).2
theorem rowOK5718 : Valid 5718 row5718 := valid alignment checked5718 schedule5718 fees5718
def raw5719 : ℕ := 0xffffffffef7ee648570d694c898f0e3200000000000001dd3b237e0d7a3a6db300000000000000000000000000250ef0ffffffffef7ee648570d694c898f0e32000000000000012ebfed3d040b0d46e4000000000385d88a0000000000112c63ffffffffef7ee648570d694c898f0e320000000000000087bfcb3aa72efb72bc0000000008095eb80000000000056c55ffffffffef7ee648570d694c898f0e320000000000000008bef84f1dea84ee37000000000aba95000000000000000000
theorem checked5719 : Label.scan 4 raw5719 = true := by decide +kernel
def aux5719 : ℕ := 0xbb8d2b800000000460d2c201806ee34fb0000000011834b080601b97560c000000003509a7cdd686cc964d0000000003a66dc9597a
def row5719 := decode 4 raw5719 aux5719
theorem quick5719 : rowQuick 5719 3 raw5719 aux5719 = true := by decide +kernel
theorem schedule5719 : ready row5719 = true := (rowQuick_ok quick5719).1
theorem fees5719 : scanFees sums 5719 4 raw5719 aux5719 = true := (rowQuick_ok quick5719).2
theorem rowOK5719 : Valid 5719 row5719 := valid alignment checked5719 schedule5719 fees5719
def raw5720 : ℕ := 0xffffffffef7ee646c8c96282b9bc3d3300000000000001d6863ee1e6b3f528f50000000000000000000000000024a59dffffffffef7ee646c8c96282b9bc3d33000000000000011d5faf345d2e0fe1830000000003dd308b00000000000fe8feffffffffef7ee646c8c96282b9bc3d33000000000000007eb54bc67d2ae7170500000000083445350000000000050164ffffffffef7ee646c8c96282b9bc3d330000000000000007bd996e5a66451d48000000000aba95000000000000000000
theorem checked5720 : Label.scan 4 raw5720 = true := by decide +kernel
def aux5720 : ℕ := 0xbb8d2bc000000005020a0e33a5aee35050000000014082838ce96b94562c000000002f53feabd446ccb64e000000000328c46f7d93
def row5720 := decode 4 raw5720 aux5720
theorem quick5720 : rowQuick 5720 3 raw5720 aux5720 = true := by decide +kernel
theorem schedule5720 : ready row5720 = true := (rowQuick_ok quick5720).1
theorem fees5720 : scanFees sums 5720 4 raw5720 aux5720 = true := (rowQuick_ok quick5720).2
theorem rowOK5720 : Valid 5720 row5720 := valid alignment checked5720 schedule5720 fees5720
def raw5721 : ℕ := 0xffffffffef7ee6456ffbf56cc8dfadab00000000000001cfe88b15348561c1ac00000000000000000000000000243d42ffffffffef7ee6456ffbf56cc8dfadab000000000000010e4d3c0081e6093a5b000000000428fcf200000000000ed969ffffffffef7ee6456ffbf56cc8dfadab0000000000000075bb62496d895da8c900000000085f9b2a00000000000498a0ffffffffef7ee6456ffbf56cc8dfadab0000000000000006de827baa30a7f480000000000aba95000000000000000000
theorem checked5721 : Label.scan 4 raw5721 = true := by decide +kernel
def aux5721 : ℕ := 0xbb8d2c00000000058fc2069ff26ee350d00000000163f081a7fc9b91564c000000002b3324a039faccd64f0000000002b4d922cd70
def row5721 := decode 4 raw5721 aux5721
theorem quick5721 : rowQuick 5721 3 raw5721 aux5721 = true := by decide +kernel
theorem schedule5721 : ready row5721 = true := (rowQuick_ok quick5721).1
theorem fees5721 : scanFees sums 5721 4 raw5721 aux5721 = true := (rowQuick_ok quick5721).2
theorem rowOK5721 : Valid 5721 row5721 := valid alignment checked5721 schedule5721 fees5721
def raw5722 : ℕ := 0xffffffffef7ee643fe1cae0156524d7d00000000000001c937650a27ce0aa93e0000000000000000000000000023d5dbffffffffef7ee643fe1cae0156524d7d0000000000000101597ce815745d9c5b00000000046799e800000000000dfc0affffffffef7ee643fe1cae0156524d7d00000000000000701abad8ce5d2d45ee00000000087571ca0000000000045ec3ffffffffef7ee643fe1cae0156524d7d0000000000000005ee4ed69161fa5667000000000aba95000000000000000000
theorem checked5722 : Label.scan 4 raw5722 = true := by decide +kernel
def aux5722 : ℕ := 0xbb8d2c400000000603f0a124e6aee351400000000180fc284939ab90565c0000000026fa342e79b2ccf65000000000027aea9be989
def row5722 := decode 4 raw5722 aux5722
theorem quick5722 : rowQuick 5722 3 raw5722 aux5722 = true := by decide +kernel
theorem schedule5722 : ready row5722 = true := (rowQuick_ok quick5722).1
theorem fees5722 : scanFees sums 5722 4 raw5722 aux5722 = true := (rowQuick_ok quick5722).2
theorem rowOK5722 : Valid 5722 row5722 := valid alignment checked5722 schedule5722 fees5722
def raw5723 : ℕ := 0xffffffffef7ee642507cc82e57c3dcd700000000000001c2a0a85efe5131daa200000000000000000000000000236f67ffffffffef7ee642507cc82e57c3dcd700000000000000eb824190b96dbf11430000000004ea081d00000000000c720dffffffffef7ee642507cc82e57c3dcd70000000000000063486937b53eecff110000000008b79579000000000003cd84ffffffffef7ee642507cc82e57c3dcd70000000000000004d61ef7a76ecf6093000000000aba95000000000000000000
theorem checked5723 : Label.scan 4 raw5723 = true := by decide +kernel
def aux5723 : ℕ := 0xbb8d2c80000000070f9b6c98336ee3523000000001c3e6db260cdb8ad6900000000020de226f963ecd16510000000001e99baff727
def row5723 := decode 4 raw5723 aux5723
theorem quick5723 : rowQuick 5723 3 raw5723 aux5723 = true := by decide +kernel
theorem schedule5723 : ready row5723 = true := (rowQuick_ok quick5723).1
theorem fees5723 : scanFees sums 5723 4 raw5723 aux5723 = true := (rowQuick_ok quick5723).2
theorem rowOK5723 : Valid 5723 row5723 := valid alignment checked5723 schedule5723 fees5723
def raw5724 : ℕ := 0xffffffffef7ee6410c3b6741a406804c00000000000001bc1db0df1e1fd0d493000000000000000000000000002309e5ffffffffef7ee6410c3b6741a406804c00000000000001a7cd13040b93ffe9d8000000000036ae6a0000000000200c2cffffffffef7ee6410c3b6741a406804c00000000000000dc854570754a71ed3000000000053f1d9700000000000b73a0ffffffffef7ee6410c3b6741a406804c000000000000005a2644b7e3c8bc9e840000000008e439ce0000000000036b1cffffffffef7ee6410c3b6741a406804c00000000000000040277dbb5c76aecd1000000000aba95000000000000000000
theorem checked5724 : Label.scan 5 raw5724 = true := by decide +kernel
def aux5724 : ℕ := 0x2ee34b3000000000028e3adb327bb8d2e00000000067a87223849eee352d0000000019ea1c88e127b8756b4000000001d47ebbc445ecd3652000000000191f74977de
def row5724 := decode 5 raw5724 aux5724
theorem quick5724 : rowQuick 5724 4 raw5724 aux5724 = true := by decide +kernel
theorem schedule5724 : ready row5724 = true := (rowQuick_ok quick5724).1
theorem fees5724 : scanFees sums 5724 5 raw5724 aux5724 = true := (rowQuick_ok quick5724).2
theorem rowOK5724 : Valid 5724 row5724 := valid alignment checked5724 schedule5724 fees5724
def raw5725 : ℕ := 0xffffffffef7ee63fc141b0643cfdf1e400000000000001b5cb5966a9a8971d680000000000000000000000000022a551ffffffffef7ee63fc141b0643cfdf1e40000000000000189236fae0e45191b4600000000009ea95200000000001c4ee2ffffffffef7ee63fc141b0643cfdf1e400000000000000cb38385e26a4d09c230000000005a8d05800000000000a4f29ffffffffef7ee63fc141b0643cfdf1e40000000000000050effee9341ba414300000000009114d940000000000030ac5ffffffffef7ee63fc141b0643cfdf1e4000000000000000329c2236dff051aa2000000000aba95000000000000000000
theorem checked5725 : Label.scan 5 raw5725 = true := by decide +kernel
def aux5725 : ℕ := 0x2ee34b40000000000fb62663da4bb8d304000000005ab5589b2d5aee353a0000000016ad5626cb56b8356dc0000000018c482b8db72cd56530000000001436e948b87
def row5725 := decode 5 raw5725 aux5725
theorem quick5725 : rowQuick 5725 4 raw5725 aux5725 = true := by decide +kernel
theorem schedule5725 : ready row5725 = true := (rowQuick_ok quick5725).1
theorem fees5725 : scanFees sums 5725 5 raw5725 aux5725 = true := (rowQuick_ok quick5725).2
theorem rowOK5725 : Valid 5725 row5725 := valid alignment checked5725 schedule5725 fees5725
def raw5726 : ℕ := 0xffffffffef7ee63ea122b4bce6d7456c00000000000001afac18f53ec77c7556000000000000000000000000002241aaffffffffef7ee63ea122b4bce6d7456c000000000000016b2f6142b5fa25bd50000000000121a734000000000018fb70ffffffffef7ee63ea122b4bce6d7456c00000000000000b9ed5cec4d286d381d00000000061671cd00000000000930d6ffffffffef7ee63ea122b4bce6d7456c0000000000000047c63ed150d1a6eb6a00000000093ed0c8000000000002ac76ffffffffef7ee63ea122b4bce6d7456c00000000000000026cb3382737b69279000000000aba95000000000000000000
theorem checked5726 : Label.scan 5 raw5726 = true := by decide +kernel
def aux5726 : ℕ := 0x2ee34b500000000029f958b0672bb8d330000000004e4402159a0eee354700000000139100856683b7f570400000000149439ff0a22cd76540000000000fdd7d48474
def row5726 := decode 5 raw5726 aux5726
theorem quick5726 : rowQuick 5726 4 raw5726 aux5726 = true := by decide +kernel
theorem schedule5726 : ready row5726 = true := (rowQuick_ok quick5726).1
theorem fees5726 : scanFees sums 5726 5 raw5726 aux5726 = true := (rowQuick_ok quick5726).2
theorem rowOK5726 : Valid 5726 row5726 := valid alignment checked5726 schedule5726 fees5726
def raw5727 : ℕ := 0xffffffffef7ee63db1b0aaa1bbe9f6f600000000000001a9bb13c3f80c0825270000000000000000000000000021deedffffffffef7ee63db1b0aaa1bbe9f6f600000000000001506462329b80839d0c0000000001a4f3ed0000000000164e1fffffffffef7ee63db1b0aaa1bbe9f6f600000000000000ab0f8784e496a94af2000000000674cfcb00000000000842dcffffffffef7ee63db1b0aaa1bbe9f6f6000000000000003ead35fadf3da5b10200000000096cc36a0000000000025029ffffffffef7ee63db1b0aaa1bbe9f6f60000000000000001cf43f43b9fa6adb3000000000aba95000000000000000000
theorem checked5727 : Label.scan 5 raw5727 = true := by decide +kernel
def aux5727 : ℕ := 0x2ee34b60000000004c125c8262ebb8d36000000000439436fd151eedd5540000000010e50dbf4547b7ad7300000000011a839c6a632cd96550000000000c10a885c42
def row5727 := decode 5 raw5727 aux5727
theorem quick5727 : rowQuick 5727 4 raw5727 aux5727 = true := by decide +kernel
theorem schedule5727 : ready row5727 = true := (rowQuick_ok quick5727).1
theorem fees5727 : scanFees sums 5727 5 raw5727 aux5727 = true := (rowQuick_ok quick5727).2
theorem rowOK5727 : Valid 5727 row5727 := valid alignment checked5727 schedule5727 fees5727
def raw5728 : ℕ := 0xffffffffef7ee63cf31e0405baf027e300000000000001a3f4e6113ab9db15b500000000000000000000000000217d19ffffffffef7ee63cf31e0405baf027e30000000000000131ed8fb7c4df20a3a3000000000250826c0000000000137094ffffffffef7ee63cf31e0405baf027e30000000000000099bbd11ce13779ef280000000006e9a68d0000000000073014ffffffffef7ee63cf31e0405baf027e30000000000000035a563492c6960326c00000000099b2575000000000001f5d7ffffffffef7ee63cf31e0405baf027e3000000000000000151b9d4e328b9d8a8000000000aba95000000000000000000
theorem checked5728 : Label.scan 5 raw5728 = true := by decide +kernel
def aux5728 : ℕ := 0x2ee34b700000000082106f63487bb8d3a000000000385647265082ec1563000000000e1591c99420b76575c000000000e145593cd4acdb65600000000008cddac6d30
def row5728 := decode 5 raw5728 aux5728
theorem quick5728 : rowQuick 5728 4 raw5728 aux5728 = true := by decide +kernel
theorem schedule5728 : ready row5728 = true := (rowQuick_ok quick5728).1
theorem fees5728 : scanFees sums 5728 5 raw5728 aux5728 = true := (rowQuick_ok quick5728).2
theorem rowOK5728 : Valid 5728 row5728 := valid alignment checked5728 schedule5728 fees5728
def raw5729 : ℕ := 0xffffffffef7ee63c6313c4c8ac9aa448000000000000019e51129efc0547432900000000000000000000000000211c2cffffffffef7ee63c6313c4c8ac9aa44800000000000001193a5ac1ba3e013f070000000002e38eee0000000000114826ffffffffef7ee63c6313c4c8ac9aa448000000000000008adfca0ae0ed37ef9900000000074e05f50000000000064c8affffffffef7ee63c6313c4c8ac9aa448000000000000002cadfe1f79a54d754b0000000009c9f6e90000000000019d78ffffffffef7ee63c6313c4c8ac9aa4480000000000000000f2ac3b29bfa806ef000000000aba95000000000000000000
theorem checked5729 : Label.scan 5 raw5729 = true := by decide +kernel
def aux5729 : ℕ := 0x2ee34b8000000000b6e78e91c65bb8d3d800000000307fb9da6546ea7572000000000c1fee769951b70d790000000000ba2aa3dbd2acdd65700000000006127f54d72
def row5729 := decode 5 raw5729 aux5729
theorem quick5729 : rowQuick 5729 4 raw5729 aux5729 = true := by decide +kernel
theorem schedule5729 : ready row5729 = true := (rowQuick_ok quick5729).1
theorem fees5729 : scanFees sums 5729 5 raw5729 aux5729 = true := (rowQuick_ok quick5729).2
theorem rowOK5729 : Valid 5729 row5729 := valid alignment checked5729 schedule5729 fees5729
def raw5730 : ℕ := 0xffffffffef7ee63bfdc525006d79cc0f00000000000001995371830e04c7831d0000000000000000000000000020d093ffffffffef7ee63bfdc525006d79cc0f00000000000000fa8a531399884083ee0000000003b17ebc00000000000eb0d7ffffffffef7ee63bfdc525006d79cc0f000000000000007939d67584e9a0c75e0000000007ca11c100000000000544ffffffffffef7ee63bfdc525006d79cc0f0000000000000023c5009a08e847acd10000000009f937c40000000000014707ffffffffef7ee63bfdc525006d79cc0f0000000000000000afb7f0ace7f86254000000000aba95000000000000000000
theorem checked5730 : Label.scan 5 raw5730 = true := by decide +kernel
def aux5730 : ℕ := 0x2ee34b90000000010bc077a7584bb8d4280000000042f01de9d612e875840000000009a5b95708ceb6ad7c80000000008b82846c9eacdf65800000000003dc0d84c29
def row5730 := decode 5 raw5730 aux5730
theorem quick5730 : rowQuick 5730 4 raw5730 aux5730 = true := by decide +kernel
theorem schedule5730 : ready row5730 = true := (rowQuick_ok quick5730).1
theorem fees5730 : scanFees sums 5730 5 raw5730 aux5730 = true := (rowQuick_ok quick5730).2
theorem rowOK5730 : Valid 5730 row5730 := valid alignment checked5730 schedule5730 fees5730
def raw5731 : ℕ := 0xffffffffef7ee63bc11afbbf09c91f6f000000000000019408529196dd98639c00000000000000000000000000207132ffffffffef7ee63bc11afbbf09c91f6f00000000000000ea34b3dc414b3639de00000000041a0a0300000000000d6b3dffffffffef7ee63bc11afbbf09c91f6f000000000000006f50fe81e9ad19887e0000000008099338000000000004bc70ffffffffef7ee63bc11afbbf09c91f6f000000000000001f17cc6c5609587ff5000000000a1102800000000000011ae6ffffffffef7ee63bc11afbbf09c91f6f000000000000000087994c9d1bf67a54000000000aba95000000000000000000
theorem checked5731 : Label.scan 5 raw5731 = true := by decide +kernel
def aux5731 : ℕ := 0x2ee34ba000000001381cb55a8f8bb8d458000000004e072d56a3e2e7558f00000000088b0feeb95db67d7e800000000075e12d644d2ce165900000000002ed8eea7c0
def row5731 := decode 5 raw5731 aux5731
theorem quick5731 : rowQuick 5731 4 raw5731 aux5731 = true := by decide +kernel
theorem schedule5731 : ready row5731 = true := (rowQuick_ok quick5731).1
theorem fees5731 : scanFees sums 5731 5 raw5731 aux5731 = true := (rowQuick_ok quick5731).2
theorem rowOK5731 : Valid 5731 row5731 := valid alignment checked5731 schedule5731 fees5731
def raw5732 : ℕ := 0xffffffffef7ee63b8208b977be5146ed000000000000018e9119cfc2303abc29000000000000000000000000002012b1ffffffffef7ee63b8208b977be5146ed00000000000000d9c82646e653f94459000000000487efd200000000000c2c77ffffffffef7ee63b8208b977be5146ed000000000000006524ce4db3bba659e400000000084a0fdb00000000000436c6ffffffffef7ee63b8208b977be5146ed000000000000001a72711a781b99211c000000000a28e8ef000000000000efbaffffffffef7ee63b8208b977be5146ed00000000000000005dc18110e36b04ca000000000aba95000000000000000000
theorem checked5732 : Label.scan 5 raw5732 = true := by decide +kernel
def aux5732 : ℕ := 0x2ee34bb00000000168a7d364065bb8d488000000005a29f4d90196e6359a00000000077a9087f0cfb64580c0000000006216fe2b8f2ce365a0000000000221a5eb8d7
def row5732 := decode 5 raw5732 aux5732
theorem quick5732 : rowQuick 5732 4 raw5732 aux5732 = true := by decide +kernel
theorem schedule5732 : ready row5732 = true := (rowQuick_ok quick5732).1
theorem fees5732 : scanFees sums 5732 5 raw5732 aux5732 = true := (rowQuick_ok quick5732).2
theorem rowOK5732 : Valid 5732 row5732 := valid alignment checked5732 schedule5732 fees5732
def raw5733 : ℕ := 0xffffffffef7ee63b41f45d09e748aa6800000000000001895964a7e0e008f91a000000000000000000000000001fb510ffffffffef7ee63b41f45d09e748aa68000000000000015b528391c21abf08df0000000000b933e40000000000193a19ffffffffef7ee63b41f45d09e748aa6800000000000000b52a231d44bad62ef10000000005a912420000000000096971ffffffffef7ee63b41f45d09e748aa68000000000000004de48bb4f55d8405730000000008e454ae00000000000315fbffffffffef7ee63b41f45d09e748aa680000000000000011a1f0936bd23216be000000000a5908410000000000009dffffffffffef7ee63b41f45d09e748aa680000000000000000331d786cec919c79000000000aba95000000000000000000
theorem checked5733 : Label.scan 6 raw5733 = true := by decide +kernel
def aux5733 : ℕ := 0xbb8d2f00000000004b02cc3b8feee34cb0000000013850a66136cbb8d508000000004e1429984db2e2f5b600000000051c50986872b5bd854000000000398158019b6ce565b00000000000f0d1f1551
def row5733 := decode 6 raw5733 aux5733
theorem quick5733 : rowQuick 5733 5 raw5733 aux5733 = true := by decide +kernel
theorem schedule5733 : ready row5733 = true := (rowQuick_ok quick5733).1
theorem fees5733 : scanFees sums 5733 6 raw5733 aux5733 = true := (rowQuick_ok quick5733).2
theorem rowOK5733 : Valid 5733 row5733 := valid alignment checked5733 schedule5733 fees5733
def raw5734 : ℕ := 0xffffffffef7ee63b2b8f8fed2d280d2600000000000001844bea024770b908bc000000000000000000000000001f584bffffffffef7ee63b2b8f8fed2d280d2600000000000001567cac9789f43798f40000000000baf377000000000018e687ffffffffef7ee63b2b8f8fed2d280d2600000000000000b2d573e9891aec66a20000000005a91a7f0000000000094de8ffffffffef7ee63b2b8f8fed2d280d26000000000000004cf067d8cce34537730000000008e457aa0000000000030cf4ffffffffef7ee63b2b8f8fed2d280d2600000000000000115f7ac6978ce77f29000000000a5908e00000000000009c30ffffffffef7ee63b2b8f8fed2d280d26000000000000000024332fe8d4a0690c000000000aba95000000000000000000
theorem checked5734 : Label.scan 6 raw5734 = true := by decide +kernel
def aux5734 : ℕ := 0xbb8d2f40000000004b4c963ee1eee34cc0000000013393023bf7ebb8d50c000000004ce4c08efdfae315b700000000050d54b0c33fb5c585800000000038d8d4b4d5ace765c00000000000ee0eb7180
def row5734 := decode 6 raw5734 aux5734
theorem quick5734 : rowQuick 5734 5 raw5734 aux5734 = true := by decide +kernel
theorem schedule5734 : ready row5734 = true := (rowQuick_ok quick5734).1
theorem fees5734 : scanFees sums 5734 6 raw5734 aux5734 = true := (rowQuick_ok quick5734).2
theorem rowOK5734 : Valid 5734 row5734 := valid alignment checked5734 schedule5734 fees5734
def raw5735 : ℕ := 0xffffffffef7ee63b13ebba7c49fa940a000000000000017f1b3514d6da0c1c64000000000000000000000000001efc61ffffffffef7ee63b13ebba7c49fa940a00000000000001390e3300366e0eba94000000000155b168000000000015a327ffffffffef7ee63b13ebba7c49fa940a00000000000000a20f04aac414b2976400000000062958fa000000000008246bffffffffef7ee63b13ebba7c49fa940a00000000000000420688df8369cd77a800000000092818e50000000000029034ffffffffef7ee63b13ebba7c49fa940a000000000000000cf1de5877b47ee2ae000000000a71424300000000000073cdffffffffef7ee63b13ebba7c49fa940a00000000000000001467f4bed146a3c1000000000aba95000000000000000000
theorem checked5735 : Label.scan 6 raw5735 = true := by decide +kernel
def aux5735 : ℕ := 0xbb8d2f8000000000c7a54bf5992ee34da000000001048ce94bacebb8d5480000000041233a52eb3ae195c500000000042d6ad185e0b57d8880000000002b6d7b1ecd6ce965d0000000000084ab88a17
def row5735 := decode 6 raw5735 aux5735
theorem quick5735 : rowQuick 5735 5 raw5735 aux5735 = true := by decide +kernel
theorem schedule5735 : ready row5735 = true := (rowQuick_ok quick5735).1
theorem fees5735 : scanFees sums 5735 6 raw5735 aux5735 = true := (rowQuick_ok quick5735).2
theorem rowOK5735 : Valid 5735 row5735 := valid alignment checked5735 schedule5735 fees5735
def raw5736 : ℕ := 0xffffffffef7ee63af8b92df520ee87d4000000000000017a254cbcce326eccbf000000000000000000000000001ea151ffffffffef7ee63af8b92df520ee87d400000000000000dc9f2e884b814cbe9500000000040afbf500000000000cd186ffffffffef7ee63af8b92df520ee87d4000000000000006b3947d86f991f20d10000000007f463150000000000049ee0ffffffffef7ee63af8b92df520ee87d40000000000000020bc45e5d3f18b58700000000009f93ed30000000000013142ffffffffef7ee63af8b92df520ee87d400000000000000044eb00963c009a087000000000aa208400000000000002628ffffffffef7ee63af8b92df520ee87d40000000000000000022e556c73130000000000000aba95000000000000000000
theorem checked5736 : Label.scan 6 raw5736 = true := by decide +kernel
def aux5736 : ℕ := 0xbb8d2fc000000004802d1b5e64aee3519000000001200b46d7992ba15644000000002011587d1ec2db75f80000000001baf8f26151b49d9000000000000b01b392416ceb65e000000000000ea2e9f80
def row5736 := decode 6 raw5736 aux5736
theorem quick5736 : rowQuick 5736 5 raw5736 aux5736 = true := by decide +kernel
theorem schedule5736 : ready row5736 = true := (rowQuick_ok quick5736).1
theorem fees5736 : scanFees sums 5736 6 raw5736 aux5736 = true := (rowQuick_ok quick5736).2
theorem rowOK5736 : Valid 5736 row5736 := valid alignment checked5736 schedule5736 fees5736
def raw5737 : ℕ := 0xffffffffef7ee63af8b9c598083fc93700000000000001755cc47d825ffb317c000000000000000000000000001e4718ffffffffef7ee63af8b9c598083fc93700000000000000d9d8d5d9db8d47d7d800000000040b06d400000000000cabc4ffffffffef7ee63af8b9c598083fc937000000000000006a14ae1e093b1ce5ca0000000007f467980000000000049143ffffffffef7ee63af8b9c598083fc93700000000000000206438d565f51f64420000000009f9400d0000000000012dbeffffffffef7ee63af8b9c598083fc9370000000000000004430f2477731176c3000000000aa2086800000000000025b7ffffffffef7ee63af8b9c598083fc93700000000000000000228422dd9413374000000000aba95000000000000000000
theorem checked5737 : Label.scan 6 raw5737 = true := by decide +kernel
def aux5737 : ℕ := 0xbb8d30000000000472f74d49992ee351a0000000011cbdd352664ba1d648000000001fb2b28daac6db95f90000000001b5dd662cf3b4a59040000000000ae133b5282ced65f000000000000e7779e2a
def row5737 := decode 6 raw5737 aux5737
theorem quick5737 : rowQuick 5737 5 raw5737 aux5737 = true := by decide +kernel
theorem schedule5737 : ready row5737 = true := (rowQuick_ok quick5737).1
theorem fees5737 : scanFees sums 5737 6 raw5737 aux5737 = true := (rowQuick_ok quick5737).2
theorem rowOK5737 : Valid 5737 row5737 := valid alignment checked5737 schedule5737 fees5737
def raw5738 : ℕ := 0xffffffffef7ee63af8ba5a176048e5610000000000000170e046a2c803b4b104000000000000000000000000001dedb5ffffffffef7ee63af8ba5a176048e56100000000000000e4a333e56e81493cbb000000000394f93200000000000db0a0ffffffffef7ee63af8ba5a176048e56100000000000000708f996f39caa5d1580000000007b5461d000000000004f3a1ffffffffef7ee63af8ba5a176048e5610000000000000023cca46c255d1e06a60000000009e194c80000000000014f8cffffffffef7ee63af8ba5a176048e561000000000000000437a0bcf4efb43dc8000000000aa208900000000000002548ffffffffef7ee63af8ba5a176048e561000000000000000002224a7a7cd05bb2000000000aba95000000000000000000
theorem checked5738 : Label.scan 6 raw5738 = true := by decide +kernel
def aux5738 : ℕ := 0xbb8d304000000003a2a5db95b1eee3510000000000e8a976e56c7ba7562400000000240e3c01321adc95f30000000001fa5f024002b4ad9080000000000e039e59122cef660000000000000e4ccebe0
def row5738 := decode 6 raw5738 aux5738
theorem quick5738 : rowQuick 5738 5 raw5738 aux5738 = true := by decide +kernel
theorem schedule5738 : ready row5738 = true := (rowQuick_ok quick5738).1
theorem fees5738 : scanFees sums 5738 6 raw5738 aux5738 = true := (rowQuick_ok quick5738).2
theorem rowOK5738 : Valid 5738 row5738 := valid alignment checked5738 schedule5738 fees5738
def raw5739 : ℕ := 0xffffffffef7ee63af8baeccc1080fcf6000000000000016cb3beaec7a60811d5000000000000000000000000001d9525ffffffffef7ee63af8baeccc1080fcf600000000000000e1f136681d93b40ae800000000039504d100000000000d881dffffffffef7ee63af8baeccc1080fcf6000000000000006f611b34d3957b8c890000000007b54b06000000000004e4faffffffffef7ee63af8baeccc1080fcf600000000000000236be14858c49cf3500000000009e196290000000000014babffffffffef7ee63af8baeccc1080fcf600000000000000042c4a1e236f61c434000000000aa208b800000000000024daffffffffef7ee63af8baeccc1080fcf60000000000000000021c60962fd3c37d000000000aba95000000000000000000
theorem checked5739 : Label.scan 6 raw5739 = true := by decide +kernel
def aux5739 : ℕ := 0xbb8d30800000000397efaf6c38aee3511000000000e5fbebdb0e2ba7d6280000000023a34ec55842dcb5f40000000001f4817f06b4b4b590c0000000000dda0adc0c2cf1661000000000000e2286554
def row5739 := decode 6 raw5739 aux5739
theorem quick5739 : rowQuick 5739 5 raw5739 aux5739 = true := by decide +kernel
theorem schedule5739 : ready row5739 = true := (rowQuick_ok quick5739).1
theorem fees5739 : scanFees sums 5739 6 raw5739 aux5739 = true := (rowQuick_ok quick5739).2
theorem rowOK5739 : Valid 5739 row5739 := valid alignment checked5739 schedule5739 fees5739
def raw5740 : ℕ := 0xffffffffef7ee63af8bb7f0aebe985e40000000000000168a421b34133408451000000000000000000000000001d3d66ffffffffef7ee63af8bb7f0aebe985e400000000000000df43f48e23fba6d032000000000395106f00000000000d5ffaffffffffef7ee63af8bb7f0aebe985e4000000000000006e34bc659d7a717f5a0000000007b54fef000000000004d675ffffffffef7ee63af8bb7f0aebe985e400000000000000230bd9b371064ed3cc0000000009e1978a00000000000147d3ffffffffef7ee63af8bb7f0aebe985e4000000000000000420ec7174c369975e000000000aa208df000000000000246cffffffffef7ee63af8bb7f0aebe985e40000000000000000021676d97e104a45000000000aba95000000000000000000
theorem checked5740 : Label.scan 6 raw5740 = true := by decide +kernel
def aux5740 : ℕ := 0xbb8d30c0000000038d52893c1d6ee3512000000000e354a24f075ba8562c00000000233962bc7d82dcd5f50000000001eeb1a39286b4bd9100000000000db0e413836cf3662000000000000df83f07b
def row5740 := decode 6 raw5740 aux5740
theorem quick5740 : rowQuick 5740 5 raw5740 aux5740 = true := by decide +kernel
theorem schedule5740 : ready row5740 = true := (rowQuick_ok quick5740).1
theorem fees5740 : scanFees sums 5740 6 raw5740 aux5740 = true := (rowQuick_ok quick5740).2
theorem rowOK5740 : Valid 5740 row5740 := valid alignment checked5740 schedule5740 fees5740
def raw5741 : ℕ := 0xffffffffef7ee63af8bc0e2e8ddef03f00000000000001649a2346eb1562cbdc000000000000000000000000001ce678ffffffffef7ee63af8bc0e2e8ddef03f00000000000000dc9c05c8056876912c0000000003951c0e00000000000d3837ffffffffef7ee63af8bc0e2e8ddef03f000000000000006d0a70f05aae7c6b9c0000000007b554d9000000000004c813ffffffffef7ee63af8bc0e2e8ddef03f0000000000000022aca20c5a3e45d7030000000009e198eb0000000000014405ffffffffef7ee63af8bc0e2e8ddef03f000000000000000415c190ea1e43eb65000000000aa209070000000000002400ffffffffef7ee63af8bc0e2e8ddef03f00000000000000000210a892608be0ba000000000aba95000000000000000000
theorem checked5741 : Label.scan 6 raw5741 = true := by decide +kernel
def aux5741 : ℕ := 0xbb8d31000000000382ce6bfa392ee3513000000000e0b39afe8e4ba8d6300000000022d073b8cc8edcf5f60000000001e8ef6ec03fb4c59140000000000d881e1b08ecf5663000000000000dcebc100
def row5741 := decode 6 raw5741 aux5741
theorem quick5741 : rowQuick 5741 5 raw5741 aux5741 = true := by decide +kernel
theorem schedule5741 : ready row5741 = true := (rowQuick_ok quick5741).1
theorem fees5741 : scanFees sums 5741 6 raw5741 aux5741 = true := (rowQuick_ok quick5741).2
theorem rowOK5741 : Valid 5741 row5741 := valid alignment checked5741 schedule5741 fees5741
def raw5742 : ℕ := 0xffffffffef7ee63af8bc9b8c48f9d010000000000000016095a48804d749cb59000000000000000000000000001c9057ffffffffef7ee63af8bc9b8c48f9d01000000000000000d9f965f9d39fb4955d00000000039527ad00000000000d10d1ffffffffef7ee63af8bc9b8c48f9d010000000000000006be2564d1ee91f64b60000000007b559c2000000000004b9d3ffffffffef7ee63af8bc9b8c48f9d01000000000000000224e02dea67ec2d29a0000000009e19a4c000000000001403fffffffffef7ee63af8bc9b8c48f9d01000000000000000040aac81e421c0152f000000000aa2092f0000000000002395ffffffffef7ee63af8bc9b8c48f9d0100000000000000000020ae8198b52edd9000000000aba95000000000000000000
theorem checked5742 : Label.scan 6 raw5742 = true := by decide +kernel
def aux5742 : ℕ := 0xbb8d31400000000378631e49792ee3514000000000de18c7925e4ba95634000000002268796cbedadd15f70000000001e33b6d2272b4cd9180000000000d5facd76c2cf7664000000000000da59bcea
def row5742 := decode 6 raw5742 aux5742
theorem quick5742 : rowQuick 5742 5 raw5742 aux5742 = true := by decide +kernel
theorem schedule5742 : ready row5742 = true := (rowQuick_ok quick5742).1
theorem fees5742 : scanFees sums 5742 6 raw5742 aux5742 = true := (rowQuick_ok quick5742).2
theorem rowOK5742 : Valid 5742 row5742 := valid alignment checked5742 schedule5742 fees5742
def raw5743 : ℕ := 0xffffffffef7ee63af8bd28795749332c000000000000015c9698dcba0b6c2719000000000000000000000000001c3b03ffffffffef7ee63af8bd28795749332c00000000000000dbf42e3a3ab644986a00000000036ab95700000000000d534affffffffef7ee63af8bd28795749332c000000000000006d0d36101e157fcb790000000007a08aa7000000000004cee0ffffffffef7ee63af8bd28795749332c0000000000000021f021321f3af959dd0000000009e19bac0000000000013c82ffffffffef7ee63af8bd28795749332c0000000000000003ff9249a405f11025000000000aa20957000000000000232affffffffef7ee63af8bd28795749332c0000000000000000020527b368a36728000000000aba95000000000000000000
theorem checked5743 : Label.scan 6 raw5743 = true := by decide +kernel
def aux5743 : ℕ := 0xbb8d3180000000032ede81f70e2ee3511000000000cbb7a07dc38bab562c0000000023dc08b5eb22dd35f800000000020348aa0676b4d591c0000000000d37a8665cacf9665000000000000d7c7c12f
def row5743 := decode 6 raw5743 aux5743
theorem quick5743 : rowQuick 5743 5 raw5743 aux5743 = true := by decide +kernel
theorem schedule5743 : ready row5743 = true := (rowQuick_ok quick5743).1
theorem fees5743 : scanFees sums 5743 6 raw5743 aux5743 = true := (rowQuick_ok quick5743).2
theorem rowOK5743 : Valid 5743 row5743 := valid alignment checked5743 schedule5743 fees5743
def raw5744 : ℕ := 0xffffffffef7ee63af8bdb24f7f88341100000000000001589cdda32bce5ee968000000000000000000000000001be679ffffffffef7ee63af8bdb24f7f88341100000000000000d94d6a02e6511473c300000000036ac53b00000000000d2b62ffffffffef7ee63af8bdb24f7f883411000000000000006be31bf5cdcf2748410000000007a08fb2000000000004c07affffffffef7ee63af8bdb24f7f88341100000000000000219318f6843458b23d0000000009e19d0d00000000000138cfffffffffef7ee63af8bdb24f7f8834110000000000000003f4aa13ec4e0237f1000000000aa2097f00000000000022c1ffffffffef7ee63af8bdb24f7f883411000000000000000001ff82d66c82a2bd000000000aba95000000000000000000
theorem checked5744 : Label.scan 6 raw5744 = true := by decide +kernel
def aux5744 : ℕ := 0xbb8d31c00000000325615e3d152ee3512000000000c958578f454babd6300000000023706a4cc1dadd55f90000000001fd3de3fa33b4dd9200000000000d10049ba3ecfb666000000000000d5421391
def row5744 := decode 6 raw5744 aux5744
theorem quick5744 : rowQuick 5744 5 raw5744 aux5744 = true := by decide +kernel
theorem schedule5744 : ready row5744 = true := (rowQuick_ok quick5744).1
theorem fees5744 : scanFees sums 5744 6 raw5744 aux5744 = true := (rowQuick_ok quick5744).2
theorem rowOK5744 : Valid 5744 row5744 := valid alignment checked5744 schedule5744 fees5744
def raw5745 : ℕ := 0xffffffffef7ee63af8be3a6481fbbdec0000000000000154a620cf29b375bc88000000000000000000000000001b92b7ffffffffef7ee63af8be3a6481fbbdec00000000000000d6ac524736c6aae0f900000000036ad11e00000000000d03d9ffffffffef7ee63af8be3a6481fbbdec000000000000006abb37c72a9298a9280000000007a094bd000000000004b236ffffffffef7ee63af8be3a6481fbbdec000000000000002136b392b4546aeb620000000009e19e6e0000000000013524ffffffffef7ee63af8be3a6481fbbdec0000000000000003e9d9d43487c5bc40000000000aa209a70000000000002259ffffffffef7ee63af8be3a6481fbbdec000000000000000001f9ebc6ed0ad25a000000000aba95000000000000000000
theorem checked5745 : Label.scan 6 raw5745 = true := by decide +kernel
def aux5745 : ℕ := 0xbb8d3200000000031bfa643fc06ee3513000000000c6fe990ff01bac5634000000002305ce18dd42dd75fa0000000001f741d846ddb4e59240000000000ce8b580836cfd667000000000000d2c290fd
def row5745 := decode 6 raw5745 aux5745
theorem quick5745 : rowQuick 5745 5 raw5745 aux5745 = true := by decide +kernel
theorem schedule5745 : ready row5745 = true := (rowQuick_ok quick5745).1
theorem fees5745 : scanFees sums 5745 6 raw5745 aux5745 = true := (rowQuick_ok quick5745).2
theorem rowOK5745 : Valid 5745 row5745 := valid alignment checked5745 schedule5745 fees5745
def raw5746 : ℕ := 0xffffffffef7ee63af8bec20c04aae63300000000000001511f3f69601f6427ab000000000000000000000000001b50b5ffffffffef7ee63af8bec20c04aae63300000000000000d410ba9d4afd203c4c00000000036add0200000000000cdcaeffffffffef7ee63af8bec20c04aae6330000000000000069958c8577cae23bbd0000000007a099c8000000000004a414ffffffffef7ee63af8bec20c04aae6330000000000000020daf2cffbc4307be70000000009e19fcf0000000000013181ffffffffef7ee63af8bec20c04aae6330000000000000003df043f89cc2beabe000000000aa209cf00000000000021f1ffffffffef7ee63af8bec20c04aae633000000000000000001f454c99c15872d000000000aba95000000000000000000
theorem checked5746 : Label.scan 6 raw5746 = true := by decide +kernel
def aux5746 : ℕ := 0xbb8d3240000000031649a2cf312ee3514000000000c59268b3cc4bacd63800000000229c2fcedf1edd95fb0000000001f15486a502b4ed9280000000000cc1c71a002cff668000000000000d0431689
def row5746 := decode 6 raw5746 aux5746
theorem quick5746 : rowQuick 5746 5 raw5746 aux5746 = true := by decide +kernel
theorem schedule5746 : ready row5746 = true := (rowQuick_ok quick5746).1
theorem fees5746 : scanFees sums 5746 6 raw5746 aux5746 = true := (rowQuick_ok quick5746).2
theorem rowOK5746 : Valid 5746 row5746 := valid alignment checked5746 schedule5746 fees5746
def raw5747 : ℕ := 0xffffffffef7ee63af8bf46a2f59babdb000000000000014d34215ee9d7a0b7ee000000000000000000000000001afe4bffffffffef7ee63af8bf46a2f59babdb00000000000000d2ebd0fe20f4902a8d00000000035cf89400000000000cd76cffffffffef7ee63af8bf46a2f59babdb00000000000000687201843fd0bf79ae0000000007a09ed40000000000049614ffffffffef7ee63af8bf46a2f59babdb00000000000000207ff32531391de1b40000000009e1a1300000000000012de7ffffffffef7ee63af8bf46a2f59babdb0000000000000003d4619ecbc34f4ac8000000000aa209f7000000000000218bffffffffef7ee63af8bf46a2f59babdb000000000000000001eed95462ea99ba000000000aba95000000000000000000
theorem checked5747 : Label.scan 6 raw5747 = true := by decide +kernel
def aux5747 : ℕ := 0xbb8d328000000002f9852fa80eeee3513000000000be614bea03bbad563c000000002333d6776602ddb5fc0000000001eb755db28bb4f592c0000000000c9b2d5fb86d01669000000000000cdcfe9b9
def row5747 := decode 6 raw5747 aux5747
theorem quick5747 : rowQuick 5747 5 raw5747 aux5747 = true := by decide +kernel
theorem schedule5747 : ready row5747 = true := (rowQuick_ok quick5747).1
theorem fees5747 : scanFees sums 5747 6 raw5747 aux5747 = true := (rowQuick_ok quick5747).2
theorem rowOK5747 : Valid 5747 row5747 := valid alignment checked5747 schedule5747 fees5747
def raw5748 : ℕ := 0xffffffffef7ee63af8bfc97d81068aab00000000000001494f7b113c9c8e98fc000000000000000000000000001aaca7ffffffffef7ee63af8bfc97d81068aab00000000000000d0565b25e156b3bb2100000000035d048f00000000000cb095ffffffffef7ee63af8bfc97d81068aab00000000000000675082296b80a70c4d0000000007a0a3df0000000000048835ffffffffef7ee63af8bfc97d81068aab000000000000002025b3a9370166f8eb0000000009e1a2900000000000012a56ffffffffef7ee63af8bfc97d81068aab0000000000000003c9d684f1b71a0b75000000000aa20a1f0000000000002126ffffffffef7ee63af8bfc97d81068aab000000000000000001e96babdf3fd769000000000aba95000000000000000000
theorem checked5748 : Label.scan 6 raw5748 = true := by decide +kernel
def aux5748 : ℕ := 0xbb8d32c000000002f09084a1612ee3514000000000bc242128584badd6400000000022c924c03e02ddd5fd0000000001e5a3cdca4cb4fd9300000000000c74f4671d2d0366a000000000000cb62e79a
def row5748 := decode 6 raw5748 aux5748
theorem quick5748 : rowQuick 5748 5 raw5748 aux5748 = true := by decide +kernel
theorem schedule5748 : ready row5748 = true := (rowQuick_ok quick5748).1
theorem fees5748 : scanFees sums 5748 6 raw5748 aux5748 = true := (rowQuick_ok quick5748).2
theorem rowOK5748 : Valid 5748 row5748 := valid alignment checked5748 schedule5748 fees5748
def raw5749 : ℕ := 0xffffffffef7ee63af8c04bedb99fd57b000000000000014571878970fcf26276000000000000000000000000001a5bc4ffffffffef7ee63af8c04bedb99fd57b00000000000000cdc69c2d5c7932a74e00000000035d108900000000000c8a1affffffffef7ee63af8c04bedb99fd57b000000000000006631335ac9f78b9ec00000000007a0a8ea0000000000047a77ffffffffef7ee63af8c04bedb99fd57b000000000000001fcc3431ac1f5ba1d80000000009e1a3f100000000000126ceffffffffef7ee63af8c04bedb99fd57b0000000000000003bf45807bfc66fb83000000000aa20a4700000000000020c1ffffffffef7ee63af8c04bedb99fd57b000000000000000001e3fe1503d3d676000000000aba95000000000000000000
theorem checked5749 : Label.scan 6 raw5749 = true := by decide +kernel
def aux5749 : ℕ := 0xbb8d330000000002e7b0d41d3feee3515000000000b9ec35074ffbae564400000000225f6fffb4c6ddf5fe0000000001dfdfd77f28b5059340000000000c4f2813662d0566b000000000000c8f5ed5f
def row5749 := decode 6 raw5749 aux5749
theorem quick5749 : rowQuick 5749 5 raw5749 aux5749 = true := by decide +kernel
theorem schedule5749 : ready row5749 = true := (rowQuick_ok quick5749).1
theorem fees5749 : scanFees sums 5749 6 raw5749 aux5749 = true := (rowQuick_ok quick5749).2
theorem rowOK5749 : Valid 5749 row5749 := valid alignment checked5749 schedule5749 fees5749
#print axioms rowOK5700
#print axioms rowOK5749
end ContactsV3.Hats.Fast

end

section


/- AI-assisted. Each cut and penalty is checked against the original labels. -/
namespace ContactsV3.Hats.Fast
set_option maxHeartbeats 20000000
set_option maxRecDepth 32768
def raw5750 : ℕ := 0xffffffffef7ee63af8c0cca3aac8b2c6000000000000014199df0ebec46777ce000000000000000000000000001a0ba1ffffffffef7ee63af8c0cca3aac8b2c600000000000000cb3c0407f197a2ffe400000000035d1c8300000000000c63faffffffffef7ee63af8c0cca3aac8b2c600000000000000651402927405371d300000000007a0adf50000000000046cd9ffffffffef7ee63af8c0cca3aac8b2c6000000000000001f733482a4d76bc0940000000009e1a552000000000001234dffffffffef7ee63af8c0cca3aac8b2c60000000000000003b4cb6bd1ccaeed7d000000000aa20a6f000000000000205dffffffffef7ee63af8c0cca3aac8b2c6000000000000000001de9e4a8228a137000000000aba95000000000000000000
theorem checked5750 : Label.scan 6 raw5750 = true := by decide +kernel
def aux5750 : ℕ := 0xbb8d334000000002dee61fe0e7aee3516000000000b7b987f839ebaed6480000000021f6b828bdb6de15ff0000000001da2a09f2f7b50d9380000000000c29a460532d0766c000000000000c68f1dac
def row5750 := decode 6 raw5750 aux5750
theorem quick5750 : rowQuick 5750 5 raw5750 aux5750 = true := by decide +kernel
theorem schedule5750 : ready row5750 = true := (rowQuick_ok quick5750).1
theorem fees5750 : scanFees sums 5750 6 raw5750 aux5750 = true := (rowQuick_ok quick5750).2
theorem rowOK5750 : Valid 5750 row5750 := valid alignment checked5750 schedule5750 fees5750
def raw5751 : ℕ := 0xffffffffef7ee63af8c14a4fc483ab9d000000000000013dc93beaea8f1f8b040000000000000000000000000019bc3dffffffffef7ee63af8c14a4fc483ab9d00000000000000c8b73400af81636ffe00000000035d287e00000000000c3e36ffffffffef7ee63af8c14a4fc483ab9d0000000000000063f8faa75dcc928df50000000007a0b3000000000000045f5cffffffffef7ee63af8c14a4fc483ab9d000000000000001f1af7bec1c4c28e810000000009e1a6b30000000000011fd5ffffffffef7ee63af8c14a4fc483ab9d0000000000000003aa85b5934fca361e000000000aa20a960000000000001ffbffffffffef7ee63af8c14a4fc483ab9d000000000000000001d95a1896e7cc25000000000aba95000000000000000000
theorem checked5751 : Label.scan 6 raw5751 = true := by decide +kernel
def aux5751 : ℕ := 0xbb8d338000000002d62ffe01f76ee3517000000000b58bff807ddbaf564c00000000218efd2eaeb6de36000000000001d481d4a41ab51593c0000000000c047542c52d0966d000000000000c434a2fc
def row5751 := decode 6 raw5751 aux5751
theorem quick5751 : rowQuick 5751 5 raw5751 aux5751 = true := by decide +kernel
theorem schedule5751 : ready row5751 = true := (rowQuick_ok quick5751).1
theorem fees5751 : scanFees sums 5751 6 raw5751 aux5751 = true := (rowQuick_ok quick5751).2
theorem rowOK5751 : Valid 5751 row5751 := valid alignment checked5751 schedule5751 fees5751
def raw5752 : ℕ := 0xffffffffef7ee63af8c1c796730f48870000000000000139fefb737c66871ac200000000000000000000000000196d95ffffffffef7ee63af8c1c796730f488700000000000000c637c1dfe6ce3970ea00000000035d347800000000000c18caffffffffef7ee63af8c1c796730f48870000000000000062dfe933d7d5881c1f0000000007a0b80b00000000000451ffffffffffef7ee63af8c1c796730f4887000000000000001ec37f3a851b57ab860000000009e1a8140000000000011c66ffffffffef7ee63af8c1c796730f48870000000000000003a03b81850efdc1f3000000000aa20abe0000000000001f99ffffffffef7ee63af8c1c796730f4887000000000000000001d415e5b343332b000000000aba95000000000000000000
theorem checked5752 : Label.scan 6 raw5752 = true := by decide +kernel
def aux5752 : ℕ := 0xbb8d33c000000002cd8ea37fb2aee3518000000000b363a8dfecabafd65000000000212832520796de56010000000001cee6a71499b51d9400000000000bdfb2e5a26d0b66e000000000000c1da27dd
def row5752 := decode 6 raw5752 aux5752
theorem quick5752 : rowQuick 5752 5 raw5752 aux5752 = true := by decide +kernel
theorem schedule5752 : ready row5752 = true := (rowQuick_ok quick5752).1
theorem fees5752 : scanFees sums 5752 6 raw5752 aux5752 = true := (rowQuick_ok quick5752).2
theorem rowOK5752 : Valid 5752 row5752 := valid alignment checked5752 schedule5752 fees5752
def raw5753 : ℕ := 0xffffffffef7ee63af8c243279a1711c900000000000001363bc6d0936a43c59900000000000000000000000000191fa9ffffffffef7ee63af8c243279a1711c900000000000000c51250a73cf4bd361000000000034f6ca400000000000c12f1ffffffffef7ee63af8c243279a1711c90000000000000061c900ff6403c14d050000000007a0bd1600000000000444c2ffffffffef7ee63af8c243279a1711c9000000000000001e6ca661b9134ee3080000000009e1a97400000000000118feffffffffef7ee63af8c243279a1711c900000000000000039606e3a3964c085d000000000aa20ae60000000000001f38ffffffffef7ee63af8c243279a1711c9000000000000000001cedf7e5ff9c022000000000aba95000000000000000000
theorem checked5753 : Label.scan 6 raw5753 = true := by decide +kernel
def aux5753 : ℕ := 0xbb8d340000000002b329e81c5e2ee3518000000000acca7a07178bb056540000000021b36cc780f2de76020000000001c959a0b07eb5259440000000000bbb393402ed0d66f000000000000bf85d6ec
def row5753 := decode 6 raw5753 aux5753
theorem quick5753 : rowQuick 5753 5 raw5753 aux5753 = true := by decide +kernel
theorem schedule5753 : ready row5753 = true := (rowQuick_ok quick5753).1
theorem fees5753 : scanFees sums 5753 6 raw5753 aux5753 = true := (rowQuick_ok quick5753).2
theorem rowOK5753 : Valid 5753 row5753 := valid alignment checked5753 schedule5753 fees5753
def raw5754 : ℕ := 0xffffffffef7ee63af8c2bd04cea12a2f00000000000001327f5623eed6d613130000000000000000000000000018d277ffffffffef7ee63af8c2bd04cea12a2f00000000000000c53c9d3a7df0aeab4c000000000334253900000000000c2b8affffffffef7ee63af8c2bd04cea12a2f0000000000000062b9f6fbbe0e13a7aa00000000078c0b8d000000000004567dffffffffef7ee63af8c2bd04cea12a2f000000000000001e1691721781d1fe220000000009e1aad5000000000001159fffffffffef7ee63af8c2bd04cea12a2f00000000000000038beb48bc20f83738000000000aa20b0e0000000000001ed8ffffffffef7ee63af8c2bd04cea12a2f000000000000000001c9b6e25c266dfa000000000aba95000000000000000000
theorem checked5754 : Label.scan 6 raw5754 = true := by decide +kernel
def aux5754 : ℕ := 0xbb8d34400000000288886156bcaee3517000000000a2221855af2bb2564c000000002204a7669646de96030000000001e612fa881cb52d9480000000000b972019252d0f670000000000000bd37b00c
def row5754 := decode 6 raw5754 aux5754
theorem quick5754 : rowQuick 5754 5 raw5754 aux5754 = true := by decide +kernel
theorem schedule5754 : ready row5754 = true := (rowQuick_ok quick5754).1
theorem fees5754 : scanFees sums 5754 6 raw5754 aux5754 = true := (rowQuick_ok quick5754).2
theorem rowOK5754 : Valid 5754 row5754 := valid alignment checked5754 schedule5754 fees5754
def raw5755 : ℕ := 0xffffffffef7ee63af8c3352fa5e0453e000000000000012ee690212f88405b37000000000000000000000000001885fdffffffffef7ee63af8c3352fa5e0453e00000000000000c2c6fdd75517c85a1f000000000334317600000000000c060bffffffffef7ee63af8c3352fa5e0453e0000000000000061a25a0759b5518d6100000000078c10ba000000000004491fffffffffef7ee63af8c3352fa5e0453e000000000000001dc10ba01fc247bbdb0000000009e1ac360000000000011247ffffffffef7ee63af8c3352fa5e0453e000000000000000381e721e804f5a0d3000000000aa20b360000000000001e79ffffffffef7ee63af8c3352fa5e0453e000000000000000001c49c1164a75aca000000000aba95000000000000000000
theorem checked5755 : Label.scan 6 raw5755 = true := by decide +kernel
def aux5755 : ℕ := 0xbb8d34800000000280c3d684b8eee3518000000000a030f5a12e3bb2d65000000000219ba3d3c2b2deb6040000000001e0365ed628b53594c0000000000b734f97202d11671000000000000baefb31f
def row5755 := decode 6 raw5755 aux5755
theorem quick5755 : rowQuick 5755 5 raw5755 aux5755 = true := by decide +kernel
theorem schedule5755 : ready row5755 = true := (rowQuick_ok quick5755).1
theorem fees5755 : scanFees sums 5755 6 raw5755 aux5755 = true := (rowQuick_ok quick5755).2
theorem rowOK5755 : Valid 5755 row5755 := valid alignment checked5755 schedule5755 fees5755
def raw5756 : ℕ := 0xffffffffef7ee63af8c3aba9b5333b63000000000000012b5304bb89f832af8500000000000000000000000000183a38ffffffffef7ee63af8c3aba9b5333b6300000000000000c19a3ec3ca5efa84d3000000000326be1a00000000000bff00ffffffffef7ee63af8c3aba9b5333b6300000000000000608cf0c00e11e69e6100000000078c15e70000000000043be2ffffffffef7ee63af8c3aba9b5333b63000000000000001d6c4e5ed6651ca0f40000000009e1ad970000000000010ef8ffffffffef7ee63af8c3aba9b5333b63000000000000000377fb23d0fe0a1448000000000aa20b5e0000000000001e1bffffffffef7ee63af8c3aba9b5333b63000000000000000001bf8f0b341dc7c6000000000aba95000000000000000000
theorem checked5756 : Label.scan 6 raw5756 = true := by decide +kernel
def aux5756 : ℕ := 0xbb8d34c00000000268b878193b2ee35170000000009a2e1e064ecbb3565400000000221f1c5c710aded6050000000001da67d7b9b8b53d9500000000000b4fdfb84ced13672000000000000b8ade006
def row5756 := decode 6 raw5756 aux5756
theorem quick5756 : rowQuick 5756 5 raw5756 aux5756 = true := by decide +kernel
theorem schedule5756 : ready row5756 = true := (rowQuick_ok quick5756).1
theorem fees5756 : scanFees sums 5756 6 raw5756 aux5756 = true := (rowQuick_ok quick5756).2
theorem rowOK5756 : Valid 5756 row5756 := valid alignment checked5756 schedule5756 fees5756
def raw5757 : ℕ := 0xffffffffef7ee63af8c4207491b847740000000000000127c485e73b218931b50000000000000000000000000017ef28ffffffffef7ee63af8c4207491b8477400000000000000bf2ad0c165f1c2d330000000000326ca6d00000000000bd9d6ffffffffef7ee63af8c4207491b84774000000000000005f7962d5e56742b9f600000000078c1b140000000000042ec4ffffffffef7ee63af8c4207491b84774000000000000001d183bdff1501c06330000000009e1aef80000000000010bb1ffffffffef7ee63af8c4207491b8477400000000000000036e27412364707df4000000000aa20b860000000000001dbeffffffffef7ee63af8c4207491b84774000000000000000001ba8fcf8767d304000000000aba95000000000000000000
theorem checked5757 : Label.scan 6 raw5757 = true := by decide +kernel
def aux5757 : ℕ := 0xbb8d350000000002614ae23c7eeee35180000000009852b88f1fbbb3d6580000000021b5309038c2def6060000000001d4a6cf897bb5459540000000000b2cc4750ced15673000000000000b67236a3
def row5757 := decode 6 raw5757 aux5757
theorem quick5757 : rowQuick 5757 5 raw5757 aux5757 = true := by decide +kernel
theorem schedule5757 : ready row5757 = true := (rowQuick_ok quick5757).1
theorem fees5757 : scanFees sums 5757 6 raw5757 aux5757 = true := (rowQuick_ok quick5757).2
theorem rowOK5757 : Valid 5757 row5757 := valid alignment checked5757 schedule5757 fees5757
def raw5758 : ℕ := 0xffffffffef7ee63af8c494dd9379066100000000000001243bc0934370aef0640000000000000000000000000017a4cbffffffffef7ee63af8c494dd9379066100000000000000bcc057c94d7b0d674f000000000326d6c000000000000bb503ffffffffef7ee63af8c494dd93790661000000000000005e676ecd94aa09cf5700000000078c204000000000000421c5ffffffffef7ee63af8c494dd93790661000000000000001cc4af190f9092e2df0000000009e1b0580000000000010871ffffffffef7ee63af8c494dd937906610000000000000003644c8c74d5187da2000000000aa20bae0000000000001d61ffffffffef7ee63af8c494dd93790661000000000000000001b590a41f23723e000000000aba95000000000000000000
theorem checked5758 : Label.scan 6 raw5758 = true := by decide +kernel
def aux5758 : ℕ := 0xbb8d35400000000259ef3150602ee3519000000000967bcc54180bb4565c00000000214c3c3c4d02df16070000000001cef3db67f8b54d9580000000000b09fdda762d17674000000000000b4369485
def row5758 := decode 6 raw5758 aux5758
theorem quick5758 : rowQuick 5758 5 raw5758 aux5758 = true := by decide +kernel
theorem schedule5758 : ready row5758 = true := (rowQuick_ok quick5758).1
theorem fees5758 : scanFees sums 5758 6 raw5758 aux5758 = true := (rowQuick_ok quick5758).2
theorem rowOK5758 : Valid 5758 row5758 := valid alignment checked5758 schedule5758 fees5758
def raw5759 : ℕ := 0xffffffffef7ee63af8c5064e42f7efd10000000000000120b81bb79f20a386ad00000000000000000000000000175b20ffffffffef7ee63af8c5064e42f7efd100000000000000ba5b1bf1abb4551976000000000326e31400000000000b908affffffffef7ee63af8c5064e42f7efd1000000000000005d578035a64b82507300000000078c256d00000000000414e5ffffffffef7ee63af8c5064e42f7efd1000000000000001c71c9c90bc7f3dfad0000000009e1b1b90000000000010539ffffffffef7ee63af8c5064e42f7efd100000000000000035aa79f11e2aff1b1000000000aa20bd60000000000001d06ffffffffef7ee63af8c5064e42f7efd1000000000000000001b0acfcc94c91bb000000000aba95000000000000000000
theorem checked5759 : Label.scan 6 raw5759 = true := by decide +kernel
def aux5759 : ℕ := 0xbb8d35800000000252a49d2d5baee351a00000000094a9274b56ebb4d6600000000020e44c938662df36080000000001c94e65adc4b55595c0000000000ae77fc3bcad19675000000000000b2073e3f
def row5759 := decode 6 raw5759 aux5759
theorem quick5759 : rowQuick 5759 5 raw5759 aux5759 = true := by decide +kernel
theorem schedule5759 : ready row5759 = true := (rowQuick_ok quick5759).1
theorem fees5759 : scanFees sums 5759 6 raw5759 aux5759 = true := (rowQuick_ok quick5759).2
theorem rowOK5759 : Valid 5759 row5759 := valid alignment checked5759 schedule5759 fees5759
def raw5760 : ℕ := 0xffffffffef7ee63af8c5775f34f2e1ef000000000000011d3a7058274f74053d00000000000000000000000000171226ffffffffef7ee63af8c5775f34f2e1ef00000000000000b7fb2bccc563f50619000000000326ef6700000000000b6c67ffffffffef7ee63af8c5775f34f2e1ef000000000000005c49ad09749165405a00000000078c2a9a0000000000040824ffffffffef7ee63af8c5775f34f2e1ef000000000000001c1f93a450f15559d70000000009e1b31a0000000000010209ffffffffef7ee63af8c5775f34f2e1ef000000000000000350fe3edae5dac493000000000aa20bfe0000000000001cabffffffffef7ee63af8c5775f34f2e1ef000000000000000001abc9655e64c2a6000000000aba95000000000000000000
theorem checked5760 : Label.scan 6 raw5760 = true := by decide +kernel
def aux5760 : ℕ := 0xbb8d35c0000000024b6bbc700deee351b00000000092daef1c037bb5566400000000207d50036a5edf56090000000001c3b66e1960b55d9600000000000ac562497bad1b676000000000000afd7ef16
def row5760 := decode 6 raw5760 aux5760
theorem quick5760 : rowQuick 5760 5 raw5760 aux5760 = true := by decide +kernel
theorem schedule5760 : ready row5760 = true := (rowQuick_ok quick5760).1
theorem fees5760 : scanFees sums 5760 6 raw5760 aux5760 = true := (rowQuick_ok quick5760).2
theorem rowOK5760 : Valid 5760 row5760 := valid alignment checked5760 schedule5760 fees5760
def raw5761 : ℕ := 0xffffffffef7ee63af8c5e6c63b6f3785000000000000011a1e842035e7ed146d0000000000000000000000000016d802ffffffffef7ee63af8c5e6c63b6f378500000000000000b5a01b7c72a09d679e000000000326fbba00000000000b489bffffffffef7ee63af8c5e6c63b6f3785000000000000005b3df82bfe7ba8fccf00000000078c2fc7000000000003fb82ffffffffef7ee63af8c5e6c63b6f3785000000000000001bcdf134a37f7a29f10000000009e1b47b000000000000fee0ffffffffef7ee63af8c5e6c63b6f37850000000000000003476c9546b166e45d000000000aa20c260000000000001c51ffffffffef7ee63af8c5e6c63b6f3785000000000000000001a6f397978a4b6b000000000aba95000000000000000000
theorem checked5761 : Label.scan 6 raw5761 = true := by decide +kernel
def aux5761 : ℕ := 0xbb8d360000000002470dc4a2ddaee351c00000000091c37128b76bb5d6680000000020174ae4fe4adf760a0000000001be2c89ca7ab5659640000000000aa38d5ee8ad1d677000000000000adaec93f
def row5761 := decode 6 raw5761 aux5761
theorem quick5761 : rowQuick 5761 5 raw5761 aux5761 = true := by decide +kernel
theorem schedule5761 : ready row5761 = true := (rowQuick_ok quick5761).1
theorem fees5761 : scanFees sums 5761 6 raw5761 aux5761 = true := (rowQuick_ok quick5761).2
theorem rowOK5761 : Valid 5761 row5761 := valid alignment checked5761 schedule5761 fees5761
def raw5762 : ℕ := 0xffffffffef7ee63af8c65483738cbf990000000000000114791ee2d5b03cf63a00000000000000000000000000169035ffffffffef7ee63af8c65483738cbf9900000000000000b47459f56d63f37fb4000000000319a4f200000000000b411cffffffffef7ee63af8c65483738cbf99000000000000005a3420f79981b0770b00000000078c34f4000000000003eefdffffffffef7ee63af8c65483738cbf99000000000000001b7cfe2ad962c287f80000000009e1b5dc000000000000fbbfffffffffef7ee63af8c65483738cbf9900000000000000033df361764ba4596d000000000aa20c4d0000000000001bf8ffffffffef7ee63af8c65483738cbf99000000000000000001a22ba2d72b9cc1000000000aba95000000000000000000
theorem checked5762 : Label.scan 6 raw5762 = true := by decide +kernel
def aux5762 : ℕ := 0xbb8d36400000000230f4dcdc9a6ee351c0000000008c3d3737269bb6566c00000000208f2c0e1442df960b0000000001b8aef85c0cb56d9680000000000a820cfa0dad1f678000000000000ab8bd39a
def row5762 := decode 6 raw5762 aux5762
theorem quick5762 : rowQuick 5762 5 raw5762 aux5762 = true := by decide +kernel
theorem schedule5762 : ready row5762 = true := (rowQuick_ok quick5762).1
theorem fees5762 : scanFees sums 5762 6 raw5762 aux5762 = true := (rowQuick_ok quick5762).2
theorem rowOK5762 : Valid 5762 row5762 := valid alignment checked5762 schedule5762 fees5762
def raw5763 : ℕ := 0xffffffffef7ee63af8c6c09b66d1b359000000000000010ee735ba30afab1d4e00000000000000000000000000164914ffffffffef7ee63af8c6c09b66d1b35900000000000000b21fb9ae969d5510a9000000000319b15b00000000000b1da1ffffffffef7ee63af8c6c09b66d1b35900000000000000592c4b3cd2173b14a600000000078c3a20000000000003e297ffffffffef7ee63af8c6c09b66d1b359000000000000001b2ca0e78323356bba0000000009e1b73c000000000000f8a5ffffffffef7ee63af8c6c09b66d1b3590000000000000003349262e697465460000000000aa20c750000000000001ba0ffffffffef7ee63af8c6c09b66d1b3590000000000000000019d716760081150000000000aba95000000000000000000
theorem checked5763 : Label.scan 6 raw5763 = true := by decide +kernel
def aux5763 : ℕ := 0xbb8d3680000000022a1543df4e6ee351d0000000008a8550f7d39bb6d6700000000020284f61beb6dfb60c0000000001b33f79b01eb57596c0000000000a60d53df22d21679000000000000a96efff8
def row5763 := decode 6 raw5763 aux5763
theorem quick5763 : rowQuick 5763 5 raw5763 aux5763 = true := by decide +kernel
theorem schedule5763 : ready row5763 = true := (rowQuick_ok quick5763).1
theorem fees5763 : scanFees sums 5763 6 raw5763 aux5763 = true := (rowQuick_ok quick5763).2
theorem rowOK5763 : Valid 5763 row5763 := valid alignment checked5763 schedule5763 fees5763
def raw5764 : ℕ := 0xffffffffef7ee63af8c72b0e2d12cf11000000000000010996e7bec0172ead650000000000000000000000000016029dffffffffef7ee63af8c72b0e2d12cf1100000000000000afd03682bd28da823c000000000319bdc400000000000afa7cffffffffef7ee63af8c72b0e2d12cf1100000000000000582673277eba9c8f6e00000000078c3f4d000000000003d64effffffffef7ee63af8c72b0e2d12cf11000000000000001adcf676893f930c210000000009e1b89d000000000000f593ffffffffef7ee63af8c72b0e2d12cf1100000000000000032b49b31671d317f0000000000aa20c9d0000000000001b49ffffffffef7ee63af8c72b0e2d12cf1100000000000000000198c4f4c5c914d4000000000aba95000000000000000000
theorem checked5764 : Label.scan 6 raw5764 = true := by decide +kernel
def aux5764 : ℕ := 0xbb8d36c0000000022345bab9646ee351e00000000088d16eae591bb75674000000001fc271898aa2dfd60d0000000001addc4d675cb57d9700000000000a3ff204802d2367a000000000000a758554f
def row5764 := decode 6 raw5764 aux5764
theorem quick5764 : rowQuick 5764 5 raw5764 aux5764 = true := by decide +kernel
theorem schedule5764 : ready row5764 = true := (rowQuick_ok quick5764).1
theorem fees5764 : scanFees sums 5764 6 raw5764 aux5764 = true := (rowQuick_ok quick5764).2
theorem rowOK5764 : Valid 5764 row5764 := valid alignment checked5764 schedule5764 fees5764
def raw5765 : ℕ := 0xffffffffef7ee63af8c7952571d8b21200000000000001048b3496a34077e5f50000000000000000000000000015bccfffffffffef7ee63af8c7952571d8b21200000000000000ac80ba17965fe0843e000000000319ca2d00000000000ad7aaffffffffef7ee63af8c7952571d8b2120000000000000057229cd39463360fe900000000078c447a000000000003ca22ffffffffef7ee63af8c7952571d8b212000000000000001a8de24002fa320ddc0000000009e1b9fe000000000000f288ffffffffef7ee63af8c7952571d8b212000000000000000321fbb198830f0a15000000000aa20cc50000000000001af2ffffffffef7ee63af8c7952571d8b212000000000000000001941891613747c6000000000aba95000000000000000000
theorem checked5765 : Label.scan 6 raw5765 = true := by decide +kernel
def aux5765 : ℕ := 0xbb8d3700000000021c86a567986ee351f0000000008721a959e61bb7d678000000001f5d8521e1eadff60e0000000001a88608a35ab5859740000000000a1f635a19ed2567b000000000000a541b172
def row5765 := decode 6 raw5765 aux5765
theorem quick5765 : rowQuick 5765 5 raw5765 aux5765 = true := by decide +kernel
theorem schedule5765 : ready row5765 = true := (rowQuick_ok quick5765).1
theorem fees5765 : scanFees sums 5765 6 raw5765 aux5765 = true := (rowQuick_ok quick5765).2
theorem rowOK5765 : Valid 5765 row5765 := valid alignment checked5765 schedule5765 fees5765
def raw5766 : ℕ := 0xffffffffef7ee63af8c7fc4434a4734000000000000000ffc364f37a1e2316f2000000000000000000000000001577a7ffffffffef7ee63af8c7fc4434a4734000000000000000abff0a9dec0e6868200000000002f252f500000000000b0503ffffffffef7ee63af8c7fc4434a473400000000000000057dcbeecf7fca18bd0000000000777af4d000000000003d8b1ffffffffef7ee63af8c7fc4434a47340000000000000001a3f808a9076453c520000000009e1bb07000000000000ef85ffffffffef7ee63af8c7fc4434a47340000000000000000318e3e2e691bc69f4000000000aa20ce30000000000001a9dffffffffef7ee63af8c7fc4434a473400000000000000000018f8844af02c077000000000aba95000000000000000000
theorem checked5766 : Label.scan 6 raw5766 = true := by decide +kernel
def aux5766 : ℕ := 0xbb8d374000000001ec909c03ef6ee351d00000000081b793fad0cbb8d67000000000206de4feb432e0160f0000000001c1c196937eb58d97800000000009ff2145f62d2767c000000000000a3379af3
def row5766 := decode 6 raw5766 aux5766
theorem quick5766 : rowQuick 5766 5 raw5766 aux5766 = true := by decide +kernel
theorem schedule5766 : ready row5766 = true := (rowQuick_ok quick5766).1
theorem fees5766 : scanFees sums 5766 6 raw5766 aux5766 = true := (rowQuick_ok quick5766).2
theorem rowOK5766 : Valid 5766 row5766 := valid alignment checked5766 schedule5766 fees5766
def raw5767 : ℕ := 0xffffffffef7ee63af8c86317a678e1ad00000000000000fb3e656d98c67d629f00000000000000000000000000153325ffffffffef7ee63af8c86317a678e1ad00000000000000a89b8ac7494622c22d0000000002f25f9f00000000000ae1d9ffffffffef7ee63af8c86317a678e1ad0000000000000056d7d6b4dbc4d45e74000000000777b49b000000000003cc6bffffffffef7ee63af8c86317a678e1ad0000000000000019f188c3a9d45c531f0000000009e1bc67000000000000ec88ffffffffef7ee63af8c86317a678e1ad00000000000000030fc58897afa8b49c000000000aa20d0b0000000000001a48ffffffffef7ee63af8c86317a678e1ad0000000000000000018af77018d1e8b9000000000aba95000000000000000000
theorem checked5767 : Label.scan 6 raw5767 = true := by decide +kernel
def aux5767 : ℕ := 0xbb8d378000000001e674c6bb236ee351e0000000008018d09cc12bb8d6740000000020063427304ae036100000000001bc2419e779b59597c00000000009df23ab102d2967d000000000000a12d47ba
def row5767 := decode 6 raw5767 aux5767
theorem quick5767 : rowQuick 5767 5 raw5767 aux5767 = true := by decide +kernel
theorem schedule5767 : ready row5767 = true := (rowQuick_ok quick5767).1
theorem fees5767 : scanFees sums 5767 6 raw5767 aux5767 = true := (rowQuick_ok quick5767).2
theorem rowOK5767 : Valid 5767 row5767 := valid alignment checked5767 schedule5767 fees5767
def raw5768 : ℕ := 0xffffffffef7ee63af8c8ac3bd5df529300000000000000f7152b7c1f601539b30000000000000000000000000015019affffffffef7ee63af8c8ac3bd5df529300000000000000a59778862c1c59eeb00000000002f26c4800000000000ac86affffffffef7ee63af8c8ac3bd5df52930000000000000056025bab16099b1f23000000000777b9e9000000000003c38affffffffef7ee63af8c8ac3bd5df52930000000000000019baa826ca19c761ef0000000009e1bdc8000000000000ea60ffffffffef7ee63af8c8ac3bd5df52930000000000000003094ff7ce86eb119b000000000aa20d330000000000001a0affffffffef7ee63af8c8ac3bd5df529300000000000000000187a24ccb487419000000000aba95000000000000000000
theorem checked5768 : Label.scan 6 raw5768 = true := by decide +kernel
def aux5768 : ℕ := 0xbb8d37c000000001e20c2605582ee351f0000000007eeca505c38bb8d678000000001fbb294170e2e056110000000001b8129aaa66b59d98000000000009c81219df6d2b67e0000000000009fb00801
def row5768 := decode 6 raw5768 aux5768
theorem quick5768 : rowQuick 5768 5 raw5768 aux5768 = true := by decide +kernel
theorem schedule5768 : ready row5768 = true := (rowQuick_ok quick5768).1
theorem fees5768 : scanFees sums 5768 6 raw5768 aux5768 = true := (rowQuick_ok quick5768).2
theorem rowOK5768 : Valid 5768 row5768 := valid alignment checked5768 schedule5768 fees5768
def raw5769 : ℕ := 0xffffffffef7ee63af8c8a62b50037da500000000000000f479c61f8ad782aa2e0000000000000000000000000015019affffffffef7ee63af8c8a62b50037da500000000000000a8c22404db18a0cd8a0000000002b2d36d00000000000b4aa0ffffffffef7ee63af8c8a62b50037da50000000000000059b60352eac39e34dd00000000073a9d0d00000000000411aaffffffffef7ee63af8c8a62b50037da5000000000000001c66fadd91b08dc8c90000000009ca3342000000000001046affffffffef7ee63af8c8a62b50037da500000000000000030a11881939388eb9000000000aa20d5b0000000000001a0affffffffef7ee63af8c8a62b50037da500000000000000000187a0061b3186ea000000000aba95000000000000000000
theorem checked5769 : Label.scan 6 raw5769 = true := by decide +kernel
def aux5769 : ℕ := 0xbb8d380000000001a3733c6f676ee351a00000000082e247daff0bb8d65c0000000020b891f6bfc2e1360c0000000001f42c494f90b5a59840000000000c59e4ca362d2d67f0000000000009faf039d
def row5769 := decode 6 raw5769 aux5769
theorem quick5769 : rowQuick 5769 5 raw5769 aux5769 = true := by decide +kernel
theorem schedule5769 : ready row5769 = true := (rowQuick_ok quick5769).1
theorem fees5769 : scanFees sums 5769 6 raw5769 aux5769 = true := (rowQuick_ok quick5769).2
theorem rowOK5769 : Valid 5769 row5769 := valid alignment checked5769 schedule5769 fees5769
def raw5770 : ℕ := 0xffffffffef7ee63af8c8a01a9e482deb00000000000000f21d78b97ca4e4de340000000000000000000000000015019affffffffef7ee63af8c8a01a9e482deb00000000000000a5546dc3f670b4b43f0000000002cc01d300000000000b168affffffffef7ee63af8c8a01a9e482deb0000000000000058ed66e016f31a0b3d00000000073aa2bf00000000000411aaffffffffef7ee63af8c8a01a9e482deb000000000000001c6cae16271ca904450000000009ca34c9000000000001046affffffffef7ee63af8c8a01a9e482deb00000000000000030ad4518bd7cd5d95000000000aa20d830000000000001a0affffffffef7ee63af8c8a01a9e482deb000000000000000001879dbf6b1a99ba000000000aba95000000000000000000
theorem checked5770 : Label.scan 6 raw5770 = true := by decide +kernel
def aux5770 : ℕ := 0xbb8d384000000001bbd82d7ce32ee351d0000000007c700711fa0bb8d660000000001f1c01c47e82e1560d0000000001f4291b4120b5ad9880000000000c59d0b49c2d2f6800000000000009fadff39
def row5770 := decode 6 raw5770 aux5770
theorem quick5770 : rowQuick 5770 5 raw5770 aux5770 = true := by decide +kernel
theorem schedule5770 : ready row5770 = true := (rowQuick_ok quick5770).1
theorem fees5770 : scanFees sums 5770 6 raw5770 aux5770 = true := (rowQuick_ok quick5770).2
theorem rowOK5770 : Valid 5770 row5770 := valid alignment checked5770 schedule5770 fees5770
def raw5771 : ℕ := 0xffffffffef7ee63af8c89a09c0ad636400000000000000effb5c96de315c89ec0000000000000000000000000015019affffffffef7ee63af8c89a09c0ad6364000000000000009e544b9debd934d3dc00000000031a118800000000000a7a4affffffffef7ee63af8c89a09c0ad636400000000000000553b254645bc9b1e880000000007634d65000000000003dd95ffffffffef7ee63af8c89a09c0ad6364000000000000001bff4c9543720b08770000000009ca3650000000000001046affffffffef7ee63af8c89a09c0ad636400000000000000030b950f1a535ad472000000000aa20dab0000000000001a0affffffffef7ee63af8c89a09c0ad6364000000000000000001879b78bb03ac8b000000000aba95000000000000000000
theorem checked5771 : Label.scan 6 raw5771 = true := by decide +kernel
def aux5771 : ℕ := 0xbb8d3880000000020a866b43282ee352500000000082a19ad0ca0bb8d67c000000001c570f6fff46e1760e0000000001b5dd23949fb5b598c0000000000c59bc9f022d316810000000000009facfad5
def row5771 := decode 6 raw5771 aux5771
theorem quick5771 : rowQuick 5771 5 raw5771 aux5771 = true := by decide +kernel
theorem schedule5771 : ready row5771 = true := (rowQuick_ok quick5771).1
theorem fees5771 : scanFees sums 5771 6 raw5771 aux5771 = true := (rowQuick_ok quick5771).2
theorem rowOK5771 : Valid 5771 row5771 := valid alignment checked5771 schedule5771 fees5771
def raw5772 : ℕ := 0xffffffffef7ee63af8c893f8b7331e1000000000000000ee1905d5dd237e5a100000000000000000000000000015019affffffffef7ee63af8c893f8b7331e10000000000000009a7831998a561d0add00000000034298b000000000000a2c2affffffffef7ee63af8c893f8b7331e1000000000000000533b9cc14f5fd55d23000000000777cf23000000000003c38affffffffef7ee63af8c893f8b7331e10000000000000001b9bbeb818a40268310000000009ca37d8000000000001046affffffffef7ee63af8c893f8b7331e1000000000000000030c55637c829ffb2f000000000aa20dd30000000000001a0affffffffef7ee63af8c893f8b7331e100000000000000000018799320aecbf5c000000000aba95000000000000000000
theorem checked5772 : Label.scan 6 raw5772 = true := by decide +kernel
def aux5772 : ℕ := 0xbb8d38c000000002351cd0d3d02ee352a0000000008d473434f40bb8d688000000001af78612bfe2e1960f00000000019825f58868b5bd9900000000000c59a87ac22d336820000000000009fabf671
def row5772 := decode 6 raw5772 aux5772
theorem quick5772 : rowQuick 5772 5 raw5772 aux5772 = true := by decide +kernel
theorem schedule5772 : ready row5772 = true := (rowQuick_ok quick5772).1
theorem fees5772 : scanFees sums 5772 6 raw5772 aux5772 = true := (rowQuick_ok quick5772).2
theorem rowOK5772 : Valid 5772 row5772 := valid alignment checked5772 schedule5772 fees5772
def raw5773 : ℕ := 0xffffffffef7ee63af8b92df520ee87d400000000000000ec76eabd6e95f9a96d0000000000000000000000000015019affffffffef7ee63af8b92df520ee87d4000000000000008b3e897fe75d9a68e600000000041bc913000000000008a58affffffffef7ee63af8b92df520ee87d40000000000000048cbaaf4a388e3f3380000000007f508d4000000000003274affffffffef7ee63af8b92df520ee87d400000000000000163f4a285f7778583e0000000009f96bf2000000000000d055ffffffffef7ee63af8b92df520ee87d40000000000000002ed8045fdc92ac255000000000aa20dfb0000000000001a0affffffffef7ee63af8b92df520ee87d40000000000000000017cad76dc129200000000000aba95000000000000000000
theorem checked5773 : Label.scan 6 raw5773 = true := by decide +kernel
def aux5773 : ℕ := 0xbb8d3900000000032c7aae36532ee3540000000000cb1eab8d94cbb3d6d80000000015242275ee42e0161d00000000012e0b6ebbeeb5c59940000000000781499dea6d356830000000000009faaf20d
def row5773 := decode 6 raw5773 aux5773
theorem quick5773 : rowQuick 5773 5 raw5773 aux5773 = true := by decide +kernel
theorem schedule5773 : ready row5773 = true := (rowQuick_ok quick5773).1
theorem fees5773 : scanFees sums 5773 6 raw5773 aux5773 = true := (rowQuick_ok quick5773).2
theorem rowOK5773 : Valid 5773 row5773 := valid alignment checked5773 schedule5773 fees5773
def raw5774 : ℕ := 0xffffffffef7ee63af8b92e296df7b63600000000000000eb0e509e07df4b3d9a0000000000000000000000000015019affffffffef7ee63af8b92e296df7b636000000000000008ae0e78b1509b6c64900000000041bd3d9000000000008a58affffffffef7ee63af8b92e296df7b6360000000000000048c9df5a81ae9a713b0000000007f50d56000000000003274affffffffef7ee63af8b92e296df7b63600000000000000164032d67a4aae473b0000000009f96d2c000000000000d055ffffffffef7ee63af8b92e296df7b6360000000000000002ee3f544e4b7d95f8000000000aa20e220000000000001a0affffffffef7ee63af8b92e296df7b6360000000000000000017cab3ebc10fc51000000000aba95000000000000000000
theorem checked5774 : Label.scan 6 raw5774 = true := by decide +kernel
def aux5774 : ℕ := 0xbb8d3940000000032c8300b3992ee3541000000000cb20c02ce64bb456dc000000001524000ae542e0361e00000000012e098366f4b5cd99800000000007813d60c16d376840000000000009fa9f42b
def row5774 := decode 6 raw5774 aux5774
theorem quick5774 : rowQuick 5774 5 raw5774 aux5774 = true := by decide +kernel
theorem schedule5774 : ready row5774 = true := (rowQuick_ok quick5774).1
theorem fees5774 : scanFees sums 5774 6 raw5774 aux5774 = true := (rowQuick_ok quick5774).2
theorem rowOK5774 : Valid 5774 row5774 := valid alignment checked5774 schedule5774 fees5774
def raw5775 : ℕ := 0xffffffffef7ee63af8b92e5ee6e1b98100000000000000e9e026f0e11c0307320000000000000000000000000015019affffffffef7ee63af8b92e5ee6e1b981000000000000008aad2c84453dc0535300000000041bde9f000000000008a58affffffffef7ee63af8b92e5ee6e1b9810000000000000048db74a22f72340d8e0000000007f511d9000000000003274affffffffef7ee63af8b92e5ee6e1b981000000000000001645adac9a844886230000000009f96e67000000000000d055ffffffffef7ee63af8b92e5ee6e1b9810000000000000002eefd4399151fd0df000000000aa20e4a0000000000001a0affffffffef7ee63af8b92e5ee6e1b9810000000000000000017ca8f80bfa0f22000000000aba95000000000000000000
theorem checked5775 : Label.scan 6 raw5775 = true := by decide +kernel
def aux5775 : ℕ := 0xbb8d3980000000032c8b5330df2ee3542000000000cb22d4cc37cbb4d6e0000000001523dda55a82e0561f00000000012e079811fab5d599c00000000007813123986d396850000000000009fa8efc7
def row5775 := decode 6 raw5775 aux5775
theorem quick5775 : rowQuick 5775 5 raw5775 aux5775 = true := by decide +kernel
theorem schedule5775 : ready row5775 = true := (rowQuick_ok quick5775).1
theorem fees5775 : scanFees sums 5775 6 raw5775 aux5775 = true := (rowQuick_ok quick5775).2
theorem rowOK5775 : Valid 5775 row5775 := valid alignment checked5775 schedule5775 fees5775
def raw5776 : ℕ := 0xffffffffef7ee63af8b92e9433ec420000000000000000e8f0cf9e554a648be500000000000000000000000000150ea0ffffffffef7ee63af8b92e9433ec4200000000000000008b6294d11ac5f8f89b00000000040cac05000000000008bf95ffffffffef7ee63af8b92e9433ec42000000000000000048ecda8514be6ebb2f0000000007f5165c000000000003274affffffffef7ee63af8b92e9433ec420000000000000000164b23be8072155fc70000000009f96fa1000000000000d055ffffffffef7ee63af8b92e9433ec42000000000000000002efbd2bdddfe95a09000000000aa20e720000000000001a0affffffffef7ee63af8b92e9433ec42000000000000000000017ca6b15be321f2000000000aba95000000000000000000
theorem checked5776 : Label.scan 6 raw5776 = true := by decide +kernel
def aux5776 : ℕ := 0xbb8d39c0000000031d825dcef3aee3541000000000c7609773bcebb556e40000000015dd37edcf82e0762000000000012e05ac2743b5dd9a0000000000078124f1d3ed3b6860000000000009fa7eb63
def row5776 := decode 6 raw5776 aux5776
theorem quick5776 : rowQuick 5776 5 raw5776 aux5776 = true := by decide +kernel
theorem schedule5776 : ready row5776 = true := (rowQuick_ok quick5776).1
theorem fees5776 : scanFees sums 5776 6 raw5776 aux5776 = true := (rowQuick_ok quick5776).2
theorem rowOK5776 : Valid 5776 row5776 := valid alignment checked5776 schedule5776 fees5776
def raw5777 : ℕ := 0xffffffffef7ee63af8b92ec955174fb200000000000000e7d783871790da1dd000000000000000000000000000150ea0ffffffffef7ee63af8b92ec955174fb2000000000000008b30882accb5bf05a600000000040cb6e3000000000008bf95ffffffffef7ee63af8b92ec955174fb20000000000000048fe106155a8c165ed0000000007f51ade000000000003274affffffffef7ee63af8b92ec955174fb200000000000000165092a79e3b6932bb0000000009f970db000000000000d055ffffffffef7ee63af8b92ec955174fb20000000000000002f07c199e2bd22513000000000aa20e9a0000000000001a0affffffffef7ee63af8b92ec955174fb20000000000000000017ca46aabcc34c3000000000aba95000000000000000000
theorem checked5777 : Label.scan 6 raw5777 = true := by decide +kernel
def aux5777 : ℕ := 0xbb8d3a00000000031d8ab9fe8c6ee3542000000000c762ae7fa31bb5d6e80000000015dd1459528ee0962100000000012e03c0d249b5e59a4000000000078118c00fad3d6870000000000009fa6e6ff
def row5777 := decode 6 raw5777 aux5777
theorem quick5777 : rowQuick 5777 5 raw5777 aux5777 = true := by decide +kernel
theorem schedule5777 : ready row5777 = true := (rowQuick_ok quick5777).1
theorem fees5777 : scanFees sums 5777 6 raw5777 aux5777 = true := (rowQuick_ok quick5777).2
theorem rowOK5777 : Valid 5777 row5777 := valid alignment checked5777 schedule5777 fees5777
def raw5778 : ℕ := 0xffffffffef7ee63af8b92efe4a62e29700000000000000e6fbb4795f8cd846a800000000000000000000000000150ea0ffffffffef7ee63af8b92efe4a62e297000000000000008b073e2b0a80f10ef800000000040cc1c2000000000008bf95ffffffffef7ee63af8b92efe4a62e29700000000000000490f165f28e81ee6c40000000007f51f61000000000003274affffffffef7ee63af8b92efe4a62e297000000000000001655fc3a0621817c730000000009f97215000000000000d055ffffffffef7ee63af8b92efe4a62e2970000000000000002f13ac690137e280c000000000aa20ec20000000000001a0affffffffef7ee63af8b92efe4a62e2970000000000000000017ca223fbb54794000000000aba95000000000000000000
theorem checked5778 : Label.scan 6 raw5778 = true := by decide +kernel
def aux5778 : ℕ := 0xbb8d3a40000000031d9316f315aee3543000000000c764c5bcc56bb656ec0000000015dcf0c4d59ae0b62200000000012e01d4e791b5ed9a800000000007810c8e4b2d3f6880000000000009fa5e29b
def row5778 := decode 6 raw5778 aux5778
theorem quick5778 : rowQuick 5778 5 raw5778 aux5778 = true := by decide +kernel
theorem schedule5778 : ready row5778 = true := (rowQuick_ok quick5778).1
theorem fees5778 : scanFees sums 5778 6 raw5778 aux5778 = true := (rowQuick_ok quick5778).2
theorem rowOK5778 : Valid 5778 row5778 := valid alignment checked5778 schedule5778 fees5778
def raw5779 : ℕ := 0xffffffffef7ee63af8b92f3313cefab000000000000000e631a42494635da51900000000000000000000000000150ea0ffffffffef7ee63af8b92f3313cefab000000000000000912eaaa7c9e4eabb570000000003a5300e00000000000975e0ffffffffef7ee63af8b92f3313cefab0000000000000004e6776eb855eed06d50000000007b60e3e000000000003756affffffffef7ee63af8b92f3313cefab00000000000000018f84d167f2e1480f10000000009e1ccf1000000000000ea60ffffffffef7ee63af8b92f3313cefab00000000000000002f1f8e88c88fc8b42000000000aa20eea0000000000001a0affffffffef7ee63af8b92f3313cefab00000000000000000017c9fdd4b9e5a64000000000aba95000000000000000000
theorem checked5779 : Label.scan 6 raw5779 = true := by decide +kernel
def aux5779 : ℕ := 0xbb8d3a8000000002a45e1065a82ee353a000000000a91784196a0bb8d6c800000000186714e66a22e1b61c00000000016154e9a900b5f59ac00000000009c763079aad416890000000000009fa4de37
def row5779 := decode 6 raw5779 aux5779
theorem quick5779 : rowQuick 5779 5 raw5779 aux5779 = true := by decide +kernel
theorem schedule5779 : ready row5779 = true := (rowQuick_ok quick5779).1
theorem fees5779 : scanFees sums 5779 6 raw5779 aux5779 = true := (rowQuick_ok quick5779).2
theorem rowOK5779 : Valid 5779 row5779 := valid alignment checked5779 schedule5779 fees5779
def raw5780 : ℕ := 0xffffffffef7ee63af8b92f67b15b97fc00000000000000e56792e87d2a021da800000000000000000000000000150ea0ffffffffef7ee63af8b92f67b15b97fc0000000000000090f541e07b396cda300000000003a53b9500000000000975e0ffffffffef7ee63af8b92f67b15b97fc000000000000004e79573635fb12308d0000000007b61327000000000003756affffffffef7ee63af8b92f67b15b97fc0000000000000018fe40fabbf3af193d0000000009e1ce52000000000000ea60ffffffffef7ee63af8b92f67b15b97fc0000000000000002f2b7d879067acb3f000000000aa20f120000000000001a0affffffffef7ee63af8b92f67b15b97fc0000000000000000017c9d969b876d35000000000aba95000000000000000000
theorem checked5780 : Label.scan 6 raw5780 = true := by decide +kernel
def aux5780 : ℕ := 0xbb8d3ac000000002a4666b427c2ee353b000000000a9199ad09f0bb8d6cc000000001866ed2f5d4ee1d61d00000000016152aaea2cb5fd9b000000000009c7531c082d4368a0000000000009fa3d9d3
def row5780 := decode 6 raw5780 aux5780
theorem quick5780 : rowQuick 5780 5 raw5780 aux5780 = true := by decide +kernel
theorem schedule5780 : ready row5780 = true := (rowQuick_ok quick5780).1
theorem fees5780 : scanFees sums 5780 6 raw5780 aux5780 = true := (rowQuick_ok quick5780).2
theorem rowOK5780 : Valid 5780 row5780 := valid alignment checked5780 schedule5780 fees5780
def raw5781 : ℕ := 0xffffffffef7ee63af8b92f9c2308ba7c00000000000000e4cd0da24def06f67000000000000000000000000000150ea0ffffffffef7ee63af8b92f9c2308ba7c0000000000000090bd09787b664252d50000000003a5471c00000000000975e0ffffffffef7ee63af8b92f9c2308ba7c000000000000004e8aff3c85571a13350000000007b61810000000000003756affffffffef7ee63af8b92f9c2308ba7c0000000000000019042cd54a0caecfea0000000009e1cfb3000000000000ea60ffffffffef7ee63af8b92f9c2308ba7c0000000000000002f3755364f50fa4b3000000000aa20f3a0000000000001a0affffffffef7ee63af8b92f9c2308ba7c0000000000000000017c9b4feb708006000000000aba95000000000000000000
theorem checked5781 : Label.scan 6 raw5781 = true := by decide +kernel
def aux5781 : ℕ := 0xbb8d3b0000000002a46ec61f502ee353c000000000a91bb187d40bb8d6d0000000001866c578507ae1f61e000000000161506c2b58b6059b400000000009c7433075ed4568b0000000000009fa2d56f
def row5781 := decode 6 raw5781 aux5781
theorem quick5781 : rowQuick 5781 5 raw5781 aux5781 = true := by decide +kernel
theorem schedule5781 : ready row5781 = true := (rowQuick_ok quick5781).1
theorem fees5781 : scanFees sums 5781 6 raw5781 aux5781 = true := (rowQuick_ok quick5781).2
theorem rowOK5781 : Valid 5781 row5781 := valid alignment checked5781 schedule5781 fees5781
def raw5782 : ℕ := 0xffffffffef7ee63af8b92fd068d6622f00000000000000e43c579df53462df1400000000000000000000000000150ea0ffffffffef7ee63af8b92fd068d6622f000000000000009160da0440f4eb7289000000000396f58c0000000000098feaffffffffef7ee63af8b92fd068d6622f000000000000004e9c70966a71e8674a0000000007b61cf9000000000003756affffffffef7ee63af8b92fd068d6622f00000000000000190a1032f7dbbd47890000000009e1d113000000000000ea60ffffffffef7ee63af8b92fd068d6622f0000000000000002f43376afa5264a66000000000aa20f620000000000001a0affffffffef7ee63af8b92fd068d6622f0000000000000000017c99093b5992d6000000000aba95000000000000000000
theorem checked5782 : Label.scan 6 raw5782 = true := by decide +kernel
def aux5782 : ℕ := 0xbb8d3b40000000029436731798aee353c000000000a50d9cc5e62bb8d6d40000000019282622c882e2161f0000000001614e2cc9c1b60d9b800000000009c73351e8ed4768c0000000000009fa1d10b
def row5782 := decode 6 raw5782 aux5782
theorem quick5782 : rowQuick 5782 5 raw5782 aux5782 = true := by decide +kernel
theorem schedule5782 : ready row5782 = true := (rowQuick_ok quick5782).1
theorem fees5782 : scanFees sums 5782 6 raw5782 aux5782 = true := (rowQuick_ok quick5782).2
theorem rowOK5782 : Valid 5782 row5782 := valid alignment checked5782 schedule5782 fees5782
def raw5783 : ℕ := 0xffffffffef7ee63af8b9300482c48f1500000000000000e3b4d6a7c9b828071800000000000000000000000000150ea0ffffffffef7ee63af8b9300482c48f1500000000000000912861a23bb78e91de000000000397012b0000000000098feaffffffffef7ee63af8b9300482c48f15000000000000004eadaae24aedbb246c0000000007b621e3000000000003756affffffffef7ee63af8b9300482c48f1500000000000000190fea5de24c9727c60000000009e1d274000000000000ea60ffffffffef7ee63af8b9300482c48f150000000000000002f4f24195cc521fd7000000000aa20f8a0000000000001a0affffffffef7ee63af8b9300482c48f150000000000000000017c96c28b42a5a8000000000aba95000000000000000000
theorem checked5783 : Label.scan 6 raw5783 = true := by decide +kernel
def aux5783 : ℕ := 0xbb8d3b8000000002943ecc6fe96ee353d000000000a50fb31bfa5bb8d6d8000000001927fd330c02e236200000000001614bed682bb6159bc00000000009c72366566d4968d0000000000009fa0cca7
def row5783 := decode 6 raw5783 aux5783
theorem quick5783 : rowQuick 5783 5 raw5783 aux5783 = true := by decide +kernel
theorem schedule5783 : ready row5783 = true := (rowQuick_ok quick5783).1
theorem fees5783 : scanFees sums 5783 6 raw5783 aux5783 = true := (rowQuick_ok quick5783).2
theorem rowOK5783 : Valid 5783 row5783 := valid alignment checked5783 schedule5783 fees5783
def raw5784 : ℕ := 0xffffffffef7ee63af8b9303870d3412f00000000000000e33688e5149c7ac93500000000000000000000000000150ea0ffffffffef7ee63af8b9303870d3412f0000000000000090f11ca7120a8c4a020000000003970cc90000000000098feaffffffffef7ee63af8b9303870d3412f000000000000004ebeae32a35a38d76c0000000007b626cc000000000003756affffffffef7ee63af8b9303870d3412f000000000000001915bbb71b4227b61e0000000009e1d3d5000000000000ea60ffffffffef7ee63af8b9303870d3412f0000000000000002f5afbc963922948c000000000aa20fb20000000000001a0affffffffef7ee63af8b9303870d3412f0000000000000000017c947bdb2bb878000000000aba95000000000000000000
theorem checked5784 : Label.scan 6 raw5784 = true := by decide +kernel
def aux5784 : ℕ := 0xbb8d3bc000000002944725104eaee353e000000000a511c94413abb8d6dc000000001927d4434f82e2562100000000016149aea957b61d9c000000000009c7137ac42d4b68e0000000000009f9fc843
def row5784 := decode 6 raw5784 aux5784
theorem quick5784 : rowQuick 5784 5 raw5784 aux5784 = true := by decide +kernel
theorem schedule5784 : ready row5784 = true := (rowQuick_ok quick5784).1
theorem fees5784 : scanFees sums 5784 6 raw5784 aux5784 = true := (rowQuick_ok quick5784).2
theorem rowOK5784 : Valid 5784 row5784 := valid alignment checked5784 schedule5784 fees5784
def raw5785 : ℕ := 0xffffffffef7ee63af8b9306ae1a290bd00000000000000e2c0481ce17edbe8d600000000000000000000000000150ea0ffffffffef7ee63af8b9306ae1a290bd0000000000000090bb09b4abb24818f200000000039718680000000000098feaffffffffef7ee63af8b9306ae1a290bd000000000000004ecf7a0636330cc15b0000000007b62bb5000000000003756affffffffef7ee63af8b9306ae1a290bd00000000000000191b836fc45782e9d60000000009e1d536000000000000ea60ffffffffef7ee63af8b9306ae1a290bd0000000000000002f66db9a6de163f17000000000aa20fd90000000000001a0affffffffef7ee63af8b9306ae1a290bd0000000000000000017c9243bd66ffa6000000000aba95000000000000000000
theorem checked5785 : Label.scan 6 raw5785 = true := by decide +kernel
def aux5785 : ℕ := 0xbb8d3c0000000002944f7e689f2ee353f000000000a513df9a27cbb8d6e0000000001927ab4d7882e27622000000000161476fea83b6259c400000000009c703822c6d4d68f0000000000009f9eca62
def row5785 := decode 6 raw5785 aux5785
theorem quick5785 : rowQuick 5785 5 raw5785 aux5785 = true := by decide +kernel
theorem schedule5785 : ready row5785 = true := (rowQuick_ok quick5785).1
theorem fees5785 : scanFees sums 5785 6 raw5785 aux5785 = true := (rowQuick_ok quick5785).2
theorem rowOK5785 : Valid 5785 row5785 := valid alignment checked5785 schedule5785 fees5785
def raw5786 : ℕ := 0xffffffffef7ee63af8b9309e787ebcc200000000000000e252312f69e41353c100000000000000000000000000150ea0ffffffffef7ee63af8b9309e787ebcc2000000000000009223c640911418a38400000000037abe74000000000009c400ffffffffef7ee63af8b9309e787ebcc2000000000000005094f8359e42f695b20000000007a162420000000000038f75ffffffffef7ee63af8b9309e787ebcc200000000000000192141a286cea6685c0000000009e1d697000000000000ea60ffffffffef7ee63af8b9309e787ebcc20000000000000002f72b74b23ce302bf000000000aa210010000000000001a0affffffffef7ee63af8b9309e787ebcc20000000000000000017c8ffd0d501277000000000aba95000000000000000000
theorem checked5786 : Label.scan 6 raw5786 = true := by decide +kernel
def aux5786 : ℕ := 0xbb8d3c4000000002749d6c09082ee353d0000000009d275b02420bb8d6d80000000019c1f114c8dee2962300000000017d28bb94ffb62d9c800000000009c6f39699ed4f6900000000000009f9dc5fe
def row5786 := decode 6 raw5786 aux5786
theorem quick5786 : rowQuick 5786 5 raw5786 aux5786 = true := by decide +kernel
theorem schedule5786 : ready row5786 = true := (rowQuick_ok quick5786).1
theorem fees5786 : scanFees sums 5786 6 raw5786 aux5786 = true := (rowQuick_ok quick5786).2
theorem rowOK5786 : Valid 5786 row5786 := valid alignment checked5786 schedule5786 fees5786
def raw5787 : ℕ := 0xffffffffef7ee63af8b930d1e37b6dfb00000000000000e1eb5a27cb13b9189200000000000000000000000000150ea0ffffffffef7ee63af8b930d1e37b6dfb0000000000000092b5aa874fd4af8bba00000000036cc17f000000000009de0affffffffef7ee63af8b930d1e37b6dfb0000000000000050a5b04b44200d8b2a0000000007a1674d0000000000038f75ffffffffef7ee63af8b930d1e37b6dfb000000000000001926f56988d0f79a900000000009e1d7f7000000000000ea60ffffffffef7ee63af8b930d1e37b6dfb0000000000000002f7e8c8b82e966833000000000aa210290000000000001a0affffffffef7ee63af8b930d1e37b6dfb0000000000000000017c8db65d392547000000000aba95000000000000000000
theorem checked5787 : Label.scan 6 raw5787 = true := by decide +kernel
def aux5787 : ℕ := 0xbb8d3c8000000002652b676306eee353d000000000994ad9d8c1bbb8d6dc000000001a865ffd44eae2b62400000000017d264eb3fdb6359cc00000000009c6e3b80ced516910000000000009f9cc19a
def row5787 := decode 6 raw5787 aux5787
theorem quick5787 : rowQuick 5787 5 raw5787 aux5787 = true := by decide +kernel
theorem schedule5787 : ready row5787 = true := (rowQuick_ok quick5787).1
theorem fees5787 : scanFees sums 5787 6 raw5787 aux5787 = true := (rowQuick_ok quick5787).2
theorem rowOK5787 : Valid 5787 row5787 := valid alignment checked5787 schedule5787 fees5787
def raw5788 : ℕ := 0xffffffffef7ee63af8b931052298a46700000000000000e18b6312415e23466100000000000000000000000000150ea0ffffffffef7ee63af8b931052298a46700000000000000927b811c96ab3b99d600000000036ccd62000000000009de0affffffffef7ee63af8b931052298a4670000000000000050b62f62a38a93640b0000000007a16c580000000000038f75ffffffffef7ee63af8b931052298a46700000000000000192ca0145491a9c6ea0000000009e1d958000000000000ea60ffffffffef7ee63af8b931052298a4670000000000000002f8a5b5b8b3306f75000000000aa210510000000000001a0affffffffef7ee63af8b931052298a4670000000000000000017c8b6fad223818000000000aba95000000000000000000
theorem checked5788 : Label.scan 6 raw5788 = true := by decide +kernel
def aux5788 : ℕ := 0xbb8d3cc0000000026533b78b76eee353e000000000994cede2ddbbb8d6e0000000001a8634d37932e2d62500000000017d23e27c40b63d9d000000000009c6d3cc7aad536920000000000009f9bbd36
def row5788 := decode 6 raw5788 aux5788
theorem quick5788 : rowQuick 5788 5 raw5788 aux5788 = true := by decide +kernel
theorem schedule5788 : ready row5788 = true := (rowQuick_ok quick5788).1
theorem fees5788 : scanFees sums 5788 6 raw5788 aux5788 = true := (rowQuick_ok quick5788).2
theorem rowOK5788 : Valid 5788 row5788 := valid alignment checked5788 schedule5788 fees5788
def raw5789 : ℕ := 0xffffffffef7ee63af8b9313835d6600600000000000000e13204f1e56565c77e00000000000000000000000000150ea0ffffffffef7ee63af8b9313835d66006000000000000009242960f82692d1dd900000000036cd946000000000009de0affffffffef7ee63af8b9313835d660060000000000000050c676ce47d63f4aa40000000007a171630000000000038f75ffffffffef7ee63af8b9313835d660060000000000000019323fa2e41efc4e5e0000000009e1dab9000000000000ea60ffffffffef7ee63af8b9313835d660060000000000000002f9636ce766d678da000000000aa210790000000000001a0affffffffef7ee63af8b9313835d660060000000000000000017c8928fd0b4aea000000000aba95000000000000000000
theorem checked5789 : Label.scan 6 raw5789 = true := by decide +kernel
def aux5789 : ℕ := 0xbb8d3d0000000002653c0866f06ee353f000000000994f0219bc1bb8d6e4000000001a8609a35ee6e2f62600000000017d21764484b6459d400000000009c6c3e0e82d556930000000000009f9ab8d2
def row5789 := decode 6 raw5789 aux5789
theorem quick5789 : rowQuick 5789 5 raw5789 aux5789 = true := by decide +kernel
theorem schedule5789 : ready row5789 = true := (rowQuick_ok quick5789).1
theorem fees5789 : scanFees sums 5789 6 raw5789 aux5789 = true := (rowQuick_ok quick5789).2
theorem rowOK5789 : Valid 5789 row5789 := valid alignment checked5789 schedule5789 fees5789
def raw5790 : ℕ := 0xffffffffef7ee63af8b9316b1d34a0d900000000000000e0debcd2c92584b41f00000000000000000000000000150ea0ffffffffef7ee63af8b9316b1d34a0d900000000000000920ae5ec5572dcdd9000000000036ce52a000000000009de0affffffffef7ee63af8b9316b1d34a0d90000000000000050d68586d137cad4650000000007a1766f0000000000038f75ffffffffef7ee63af8b9316b1d34a0d9000000000000001937d41b0d32e9836b0000000009e1dc1a000000000000ea60ffffffffef7ee63af8b9316b1d34a0d90000000000000002fa1f8b93143eb2e5000000000aa210a10000000000001a0affffffffef7ee63af8b9316b1d34a0d90000000000000000017c86e24cf45dba000000000aba95000000000000000000
theorem checked5790 : Label.scan 6 raw5790 = true := by decide +kernel
def aux5790 : ℕ := 0xbb8d3d40000000026544594269eee3540000000000995116509a7bb8d6e8000000001a85de79932ee3162700000000017d1f096382b64d9d800000000009c6b3f555ed576940000000000009f99b46e
def row5790 := decode 6 raw5790 aux5790
theorem quick5790 : rowQuick 5790 5 raw5790 aux5790 = true := by decide +kernel
theorem schedule5790 : ready row5790 = true := (rowQuick_ok quick5790).1
theorem fees5790 : scanFees sums 5790 6 raw5790 aux5790 = true := (rowQuick_ok quick5790).2
theorem rowOK5790 : Valid 5790 row5790 := valid alignment checked5790 schedule5790 fees5790
def raw5791 : ℕ := 0xffffffffef7ee63af8b9319dd8b366e000000000000000e0de99772b465c507d00000000000000000000000000151ba5ffffffffef7ee63af8b9319dd8b366e00000000000000091d472b3ce1488b68400000000036cf10d000000000009de0affffffffef7ee63af8b9319dd8b366e00000000000000050e735a364cf731ab20000000007a17b7a0000000000038f75ffffffffef7ee63af8b9319dd8b366e000000000000000193d6c9076c5a6ef5b0000000009e1dd7b000000000000ea60ffffffffef7ee63af8b9319dd8b366e00000000000000002fadc73d8f70d98a0000000000aa210c90000000000001a0affffffffef7ee63af8b9319dd8b366e00000000000000000017c849b9cdd708a000000000aba95000000000000000000
theorem checked5791 : Label.scan 6 raw5791 = true := by decide +kernel
def aux5791 : ℕ := 0xbb8d3d800000000268163f50be2ee35410000000009a058fd42f8bb8d6ec000000001a85b34fc776e3362800000000017d1c9d2bc6b6559dc00000000009c6a409c36d596950000000000009f98b00a
def row5791 := decode 6 raw5791 aux5791
theorem quick5791 : rowQuick 5791 5 raw5791 aux5791 = true := by decide +kernel
theorem schedule5791 : ready row5791 = true := (rowQuick_ok quick5791).1
theorem fees5791 : scanFees sums 5791 6 raw5791 aux5791 = true := (rowQuick_ok quick5791).2
theorem rowOK5791 : Valid 5791 row5791 := valid alignment checked5791 schedule5791 fees5791
def raw5792 : ℕ := 0xffffffffef7ee63af8b931d06852b21900000000000000e09673c3721d7ecbcc00000000000000000000000000151ba5ffffffffef7ee63af8b931d06852b21900000000000000919f3848d54cbcb81700000000036cfcf1000000000009de0affffffffef7ee63af8b931d06852b2190000000000000050f7ab77873f6494170000000007a180850000000000038f75ffffffffef7ee63af8b931d06852b219000000000000001942f99411d5b82a9c0000000009e1dedb000000000000ea60ffffffffef7ee63af8b931d06852b2190000000000000002fb98f485726c1dc5000000000aa210f10000000000001a0affffffffef7ee63af8b931d06852b2190000000000000000017c8254ecc6835c000000000aba95000000000000000000
theorem checked5792 : Label.scan 6 raw5792 = true := by decide +kernel
def aux5792 : ℕ := 0xbb8d3dc000000002681e99d92eeee35420000000009a07a6764bbbb8d6f0000000001a85881fad26e3562900000000017d1a304ac4b65d9e000000000009c6942b366d5b6960000000000009f97aba6
def row5792 := decode 6 raw5792 aux5792
theorem quick5792 : rowQuick 5792 5 raw5792 aux5792 = true := by decide +kernel
theorem schedule5792 : ready row5792 = true := (rowQuick_ok quick5792).1
theorem fees5792 : scanFees sums 5792 6 raw5792 aux5792 = true := (rowQuick_ok quick5792).2
theorem rowOK5792 : Valid 5792 row5792 := valid alignment checked5792 schedule5792 fees5792
def raw5793 : ℕ := 0xffffffffef7ee63af8b93202cc12828700000000000000e052e7f0b3e232740400000000000000000000000000151ba5ffffffffef7ee63af8b93202cc12828700000000000000916b36adef70ec8b2900000000036d08d4000000000009de0affffffffef7ee63af8b93202cc128287000000000000005107e5019992fb66090000000007a185900000000000038f75ffffffffef7ee63af8b93202cc1282870000000000000019487b2f991141b4e60000000009e1e03c000000000000ea60ffffffffef7ee63af8b93202cc1282870000000000000002fc56191a78cedb02000000000aa211190000000000001a0affffffffef7ee63af8b93202cc1282870000000000000000017c800e3caf962c000000000aba95000000000000000000
theorem checked5793 : Label.scan 6 raw5793 = true := by decide +kernel
def aux5793 : ℕ := 0xbb8d3e00000000026826f3adc5eee35430000000009a09bceb717bb8d6f4000000001a855cf5e16ee3762a00000000017d17c41307b6659e400000000009c6843fa42d5d6970000000000009f96a742
def row5793 := decode 6 raw5793 aux5793
theorem quick5793 : rowQuick 5793 5 raw5793 aux5793 = true := by decide +kernel
theorem schedule5793 : ready row5793 = true := (rowQuick_ok quick5793).1
theorem fees5793 : scanFees sums 5793 6 raw5793 aux5793 = true := (rowQuick_ok quick5793).2
theorem rowOK5793 : Valid 5793 row5793 := valid alignment checked5793 schedule5793 fees5793
def raw5794 : ℕ := 0xffffffffef7ee63af8b9323503f2d82700000000000000e0140fd1a80c4fe92100000000000000000000000000151ba5ffffffffef7ee63af8b9323503f2d8270000000000000091f84b3fd666c0599d00000000035f288a000000000009f815ffffffffef7ee63af8b9323503f2d827000000000000005117e4fd3e24e3f2140000000007a18a9b0000000000038f75ffffffffef7ee63af8b9323503f2d82700000000000000194df02286451a993e0000000009e1e19d000000000000ea60ffffffffef7ee63af8b9323503f2d8270000000000000002fd11eed3df0cb4c9000000000aa211410000000000001a0affffffffef7ee63af8b9323503f2d8270000000000000000017c7dc78c98a8fe000000000aba95000000000000000000
theorem checked5794 : Label.scan 6 raw5794 = true := by decide +kernel
def aux5794 : ℕ := 0xbb8d3e400000000258ea5ffaba2ee3543000000000963a97feae8bb8d6f8000000001b4bedba32a2e3962b00000000017d1557db4bb66d9e800000000009c6745411ad5f6980000000000009f95a2de
def row5794 := decode 6 raw5794 aux5794
theorem quick5794 : rowQuick 5794 5 raw5794 aux5794 = true := by decide +kernel
theorem schedule5794 : ready row5794 = true := (rowQuick_ok quick5794).1
theorem fees5794 : scanFees sums 5794 6 raw5794 aux5794 = true := (rowQuick_ok quick5794).2
theorem rowOK5794 : Valid 5794 row5794 := valid alignment checked5794 schedule5794 fees5794
def raw5795 : ℕ := 0xffffffffef7ee63af8b932670ff3b2fb00000000000000dfd9795100480571a400000000000000000000000000151ba5ffffffffef7ee63af8b932670ff3b2fb0000000000000091cfa955d4c934de8500000000035f3485000000000009f815ffffffffef7ee63af8b932670ff3b2fb000000000000005127aa25cf534bebb50000000007a18fa60000000000038f75ffffffffef7ee63af8b932670ff3b2fb00000000000000195358e757507c87810000000009e1e2fe000000000000ea60ffffffffef7ee63af8b932670ff3b2fb0000000000000002fdcd386a2825a99a000000000aa211690000000000001a0affffffffef7ee63af8b932670ff3b2fb0000000000000000017c7b80dc81bbce000000000aba95000000000000000000
theorem checked5795 : Label.scan 6 raw5795 = true := by decide +kernel
def aux5795 : ℕ := 0xbb8d3e800000000258f2b72b9d2ee3544000000000963cadcae74bb8d6fc000000001b4bc1445ca2e3962c00000000017d12eba38eb6759ec00000000009c664687f6d616990000000000009f949e7a
def row5795 := decode 6 raw5795 aux5795
theorem quick5795 : rowQuick 5795 5 raw5795 aux5795 = true := by decide +kernel
theorem schedule5795 : ready row5795 = true := (rowQuick_ok quick5795).1
theorem fees5795 : scanFees sums 5795 6 raw5795 aux5795 = true := (rowQuick_ok quick5795).2
theorem rowOK5795 : Valid 5795 row5795 := valid alignment checked5795 schedule5795 fees5795
def raw5796 : ℕ := 0xffffffffef7ee63af8b93297a4f0d83000000000000000dfa2cc77f2533b63b800000000000000000000000000151ba5ffffffffef7ee63af8b93297a4f0d8300000000000000091ab5f180bed212b4900000000035f407f000000000009f815ffffffffef7ee63af8b93297a4f0d83000000000000000513736c28f5d0b4a9c0000000007a194b10000000000038f75ffffffffef7ee63af8b93297a4f0d830000000000000001958b58498af7db0d40000000009e1e45f000000000000ea60ffffffffef7ee63af8b93297a4f0d8300000000000000002fe8924ff2a132987000000000aa211900000000000001a0affffffffef7ee63af8b93297a4f0d8300000000000000000017c7948bc80261f000000000aba95000000000000000000
theorem checked5796 : Label.scan 6 raw5796 = true := by decide +kernel
def aux5796 : ℕ := 0xbb8d3ec00000000258fb0daa472ee3545000000000963ec36a91cbb8d700000000001b4b94d4ef42e3b62d00000000017d107f6bd2b67d9f000000000009c6546fe7ad6369a0000000000009f93a098
def row5796 := decode 6 raw5796 aux5796
theorem quick5796 : rowQuick 5796 5 raw5796 aux5796 = true := by decide +kernel
theorem schedule5796 : ready row5796 = true := (rowQuick_ok quick5796).1
theorem fees5796 : scanFees sums 5796 6 raw5796 aux5796 = true := (rowQuick_ok quick5796).2
theorem rowOK5796 : Valid 5796 row5796 := valid alignment checked5796 schedule5796 fees5796
def raw5797 : ℕ := 0xffffffffef7ee63af8b932bc6ed24f6200000000000000df8bdd7d42b6f4ea8700000000000000000000000000151ba5ffffffffef7ee63af8b932bc6ed24f6200000000000000918b3921ac14bcf67100000000035f497b000000000009f815ffffffffef7ee63af8b932bc6ed24f62000000000000005146820d7b2aa6ac6c0000000007a1987a0000000000038f75ffffffffef7ee63af8b932bc6ed24f6200000000000000195e04fe15b82cefe80000000009e1e567000000000000ea60ffffffffef7ee63af8b932bc6ed24f620000000000000002ff44cc83e5cb74be000000000aa211ae0000000000001a0affffffffef7ee63af8b932bc6ed24f620000000000000000017c7793b86ef43b000000000aba95000000000000000000
theorem checked5797 : Label.scan 6 raw5797 = true := by decide +kernel
def aux5797 : ℕ := 0xbb8d3f000000000259014ee2632ee3546000000000964053b898cbb8d704000000001b4b7382f762e3d62e00000000017d0ead441db6859f400000000009c64888fded6569b0000000000009f92dd4d
def row5797 := decode 6 raw5797 aux5797
theorem quick5797 : rowQuick 5797 5 raw5797 aux5797 = true := by decide +kernel
theorem schedule5797 : ready row5797 = true := (rowQuick_ok quick5797).1
theorem fees5797 : scanFees sums 5797 6 raw5797 aux5797 = true := (rowQuick_ok quick5797).2
theorem rowOK5797 : Valid 5797 row5797 := valid alignment checked5797 schedule5797 fees5797
def raw5798 : ℕ := 0xffffffffef7ee63af8b932edfd3d031d00000000000000df7800c71e6fdffe2100000000000000000000000000151ba5ffffffffef7ee63af8b932edfd3d031d00000000000000916f0d6ecdeb9f35e900000000035f5575000000000009f815ffffffffef7ee63af8b932edfd3d031d0000000000000051559f991214fd1e4a0000000007a19d850000000000038f75ffffffffef7ee63af8b932edfd3d031d00000000000000196347624412ae60fe0000000009e1e6c8000000000000ea60ffffffffef7ee63af8b932edfd3d031d0000000000000002ffff03200ccb1548000000000aa211d60000000000001a0affffffffef7ee63af8b932edfd3d031d0000000000000000017c754d0858070c000000000aba95000000000000000000
theorem checked5798 : Label.scan 6 raw5798 = true := by decide +kernel
def aux5798 : ℕ := 0xbb8d3f40000000025909a5610d2ee354700000000096426958434bb8d708000000001b4b47138a02e3f62f00000000017d0c410c60b68d9f800000000009c6389d6b6d6769c0000000000009f91d8e9
def row5798 := decode 6 raw5798 aux5798
theorem quick5798 : rowQuick 5798 5 raw5798 aux5798 = true := by decide +kernel
theorem schedule5798 : ready row5798 = true := (rowQuick_ok quick5798).1
theorem fees5798 : scanFees sums 5798 6 raw5798 aux5798 = true := (rowQuick_ok quick5798).2
theorem rowOK5798 : Valid 5798 row5798 := valid alignment checked5798 schedule5798 fees5798
def raw5799 : ℕ := 0xffffffffef7ee63af8b9331f5fc83c0c00000000000000df66b120f883a3e68400000000000000000000000000151ba5ffffffffef7ee63af8b9331f5fc83c0c000000000000009382e4e2d28a6f57f000000000033645de00000000000a4635ffffffffef7ee63af8b9331f5fc83c0c000000000000005315d3f4dd8157635900000000078cf1d7000000000003a980ffffffffef7ee63af8b9331f5fc83c0c0000000000000019687d56ada859d9fc0000000009e1e829000000000000ea60ffffffffef7ee63af8b9331f5fc83c0c000000000000000300b9dc0c619550ee000000000aa211fe0000000000001a0affffffffef7ee63af8b9331f5fc83c0c0000000000000000017c7306584119dd000000000aba95000000000000000000
theorem checked5799 : Label.scan 6 raw5799 = true := by decide +kernel
def aux5799 : ℕ := 0xbb8d3f80000000022cc4a8c4722ee35440000000008b312a311c8bb8d700000000001cafe9e95312e41630000000000199e6c27e10b6959fc00000000009c628b1d92d6969d0000000000009f90d485
def row5799 := decode 6 raw5799 aux5799
theorem quick5799 : rowQuick 5799 5 raw5799 aux5799 = true := by decide +kernel
theorem schedule5799 : ready row5799 = true := (rowQuick_ok quick5799).1
theorem fees5799 : scanFees sums 5799 6 raw5799 aux5799 = true := (rowQuick_ok quick5799).2
theorem rowOK5799 : Valid 5799 row5799 := valid alignment checked5799 schedule5799 fees5799
#print axioms rowOK5750
#print axioms rowOK5799
end ContactsV3.Hats.Fast

end

section


/- AI-assisted. Each cut and penalty is checked against the original labels. -/
namespace ContactsV3.Hats.Fast
set_option maxHeartbeats 20000000
set_option maxRecDepth 32768
def raw5800 : ℕ := 0xffffffffef7ee63af8b933509673fa2f00000000000000df58342c19f196e26d00000000000000000000000000151ba5ffffffffef7ee63af8b933509673fa2f00000000000000936da1c771a11b1f26000000000336521b00000000000a4635ffffffffef7ee63af8b933509673fa2f000000000000005324d5dfb20612bd5000000000078cf704000000000003a980ffffffffef7ee63af8b933509673fa2f00000000000000196da5424cbb03d2dd0000000009e1e98a000000000000ea60ffffffffef7ee63af8b933509673fa2f000000000000000301744ccb5549eb1b000000000aa212260000000000001a0affffffffef7ee63af8b933509673fa2f0000000000000000017c70bfa82a2cad000000000aba95000000000000000000
theorem checked5800 : Label.scan 6 raw5800 = true := by decide +kernel
def aux5800 : ℕ := 0xbb8d3fc0000000022cccf2262d2ee35450000000008b333c898b4bb8d704000000001cafbb3694c2e43631000000000199e42712b0b69da0000000000009c618c646ad6b69e0000000000009f8fd021
def row5800 := decode 6 raw5800 aux5800
theorem quick5800 : rowQuick 5800 5 raw5800 aux5800 = true := by decide +kernel
theorem schedule5800 : ready row5800 = true := (rowQuick_ok quick5800).1
theorem fees5800 : scanFees sums 5800 6 raw5800 aux5800 = true := (rowQuick_ok quick5800).2
theorem rowOK5800 : Valid 5800 row5800 := valid alignment checked5800 schedule5800 fees5800
def raw5801 : ℕ := 0xffffffffef7ee63af8b93381a1403d8400000000000000df4c6ee78536de3ff700000000000000000000000000151ba5ffffffffef7ee63af8b93381a1403d8400000000000000935bec58658e50cf0c0000000003365e5900000000000a4635ffffffffef7ee63af8b93381a1403d84000000000000005333a155451d6459ed00000000078cfc30000000000003a980ffffffffef7ee63af8b93381a1403d84000000000000001972bf9e1f21123d180000000009e1eaea000000000000ea60ffffffffef7ee63af8b93381a1403d840000000000000003022e555ce7e8e3d1000000000aa2124e0000000000001a0affffffffef7ee63af8b93381a1403d840000000000000000017c6e78f8133f7f000000000aba95000000000000000000
theorem checked5801 : Label.scan 6 raw5801 = true := by decide +kernel
def aux5801 : ℕ := 0xbb8d4000000000022cd53c353f2ee35460000000008b354f0d4fcbb8d708000000001caf8c769d06e45632000000000199e18ba750b6a5a0400000000009c608e7b9ad6d69f0000000000009f8ecbbd
def row5801 := decode 6 raw5801 aux5801
theorem quick5801 : rowQuick 5801 5 raw5801 aux5801 = true := by decide +kernel
theorem schedule5801 : ready row5801 = true := (rowQuick_ok quick5801).1
theorem fees5801 : scanFees sums 5801 6 raw5801 aux5801 = true := (rowQuick_ok quick5801).2
theorem rowOK5801 : Valid 5801 row5801 := valid alignment checked5801 schedule5801 fees5801
def raw5802 : ℕ := 0xffffffffef7ee63af8b933b2802d060d00000000000000df42a5102b67baa13900000000000000000000000000151ba5ffffffffef7ee63af8b933b2802d060d00000000000000934cff88d9a711d4a10000000003366a9600000000000a4635ffffffffef7ee63af8b933b2802d060d000000000000005342373d2dff54e2d900000000078d015d000000000003a980ffffffffef7ee63af8b933b2802d060d000000000000001977cd2f6a1dc4f63d0000000009e1ec4b000000000000ea60ffffffffef7ee63af8b933b2802d060d000000000000000302e7f5c119723b0e000000000aa212760000000000001a0affffffffef7ee63af8b933b2802d060d0000000000000000017c6c3247fc5250000000000aba95000000000000000000
theorem checked5802 : Label.scan 6 raw5802 = true := by decide +kernel
def aux5802 : ℕ := 0xbb8d4040000000022cdd8596fa2ee35470000000008b376165be8bb8d70c000000001caf5dc3deb6e47633000000000199def03bf0b6ada0800000000009c5f8fc276d6f6a00000000000009f8dc759
def row5802 := decode 6 raw5802 aux5802
theorem quick5802 : rowQuick 5802 5 raw5802 aux5802 = true := by decide +kernel
theorem schedule5802 : ready row5802 = true := (rowQuick_ok quick5802).1
theorem fees5802 : scanFees sums 5802 6 raw5802 aux5802 = true := (rowQuick_ok quick5802).2
theorem rowOK5802 : Valid 5802 row5802 := valid alignment checked5802 schedule5802 fees5802
def raw5803 : ℕ := 0xffffffffef7ee63af8b933e3333a53ca00000000000000df3b3e49ca140b94d100000000000000000000000000151ba5ffffffffef7ee63af8b933e3333a53ca0000000000000093413dd2cbcee0edf500000000033676d300000000000a4635ffffffffef7ee63af8b933e3333a53ca00000000000000535098257a191a552500000000078d068a000000000003a980ffffffffef7ee63af8b933e3333a53ca00000000000000197ccc72a1e257502c0000000009e1edac000000000000ea60ffffffffef7ee63af8b933e3333a53ca000000000000000303a02500efdeed40000000000aa2129e0000000000001a0affffffffef7ee63af8b933e3333a53ca0000000000000000017c69eb97e56520000000000aba95000000000000000000
theorem checked5803 : Label.scan 6 raw5803 = true := by decide +kernel
def aux5803 : ℕ := 0xbb8d4080000000022ce5cef8b52ee35480000000008b3973be2d4bb8d710000000001caf2f112066e49634000000000199dc54d090b6b5a0c00000000009c5e91094ed716a10000000000009f8cc2f5
def row5803 := decode 6 raw5803 aux5803
theorem quick5803 : rowQuick 5803 5 raw5803 aux5803 = true := by decide +kernel
theorem schedule5803 : ready row5803 = true := (rowQuick_ok quick5803).1
theorem fees5803 : scanFees sums 5803 6 raw5803 aux5803 = true := (rowQuick_ok quick5803).2
theorem rowOK5803 : Valid 5803 row5803 := valid alignment checked5803 schedule5803 fees5803
def raw5804 : ℕ := 0xffffffffef7ee63af8b93413ba6826ba00000000000000df35b149cfa942d30d00000000000000000000000000151ba5ffffffffef7ee63af8b93413ba6826ba0000000000000093381844b305abaf01000000000336831000000000000a4635ffffffffef7ee63af8b93413ba6826ba00000000000000535ec6119e7088734c00000000078d0bb7000000000003a980ffffffffef7ee63af8b93413ba6826ba000000000000001981bd700c26b2c0270000000009e1ef0d000000000000ea60ffffffffef7ee63af8b93413ba6826ba00000000000000030458f54b780be061000000000aa212c60000000000001a0affffffffef7ee63af8b93413ba6826ba0000000000000000017c67a4e7ce77f1000000000aba95000000000000000000
theorem checked5804 : Label.scan 6 raw5804 = true := by decide +kernel
def aux5804 : ℕ := 0xbb8d40c0000000022cee185a702ee35490000000008b3b86169c0bb8d714000000001caf005e6216e4b635000000000199d9b96530b6bda1000000000009c5d92502ad736a20000000000009f8bbe91
def row5804 := decode 6 raw5804 aux5804
theorem quick5804 : rowQuick 5804 5 raw5804 aux5804 = true := by decide +kernel
theorem schedule5804 : ready row5804 = true := (rowQuick_ok quick5804).1
theorem fees5804 : scanFees sums 5804 6 raw5804 aux5804 = true := (rowQuick_ok quick5804).2
theorem rowOK5804 : Valid 5804 row5804 := valid alignment checked5804 schedule5804 fees5804
def raw5805 : ℕ := 0xffffffffef7ee63af8b9344415b67edd00000000000000df324ac863aba52bcf00000000000000000000000000151ba5ffffffffef7ee63af8b9344415b67edd000000000000009331d5e5da698bdbed0000000003368f4e00000000000a4635ffffffffef7ee63af8b9344415b67edd00000000000000536cc0697d43ceff8200000000078d10e4000000000003a980ffffffffef7ee63af8b9344415b67edd0000000000000019869f6116aa4905710000000009e1f06e000000000000ea60ffffffffef7ee63af8b9344415b67edd000000000000000305115d689f23320a000000000aa212ee0000000000001a0affffffffef7ee63af8b9344415b67edd0000000000000000017c655e37b78ac2000000000aba95000000000000000000
theorem checked5805 : Label.scan 6 raw5805 = true := by decide +kernel
def aux5805 : ℕ := 0xbb8d4100000000022cf66269822ee354a0000000008b3d989a608bb8d71c000000001caed1a50712e4d636000000000199d71df9d0b6c5a1400000000009c5c939702d756a30000000000009f8aba2d
def row5805 := decode 6 raw5805 aux5805
theorem quick5805 : rowQuick 5805 5 raw5805 aux5805 = true := by decide +kernel
theorem schedule5805 : ready row5805 = true := (rowQuick_ok quick5805).1
theorem fees5805 : scanFees sums 5805 6 raw5805 aux5805 = true := (rowQuick_ok quick5805).2
theorem rowOK5805 : Valid 5805 row5805 := valid alignment checked5805 schedule5805 fees5805
def raw5806 : ℕ := 0xffffffffef7ee63af8b9347445255c3400000000000000df80ab36cfc3088235000000000000000000000000001528aaffffffffef7ee63af8b9347445255c3400000000000000932ddf57c2ce7f454f0000000003369b8b00000000000a4635ffffffffef7ee63af8b9347445255c3400000000000000537a88708350d42b8b00000000078d1610000000000003a980ffffffffef7ee63af8b9347445255c3400000000000000198b73ea903de6843c0000000009e1f1ce000000000000ea60ffffffffef7ee63af8b9347445255c34000000000000000305c85524b58a7b2a000000000aa213160000000000001a0affffffffef7ee63af8b9347445255c340000000000000000017c631787a09d92000000000aba95000000000000000000
theorem checked5806 : Label.scan 6 raw5806 = true := by decide +kernel
def aux5806 : ℕ := 0xbb8d4140000000022f9c0b3cc8aee354b0000000008be702cf322bb8d720000000001caea2ebac0ee4f637000000000199d4828e70b6cda1800000000009c5b95ae32d776a40000000000009f89b5c9
def row5806 := decode 6 raw5806 aux5806
theorem quick5806 : rowQuick 5806 5 raw5806 aux5806 = true := by decide +kernel
theorem schedule5806 : ready row5806 = true := (rowQuick_ok quick5806).1
theorem fees5806 : scanFees sums 5806 6 raw5806 aux5806 = true := (rowQuick_ok quick5806).2
theorem rowOK5806 : Valid 5806 row5806 := valid alignment checked5806 schedule5806 fees5806
def raw5807 : ℕ := 0xffffffffef7ee63af8b934a448b4bebe00000000000000df80f7d4a25bc0b6d0000000000000000000000000001528aaffffffffef7ee63af8b934a448b4bebe0000000000000093e5bea87b3742a1ee0000000003292c8400000000000a6040ffffffffef7ee63af8b934a448b4bebe0000000000000053882035c66cb87fbd00000000078d1b3d000000000003a980ffffffffef7ee63af8b934a448b4bebe000000000000001990397a948a4f19850000000009e1f32f000000000000ea60ffffffffef7ee63af8b934a448b4bebe0000000000000003068011356eb01218000000000aa2133e0000000000001a0affffffffef7ee63af8b934a448b4bebe0000000000000000017c60d0d789b063000000000aba95000000000000000000
theorem checked5807 : Label.scan 6 raw5807 = true := by decide +kernel
def aux5807 : ℕ := 0xbb8d41800000000221536fb8eaaee354b0000000008854dbee3aabb8d724000000001d79ef0090c2e51638000000000199d1e72310b6d5a1c00000000009c5a96f50ed796a50000000000009f88b165
def row5807 := decode 6 raw5807 aux5807
theorem quick5807 : rowQuick 5807 5 raw5807 aux5807 = true := by decide +kernel
theorem schedule5807 : ready row5807 = true := (rowQuick_ok quick5807).1
theorem fees5807 : scanFees sums 5807 6 raw5807 aux5807 = true := (rowQuick_ok quick5807).2
theorem rowOK5807 : Valid 5807 row5807 := valid alignment checked5807 schedule5807 fees5807
def raw5808 : ℕ := 0xffffffffef7ee63af8b934d2dba2c3a800000000000000df82d0c08da77ee6e1000000000000000000000000001528aaffffffffef7ee63af8b934d2dba2c3a80000000000000093e694906c56ade4e700000000032938d700000000000a6040ffffffffef7ee63af8b934d2dba2c3a8000000000000005395878cd93b542bf700000000078d206a000000000003a980ffffffffef7ee63af8b934d2dba2c3a8000000000000001994f0e6c0eecb41a00000000009e1f490000000000000ea60ffffffffef7ee63af8b934d2dba2c3a800000000000000030736392a894f6be8000000000aa213650000000000001a0affffffffef7ee63af8b934d2dba2c3a80000000000000000017c5e98b9c4f791000000000aba95000000000000000000
theorem checked5808 : Label.scan 6 raw5808 = true := by decide +kernel
def aux5808 : ℕ := 0xbb8d41c000000002215bbdf810aee354c0000000008856ef7e042bb8d728000000001d79bf023042e53639000000000199cf4bb7b0b6dda2000000000009c59976b92d7b6a60000000000009f87b384
def row5808 := decode 6 raw5808 aux5808
theorem quick5808 : rowQuick 5808 5 raw5808 aux5808 = true := by decide +kernel
theorem schedule5808 : ready row5808 = true := (rowQuick_ok quick5808).1
theorem fees5808 : scanFees sums 5808 6 raw5808 aux5808 = true := (rowQuick_ok quick5808).2
theorem rowOK5808 : Valid 5808 row5808 := valid alignment checked5808 schedule5808 fees5808
def raw5809 : ℕ := 0xffffffffef7ee63af8b9350287ffa01e00000000000000df86668690815d4583000000000000000000000000001528aaffffffffef7ee63af8b9350287ffa01e0000000000000093e9d18f9f87346526000000000329452a00000000000a6040ffffffffef7ee63af8b9350287ffa01e0000000000000053a2bfffc8b63eed1200000000078d2597000000000003a980ffffffffef7ee63af8b9350287ffa01e000000000000001999990d04c469763e0000000009e1f5f1000000000000ea60ffffffffef7ee63af8b9350287ffa01e000000000000000307ebf99b121e65e1000000000aa2138d0000000000001a0affffffffef7ee63af8b9350287ffa01e0000000000000000017c5c5209ae0a61000000000aba95000000000000000000
theorem checked5809 : Label.scan 6 raw5809 = true := by decide +kernel
def aux5809 : ℕ := 0xbb8d42000000000221640c37366ee354d0000000008859030dcd9bb8d72c000000001d798f03cfc2e5563a000000000199ccb04c50b6e5a2400000000009c5898b26ad7d6a70000000000009f86af20
def row5809 := decode 6 raw5809 aux5809
theorem quick5809 : rowQuick 5809 5 raw5809 aux5809 = true := by decide +kernel
theorem schedule5809 : ready row5809 = true := (rowQuick_ok quick5809).1
theorem fees5809 : scanFees sums 5809 6 raw5809 aux5809 = true := (rowQuick_ok quick5809).2
theorem rowOK5809 : Valid 5809 row5809 := valid alignment checked5809 schedule5809 fees5809
def raw5810 : ℕ := 0xffffffffef7ee63af8b93532087d01c700000000000000df8b69b6f568492448000000000000000000000000001528aaffffffffef7ee63af8b93532087d01c70000000000000093ef249f85287112ef000000000329517d00000000000a6040ffffffffef7ee63af8b93532087d01c70000000000000053afc8f4c1d938cc6200000000078d2ac4000000000003a980ffffffffef7ee63af8b93532087d01c700000000000000199e32c4854eb0aef40000000009e1f752000000000000ea60ffffffffef7ee63af8b93532087d01c7000000000000000308a152606b757c0d000000000aa213b50000000000001a0affffffffef7ee63af8b93532087d01c70000000000000000017c5a0b59971d32000000000aba95000000000000000000
theorem checked5810 : Label.scan 6 raw5810 = true := by decide +kernel
def aux5810 : ℕ := 0xbb8d424000000002216c5a765c6ee354e000000000885b169d971bb8d730000000001d795f056f42e5763b000000000199ca14e0f0b6eda2800000000009c5799f946d7f6a80000000000009f85aabc
def row5810 := decode 6 raw5810 aux5810
theorem quick5810 : rowQuick 5810 5 raw5810 aux5810 = true := by decide +kernel
theorem schedule5810 : ready row5810 = true := (rowQuick_ok quick5810).1
theorem fees5810 : scanFees sums 5810 6 raw5810 aux5810 = true := (rowQuick_ok quick5810).2
theorem rowOK5810 : Valid 5810 row5810 := valid alignment checked5810 schedule5810 fees5810
def raw5811 : ℕ := 0xffffffffef7ee63af8b935615d1ae8a300000000000000df91d611a2ed42fd33000000000000000000000000001528aaffffffffef7ee63af8b935615d1ae8a30000000000000093f6837187a57149650000000003295dd000000000000a6040ffffffffef7ee63af8b935615d1ae8a30000000000000053bca5feea61b140b500000000078d2ff0000000000003a980ffffffffef7ee63af8b935615d1ae8a30000000000000019a2bda26ed1173dc10000000009e1f8b2000000000000ea60ffffffffef7ee63af8b935615d1ae8a300000000000000030956437a94fd9292000000000aa213dd0000000000001a0affffffffef7ee63af8b935615d1ae8a30000000000000000017c57c4a9803003000000000aba95000000000000000000
theorem checked5811 : Label.scan 6 raw5811 = true := by decide +kernel
def aux5811 : ℕ := 0xbb8d4280000000022174a8b5822ee354f000000000885d2a2d608bb8d734000000001d792f005802e5963c000000000199c7797590b6f5a2c00000000009c569c1076d816a90000000000009f84a658
def row5811 := decode 6 raw5811 aux5811
theorem quick5811 : rowQuick 5811 5 raw5811 aux5811 = true := by decide +kernel
theorem schedule5811 : ready row5811 = true := (rowQuick_ok quick5811).1
theorem fees5811 : scanFees sums 5811 6 raw5811 aux5811 = true := (rowQuick_ok quick5811).2
theorem rowOK5811 : Valid 5811 row5811 := valid alignment checked5811 schedule5811 fees5811
def raw5812 : ℕ := 0xffffffffef7ee63af8b9359085d954b300000000000000df995e9f53226c5766000000000000000000000000001528aaffffffffef7ee63af8b9359085d954b3000000000000009911ccdfcf537a3e470000000002ce1ca500000000000b168affffffffef7ee63af8b9359085d954b30000000000000058b8e4d427734a5de400000000074fcfbb000000000003f7a0ffffffffef7ee63af8b9359085d954b3000000000000001c49d836f60349a9a50000000009ca7492000000000001046affffffffef7ee63af8b9359085d954b300000000000000030a0acce98f64f6b7000000000aa214050000000000001a0affffffffef7ee63af8b9359085d954b30000000000000000017c557df96942d4000000000aba95000000000000000000
theorem checked5812 : Label.scan 6 raw5812 = true := by decide +kernel
def aux5812 : ℕ := 0xbb8d42c000000001c3ff6392ea2ee3547000000000805cdc91187bb8d7140000000020173724461ee696370000000001d40e813697b6fda300000000000c5689ae922d836aa0000000000009f83a1f4
def row5812 := decode 6 raw5812 aux5812
theorem quick5812 : rowQuick 5812 5 raw5812 aux5812 = true := by decide +kernel
theorem schedule5812 : ready row5812 = true := (rowQuick_ok quick5812).1
theorem fees5812 : scanFees sums 5812 6 raw5812 aux5812 = true := (rowQuick_ok quick5812).2
theorem rowOK5812 : Valid 5812 row5812 := valid alignment checked5812 schedule5812 fees5812
def raw5813 : ℕ := 0xffffffffef7ee63af8b935bf82b845f600000000000000dfa292185ce87d9d17000000000000000000000000001528aaffffffffef7ee63af8b935bf82b845f60000000000000099d65cd26dd9cf180f0000000002c18e5400000000000b3095ffffffffef7ee63af8b935bf82b845f60000000000000058c6351aab1f7595fe00000000074fd54c000000000003f7a0ffffffffef7ee63af8b935bf82b845f6000000000000001c4ea1c8855f94d6760000000009ca7619000000000001046affffffffef7ee63af8b935bf82b845f600000000000000030abde841586227db000000000aa2142d0000000000001a0affffffffef7ee63af8b935bf82b845f60000000000000000017c5337495255a5000000000aba95000000000000000000
theorem checked5813 : Label.scan 6 raw5813 = true := by decide +kernel
def aux5813 : ℕ := 0xbb8d430000000001b79bcb60ce6ee3547000000000839db1e0ad6bb8d7180000000020e76c782b5ae6b6380000000001d40b86a090b705a340000000000c567598f82d856ab0000000000009f829d90
def row5813 := decode 6 raw5813 aux5813
theorem quick5813 : rowQuick 5813 5 raw5813 aux5813 = true := by decide +kernel
theorem schedule5813 : ready row5813 = true := (rowQuick_ok quick5813).1
theorem fees5813 : scanFees sums 5813 6 raw5813 aux5813 = true := (rowQuick_ok quick5813).2
theorem rowOK5813 : Valid 5813 row5813 := valid alignment checked5813 schedule5813 fees5813
def raw5814 : ℕ := 0xffffffffef7ee63af8b935ee53b7bc6d00000000000000dfacdb3e5823a0dfa9000000000000000000000000001528aaffffffffef7ee63af8b935ee53b7bc6d0000000000000099e2820e0bf4fc9a820000000002c19b5000000000000b3095ffffffffef7ee63af8b935ee53b7bc6d0000000000000058d357577c4d4d7d6300000000074fdadd000000000003f7a0ffffffffef7ee63af8b935ee53b7bc6d000000000000001c535af050311b05a20000000009ca77a0000000000001046affffffffef7ee63af8b935ee53b7bc6d00000000000000030b709c70238532df000000000aa214550000000000001a0affffffffef7ee63af8b935ee53b7bc6d0000000000000000017c50f0993b6876000000000aba95000000000000000000
theorem checked5814 : Label.scan 6 raw5814 = true := by decide +kernel
def aux5814 : ℕ := 0xbb8d434000000001b7a3e273d92ee3548000000000839cdb92a7dbb8d71c0000000020e736e4a9f6e6d6390000000001d4088c0a89b70da380000000000c5661835e2d876ac0000000000009f81992c
def row5814 := decode 6 raw5814 aux5814
theorem quick5814 : rowQuick 5814 5 raw5814 aux5814 = true := by decide +kernel
theorem schedule5814 : ready row5814 = true := (rowQuick_ok quick5814).1
theorem fees5814 : scanFees sums 5814 6 raw5814 aux5814 = true := (rowQuick_ok quick5814).2
theorem rowOK5814 : Valid 5814 row5814 := valid alignment checked5814 schedule5814 fees5814
def raw5815 : ℕ := 0xffffffffef7ee63af8b9361cf8d7b81700000000000000dfb80f18e525875701000000000000000000000000001528aaffffffffef7ee63af8b9361cf8d7b8170000000000000099f02882be44ddbc010000000002c1a84d00000000000b3095ffffffffef7ee63af8b9361cf8d7b8170000000000000058e04ef03b44ce4f3900000000074fe06e000000000003f7a0ffffffffef7ee63af8b9361cf8d7b817000000000000001c58043bb279e478d10000000009ca7928000000000001046affffffffef7ee63af8b9361cf8d7b81700000000000000030c22e975f077522b000000000aa2147d0000000000001a0affffffffef7ee63af8b9361cf8d7b8170000000000000000017c4ea9e9247b47000000000aba95000000000000000000
theorem checked5815 : Label.scan 6 raw5815 = true := by decide +kernel
def aux5815 : ℕ := 0xbb8d438000000001b7abfa26656ee3549000000000839c0527be6bb8d7200000000020e70149ef9ae6f63a0000000001d40592314fb715a3c0000000000c564d5f1e2d896ad0000000000009f8094c8
def row5815 := decode 6 raw5815 aux5815
theorem quick5815 : rowQuick 5815 5 raw5815 aux5815 = true := by decide +kernel
theorem schedule5815 : ready row5815 = true := (rowQuick_ok quick5815).1
theorem fees5815 : scanFees sums 5815 6 raw5815 aux5815 = true := (rowQuick_ok quick5815).2
theorem rowOK5815 : Valid 5815 row5815 := valid alignment checked5815 schedule5815 fees5815
def raw5816 : ℕ := 0xffffffffef7ee63af8b9364b721838f500000000000000dfc4eca937f2d2dc58000000000000000000000000001528aaffffffffef7ee63af8b9364b721838f5000000000000009a000a7f96727a88300000000002c1b54900000000000b3095ffffffffef7ee63af8b9364b721838f50000000000000058ed337fb8fff3249200000000074fe5fe000000000003f7a0ffffffffef7ee63af8b9364b721838f5000000000000001c5c9e1fc5e42bcde00000000009ca7aaf000000000001046affffffffef7ee63af8b9364b721838f500000000000000030cd4cf52bfe6267f000000000aa214a50000000000001a0affffffffef7ee63af8b9364b721838f50000000000000000017c4c63390d8e17000000000aba95000000000000000000
theorem checked5816 : Label.scan 6 raw5816 = true := by decide +kernel
def aux5816 : ℕ := 0xbb8d43c000000001b7b41139702ee354a000000000839b2ebcd4fbb8d7240000000020e6cbaf353ee7163b0000000001d402985816b71da400000000000c563949842d8b6ae0000000000009f7f9064
def row5816 := decode 6 raw5816 aux5816
theorem quick5816 : rowQuick 5816 5 raw5816 aux5816 = true := by decide +kernel
theorem schedule5816 : ready row5816 = true := (rowQuick_ok quick5816).1
theorem fees5816 : scanFees sums 5816 6 raw5816 aux5816 = true := (rowQuick_ok quick5816).2
theorem rowOK5816 : Valid 5816 row5816 := valid alignment checked5816 schedule5816 fees5816
def raw5817 : ℕ := 0xffffffffef7ee63af8b93679bf793f0600000000000000dfd233eb2336f7b381000000000000000000000000001528aaffffffffef7ee63af8b93679bf793f06000000000000009a10e815b0b094f0790000000002c1c24600000000000b3095ffffffffef7ee63af8b93679bf793f060000000000000058f9edb2085ab0084800000000074feb8f000000000003f7a0ffffffffef7ee63af8b93679bf793f06000000000000001c61277fd6ef5396c90000000009ca7c36000000000001046affffffffef7ee63af8b93679bf793f0600000000000000030d8524eaa0e4b0d3000000000aa214cd0000000000001a0affffffffef7ee63af8b93679bf793f060000000000000000017c4a1c88f6a0e8000000000aba95000000000000000000
theorem checked5817 : Label.scan 6 raw5817 = true := by decide +kernel
def aux5817 : ℕ := 0xbb8d440000000001b7bc28ebfc2ee354b000000000839a5851eb8bb8d7280000000020e696147ae2e7363c0000000001d3ff9dc20fb725a440000000000c562533ea2d8d6af0000000000009f7e8c00
def row5817 := decode 6 raw5817 aux5817
theorem quick5817 : rowQuick 5817 5 raw5817 aux5817 = true := by decide +kernel
theorem schedule5817 : ready row5817 = true := (rowQuick_ok quick5817).1
theorem fees5817 : scanFees sums 5817 6 raw5817 aux5817 = true := (rowQuick_ok quick5817).2
theorem rowOK5817 : Valid 5817 row5817 := valid alignment checked5817 schedule5817 fees5817
def raw5818 : ℕ := 0xffffffffef7ee63af8b936a7e0faca4a00000000000000dfdfc1c81f84d98d41000000000000000000000000001528aaffffffffef7ee63af8b936a7e0faca4a000000000000009a229d90c602492db70000000002c1cf4200000000000b3095ffffffffef7ee63af8b936a7e0faca4a0000000000000059067d982ef2bccbf600000000074ff120000000000003f7a0ffffffffef7ee63af8b936a7e0faca4a000000000000001c65a09db71a14fdd70000000009ca7dbd000000000001046affffffffef7ee63af8b936a7e0faca4a00000000000000030e353798ebb66a45000000000aa214f50000000000001a0affffffffef7ee63af8b936a7e0faca4a0000000000000000017c47d5d8dfb3b9000000000aba95000000000000000000
theorem checked5818 : Label.scan 6 raw5818 = true := by decide +kernel
def aux5818 : ℕ := 0xbb8d444000000001b7c43fff06eee354c00000000083998203e5ebb8d72c0000000020e66080f97ae7563d0000000001d3fca32c08b72da480000000000c56111e502d8f6b00000000000009f7d879c
def row5818 := decode 6 raw5818 aux5818
theorem quick5818 : rowQuick 5818 5 raw5818 aux5818 = true := by decide +kernel
theorem schedule5818 : ready row5818 = true := (rowQuick_ok quick5818).1
theorem fees5818 : scanFees sums 5818 6 raw5818 aux5818 = true := (rowQuick_ok quick5818).2
theorem rowOK5818 : Valid 5818 row5818 := valid alignment checked5818 schedule5818 fees5818
def raw5819 : ℕ := 0xffffffffef7ee63af8b936d49814b4d300000000000000e03e64e27327d91407000000000000000000000000001535b0ffffffffef7ee63af8b936d49814b4d3000000000000009c6153f7a949aefcb000000000029cb3a500000000000b7eb5ffffffffef7ee63af8b936d49814b4d3000000000000005aaa0011b1a707b38600000000073bb85900000000000411aaffffffffef7ee63af8b936d49814b4d3000000000000001c6a09143cfc45bad00000000009ca7f44000000000001046affffffffef7ee63af8b936d49814b4d300000000000000030ee3baf1b97ca00d000000000aa2151c0000000000001a0affffffffef7ee63af8b936d49814b4d30000000000000000017c459db8de1e09000000000aba95000000000000000000
theorem checked5819 : Label.scan 6 raw5819 = true := by decide +kernel
def aux5819 : ℕ := 0xbb8d448000000001960482870caee354a000000000894423075efbb8d72400000000225108c1d7bee7763e0000000001f38e232a70b735a4c0000000000c55fcfa102d916b10000000000009f7c89ba
def row5819 := decode 6 raw5819 aux5819
theorem quick5819 : rowQuick 5819 5 raw5819 aux5819 = true := by decide +kernel
theorem schedule5819 : ready row5819 = true := (rowQuick_ok quick5819).1
theorem fees5819 : scanFees sums 5819 6 raw5819 aux5819 = true := (rowQuick_ok quick5819).2
theorem rowOK5819 : Valid 5819 row5819 := valid alignment checked5819 schedule5819 fees5819
def raw5820 : ℕ := 0xffffffffef7ee63af8b937026263a47200000000000000e04a821b7205859438000000000000000000000000001535b0ffffffffef7ee63af8b937026263a472000000000000009c730032783257272600000000029cc0de00000000000b7eb5ffffffffef7ee63af8b937026263a472000000000000005ab67e9304b91e0ab000000000073bbe0b00000000000411aaffffffffef7ee63af8b937026263a472000000000000001c6e624ca32ba93dbb0000000009ca80cb000000000001046affffffffef7ee63af8b937026263a47200000000000000030f91d85e6d60c513000000000aa215440000000000001a0affffffffef7ee63af8b937026263a4720000000000000000017c435708c730da000000000aba95000000000000000000
theorem checked5820 : Label.scan 6 raw5820 = true := by decide +kernel
def aux5820 : ℕ := 0xbb8d44c000000001960c89cedaeee354b0000000008943437027cbb8d728000000002250d0dc09f2e7963f0000000001f38af51c00b73da500000000000c55e8e4762d936b20000000000009f7b8556
def row5820 := decode 6 raw5820 aux5820
theorem quick5820 : rowQuick 5820 5 raw5820 aux5820 = true := by decide +kernel
theorem schedule5820 : ready row5820 = true := (rowQuick_ok quick5820).1
theorem fees5820 : scanFees sums 5820 6 raw5820 aux5820 = true := (rowQuick_ok quick5820).2
theorem rowOK5820 : Valid 5820 row5820 := valid alignment checked5820 schedule5820 fees5820
def raw5821 : ℕ := 0xffffffffef7ee63af8b9373000d3194400000000000000e055dc1c7e94bcc9e4000000000000000000000000001535b0ffffffffef7ee63af8b9373000d31944000000000000009c8474b33529e77f9a00000000029cce1700000000000b7eb5ffffffffef7ee63af8b9373000d31944000000000000005ac33adac9797beaf200000000073bc3bd00000000000411aaffffffffef7ee63af8b9373000d31944000000000000001c72b0b4d0eb2ba9570000000009ca8252000000000001046affffffffef7ee63af8b9373000d319440000000000000003103e8b5513350693000000000aa2156c0000000000001a0affffffffef7ee63af8b9373000d319440000000000000000017c411058b043ab000000000aba95000000000000000000
theorem checked5821 : Label.scan 6 raw5821 = true := by decide +kernel
def aux5821 : ℕ := 0xbb8d45000000000196149116a92ee354c000000000894263d8f09bb8d72c00000000225098f63c26e7b6400000000001f387c70d90b745a540000000000c55d4cedc2d956b30000000000009f7a80f2
def row5821 := decode 6 raw5821 aux5821
theorem quick5821 : rowQuick 5821 5 raw5821 aux5821 = true := by decide +kernel
theorem schedule5821 : ready row5821 = true := (rowQuick_ok quick5821).1
theorem fees5821 : scanFees sums 5821 6 raw5821 aux5821 = true := (rowQuick_ok quick5821).2
theorem rowOK5821 : Valid 5821 row5821 := valid alignment checked5821 schedule5821 fees5821
def raw5822 : ℕ := 0xffffffffef7ee63af8b9375d7363134a00000000000000e0631c80f112c3f4a3000000000000000000000000001535b0ffffffffef7ee63af8b9375d7363134a000000000000009c95b0f6220a5d35b200000000029cdb5000000000000b7eb5ffffffffef7ee63af8b9375d7363134a000000000000005acfcecc1ce18905b800000000073bc96f00000000000411aaffffffffef7ee63af8b9375d7363134a000000000000001c76efef6bec34692b0000000009ca83d9000000000001046affffffffef7ee63af8b9375d7363134a000000000000000310eab5333bd12e6b000000000aa215940000000000001a0affffffffef7ee63af8b9375d7363134a0000000000000000017c3ec9a899567c000000000aba95000000000000000000
theorem checked5822 : Label.scan 6 raw5822 = true := by decide +kernel
def aux5822 : ℕ := 0xbb8d454000000001961c985e772ee354d00000000089418441b96bb8d73000000000225061106e5ae7d6410000000001f38498ff20b74da580000000000c55c0b9422d976b40000000000009f797c8e
def row5822 := decode 6 raw5822 aux5822
theorem quick5822 : rowQuick 5822 5 raw5822 aux5822 = true := by decide +kernel
theorem schedule5822 : ready row5822 = true := (rowQuick_ok quick5822).1
theorem fees5822 : scanFees sums 5822 6 raw5822 aux5822 = true := (rowQuick_ok quick5822).2
theorem rowOK5822 : Valid 5822 row5822 := valid alignment checked5822 schedule5822 fees5822
def raw5823 : ℕ := 0xffffffffef7ee63af8b9378aba13928300000000000000e06f0c83d648df5707000000000000000000000000001535b0ffffffffef7ee63af8b9378aba139283000000000000009ca6b5c3b76f6f5b2800000000029ce88900000000000b7eb5ffffffffef7ee63af8b9378aba139283000000000000005adc3bbeb231e3e60000000000073bcf2000000000000411aaffffffffef7ee63af8b9378aba139283000000000000001c7b1fce5b5f954a8b0000000009ca8560000000000001046affffffffef7ee63af8b9378aba1392830000000000000003119575b1824fc160000000000aa215bc0000000000001a0affffffffef7ee63af8b9378aba1392830000000000000000017c3c82f882694d000000000aba95000000000000000000
theorem checked5823 : Label.scan 6 raw5823 = true := by decide +kernel
def aux5823 : ℕ := 0xbb8d45800000000196249fa6456ee354e0000000008940a48cce0bb8d73400000000225029233382e7f6420000000001f3816bb400b755a5c0000000000c55aca3a82d996b50000000000009f78782a
def row5823 := decode 6 raw5823 aux5823
theorem quick5823 : rowQuick 5823 5 raw5823 aux5823 = true := by decide +kernel
theorem schedule5823 : ready row5823 = true := (rowQuick_ok quick5823).1
theorem fees5823 : scanFees sums 5823 6 raw5823 aux5823 = true := (rowQuick_ok quick5823).2
theorem rowOK5823 : Valid 5823 row5823 := valid alignment checked5823 schedule5823 fees5823
def raw5824 : ℕ := 0xffffffffef7ee63af8b937b7d4e496f000000000000000e07ab0a8fc07f07261000000000000000000000000001535b0ffffffffef7ee63af8b937b7d4e496f0000000000000009cbaa575c1bf80761100000000029cf5c200000000000b7eb5ffffffffef7ee63af8b937b7d4e496f0000000000000005ae8816c70acbbc21700000000073bd4d200000000000411aaffffffffef7ee63af8b937b7d4e496f0000000000000001c7f3f6e55db49b19f0000000009ca86e8000000000001046affffffffef7ee63af8b937b7d4e496f00000000000000003123fd133222c17f6000000000aa215e40000000000001a0affffffffef7ee63af8b937b7d4e496f00000000000000000017c3a3c486b7c1d000000000aba95000000000000000000
theorem checked5824 : Label.scan 6 raw5824 = true := by decide +kernel
def aux5824 : ℕ := 0xbb8d45c000000001962ca6ee13aee354f000000000893fc4f596cbb8d73800000000224ff13d65b2e816430000000001f37e3e68e0b75da600000000000c55987f682d9b6b60000000000009f7773c6
def row5824 := decode 6 raw5824 aux5824
theorem quick5824 : rowQuick 5824 5 raw5824 aux5824 = true := by decide +kernel
theorem schedule5824 : ready row5824 = true := (rowQuick_ok quick5824).1
theorem fees5824 : scanFees sums 5824 6 raw5824 aux5824 = true := (rowQuick_ok quick5824).2
theorem rowOK5824 : Valid 5824 row5824 := valid alignment checked5824 schedule5824 fees5824
def raw5825 : ℕ := 0xffffffffef7ee63af8b937e4c3d6208f00000000000000e0860989d83fd762a6000000000000000000000000001535b0ffffffffef7ee63af8b937e4c3d6208f000000000000009cce502fed8801d43200000000029d02fb00000000000b7eb5ffffffffef7ee63af8b937e4c3d6208f000000000000005af4a1c29596543f8f00000000073bda8400000000000411aaffffffffef7ee63af8b937e4c3d6208f000000000000001c834ffb6095978f330000000009ca886f000000000001046affffffffef7ee63af8b937e4c3d6208f000000000000000312e8c45943265503000000000aa2160c0000000000001a0affffffffef7ee63af8b937e4c3d6208f0000000000000000017c37f598548eef000000000aba95000000000000000000
theorem checked5825 : Label.scan 6 raw5825 = true := by decide +kernel
def aux5825 : ℕ := 0xbb8d4600000000019634ae35e1eee3550000000000893ee55e5f9bb8d73c00000000224fb95797e6e836440000000001f37b105a70b765a640000000000c558469ce2d9d6b70000000000009f766f62
def row5825 := decode 6 raw5825 aux5825
theorem quick5825 : rowQuick 5825 5 raw5825 aux5825 = true := by decide +kernel
theorem schedule5825 : ready row5825 = true := (rowQuick_ok quick5825).1
theorem fees5825 : scanFees sums 5825 6 raw5825 aux5825 = true := (rowQuick_ok quick5825).2
theorem rowOK5825 : Valid 5825 row5825 := valid alignment checked5825 schedule5825 fees5825
def raw5826 : ℕ := 0xffffffffef7ee63af8b9381186e82f6300000000000000e0901271c272e80c28000000000000000000000000001535b0ffffffffef7ee63af8b9381186e82f63000000000000009ce1b8a38aed605b9900000000029d103400000000000b7eb5ffffffffef7ee63af8b9381186e82f63000000000000005b009d43d2634c741900000000073be03600000000000411aaffffffffef7ee63af8b9381186e82f63000000000000001c8751499452fb7fe40000000009ca89f6000000000001046affffffffef7ee63af8b9381186e82f63000000000000000313902c82e3d4214f000000000aa216340000000000001a0affffffffef7ee63af8b9381186e82f630000000000000000017c35aee83da1bf000000000aba95000000000000000000
theorem checked5826 : Label.scan 6 raw5826 = true := by decide +kernel
def aux5826 : ℕ := 0xbb8d464000000001963cb57dafeee3551000000000893e05c7286bb8d74000000000224f8171ca1ae856450000000001f377e24c00b76da680000000000c557054342d9f6b80000000000009f756afe
def row5826 := decode 6 raw5826 aux5826
theorem quick5826 : rowQuick 5826 5 raw5826 aux5826 = true := by decide +kernel
theorem schedule5826 : ready row5826 = true := (rowQuick_ok quick5826).1
theorem fees5826 : scanFees sums 5826 6 raw5826 aux5826 = true := (rowQuick_ok quick5826).2
theorem rowOK5826 : Valid 5826 row5826 := valid alignment checked5826 schedule5826 fees5826
def raw5827 : ℕ := 0xffffffffef7ee63af8b9383e1e1ac36900000000000000e0a3b5c5a3c77e10d0000000000000000000000000001535b0ffffffffef7ee63af8b9383e1e1ac369000000000000009cf4de87e45801e72c00000000029d1d6d00000000000b7eb5ffffffffef7ee63af8b9383e1e1ac369000000000000005b0c74058b3b63252c00000000073be5e800000000000411aaffffffffef7ee63af8b9383e1e1ac369000000000000001c8b4399ba0b3116680000000009ca8b7d000000000001046affffffffef7ee63af8b9383e1e1ac3690000000000000003143730c6097b908c000000000aa2165c0000000000001a0affffffffef7ee63af8b9383e1e1ac3690000000000000000017c33683826b490000000000aba95000000000000000000
theorem checked5827 : Label.scan 6 raw5827 = true := by decide +kernel
def aux5827 : ℕ := 0xbb8d4680000000019644bcc57e2ee3552000000000893d262ff13bb8d74400000000224f498bfc4ee876460000000001f374b43d90b775a6c0000000000c555c3e9a2da16b90000000000009f74669a
def row5827 := decode 6 raw5827 aux5827
theorem quick5827 : rowQuick 5827 5 raw5827 aux5827 = true := by decide +kernel
theorem schedule5827 : ready row5827 = true := (rowQuick_ok quick5827).1
theorem fees5827 : scanFees sums 5827 6 raw5827 aux5827 = true := (rowQuick_ok quick5827).2
theorem rowOK5827 : Valid 5827 row5827 := valid alignment checked5827 schedule5827 fees5827
def raw5828 : ℕ := 0xffffffffef7ee63af8b9386a896ddca400000000000000e0b65c58da72ca05c6000000000000000000000000001535b0ffffffffef7ee63af8b9386a896ddca4000000000000009d07c1eaddd53f930e00000000029d2aa600000000000b7eb5ffffffffef7ee63af8b9386a896ddca4000000000000005b18285eb7649bbb5c00000000073beb9900000000000411aaffffffffef7ee63af8b9386a896ddca4000000000000001c8f26f51cbe765c960000000009ca8d04000000000001046affffffffef7ee63af8b9386a896ddca4000000000000000314dcab34a2d2d24f000000000aa216840000000000001a0affffffffef7ee63af8b9386a896ddca40000000000000000017c3121880fc760000000000aba95000000000000000000
theorem checked5828 : Label.scan 6 raw5828 = true := by decide +kernel
def aux5828 : ℕ := 0xbb8d46c000000001964cc40d4c6ee3553000000000893c467b05dbb8d74800000000224f119ec176e896470000000001f37186f270b77da700000000000c554829002da36ba0000000000009f736236
def row5828 := decode 6 raw5828 aux5828
theorem quick5828 : rowQuick 5828 5 raw5828 aux5828 = true := by decide +kernel
theorem schedule5828 : ready row5828 = true := (rowQuick_ok quick5828).1
theorem fees5828 : scanFees sums 5828 6 raw5828 aux5828 = true := (rowQuick_ok quick5828).2
theorem rowOK5828 : Valid 5828 row5828 := valid alignment checked5828 schedule5828 fees5828
def raw5829 : ℕ := 0xffffffffef7ee63af8b9388a8d729e4700000000000000e0c7e4ad7aa4b53785000000000000000000000000001535b0ffffffffef7ee63af8b9388a8d729e47000000000000009dd2dd78578a8cf6330000000002910a5400000000000b98c0ffffffffef7ee63af8b9388a8d729e47000000000000005b23addffa96f2320900000000073befdf00000000000411aaffffffffef7ee63af8b9388a8d729e47000000000000001c92fb4fe4c522d73f0000000009ca8e29000000000001046affffffffef7ee63af8b9388a8d729e4700000000000000031580be722fc7b819000000000aa216a20000000000001a0affffffffef7ee63af8b9388a8d729e470000000000000000017c2f6c83fe957d000000000aba95000000000000000000
theorem checked5829 : Label.scan 6 raw5829 = true := by decide +kernel
def aux5829 : ℕ := 0xbb8d4700000000018ac2738dec2ee35530000000008c8b32241bdbb8d74c000000002322cc8906f6e8b6480000000001f36f23d520b785a740000000000c55391c762da56bb0000000000009f729eeb
def row5829 := decode 6 raw5829 aux5829
theorem quick5829 : rowQuick 5829 5 raw5829 aux5829 = true := by decide +kernel
theorem schedule5829 : ready row5829 = true := (rowQuick_ok quick5829).1
theorem fees5829 : scanFees sums 5829 6 raw5829 aux5829 = true := (rowQuick_ok quick5829).2
theorem rowOK5829 : Valid 5829 row5829 := valid alignment checked5829 schedule5829 fees5829
def raw5830 : ℕ := 0xffffffffef7ee63af8b938b56dd263d400000000000000e0d898f833d58865ec000000000000000000000000001535b0ffffffffef7ee63af8b938b56dd263d4000000000000009de523f18895b0f20900000000029117a000000000000b98c0ffffffffef7ee63af8b938b56dd263d4000000000000005b2f1db2f1c2f4edbd00000000073bf59000000000000411aaffffffffef7ee63af8b938b56dd263d4000000000000001c96c1caf41013550d0000000009ca8fb0000000000001046affffffffef7ee63af8b938b56dd263d4000000000000000316234ae285fb3904000000000aa216c90000000000001a0affffffffef7ee63af8b938b56dd263d40000000000000000017c2d346639dcab000000000aba95000000000000000000
theorem checked5830 : Label.scan 6 raw5830 = true := by decide +kernel
def aux5830 : ℕ := 0xbb8d4740000000018aca70ba602ee35540000000008c8a4d228a8bb8d7500000000023229348a2a2e8d6490000000001f36bf68a00b78da780000000000c5524f8362da76bc0000000000009f71a10a
def row5830 := decode 6 raw5830 aux5830
theorem quick5830 : rowQuick 5830 5 raw5830 aux5830 = true := by decide +kernel
theorem schedule5830 : ready row5830 = true := (rowQuick_ok quick5830).1
theorem fees5830 : scanFees sums 5830 6 raw5830 aux5830 = true := (rowQuick_ok quick5830).2
theorem rowOK5830 : Valid 5830 row5830 := valid alignment checked5830 schedule5830 fees5830
def raw5831 : ℕ := 0xffffffffef7ee63af8b938e15b8f6b8700000000000000e0e8555f8dc40f7cd8000000000000000000000000001535b0ffffffffef7ee63af8b938e15b8f6b87000000000000009df7294c065433791500000000029124ed00000000000b98c0ffffffffef7ee63af8b938e15b8f6b87000000000000005b3a6c2033c8c6f6ff00000000073bfb4200000000000411aaffffffffef7ee63af8b938e15b8f6b87000000000000001c9a7a930b6a3ad8140000000009ca9138000000000001046affffffffef7ee63af8b938e15b8f6b87000000000000000316c47365119b75f8000000000aa216f10000000000001a0affffffffef7ee63af8b938e15b8f6b870000000000000000017c2aedb622ef7c000000000aba95000000000000000000
theorem checked5831 : Label.scan 6 raw5831 = true := by decide +kernel
def aux5831 : ℕ := 0xbb8d4780000000018ad26e80a32ee35550000000008c896820f94bb8d7540000000023225a083e52e8f64a0000000001f368c93ee0b795a7c0000000000c5510d3f62da96bd0000000000009f709ca6
def row5831 := decode 6 raw5831 aux5831
theorem quick5831 : rowQuick 5831 5 raw5831 aux5831 = true := by decide +kernel
theorem schedule5831 : ready row5831 = true := (rowQuick_ok quick5831).1
theorem fees5831 : scanFees sums 5831 6 raw5831 aux5831 = true := (rowQuick_ok quick5831).2
theorem rowOK5831 : Valid 5831 row5831 := valid alignment checked5831 schedule5831 fees5831
def raw5832 : ℕ := 0xffffffffef7ee63af8b9390d1d6cf86d00000000000000e0f4f127270619ba2e000000000000000000000000001535b0ffffffffef7ee63af8b9390d1d6cf86d000000000000009e08ec8aade38056f7000000000291323a00000000000b98c0ffffffffef7ee63af8b9390d1d6cf86d000000000000005b459ac2c86ffbe01200000000073c00f400000000000411aaffffffffef7ee63af8b9390d1d6cf86d000000000000001c9e2575a1a92badf70000000009ca92bf000000000001046affffffffef7ee63af8b9390d1d6cf86d000000000000000317653a2d7917bd83000000000aa217190000000000001a0affffffffef7ee63af8b9390d1d6cf86d0000000000000000017c28a7060c024c000000000aba95000000000000000000
theorem checked5832 : Label.scan 6 raw5832 = true := by decide +kernel
def aux5832 : ℕ := 0xbb8d47c0000000018ada6c46e62ee35560000000008c88831f67fbb8d75800000000232220c7d9fee9164b0000000001f3659b3070b79da800000000000c54fcbe5c2dab6be0000000000009f6f9842
def row5832 := decode 6 raw5832 aux5832
theorem quick5832 : rowQuick 5832 5 raw5832 aux5832 = true := by decide +kernel
theorem schedule5832 : ready row5832 = true := (rowQuick_ok quick5832).1
theorem fees5832 : scanFees sums 5832 6 raw5832 aux5832 = true := (rowQuick_ok quick5832).2
theorem rowOK5832 : Valid 5832 row5832 := valid alignment checked5832 schedule5832 fees5832
def raw5833 : ℕ := 0xffffffffef7ee63af8b93938b36b0a8700000000000000e152abce5e1142f24d000000000000000000000000001542b5ffffffffef7ee63af8b93938b36b0a87000000000000009e1a6df39b3ee933230000000002913f8700000000000b98c0ffffffffef7ee63af8b93938b36b0a87000000000000005b50a8f555a958dd5100000000073c06a600000000000411aaffffffffef7ee63af8b93938b36b0a87000000000000001ca1c36a1c87f0043c0000000009ca9446000000000001046affffffffef7ee63af8b93938b36b0a870000000000000003180379698b03705a000000000aa217410000000000001a0affffffffef7ee63af8b93938b36b0a870000000000000000017c266055f5151d000000000aba95000000000000000000
theorem checked5833 : Label.scan 6 raw5833 = true := by decide +kernel
def aux5833 : ℕ := 0xbb8d4800000000018cf93b0eb36ee35570000000008c879e1dd6bbb8d75c000000002321e78775aee9364c0000000001f3626d2200b7a5a840000000000c54e8a8c22dad6bf0000000000009f6e93de
def row5833 := decode 6 raw5833 aux5833
theorem quick5833 : rowQuick 5833 5 raw5833 aux5833 = true := by decide +kernel
theorem schedule5833 : ready row5833 = true := (rowQuick_ok quick5833).1
theorem fees5833 : scanFees sums 5833 6 raw5833 aux5833 = true := (rowQuick_ok quick5833).2
theorem rowOK5833 : Valid 5833 row5833 := valid alignment checked5833 schedule5833 fees5833
def raw5834 : ℕ := 0xffffffffef7ee63af8b939641d89a1d300000000000000e15bf2e5b773034a05000000000000000000000000001542b5ffffffffef7ee63af8b939641d89a1d3000000000000009e2bad387270d455ca0000000002914cd400000000000b98c0ffffffffef7ee63af8b939641d89a1d3000000000000005b5b98a482d0407dec00000000073c0c5800000000000411aaffffffffef7ee63af8b939641d89a1d3000000000000001ca5530d0a41738f050000000009ca95cd000000000001046affffffffef7ee63af8b939641d89a1d3000000000000000318a134e47a11d45f000000000aa217690000000000001a0affffffffef7ee63af8b939641d89a1d30000000000000000017c2419a5de27ee000000000aba95000000000000000000
theorem checked5834 : Label.scan 6 raw5834 = true := by decide +kernel
def aux5834 : ℕ := 0xbb8d4840000000018d0143a7ae6ee35580000000008c86b91c456bb8d760000000002321ae47115ae9564d0000000001f35f3f1390b7ada880000000000c54d493282daf6c00000000000009f6d8f7a
def row5834 := decode 6 raw5834 aux5834
theorem quick5834 : rowQuick 5834 5 raw5834 aux5834 = true := by decide +kernel
theorem schedule5834 : ready row5834 = true := (rowQuick_ok quick5834).1
theorem fees5834 : scanFees sums 5834 6 raw5834 aux5834 = true := (rowQuick_ok quick5834).2
theorem rowOK5834 : Valid 5834 row5834 := valid alignment checked5834 schedule5834 fees5834
def raw5835 : ℕ := 0xffffffffef7ee63af8b9398f5bc8be5400000000000000e16440a4ec9f59ffa2000000000000000000000000001542b5ffffffffef7ee63af8b9398f5bc8be54000000000000009e3ca8fcac3538f3cc0000000002915a2000000000000b98c0ffffffffef7ee63af8b9398f5bc8be54000000000000005b666849c35fa2cd6d00000000073c120900000000000411aaffffffffef7ee63af8b9398f5bc8be54000000000000001ca8d6beaa1b0f90110000000009ca9754000000000001046affffffffef7ee63af8b9398f5bc8be540000000000000003193c8e2578f7b6be000000000aa217910000000000001a0affffffffef7ee63af8b9398f5bc8be540000000000000000017c21d2f5c73abf000000000aba95000000000000000000
theorem checked5835 : Label.scan 6 raw5835 = true := by decide +kernel
def aux5835 : ℕ := 0xbb8d4880000000018d094ba60a2ee35590000000008c85d41ab42bb8d7640000000023217506ad0ae9764e0000000001f35c11c870b7b5a8c0000000000c54c07d8e2db16c10000000000009f6c8b16
def row5835 := decode 6 raw5835 aux5835
theorem quick5835 : rowQuick 5835 5 raw5835 aux5835 = true := by decide +kernel
theorem schedule5835 : ready row5835 = true := (rowQuick_ok quick5835).1
theorem fees5835 : scanFees sums 5835 6 raw5835 aux5835 = true := (rowQuick_ok quick5835).2
theorem rowOK5835 : Valid 5835 row5835 := valid alignment checked5835 schedule5835 fees5835
def raw5836 : ℕ := 0xffffffffef7ee63af8b939ba6e28600700000000000000e16b94aa71115f79b4000000000000000000000000001542b5ffffffffef7ee63af8b939ba6e286007000000000000009e4d60cce5598b57e3000000000291676d00000000000b98c0ffffffffef7ee63af8b939ba6e286007000000000000005b711ab969bc0ff19d00000000073c17bb00000000000411aaffffffffef7ee63af8b939ba6e286007000000000000001cac4d1ba965fc19790000000009ca98db000000000001046affffffffef7ee63af8b939ba6e286007000000000000000319d764cd4951e488000000000aa217b90000000000001a0affffffffef7ee63af8b939ba6e2860070000000000000000017c1f8c45b04d90000000000aba95000000000000000000
theorem checked5836 : Label.scan 6 raw5836 = true := by decide +kernel
def aux5836 : ℕ := 0xbb8d48c0000000018d11543f056ee355a0000000008c84ef1922dbb8d7680000000023213bc648b6e9964f0000000001f358e3ba00b7bda900000000000c54ac67f42db36c20000000000009f6b86b2
def row5836 := decode 6 raw5836 aux5836
theorem quick5836 : rowQuick 5836 5 raw5836 aux5836 = true := by decide +kernel
theorem schedule5836 : ready row5836 = true := (rowQuick_ok quick5836).1
theorem fees5836 : scanFees sums 5836 6 raw5836 aux5836 = true := (rowQuick_ok quick5836).2
theorem rowOK5836 : Valid 5836 row5836 := valid alignment checked5836 schedule5836 fees5836
def raw5837 : ℕ := 0xffffffffef7ee63af8b939e554a886ee00000000000000e171e96921c8a3b7e1000000000000000000000000001542b5ffffffffef7ee63af8b939e554a886ee000000000000009e5dd470d15d163ce700000000029174ba00000000000b98c0ffffffffef7ee63af8b939e554a886ee000000000000005b7baed8cc3efca88200000000073c1d6d00000000000411aaffffffffef7ee63af8b939e554a886ee000000000000001cafb7cd3c949a2caf0000000009ca9a62000000000001046affffffffef7ee63af8b939e554a886ee00000000000000031a6fdb55b85aeb56000000000aa217e10000000000001a0affffffffef7ee63af8b939e554a886ee0000000000000000017c1d4595996061000000000aba95000000000000000000
theorem checked5837 : Label.scan 6 raw5837 = true := by decide +kernel
def aux5837 : ℕ := 0xbb8d4900000000018d195cd8006ee355b0000000008c840a17919bb8d76c0000000023210285e466e9b6500000000001f355b5ab90b7c5a940000000000c5498525a2db56c30000000000009f6a824e
def row5837 := decode 6 raw5837 aux5837
theorem quick5837 : rowQuick 5837 5 raw5837 aux5837 = true := by decide +kernel
theorem schedule5837 : ready row5837 = true := (rowQuick_ok quick5837).1
theorem fees5837 : scanFees sums 5837 6 raw5837 aux5837 = true := (rowQuick_ok quick5837).2
theorem rowOK5837 : Valid 5837 row5837 := valid alignment checked5837 schedule5837 fees5837
def raw5838 : ℕ := 0xffffffffef7ee63af8b93a100f49330900000000000000e1773c62476a51f548000000000000000000000000001542b5ffffffffef7ee63af8b93a100f493309000000000000009e6e00d5517d927a84000000000291820700000000000b98c0ffffffffef7ee63af8b93a100f493309000000000000005b8625db02d84004df00000000073c231f00000000000411aaffffffffef7ee63af8b93a100f493309000000000000001cb316257e0dd1d6480000000009ca9be9000000000001046affffffffef7ee63af8b93a100f49330900000000000000031b06ad62bd815899000000000aa218090000000000001a0affffffffef7ee63af8b93a100f4933090000000000000000017c1afee5827331000000000aba95000000000000000000
theorem checked5838 : Label.scan 6 raw5838 = true := by decide +kernel
def aux5838 : ℕ := 0xbb8d4940000000018d216570fb6ee355c0000000008c832516004bb8d770000000002320c9458012e9d6510000000001f352879d20b7cda980000000000c54843cc02db76c40000000000009f697dea
def row5838 := decode 6 raw5838 aux5838
theorem quick5838 : rowQuick 5838 5 raw5838 aux5838 = true := by decide +kernel
theorem schedule5838 : ready row5838 = true := (rowQuick_ok quick5838).1
theorem fees5838 : scanFees sums 5838 6 raw5838 aux5838 = true := (rowQuick_ok quick5838).2
theorem rowOK5838 : Valid 5838 row5838 := valid alignment checked5838 schedule5838 fees5838
def raw5839 : ℕ := 0xffffffffef7ee63af8b93a3a9e0a645700000000000000e17b89247af87b6533000000000000000000000000001542b5ffffffffef7ee63af8b93a3a9e0a645700000000000000a0a4ae638331c7145800000000026dba7a00000000000be6e0ffffffffef7ee63af8b93a3a9e0a6457000000000000005d24bcb3c7be5b078a00000000072808f10000000000042bb5ffffffffef7ee63af8b93a3a9e0a6457000000000000001cb669175cd11d23980000000009ca9d70000000000001046affffffffef7ee63af8b93a3a9e0a645700000000000000031b9c21ce671bc8a1000000000aa218310000000000001a0affffffffef7ee63af8b93a3a9e0a64570000000000000000017c18b8356b8602000000000aba95000000000000000000
theorem checked5839 : Label.scan 6 raw5839 = true := by decide +kernel
def aux5839 : ℕ := 0xbb8d4980000000016ba94df8586ee355a00000000092341f746c0bb8d76c00000000248d07dd1b02e9f652000000000213d1ef768eb7d5a9c0000000000c547027262db96c50000000000009f687986
def row5839 := decode 6 raw5839 aux5839
theorem quick5839 : rowQuick 5839 5 raw5839 aux5839 = true := by decide +kernel
theorem schedule5839 : ready row5839 = true := (rowQuick_ok quick5839).1
theorem fees5839 : scanFees sums 5839 6 raw5839 aux5839 = true := (rowQuick_ok quick5839).2
theorem rowOK5839 : Valid 5839 row5839 := valid alignment checked5839 schedule5839 fees5839
def raw5840 : ℕ := 0xffffffffef7ee63af8b93a6500ec1ad800000000000000e17ecd1e019f284c14000000000000000000000000001542b5ffffffffef7ee63af8b93a6500ec1ad800000000000000a0b3d829c4dd36343700000000026dc80100000000000be6e0ffffffffef7ee63af8b93a6500ec1ad8000000000000005d2f2dead726e7b9ea0000000007280ec30000000000042bb5ffffffffef7ee63af8b93a6500ec1ad8000000000000001cb9afc0a9b944f3dd0000000009ca9ef8000000000001046affffffffef7ee63af8b93a6500ec1ad800000000000000031c30395bff422d80000000000aa218590000000000001a0affffffffef7ee63af8b93a6500ec1ad80000000000000000017c1671855498d3000000000aba95000000000000000000
theorem checked5840 : Label.scan 6 raw5840 = true := by decide +kernel
def aux5840 : ℕ := 0xbb8d49c0000000016bb1378c3daee355b0000000009233311e626bb8d77000000000248ccc47989aea1653000000000213ce8dd4a2b7ddaa00000000000c545c02e62dbb6c60000000000009f677522
def row5840 := decode 6 raw5840 aux5840
theorem quick5840 : rowQuick 5840 5 raw5840 aux5840 = true := by decide +kernel
theorem schedule5840 : ready row5840 = true := (rowQuick_ok quick5840).1
theorem fees5840 : scanFees sums 5840 6 raw5840 aux5840 = true := (rowQuick_ok quick5840).2
theorem rowOK5840 : Valid 5840 row5840 := valid alignment checked5840 schedule5840 fees5840
def raw5841 : ℕ := 0xffffffffef7ee63af8b93a8f37ee568d00000000000000e18100be7af790835b000000000000000000000000001542b5ffffffffef7ee63af8b93a8f37ee568d00000000000000a0c2b33821e8b5118800000000026dd58900000000000be6e0ffffffffef7ee63af8b93a8f37ee568d000000000000005d3985086a733e528e00000000072814960000000000042bb5ffffffffef7ee63af8b93a8f37ee568d000000000000001cbcec3127940154a20000000009caa07f000000000001046affffffffef7ee63af8b93a8f37ee568d00000000000000031cc1afc3abb09265000000000aa218810000000000001a0affffffffef7ee63af8b93a8f37ee568d0000000000000000017c142ad53daba4000000000aba95000000000000000000
theorem checked5841 : Label.scan 6 raw5841 = true := by decide +kernel
def aux5841 : ℕ := 0xbb8d4a00000000016bb921b5e02ee355c000000000923242c858cbb8d77400000000248c90b21632ea3654000000000213cb2a9f11b7e5aa40000000000c5447ed4c2dbd6c70000000000009f6670be
def row5841 := decode 6 raw5841 aux5841
theorem quick5841 : rowQuick 5841 5 raw5841 aux5841 = true := by decide +kernel
theorem schedule5841 : ready row5841 = true := (rowQuick_ok quick5841).1
theorem fees5841 : scanFees sums 5841 6 raw5841 aux5841 = true := (rowQuick_ok quick5841).2
theorem rowOK5841 : Valid 5841 row5841 := valid alignment checked5841 schedule5841 fees5841
def raw5842 : ℕ := 0xffffffffef7ee63af8b93ab81125066a00000000000000e18221919bc7ce1fe7000000000000000000000000001542b5ffffffffef7ee63af8b93ab81125066a00000000000000a0d13adbb69cd8626000000000026de31000000000000be6e0ffffffffef7ee63af8b93ab81125066a000000000000005d43be74dd07fd3e630000000007281a680000000000042bb5ffffffffef7ee63af8b93ab81125066a000000000000001cc01d4fe6a28a466e0000000009caa206000000000001046affffffffef7ee63af8b93ab81125066a00000000000000031d52ca5ee3ba6f1c000000000aa218a80000000000001a0affffffffef7ee63af8b93ab81125066a0000000000000000017c11f2b53c15f4000000000aba95000000000000000000
theorem checked5842 : Label.scan 6 raw5842 = true := by decide +kernel
def aux5842 : ℕ := 0xbb8d4a40000000016bc10b49c52ee355d000000000923154724f2bb8d77800000000248c551c93caea5655000000000213c7c83353b7edaa80000000000c5433c90c2dbf6c80000000000009f6572dc
def row5842 := decode 6 raw5842 aux5842
theorem quick5842 : rowQuick 5842 5 raw5842 aux5842 = true := by decide +kernel
theorem schedule5842 : ready row5842 = true := (rowQuick_ok quick5842).1
theorem fees5842 : scanFees sums 5842 6 raw5842 aux5842 = true := (rowQuick_ok quick5842).2
theorem rowOK5842 : Valid 5842 row5842 := valid alignment checked5842 schedule5842 fees5842
def raw5843 : ℕ := 0xffffffffef7ee63af8b93ae1f0f4a67900000000000000e1822804400842ee5a000000000000000000000000001542b5ffffffffef7ee63af8b93ae1f0f4a67900000000000000a0df6f99567ca006a500000000026df09700000000000be6e0ffffffffef7ee63af8b93ae1f0f4a679000000000000005d4ddb40fc3a81178d000000000728203b0000000000042bb5ffffffffef7ee63af8b93ae1f0f4a679000000000000001cc3435a1cfcfd27e90000000009caa38d000000000001046affffffffef7ee63af8b93ae1f0f4a67900000000000000031de1464b027e8c0d000000000aa218d00000000000001a0affffffffef7ee63af8b93ae1f0f4a6790000000000000000017c0fac052528c5000000000aba95000000000000000000
theorem checked5843 : Label.scan 6 raw5843 = true := by decide +kernel
def aux5843 : ℕ := 0xbb8d4a80000000016bc8f4ddaa6ee355e0000000009230663b323bb8d77c00000000248c198ecc8eea7656000000000213c464fdc2b7f5aac0000000000c541fb3722dc16c90000000000009f646e78
def row5843 := decode 6 raw5843 aux5843
theorem quick5843 : rowQuick 5843 5 raw5843 aux5843 = true := by decide +kernel
theorem schedule5843 : ready row5843 = true := (rowQuick_ok quick5843).1
theorem fees5843 : scanFees sums 5843 6 raw5843 aux5843 = true := (rowQuick_ok quick5843).2
theorem rowOK5843 : Valid 5843 row5843 := valid alignment checked5843 schedule5843 fees5843
def raw5844 : ℕ := 0xffffffffef7ee63af8b93b0ba4e4cbbc00000000000000e1815e90c8b524603e000000000000000000000000001542b5ffffffffef7ee63af8b93b0ba4e4cbbc00000000000000a0ed69755c7833c12200000000026dfe1e00000000000be6e0ffffffffef7ee63af8b93b0ba4e4cbbc000000000000005d57dba5800e022624000000000728260e0000000000042bb5ffffffffef7ee63af8b93b0ba4e4cbbc000000000000001cc65f0a71b3b6f3a00000000009caa514000000000001046affffffffef7ee63af8b93b0ba4e4cbbc00000000000000031e6d6aa58bbb6063000000000aa218f80000000000001a0affffffffef7ee63af8b93b0ba4e4cbbc0000000000000000017c0d65550e3b95000000000aba95000000000000000000
theorem checked5844 : Label.scan 6 raw5844 = true := by decide +kernel
def aux5844 : ℕ := 0xbb8d4ac0000000016bd0de718faee355f000000000922f7804154bb8d78000000000248bde010552ea9657000000000213c101c831b7fdab00000000000c540b9dd82dc36ca0000000000009f636a14
def row5844 := decode 6 raw5844 aux5844
theorem quick5844 : rowQuick 5844 5 raw5844 aux5844 = true := by decide +kernel
theorem schedule5844 : ready row5844 = true := (rowQuick_ok quick5844).1
theorem fees5844 : scanFees sums 5844 6 raw5844 aux5844 = true := (rowQuick_ok quick5844).2
theorem rowOK5844 : Valid 5844 row5844 := valid alignment checked5844 schedule5844 fees5844
def raw5845 : ℕ := 0xffffffffef7ee63af8b93b352cf5763200000000000000e17f6d55b6f0c3a6ba000000000000000000000000001542b5ffffffffef7ee63af8b93b352cf5763200000000000000a0fb0b733928d0c00f00000000026e0ba500000000000be6e0ffffffffef7ee63af8b93b352cf57632000000000000005d61be8996ab0a5e600000000007282be00000000000042bb5ffffffffef7ee63af8b93b352cf57632000000000000001cc970d373107905940000000009caa69b000000000001046affffffffef7ee63af8b93b352cf5763200000000000000031ef81482a071dad2000000000aa219200000000000001a0affffffffef7ee63af8b93b352cf576320000000000000000017c0b1ea4f74e66000000000aba95000000000000000000
theorem checked5845 : Label.scan 6 raw5845 = true := by decide +kernel
def aux5845 : ℕ := 0xbb8d4b00000000016bd8c80574eee3560000000000922e89ae0bbbb8d78400000000248ba26b82eeeab658000000000213bd9f5c73b805ab40000000000c53f7883e2dc56cb0000000000009f6265b0
def row5845 := decode 6 raw5845 aux5845
theorem quick5845 : rowQuick 5845 5 raw5845 aux5845 = true := by decide +kernel
theorem schedule5845 : ready row5845 = true := (rowQuick_ok quick5845).1
theorem fees5845 : scanFees sums 5845 6 raw5845 aux5845 = true := (rowQuick_ok quick5845).2
theorem rowOK5845 : Valid 5845 row5845 := valid alignment checked5845 schedule5845 fees5845
def raw5846 : ℕ := 0xffffffffef7ee63af8b93b5e8926a5db00000000000000e1cff26927dc96f23200000000000000000000000000154fbaffffffffef7ee63af8b93b5e8926a5db00000000000000a108534418681e6df800000000026e192d00000000000be6e0ffffffffef7ee63af8b93b5e8926a5db000000000000005d6ba65d7b21803a3400000000072831b30000000000042bb5ffffffffef7ee63af8b93b5e8926a5db000000000000001ccc7bae4de26376570000000009caa822000000000001046affffffffef7ee63af8b93b5e8926a5db00000000000000031f816772afb239e3000000000aa219480000000000001a0affffffffef7ee63af8b93b5e8926a5db0000000000000000017c08d7f4e06138000000000aba95000000000000000000
theorem checked5846 : Label.scan 6 raw5846 = true := by decide +kernel
def aux5846 : ℕ := 0xbb8d4b40000000016ddae90b856ee3561000000000922d9b58021bb8d78800000000248b66d60086ead659000000000213ba3c26e2b80dab80000000000c53e372a42dc76cc0000000000009f61614c
def row5846 := decode 6 raw5846 aux5846
theorem quick5846 : rowQuick 5846 5 raw5846 aux5846 = true := by decide +kernel
theorem schedule5846 : ready row5846 = true := (rowQuick_ok quick5846).1
theorem fees5846 : scanFees sums 5846 6 raw5846 aux5846 = true := (rowQuick_ok quick5846).2
theorem rowOK5846 : Valid 5846 row5846 := valid alignment checked5846 schedule5846 fees5846
def raw5847 : ℕ := 0xffffffffef7ee63af8b93b87b9785ab800000000000000e1cb994b8e79e5b57000000000000000000000000000154fbaffffffffef7ee63af8b93b87b9785ab800000000000000a1cbabf11b982cb7100000000002626d8800000000000c00eaffffffffef7ee63af8b93b87b9785ab8000000000000005d7570c07329ab109600000000072837850000000000042bb5ffffffffef7ee63af8b93b87b9785ab8000000000000001ccf7bc2b4130c9e630000000009caa9a9000000000001046affffffffef7ee63af8b93b87b9785ab800000000000000032008211f25aaaf23000000000aa219700000000000001a0affffffffef7ee63af8b93b87b9785ab80000000000000000017c069144c97408000000000aba95000000000000000000
theorem checked5847 : Label.scan 6 raw5847 = true := by decide +kernel
def aux5847 : ℕ := 0xbb8d4b8000000001631c7206e82ee356100000000095884fb5499bb8d78c00000000256213ed5266eaf65a000000000213b6d9bb23b815abc0000000000c53cf5d0a2dc96cd0000000000009f605ce8
def row5847 := decode 6 raw5847 aux5847
theorem quick5847 : rowQuick 5847 5 raw5847 aux5847 = true := by decide +kernel
theorem schedule5847 : ready row5847 = true := (rowQuick_ok quick5847).1
theorem fees5847 : scanFees sums 5847 6 raw5847 aux5847 = true := (rowQuick_ok quick5847).2
theorem rowOK5847 : Valid 5847 row5847 := valid alignment checked5847 schedule5847 fees5847
def raw5848 : ℕ := 0xffffffffef7ee63af8b93bb0bdea94c800000000000000e1c602ff09ac13fb1200000000000000000000000000154fbaffffffffef7ee63af8b93bb0bdea94c800000000000000a1d803729b3551ae190000000002627b2200000000000c00eaffffffffef7ee63af8b93bb0bdea94c8000000000000005d7f1da2d3cadd86790000000007283d580000000000042bb5ffffffffef7ee63af8b93bb0bdea94c8000000000000001cd272b3a01c8dd87d0000000009caab30000000000001046affffffffef7ee63af8b93bb0bdea94c80000000000000003208d636a3db21f87000000000aa219980000000000001a0affffffffef7ee63af8b93bb0bdea94c80000000000000000017c044a94b286d9000000000aba95000000000000000000
theorem checked5848 : Label.scan 6 raw5848 = true := by decide +kernel
def aux5848 : ℕ := 0xbb8d4bc00000000163245ba67a2ee356200000000095875c088ccbb8d790000000002561d7022332eb165b000000000213b3768592b81dac00000000000c53bb47702dcb6ce0000000000009f5f5884
def row5848 := decode 6 raw5848 aux5848
theorem quick5848 : rowQuick 5848 5 raw5848 aux5848 = true := by decide +kernel
theorem schedule5848 : ready row5848 = true := (rowQuick_ok quick5848).1
theorem fees5848 : scanFees sums 5848 6 raw5848 aux5848 = true := (rowQuick_ok quick5848).2
theorem rowOK5848 : Valid 5848 row5848 := valid alignment checked5848 schedule5848 fees5848
def raw5849 : ℕ := 0xffffffffef7ee63af8b93bd9967d540c00000000000000e1c25cfc34a7175efc00000000000000000000000000154fbaffffffffef7ee63af8b93bd9967d540c00000000000000a1e5082397aa59e83900000000026288bc00000000000c00eaffffffffef7ee63af8b93bd9967d540c000000000000005d88ad35920aa95cfc000000000728432a0000000000042bb5ffffffffef7ee63af8b93bd9967d540c000000000000001cd560be7074dcf0800000000009caacb8000000000001046affffffffef7ee63af8b93bd9967d540c000000000000000321112f31eec5bd81000000000aa219c00000000000001a0affffffffef7ee63af8b93bd9967d540c0000000000000000017c0203e49b99aa000000000aba95000000000000000000
theorem checked5849 : Label.scan 6 raw5849 = true := by decide +kernel
def aux5849 : ℕ := 0xbb8d4c0000000001632c45460c2ee35630000000009586683c7b2bb8d7940000000025619a0f1ecaeb365c000000000213b014e3a7b825ac40000000000c53a723302dcd6cf0000000000009f5e5420
def row5849 := decode 6 raw5849 aux5849
theorem quick5849 : rowQuick 5849 5 raw5849 aux5849 = true := by decide +kernel
theorem schedule5849 : ready row5849 = true := (rowQuick_ok quick5849).1
theorem fees5849 : scanFees sums 5849 6 raw5849 aux5849 = true := (rowQuick_ok quick5849).2
theorem rowOK5849 : Valid 5849 row5849 := valid alignment checked5849 schedule5849 fees5849
#print axioms rowOK5800
#print axioms rowOK5849
end ContactsV3.Hats.Fast

end

section


/- AI-assisted. Each cut and penalty is checked against the original labels. -/
namespace ContactsV3.Hats.Fast
set_option maxHeartbeats 20000000
set_option maxRecDepth 32768
def raw5850 : ℕ := 0xffffffffef7ee63af8b93c024330988300000000000000e1bd5e513ea834b48700000000000000000000000000154fbaffffffffef7ee63af8b93c024330988300000000000000a1f1a018869b8a43f1000000000262965700000000000c00eaffffffffef7ee63af8b93c0243309883000000000000005d921f691da06ee28700000000072848fd0000000000042bb5ffffffffef7ee63af8b93c0243309883000000000000001cd8461a2058df6ab70000000009caae3f000000000001046affffffffef7ee63af8b93c0243309883000000000000000321918b4d5776b442000000000aa219e80000000000001a0affffffffef7ee63af8b93c02433098830000000000000000017bffbd3484ac7b000000000aba95000000000000000000
theorem checked5850 : Label.scan 6 raw5850 = true := by decide +kernel
def aux5850 : ℕ := 0xbb8d4c400000000163342f7a8b2ee356400000000095857470698bb8d7980000000025615d1c1a62eb565d000000000213acb1ae16b82dac80000000000c53930d962dcf6d00000000000009f5d4fbc
def row5850 := decode 6 raw5850 aux5850
theorem quick5850 : rowQuick 5850 5 raw5850 aux5850 = true := by decide +kernel
theorem schedule5850 : ready row5850 = true := (rowQuick_ok quick5850).1
theorem fees5850 : scanFees sums 5850 6 raw5850 aux5850 = true := (rowQuick_ok quick5850).2
theorem rowOK5850 : Valid 5850 row5850 := valid alignment checked5850 schedule5850 fees5850
def raw5851 : ℕ := 0xffffffffef7ee63af8b93c2ac404622e00000000000000e1b7008d39f47572b000000000000000000000000000154fbaffffffffef7ee63af8b93c2ac404622e00000000000000a1fdc7d442418c6141000000000262a3f100000000000c00eaffffffffef7ee63af8b93c2ac404622e000000000000005d9b856f8ec8ba66c90000000007284ed00000000000042bb5ffffffffef7ee63af8b93c2ac404622e000000000000001cdb249edfd900d6770000000009caafc6000000000001046affffffffef7ee63af8b93c2ac404622e000000000000000322117067fdfadc9b000000000aa21a100000000000001a0affffffffef7ee63af8b93c2ac404622e0000000000000000017bfd76846dbf4b000000000aba95000000000000000000
theorem checked5851 : Label.scan 6 raw5851 = true := by decide +kernel
def aux5851 : ℕ := 0xbb8d4c8000000001633c191a1d2ee3565000000000958480c3acbbb8d79c0000000025612030eb2eeb765e000000000213a94e7885b835acc0000000000c537ef7fc2dd16d10000000000009f5c4b58
def row5851 := decode 6 raw5851 aux5851
theorem quick5851 : rowQuick 5851 5 raw5851 aux5851 = true := by decide +kernel
theorem schedule5851 : ready row5851 = true := (rowQuick_ok quick5851).1
theorem fees5851 : scanFees sums 5851 6 raw5851 aux5851 = true := (rowQuick_ok quick5851).2
theorem rowOK5851 : Valid 5851 row5851 := valid alignment checked5851 schedule5851 fees5851
def raw5852 : ℕ := 0xffffffffef7ee63af8b93c5318f8b10b00000000000000e1af3b5005e94d6f7900000000000000000000000000154fbaffffffffef7ee63af8b93c5318f8b10b00000000000000a2097bf83547cc1dde000000000262b18b00000000000c00eaffffffffef7ee63af8b93c5318f8b10b000000000000005da4cd00408442888400000000072854a20000000000042bb5ffffffffef7ee63af8b93c5318f8b10b000000000000001cddf9619a9b924b3c0000000009cab14d000000000001046affffffffef7ee63af8b93c5318f8b10b0000000000000003228ee59a195e8361000000000aa21a380000000000001a0affffffffef7ee63af8b93c5318f8b10b0000000000000000017bfb2fd456d21d000000000aba95000000000000000000
theorem checked5852 : Label.scan 6 raw5852 = true := by decide +kernel
def aux5852 : ℕ := 0xbb8d4cc000000001634402b9af2ee356600000000095838cf79b1bb8d7a0000000002560e33de6c6eb965f000000000213a5ec0cc7b83dad00000000000c536ae2622dd36d20000000000009f5b46f4
def row5852 := decode 6 raw5852 aux5852
theorem quick5852 : rowQuick 5852 5 raw5852 aux5852 = true := by decide +kernel
theorem schedule5852 : ready row5852 = true := (rowQuick_ok quick5852).1
theorem fees5852 : scanFees sums 5852 6 raw5852 aux5852 = true := (rowQuick_ok quick5852).2
theorem rowOK5852 : Valid 5852 row5852 := valid alignment checked5852 schedule5852 fees5852
def raw5853 : ℕ := 0xffffffffef7ee63af8b93c7a15fb3c9c00000000000000e1a6080bf195cb9c9600000000000000000000000000154fbaffffffffef7ee63af8b93c7a15fb3c9c00000000000000a214b935d9b9180f37000000000262bf2600000000000c00eaffffffffef7ee63af8b93c7a15fb3c9c000000000000005dadf66ec54f15c4cb0000000007285a750000000000042bb5ffffffffef7ee63af8b93c7a15fb3c9c000000000000001ce0c66e0e59ac12800000000009cab2d4000000000001046affffffffef7ee63af8b93c7a15fb3c9c00000000000000032309ec5de8cf5f18000000000aa21a5f0000000000001a0affffffffef7ee63af8b93c7a15fb3c9c0000000000000000017bf8f7b6921949000000000aba95000000000000000000
theorem checked5853 : Label.scan 6 raw5853 = true := by decide +kernel
def aux5853 : ℕ := 0xbb8d4d0000000001634becee2e2ee35670000000009582992b897bb8d7a4000000002560a64ae25eebb660000000000213a288d736b845ad40000000000c5356be222dd56d30000000000009f5a4913
def row5853 := decode 6 raw5853 aux5853
theorem quick5853 : rowQuick 5853 5 raw5853 aux5853 = true := by decide +kernel
theorem schedule5853 : ready row5853 = true := (rowQuick_ok quick5853).1
theorem fees5853 : scanFees sums 5853 6 raw5853 aux5853 = true := (rowQuick_ok quick5853).2
theorem rowOK5853 : Valid 5853 row5853 := valid alignment checked5853 schedule5853 fees5853
def raw5854 : ℕ := 0xffffffffef7ee63af8b93ca213bd056500000000000000e19d221489cf5bd89200000000000000000000000000154fbaffffffffef7ee63af8b93ca213bd056500000000000000a21fa0baef5aec2a7e000000000262ccc000000000000c00eaffffffffef7ee63af8b93ca213bd0565000000000000005db7006d22b3b4350700000000072860470000000000042bb5ffffffffef7ee63af8b93ca213bd0565000000000000001ce38bc88b13da7cad0000000009cab45b000000000001046affffffffef7ee63af8b93ca213bd05650000000000000003238382a1b9762117000000000aa21a870000000000001a0affffffffef7ee63af8b93ca213bd05650000000000000000017bf6b1067b2c1b000000000aba95000000000000000000
theorem checked5854 : Label.scan 6 raw5854 = true := by decide +kernel
def aux5854 : ℕ := 0xbb8d4d40000000016353d68dc02ee35680000000009581a55f77dbb8d7a80000000025606957ddf6ebd6610000000002139f266b77b84dad80000000000c5342a8882dd76d40000000000009f5944af
def row5854 := decode 6 raw5854 aux5854
theorem quick5854 : rowQuick 5854 5 raw5854 aux5854 = true := by decide +kernel
theorem schedule5854 : ready row5854 = true := (rowQuick_ok quick5854).1
theorem fees5854 : scanFees sums 5854 6 raw5854 aux5854 = true := (rowQuick_ok quick5854).2
theorem rowOK5854 : Valid 5854 row5854 := valid alignment checked5854 schedule5854 fees5854
def raw5855 : ℕ := 0xffffffffef7ee63af8b93cc9e59f536200000000000000e192b2fbb6886aed3a00000000000000000000000000154fbaffffffffef7ee63af8b93cc9e59f536200000000000000a229e267a15775bd16000000000262da5a00000000000c00eaffffffffef7ee63af8b93cc9e59f5362000000000000005dbfea3275a86ea18c000000000728661a0000000000042bb5ffffffffef7ee63af8b93cc9e59f5362000000000000001ce6497556e9b52fd20000000009cab5e2000000000001046affffffffef7ee63af8b93cc9e59f5362000000000000000323fa8afc1f8e9941000000000aa21aaf0000000000001a0affffffffef7ee63af8b93cc9e59f53620000000000000000017bf46a56643eeb000000000aba95000000000000000000
theorem checked5855 : Label.scan 6 raw5855 = true := by decide +kernel
def aux5855 : ℕ := 0xbb8d4d8000000001635bc02d522ee35690000000009580b1b2bb0bb8d7ac0000000025602c6caec2ebf6620000000002139bc335e6b855adc0000000000c532e92ee2dd96d50000000000009f58404b
def row5855 := decode 6 raw5855 aux5855
theorem quick5855 : rowQuick 5855 5 raw5855 aux5855 = true := by decide +kernel
theorem schedule5855 : ready row5855 = true := (rowQuick_ok quick5855).1
theorem fees5855 : scanFees sums 5855 6 raw5855 aux5855 = true := (rowQuick_ok quick5855).2
theorem rowOK5855 : Valid 5855 row5855 := valid alignment checked5855 schedule5855 fees5855
def raw5856 : ℕ := 0xffffffffef7ee63af8b93cf18ba2269200000000000000e186b45e9b5f68248300000000000000000000000000154fbaffffffffef7ee63af8b93cf18ba2269200000000000000a2339a889b3dbb0aa2000000000262e7f500000000000c00eaffffffffef7ee63af8b93cf18ba22692000000000000005dc8b5a1981c741be80000000007286bed0000000000042bb5ffffffffef7ee63af8b93cf18ba22692000000000000001ce8ff78defe80e8210000000009cab769000000000001046affffffffef7ee63af8b93cf18ba226920000000000000003246f4bdc25755d01000000000aa21ad70000000000001a0affffffffef7ee63af8b93cf18ba226920000000000000000017bf223a64d51bc000000000aba95000000000000000000
theorem checked5856 : Label.scan 6 raw5856 = true := by decide +kernel
def aux5856 : ℕ := 0xbb8d4dc0000000016363aa61d12ee356a000000000957fbde6a96bb8d7b000000000255fef79aa5aec166300000000021398600055b85dae00000000000c531a7d542ddb6d60000000000009f573be7
def row5856 := decode 6 raw5856 aux5856
theorem quick5856 : rowQuick 5856 5 raw5856 aux5856 = true := by decide +kernel
theorem schedule5856 : ready row5856 = true := (rowQuick_ok quick5856).1
theorem fees5856 : scanFees sums 5856 6 raw5856 aux5856 = true := (rowQuick_ok quick5856).2
theorem rowOK5856 : Valid 5856 row5856 := valid alignment checked5856 schedule5856 fees5856
def raw5857 : ℕ := 0xffffffffef7ee63af8b93d1905c57ef600000000000000e1791d34805614250c00000000000000000000000000154fbaffffffffef7ee63af8b93d1905c57ef600000000000000a23cc4cd8f0d19ce2f000000000262f58f00000000000c00eaffffffffef7ee63af8b93d1905c57ef6000000000000005dd15fcf49d04e280b00000000072871bf0000000000042bb5ffffffffef7ee63af8b93d1905c57ef6000000000000001cebadd7684669fc280000000009cab8f0000000000001046affffffffef7ee63af8b93d1905c57ef6000000000000000324e27d62ca65db38000000000aa21aff0000000000001a0affffffffef7ee63af8b93d1905c57ef60000000000000000017befdcf636648d000000000aba95000000000000000000
theorem checked5857 : Label.scan 6 raw5857 = true := by decide +kernel
def aux5857 : ℕ := 0xbb8d4e0000000001636b9401632ee356b000000000957eca1a97cbb8d7b400000000255fb286a5f2ec366400000000021394fd9497b865ae40000000000c530667ba2ddd6d70000000000009f563783
def row5857 := decode 6 raw5857 aux5857
theorem quick5857 : rowQuick 5857 5 raw5857 aux5857 = true := by decide +kernel
theorem schedule5857 : ready row5857 = true := (rowQuick_ok quick5857).1
theorem fees5857 : scanFees sums 5857 6 raw5857 aux5857 = true := (rowQuick_ok quick5857).2
theorem rowOK5857 : Valid 5857 row5857 := valid alignment checked5857 schedule5857 fees5857
def raw5858 : ℕ := 0xffffffffef7ee63af8b93d4054095c8d00000000000000e169e3dea13a037be900000000000000000000000000154fbaffffffffef7ee63af8b93d4054095c8d00000000000000a7e8ea49359df0358c0000000002092d1f00000000000cd140ffffffffef7ee63af8b93d4054095c8d00000000000000627263a5d54aec0e7b0000000006ecc6b600000000000479d5ffffffffef7ee63af8b93d4054095c8d000000000000001f9378454b526b39b30000000009b357b80000000000011e75ffffffffef7ee63af8b93d4054095c8d0000000000000003255442d077be9095000000000aa21b270000000000001a0affffffffef7ee63af8b93d4054095c8d0000000000000000017bed96461f775e000000000aba95000000000000000000
theorem checked5858 : Label.scan 6 raw5858 = true := by decide +kernel
def aux5858 : ℕ := 0xbb8d4e400000000114ae58cc2caee3564000000000a320c42e0c8bb8d7980000000028c8310b8322ed165f00000000025454c205b0b86dae80000000000f2e2486b6addf6d80000000000009f55331f
def row5858 := decode 6 raw5858 aux5858
theorem quick5858 : rowQuick 5858 5 raw5858 aux5858 = true := by decide +kernel
theorem schedule5858 : ready row5858 = true := (rowQuick_ok quick5858).1
theorem fees5858 : scanFees sums 5858 6 raw5858 aux5858 = true := (rowQuick_ok quick5858).2
theorem rowOK5858 : Valid 5858 row5858 := valid alignment checked5858 schedule5858 fees5858
def raw5859 : ℕ := 0xffffffffef7ee63af8b93d67766dbf5700000000000000e1abeab1a4a054fe8b00000000000000000000000000155cc0ffffffffef7ee63af8b93d67766dbf5700000000000000a848c475384de1ad39000000000203d94300000000000cde45ffffffffef7ee63af8b93d67766dbf5700000000000000627b3089ed19a4d29d0000000006ecccea00000000000479d5ffffffffef7ee63af8b93d67766dbf57000000000000001f9652ea003647c5150000000009b359660000000000011e75ffffffffef7ee63af8b93d67766dbf57000000000000000325c3a24997b66ad5000000000aa21b4f0000000000001a0affffffffef7ee63af8b93d67766dbf570000000000000000017beb4f96088a2f000000000aba95000000000000000000
theorem checked5859 : Label.scan 6 raw5859 = true := by decide +kernel
def aux5859 : ℕ := 0xbb8d4e800000000111da6e05d36ee3564000000000a4d3093f544bb8d79c000000002934c24fd512ed366000000000025450f630a0b875aec0000000000f2e0bbb066de16d90000000000009f542ebb
def row5859 := decode 6 raw5859 aux5859
theorem quick5859 : rowQuick 5859 5 raw5859 aux5859 = true := by decide +kernel
theorem schedule5859 : ready row5859 = true := (rowQuick_ok quick5859).1
theorem fees5859 : scanFees sums 5859 6 raw5859 aux5859 = true := (rowQuick_ok quick5859).2
theorem rowOK5859 : Valid 5859 row5859 := valid alignment checked5859 schedule5859 fees5859
def raw5860 : ℕ := 0xffffffffef7ee63af8b93d82db85c66400000000000000e19914e14f82f2e46e00000000000000000000000000155cc0ffffffffef7ee63af8b93d82db85c66400000000000000a84da1b9dbb1f8382e000000000203e3eb00000000000cde45ffffffffef7ee63af8b93d82db85c664000000000000006283c975ec00d49e160000000006ecd19100000000000479d5ffffffffef7ee63af8b93d82db85c664000000000000001f9926e300658292ac0000000009b35aa80000000000011e75ffffffffef7ee63af8b93d82db85c664000000000000000326309be8ad068fb6000000000aa21b6d0000000000001a0affffffffef7ee63af8b93d82db85c6640000000000000000017be99a91f7584b000000000aba95000000000000000000
theorem checked5860 : Label.scan 6 raw5860 = true := by decide +kernel
def aux5860 : ℕ := 0xbb8d4ec00000000111e01642beeee3565000000000a4d23fb3428bb8d7a00000000029348fecd0a2ed56610000000002544e1ce568b87daf00000000000f2df92a65ade36da0000000000009f536b70
def row5860 := decode 6 raw5860 aux5860
theorem quick5860 : rowQuick 5860 5 raw5860 aux5860 = true := by decide +kernel
theorem schedule5860 : ready row5860 = true := (rowQuick_ok quick5860).1
theorem fees5860 : scanFees sums 5860 6 raw5860 aux5860 = true := (rowQuick_ok quick5860).2
theorem rowOK5860 : Valid 5860 row5860 := valid alignment checked5860 schedule5860 fees5860
def raw5861 : ℕ := 0xffffffffef7ee63af8b93da9aba722ee00000000000000e184a5e511c6290ee000000000000000000000000000155cc0ffffffffef7ee63af8b93da9aba722ee00000000000000a851eca0b1aa65bc8e000000000203f22100000000000cde45ffffffffef7ee63af8b93da9aba722ee00000000000000628c48d80504b06a790000000006ecd7c500000000000479d5ffffffffef7ee63af8b93da9aba722ee000000000000001f9bf336d2687e2a270000000009b35c550000000000011e75ffffffffef7ee63af8b93da9aba722ee0000000000000003269c0c66a272e17f000000000aa21b950000000000001a0affffffffef7ee63af8b93da9aba722ee0000000000000000017be753e1e06b1d000000000aba95000000000000000000
theorem checked5861 : Label.scan 6 raw5861 = true := by decide +kernel
def aux5861 : ℕ := 0xbb8d4f000000000111e7a1993deee3567000000000a4d132e21f0bb8d7a40000000029344cb887c2ed76620000000002544a503980b885af40000000000f2de06efc2de56db0000000000009f52670c
def row5861 := decode 6 raw5861 aux5861
theorem quick5861 : rowQuick 5861 5 raw5861 aux5861 = true := by decide +kernel
theorem schedule5861 : ready row5861 = true := (rowQuick_ok quick5861).1
theorem fees5861 : scanFees sums 5861 6 raw5861 aux5861 = true := (rowQuick_ok quick5861).2
theorem rowOK5861 : Valid 5861 row5861 := valid alignment checked5861 schedule5861 fees5861
def raw5862 : ℕ := 0xffffffffef7ee63af8b93dd04fe904ad00000000000000e16e6f46c06a51c47200000000000000000000000000155cc0ffffffffef7ee63af8b93dd04fe904ad00000000000000a8557ce45549325e25000000000204005600000000000cde45ffffffffef7ee63af8b93dd04fe904ad000000000000006294a0cbd05ca0c8580000000006ecddf900000000000479d5ffffffffef7ee63af8b93dd04fe904ad000000000000001f9eb9bba704d3dde80000000009b35e020000000000011e75ffffffffef7ee63af8b93dd04fe904ad000000000000000327053d879a3b87bd000000000aa21bbd0000000000001a0affffffffef7ee63af8b93dd04fe904ad0000000000000000017be50d31c97ded000000000aba95000000000000000000
theorem checked5862 : Label.scan 6 raw5862 = true := by decide +kernel
def aux5862 : ℕ := 0xbb8d4f400000000111ef2c67d56ee3568000000000a4d026328d4bb8d7a8000000002934098ca352ed966300000000025446838d98b88daf80000000000f2dc7b392ede76dc0000000000009f5162a8
def row5862 := decode 6 raw5862 aux5862
theorem quick5862 : rowQuick 5862 5 raw5862 aux5862 = true := by decide +kernel
theorem schedule5862 : ready row5862 = true := (rowQuick_ok quick5862).1
theorem fees5862 : scanFees sums 5862 6 raw5862 aux5862 = true := (rowQuick_ok quick5862).2
theorem rowOK5862 : Valid 5862 row5862 := valid alignment checked5862 schedule5862 fees5862
def raw5863 : ℕ := 0xffffffffef7ee63af8b93df6c84b6b9e00000000000000e1547b2b08e51b7a0000000000000000000000000000155cc0ffffffffef7ee63af8b93df6c84b6b9e00000000000000a8584c351aa35e895a0000000002040e8c00000000000cde45ffffffffef7ee63af8b93df6c84b6b9e00000000000000629ccfbd0b44726abb0000000006ece42d00000000000479d5ffffffffef7ee63af8b93df6c84b6b9e000000000000001fa178c8a339af5b6b0000000009b35faf0000000000011e75ffffffffef7ee63af8b93df6c84b6b9e0000000000000003276bec9b87cd41ce000000000aa21be50000000000001a0affffffffef7ee63af8b93df6c84b6b9e0000000000000000017be2c681b290be000000000aba95000000000000000000
theorem checked5863 : Label.scan 6 raw5863 = true := by decide +kernel
def aux5863 : ℕ := 0xbb8d4f800000000111f6b7be546ee3569000000000a4cf196169cbb8d7ac000000002933c6585a72edb66400000000025442b6e1b0b895afc0000000000f2daef8296de96dd0000000000009f505e44
def row5863 := decode 6 raw5863 aux5863
theorem quick5863 : rowQuick 5863 5 raw5863 aux5863 = true := by decide +kernel
theorem schedule5863 : ready row5863 = true := (rowQuick_ok quick5863).1
theorem fees5863 : scanFees sums 5863 6 raw5863 aux5863 = true := (rowQuick_ok quick5863).2
theorem rowOK5863 : Valid 5863 row5863 := valid alignment checked5863 schedule5863 fees5863
def raw5864 : ℕ := 0xffffffffef7ee63af8b93e1beef201a800000000000000e138784beb31d0922d00000000000000000000000000155cc0ffffffffef7ee63af8b93e1beef201a800000000000000a85a53921cf70ea9090000000002041cc100000000000cde45ffffffffef7ee63af8b93e1beef201a80000000000000062a4d4a1f774a7d8f60000000006ecea6000000000000479d5ffffffffef7ee63af8b93e1beef201a8000000000000001fa4322fa10fd0d1a80000000009b3615c0000000000011e75ffffffffef7ee63af8b93e1beef201a8000000000000000327d23031caae5e86000000000aa21c0c0000000000001a0affffffffef7ee63af8b93e1beef201a80000000000000000017be08e61b0fb0e000000000aba95000000000000000000
theorem checked5864 : Label.scan 6 raw5864 = true := by decide +kernel
def aux5864 : ℕ := 0xbb8d4fc00000000111fe428cebeee356a000000000a4ce0c90464bb8d7b000000000293383241192edd6650000000002543eeb0ca0b89db000000000000f2d962c792deb6de0000000000009f4f6062
def row5864 := decode 6 raw5864 aux5864
theorem quick5864 : rowQuick 5864 5 raw5864 aux5864 = true := by decide +kernel
theorem schedule5864 : ready row5864 = true := (rowQuick_ok quick5864).1
theorem fees5864 : scanFees sums 5864 6 raw5864 aux5864 = true := (rowQuick_ok quick5864).2
theorem rowOK5864 : Valid 5864 row5864 := valid alignment checked5864 schedule5864 fees5864
def raw5865 : ℕ := 0xffffffffef7ee63af8b93e421021ccf400000000000000e11a8659d41fb0500e00000000000000000000000000155cc0ffffffffef7ee63af8b93e421021ccf400000000000000a85b8d5f818283fda90000000002042af700000000000cde45ffffffffef7ee63af8b93e421021ccf40000000000000062acae8db52d2c13730000000006ecf09400000000000479d5ffffffffef7ee63af8b93e421021ccf4000000000000001fa6e405e15a2272df0000000009b3630a0000000000011e75ffffffffef7ee63af8b93e421021ccf4000000000000000328351d1a5ead8f57000000000aa21c340000000000001a0affffffffef7ee63af8b93e421021ccf40000000000000000017bde47b19a0ddf000000000aba95000000000000000000
theorem checked5865 : Label.scan 6 raw5865 = true := by decide +kernel
def aux5865 : ℕ := 0xbb8d5000000000011205cde36b2ee356b000000000a4ccffbf22cbb8d7b40000000029333fefc8b2edf6660000000002543b1f3790b8a5b040000000000f2d7d60c92ded6df0000000000009f4e5bfe
def row5865 := decode 6 raw5865 aux5865
theorem quick5865 : rowQuick 5865 5 raw5865 aux5865 = true := by decide +kernel
theorem schedule5865 : ready row5865 = true := (rowQuick_ok quick5865).1
theorem fees5865 : scanFees sums 5865 6 raw5865 aux5865 = true := (rowQuick_ok quick5865).2
theorem rowOK5865 : Valid 5865 row5865 := valid alignment checked5865 schedule5865 fees5865
def raw5866 : ℕ := 0xffffffffef7ee63af8b93e6805721d7400000000000000e0fa9b52cd11b701c600000000000000000000000000155cc0ffffffffef7ee63af8b93e6805721d7400000000000000a85a734e67a115bd9b000000000204392d00000000000cde45ffffffffef7ee63af8b93e6805721d740000000000000062b45c34c70bebe50a0000000006ecf6c800000000000479d5ffffffffef7ee63af8b93e6805721d74000000000000001fa9905cad7ce51b4d0000000009b364b70000000000011e75ffffffffef7ee63af8b93e6805721d74000000000000000328968575cf24a9fc000000000aa21c5c0000000000001a0affffffffef7ee63af8b93e6805721d740000000000000000017bdc01018320b0000000000aba95000000000000000000
theorem checked5866 : Label.scan 6 raw5866 = true := by decide +kernel
def aux5866 : ℕ := 0xbb8d504000000001120d5939ea2ee356c000000000a4cbf2edff4bb8d7b8000000002932fcbb7fd2ee166700000000025437528ba8b8adb080000000000f2d64a55fadef6e00000000000009f4d579a
def row5866 := decode 6 raw5866 aux5866
theorem quick5866 : rowQuick 5866 5 raw5866 aux5866 = true := by decide +kernel
theorem schedule5866 : ready row5866 = true := (rowQuick_ok quick5866).1
theorem fees5866 : scanFees sums 5866 6 raw5866 aux5866 = true := (rowQuick_ok quick5866).2
theorem rowOK5866 : Valid 5866 row5866 := valid alignment checked5866 schedule5866 fees5866
def raw5867 : ℕ := 0xffffffffef7ee63af8b93e8dcee2f32700000000000000e0d8ac59db8e6f1c3800000000000000000000000000155cc0ffffffffef7ee63af8b93e8dcee2f32700000000000000a8b1337fdc8afd6bfa0000000001feec9700000000000ceb4affffffffef7ee63af8b93e8dcee2f3270000000000000062bbdc9a521b3e3f440000000006ecfcfc00000000000479d5ffffffffef7ee63af8b93e8dcee2f327000000000000001fac361f25f0b6cefb0000000009b366640000000000011e75ffffffffef7ee63af8b93e8dcee2f327000000000000000328f6ae2c3fdf5bc2000000000aa21c840000000000001a0affffffffef7ee63af8b93e8dcee2f3270000000000000000017bd9ba516c3380000000000aba95000000000000000000
theorem checked5867 : Label.scan 6 raw5867 = true := by decide +kernel
def aux5867 : ℕ := 0xbb8d5080000000010d9d6a7b49eee356c000000000a67f64c84cbbb8d7bc00000000299fd932132eee36680000000002543385dfc0b8b5b0c0000000000f2d4be9f62df16e10000000000009f4c5336
def row5867 := decode 6 raw5867 aux5867
theorem quick5867 : rowQuick 5867 5 raw5867 aux5867 = true := by decide +kernel
theorem schedule5867 : ready row5867 = true := (rowQuick_ok quick5867).1
theorem fees5867 : scanFees sums 5867 6 raw5867 aux5867 = true := (rowQuick_ok quick5867).2
theorem rowOK5867 : Valid 5867 row5867 := valid alignment checked5867 schedule5867 fees5867
def raw5868 : ℕ := 0xffffffffef7ee63af8b93eb36c744e0d00000000000000e0b4adbfefd07b418400000000000000000000000000155cc0ffffffffef7ee63af8b93eb36c744e0d00000000000000a8add0680a17cc98500000000001fefad600000000000ceb4affffffffef7ee63af8b93eb36c744e0d0000000000000062c32e753498645d500000000006ed033000000000000479d5ffffffffef7ee63af8b93eb36c744e0d000000000000001faed5731ef4a8d4b10000000009b368110000000000011e75ffffffffef7ee63af8b93eb36c744e0d000000000000000329545bb395ec5109000000000aa21cac0000000000001a0affffffffef7ee63af8b93eb36c744e0d0000000000000000017bd773a1554652000000000aba95000000000000000000
theorem checked5868 : Label.scan 6 raw5868 = true := by decide +kernel
def aux5868 : ℕ := 0xbb8d50c0000000010da4ef014a6ee356d000000000a67e55262c9bb8d7c000000000299f95498b26ee36690000000002542fb933d8b8bdb100000000000f2d332e8cedf36e20000000000009f4b4ed2
def row5868 := decode 6 raw5868 aux5868
theorem quick5868 : rowQuick 5868 5 raw5868 aux5868 = true := by decide +kernel
theorem schedule5868 : ready row5868 = true := (rowQuick_ok quick5868).1
theorem fees5868 : scanFees sums 5868 6 raw5868 aux5868 = true := (rowQuick_ok quick5868).2
theorem rowOK5868 : Valid 5868 row5868 := valid alignment checked5868 schedule5868 fees5868
def raw5869 : ℕ := 0xffffffffef7ee63af8b93ed8de262e2700000000000000e01f1ce5c621fabccf00000000000000000000000000155cc0ffffffffef7ee63af8b93ed8de262e2700000000000000a8a978845aef041a020000000001ff091400000000000ceb4affffffffef7ee63af8b93ed8de262e270000000000000062ca4f2a21380599730000000006ed096400000000000479d5ffffffffef7ee63af8b93ed8de262e27000000000000001fb16e3bddf52c8a3f0000000009b369bf0000000000011e75ffffffffef7ee63af8b93ed8de262e27000000000000000329b0a9dc4bb60d93000000000aa21cd40000000000001a0affffffffef7ee63af8b93ed8de262e270000000000000000017bd52cf13e5922000000000aba95000000000000000000
theorem checked5869 : Label.scan 6 raw5869 = true := by decide +kernel
def aux5869 : ℕ := 0xbb8d5100000000010dac730033aee356e000000000a67d45a5d24bb8d7c400000000299f51697492ee366a0000000002542bed5ec8b8c5b140000000000f2d1a62dcadf56e30000000000009f4a4a6e
def row5869 := decode 6 raw5869 aux5869
theorem quick5869 : rowQuick 5869 5 raw5869 aux5869 = true := by decide +kernel
theorem schedule5869 : ready row5869 = true := (rowQuick_ok quick5869).1
theorem fees5869 : scanFees sums 5869 6 raw5869 aux5869 = true := (rowQuick_ok quick5869).2
theorem rowOK5869 : Valid 5869 row5869 := valid alignment checked5869 schedule5869 fees5869
def raw5870 : ℕ := 0xffffffffef7ee63af8b93efe23f8937400000000000000df857ce455be935b3800000000000000000000000000155cc0ffffffffef7ee63af8b93efe23f8937400000000000000a8a428ab31b1c1ddc70000000001ff175200000000000ceb4affffffffef7ee63af8b93efe23f893740000000000000062d13faf34a139e7700000000006ed0f9800000000000479d5ffffffffef7ee63af8b93efe23f89374000000000000001fb401913da0a7de2f0000000009b36b6c0000000000011e75ffffffffef7ee63af8b93efe23f8937400000000000000032a0aa196dc57124d000000000aa21cfc0000000000001a0affffffffef7ee63af8b93efe23f893740000000000000000017bd2e641276bf3000000000aba95000000000000000000
theorem checked5870 : Label.scan 6 raw5870 = true := by decide +kernel
def aux5870 : ℕ := 0xbb8d5140000000010db3f6ff1ceee356f000000000a67c3625780bb8d7c800000000299f0d895e02ee366b0000000002542820b2e0b8cdb180000000000f2d01a7732df76e40000000000009f49460a
def row5870 := decode 6 raw5870 aux5870
theorem quick5870 : rowQuick 5870 5 raw5870 aux5870 = true := by decide +kernel
theorem schedule5870 : ready row5870 = true := (rowQuick_ok quick5870).1
theorem fees5870 : scanFees sums 5870 6 raw5870 aux5870 = true := (rowQuick_ok quick5870).2
theorem rowOK5870 : Valid 5870 row5870 := valid alignment checked5870 schedule5870 fees5870
def raw5871 : ℕ := 0xffffffffef7ee63af8b93f233deb7df500000000000000df2f88ab76461b0dcc000000000000000000000000001569c5ffffffffef7ee63af8b93f233deb7df500000000000000a89e197c6573bb84250000000001ff259100000000000ceb4affffffffef7ee63af8b93f233deb7df50000000000000062d805e3d3161db9ee0000000006ed15cc00000000000479d5ffffffffef7ee63af8b93f233deb7df5000000000000001fb68f7817339e22b20000000009b36d190000000000011e75ffffffffef7ee63af8b93f233deb7df500000000000000032a631a5cbceed65a000000000aa21d240000000000001a0affffffffef7ee63af8b93f233deb7df50000000000000000017bd09f91107ec4000000000aba95000000000000000000
theorem checked5871 : Label.scan 6 raw5871 = true := by decide +kernel
def aux5871 : ℕ := 0xbb8d5180000000010f5b69c6aaeee3570000000000a67b268357ebb8d7cc00000000299ec9a0d5faee366c000000000254245406f8b8d5b1c0000000000f2ce8ec09edf96e50000000000009f4841a6
def row5871 := decode 6 raw5871 aux5871
theorem quick5871 : rowQuick 5871 5 raw5871 aux5871 = true := by decide +kernel
theorem schedule5871 : ready row5871 = true := (rowQuick_ok quick5871).1
theorem fees5871 : scanFees sums 5871 6 raw5871 aux5871 = true := (rowQuick_ok quick5871).2
theorem rowOK5871 : Valid 5871 row5871 := valid alignment checked5871 schedule5871 fees5871
def raw5872 : ℕ := 0xffffffffef7ee63af8b93f482bfeeda900000000000000de8ada3fdf8f157c0b000000000000000000000000001569c5ffffffffef7ee63af8b93f482bfeeda900000000000000a896fe796ddd300c980000000001ff33cf00000000000ceb4affffffffef7ee63af8b93f482bfeeda90000000000000062de9808d733dbcae80000000006ed1c0000000000000479d5ffffffffef7ee63af8b93f482bfeeda9000000000000001fb91606ceb3e0a9040000000009b36ec60000000000011e75ffffffffef7ee63af8b93f482bfeeda900000000000000032ab96151dcd0270f000000000aa21d4c0000000000001a0affffffffef7ee63af8b93f482bfeeda90000000000000000017bce58e0f99195000000000aba95000000000000000000
theorem checked5872 : Label.scan 6 raw5872 = true := by decide +kernel
def aux5872 : ℕ := 0xbb8d51c0000000010f62f95c67aee3571000000000a67a1702fdabb8d7d000000000299e85c0bf6aee366d00000000025420875b10b8ddb200000000000f2cd030a06dfb6e60000000000009f473d42
def row5872 := decode 6 raw5872 aux5872
theorem quick5872 : rowQuick 5872 5 raw5872 aux5872 = true := by decide +kernel
theorem schedule5872 : ready row5872 = true := (rowQuick_ok quick5872).1
theorem fees5872 : scanFees sums 5872 6 raw5872 aux5872 = true := (rowQuick_ok quick5872).2
theorem rowOK5872 : Valid 5872 row5872 := valid alignment checked5872 schedule5872 fees5872
def raw5873 : ℕ := 0xffffffffef7ee63af8b93f6cee32e29000000000000000dde2ce1ff8c33e1fcc000000000000000000000000001569c5ffffffffef7ee63af8b93f6cee32e29000000000000000a88ed2a0c02cc5fa5d0000000001ff420d00000000000ceb4affffffffef7ee63af8b93f6cee32e2900000000000000062e4f380fb3a8606d00000000006ed223400000000000479d5ffffffffef7ee63af8b93f6cee32e290000000000000001fbb98031b9e02755f0000000009b370740000000000011e75ffffffffef7ee63af8b93f6cee32e29000000000000000032b0f22cc6668e086000000000aa21d740000000000001a0affffffffef7ee63af8b93f6cee32e2900000000000000000017bcc1230e2a466000000000aba95000000000000000000
theorem checked5873 : Label.scan 6 raw5873 = true := by decide +kernel
def aux5873 : ℕ := 0xbb8d5200000000010f6a88f2242ee3572000000000a6790782a35bb8d7d400000000299e41e0a8d6ee366e0000000002541cbb8600b8e5b240000000000f2cb764f02dfd6e70000000000009f4638de
def row5873 := decode 6 raw5873 aux5873
theorem quick5873 : rowQuick 5873 5 raw5873 aux5873 = true := by decide +kernel
theorem schedule5873 : ready row5873 = true := (rowQuick_ok quick5873).1
theorem fees5873 : scanFees sums 5873 6 raw5873 aux5873 = true := (rowQuick_ok quick5873).2
theorem rowOK5873 : Valid 5873 row5873 := valid alignment checked5873 schedule5873 fees5873
def raw5874 : ℕ := 0xffffffffef7ee63af8b93f9184875cab00000000000000dd37655e595d89946a000000000000000000000000001569c5ffffffffef7ee63af8b93f9184875cab00000000000000a8858ca4c1e0c8c7f80000000001ff504c00000000000ceb4affffffffef7ee63af8b93f9184875cab0000000000000062eb17eb1b151abae60000000006ed286800000000000479d5ffffffffef7ee63af8b93f9184875cab000000000000001fbe13a170a12c01320000000009b372210000000000011e75ffffffffef7ee63af8b93f9184875cab00000000000000032b62b4a286d4dd8e000000000aa21d9c0000000000001a0affffffffef7ee63af8b93f9184875cab0000000000000000017bc9cb80cbb737000000000aba95000000000000000000
theorem checked5874 : Label.scan 6 raw5874 = true := by decide +kernel
def aux5874 : ℕ := 0xbb8d5240000000010f72190fc86ee3573000000000a677f7e0833bb8d7d800000000299dfdf820ceee366f00000000025418eeda18b8edb280000000000f2c9ea986edff6e80000000000009f45347a
def row5874 := decode 6 raw5874 aux5874
theorem quick5874 : rowQuick 5874 5 raw5874 aux5874 = true := by decide +kernel
theorem schedule5874 : ready row5874 = true := (rowQuick_ok quick5874).1
theorem fees5874 : scanFees sums 5874 6 raw5874 aux5874 = true := (rowQuick_ok quick5874).2
theorem rowOK5874 : Valid 5874 row5874 := valid alignment checked5874 schedule5874 fees5874
def raw5875 : ℕ := 0xffffffffef7ee63af8b93fb5eefc5bfa00000000000000dc88a076662c99fe70000000000000000000000000001569c5ffffffffef7ee63af8b93fb5eefc5bfa00000000000000a87b24565663a7108c0000000001ff5e8a00000000000ceb4affffffffef7ee63af8b93fb5eefc5bfa0000000000000062f1026a8175a0f5d80000000006ed2e9c00000000000479d5ffffffffef7ee63af8b93fb5eefc5bfa000000000000001fc088e74eb3468f5c0000000009b373ce0000000000011e75ffffffffef7ee63af8b93fb5eefc5bfa00000000000000032bb3d4f99560da63000000000aa21dc40000000000001a0affffffffef7ee63af8b93fb5eefc5bfa0000000000000000017bc784d0b4ca07000000000aba95000000000000000000
theorem checked5875 : Label.scan 6 raw5875 = true := by decide +kernel
def aux5875 : ℕ := 0xbb8d5280000000010f79a8a5852ee3574000000000a676e86028fbb8d7dc00000000299dba180a3eee367000000000025415222e30b8f5b2c0000000000f2c85ee1d6e016e90000000000009f443016
def row5875 := decode 6 raw5875 aux5875
theorem quick5875 : rowQuick 5875 5 raw5875 aux5875 = true := by decide +kernel
theorem schedule5875 : ready row5875 = true := (rowQuick_ok quick5875).1
theorem fees5875 : scanFees sums 5875 6 raw5875 aux5875 = true := (rowQuick_ok quick5875).2
theorem rowOK5875 : Valid 5875 row5875 := valid alignment checked5875 schedule5875 fees5875
def raw5876 : ℕ := 0xffffffffef7ee63af8b93fd90e1d9ce600000000000000dbd682abb4f940e5f7000000000000000000000000001569c5ffffffffef7ee63af8b93fd90e1d9ce600000000000000aa78e98c20abc71b2f0000000001dfe05600000000000d396affffffffef7ee63af8b93fd90e1d9ce6000000000000006470fd8e2617c79fa40000000006d9893c00000000000493e0ffffffffef7ee63af8b93fd90e1d9ce6000000000000001fc2f8cd355ea9afd10000000009b3757b0000000000011e75ffffffffef7ee63af8b93fd90e1d9ce600000000000000032c0493dbd426c384000000000aa21deb0000000000001a0affffffffef7ee63af8b93fd90e1d9ce60000000000000000017bc54cb2f01134000000000aba95000000000000000000
theorem checked5876 : Label.scan 6 raw5876 = true := by decide +kernel
def aux5876 : ℕ := 0xbb8d52c000000000f59a754de96ee3572000000000ac137e8527fbb8d7d4000000002b04dfa149feee367100000000027723b2e256b8fdb300000000000f2c6d226d2e036ea0000000000009f433235
def row5876 := decode 6 raw5876 aux5876
theorem quick5876 : rowQuick 5876 5 raw5876 aux5876 = true := by decide +kernel
theorem schedule5876 : ready row5876 = true := (rowQuick_ok quick5876).1
theorem fees5876 : scanFees sums 5876 6 raw5876 aux5876 = true := (rowQuick_ok quick5876).2
theorem rowOK5876 : Valid 5876 row5876 := valid alignment checked5876 schedule5876 fees5876
def raw5877 : ℕ := 0xffffffffef7ee63af8b93ffd2160162000000000000000db210ef8e90554f4d2000000000000000000000000001569c5ffffffffef7ee63af8b93ffd2160162000000000000000aa6afdff883c00a1e10000000001dfeec800000000000d396affffffffef7ee63af8b93ffd216016200000000000000064767b1ec322c8a40c0000000006d98f9000000000000493e0ffffffffef7ee63af8b93ffd21601620000000000000001fc56263264c25c4f40000000009b377290000000000011e75ffffffffef7ee63af8b93ffd2160162000000000000000032c530566bac6d910000000000aa21e130000000000001a0affffffffef7ee63af8b93ffd216016200000000000000000017bc30602d92405000000000aba95000000000000000000
theorem checked5877 : Label.scan 6 raw5877 = true := by decide +kernel
def aux5877 : ℕ := 0xbb8d530000000000f5a1d9f611aee3573000000000ac1265c64f4bb8d7d8000000002b04997193d2ee36720000000002771fadee7db905b340000000000f2c5456bd2e056eb0000000000009f422dd1
def row5877 := decode 6 raw5877 aux5877
theorem quick5877 : rowQuick 5877 5 raw5877 aux5877 = true := by decide +kernel
theorem schedule5877 : ready row5877 = true := (rowQuick_ok quick5877).1
theorem fees5877 : scanFees sums 5877 6 raw5877 aux5877 = true := (rowQuick_ok quick5877).2
theorem rowOK5877 : Valid 5877 row5877 := valid alignment checked5877 schedule5877 fees5877
def raw5878 : ℕ := 0xffffffffef7ee63af8b9402108c3148d00000000000000da684701592389bdf6000000000000000000000000001569c5ffffffffef7ee63af8b9402108c3148d00000000000000aa5bcda1804c5818af0000000001dffd3900000000000d396affffffffef7ee63af8b9402108c3148d00000000000000647bb65e3e321342970000000006d995e400000000000493e0ffffffffef7ee63af8b9402108c3148d000000000000001fc7c69c8da4d1ec040000000009b378d60000000000011e75ffffffffef7ee63af8b9402108c3148d00000000000000032ca0428efeff6eb5000000000aa21e3b0000000000001a0affffffffef7ee63af8b9402108c3148d0000000000000000017bc0bf52c236d6000000000aba95000000000000000000
theorem checked5878 : Label.scan 6 raw5878 = true := by decide +kernel
def aux5878 : ℕ := 0xbb8d534000000000f5a93e1b346ee3574000000000ac114d2a0ccbb8d7dc000000002b04534a8332ee36730000000002771ba81d4ab90db380000000000f2c3b9b53ae076ec0000000000009f41296d
def row5878 := decode 6 raw5878 aux5878
theorem quick5878 : rowQuick 5878 5 raw5878 aux5878 = true := by decide +kernel
theorem schedule5878 : ready row5878 = true := (rowQuick_ok quick5878).1
theorem fees5878 : scanFees sums 5878 6 raw5878 aux5878 = true := (rowQuick_ok quick5878).2
theorem rowOK5878 : Valid 5878 row5878 := valid alignment checked5878 schedule5878 fees5878
def raw5879 : ℕ := 0xffffffffef7ee63af8b94044c446982e00000000000000d9ac30e038b9de19c1000000000000000000000000001569c5ffffffffef7ee63af8b94044c446982e00000000000000aa458b9698134d90710000000001e00bab00000000000d396affffffffef7ee63af8b94044c446982e000000000000006480ae1939df86845c0000000006d99c3800000000000493e0ffffffffef7ee63af8b94044c446982e000000000000001fca23739ff5a8c9b10000000009b37a830000000000011e75ffffffffef7ee63af8b94044c446982e00000000000000032cec08fdcfd58da6000000000aa21e630000000000001a0affffffffef7ee63af8b94044c446982e0000000000000000017bbe78a2ab49a6000000000aba95000000000000000000
theorem checked5879 : Label.scan 6 raw5879 = true := by decide +kernel
def aux5879 : ℕ := 0xbb8d538000000000f5b0a2c35ceee3575000000000ac10346b341bb8d7e0000000002b040d1acd06ee367400000000027717a24c17b915b3c0000000000f2c22dfea2e096ed0000000000009f402509
def row5879 := decode 6 raw5879 aux5879
theorem quick5879 : rowQuick 5879 5 raw5879 aux5879 = true := by decide +kernel
theorem schedule5879 : ready row5879 = true := (rowQuick_ok quick5879).1
theorem fees5879 : scanFees sums 5879 6 raw5879 aux5879 = true := (rowQuick_ok quick5879).2
theorem rowOK5879 : Valid 5879 row5879 := valid alignment checked5879 schedule5879 fees5879
def raw5880 : ℕ := 0xffffffffef7ee63af8b9406853eaa10200000000000000d8eae6971e2cf78e15000000000000000000000000001569c5ffffffffef7ee63af8b9406853eaa10200000000000000a9f2b9b05c440c83310000000001e01a1d00000000000d396affffffffef7ee63af8b9406853eaa1020000000000000064855f8af474e9f0850000000006d9a28c00000000000493e0ffffffffef7ee63af8b9406853eaa102000000000000001fcc7af6af7f9a1ed80000000009b37c300000000000011e75ffffffffef7ee63af8b9406853eaa10200000000000000032d367b2ffad4b2c0000000000aa21e8b0000000000001a0affffffffef7ee63af8b9406853eaa1020000000000000000017bbc31f2945c77000000000aba95000000000000000000
theorem checked5880 : Label.scan 6 raw5880 = true := by decide +kernel
def aux5880 : ℕ := 0xbb8d53c000000000f5b8076b852ee3576000000000ac0f1bac5b6bb8d7e4000000002b03c6eb16daee3675000000000277139c7ae3b91db400000000000f2c0a2480ee0b6ee0000000000009f3f20a5
def row5880 := decode 6 raw5880 aux5880
theorem quick5880 : rowQuick 5880 5 raw5880 aux5880 = true := by decide +kernel
theorem schedule5880 : ready row5880 = true := (rowQuick_ok quick5880).1
theorem fees5880 : scanFees sums 5880 6 raw5880 aux5880 = true := (rowQuick_ok quick5880).2
theorem rowOK5880 : Valid 5880 row5880 := valid alignment checked5880 schedule5880 fees5880
def raw5881 : ℕ := 0xffffffffef7ee63af8b9408bb7af2f0900000000000000d821e9f949a0505d99000000000000000000000000001569c5ffffffffef7ee63af8b9408bb7af2f0900000000000000a99ad5bc006dc6d8470000000001e0288f00000000000d396affffffffef7ee63af8b9408bb7af2f09000000000000006489ca4d7aa68a544e0000000006d9a8e000000000000493e0ffffffffef7ee63af8b9408bb7af2f09000000000000001fcecc14d97054a8fe0000000009b37dde0000000000011e75ffffffffef7ee63af8b9408bb7af2f0900000000000000032d7f9a0376a89991000000000aa21eb30000000000001a0affffffffef7ee63af8b9408bb7af2f090000000000000000017bb9eb427d6f49000000000aba95000000000000000000
theorem checked5881 : Label.scan 6 raw5881 = true := by decide +kernel
def aux5881 : ℕ := 0xbb8d540000000000f5bf6c13adaee3577000000000ac0e02ed82bbb8d7e8000000002b0380bb60aeee36760000000002770f97870bb925b440000000000f2bf158d0ae0d6ef0000000000009f3e1c41
def row5881 := decode 6 raw5881 aux5881
theorem quick5881 : rowQuick 5881 5 raw5881 aux5881 = true := by decide +kernel
theorem schedule5881 : ready row5881 = true := (rowQuick_ok quick5881).1
theorem fees5881 : scanFees sums 5881 6 raw5881 aux5881 = true := (rowQuick_ok quick5881).2
theorem rowOK5881 : Valid 5881 row5881 := valid alignment checked5881 schedule5881 fees5881
def raw5882 : ℕ := 0xffffffffef7ee63af8b940aeef94424400000000000000d755be7896ddef8e30000000000000000000000000001569c5ffffffffef7ee63af8b940aeef94424400000000000000a93f89d22210c2c2f90000000001e0370000000000000d396affffffffef7ee63af8b940aeef94424400000000000000648dea8afde98d35020000000006d9af3400000000000493e0ffffffffef7ee63af8b940aeef944244000000000000001fd115fb5c607776f30000000009b37f8b0000000000011e75ffffffffef7ee63af8b940aeef94424400000000000000032dc67175e7cd146c000000000aa21edb0000000000001a0affffffffef7ee63af8b940aeef9442440000000000000000017bb7a492668219000000000aba95000000000000000000
theorem checked5882 : Label.scan 6 raw5882 = true := by decide +kernel
def aux5882 : ℕ := 0xbb8d544000000000f5c6d038d02ee3578000000000ac0cea51402bb8d7ec000000002b033a94500aee36770000000002770b91b5d8b92db480000000000f2bd89d672e0f6f00000000000009f3d17dd
def row5882 := decode 6 raw5882 aux5882
theorem quick5882 : rowQuick 5882 5 raw5882 aux5882 = true := by decide +kernel
theorem schedule5882 : ready row5882 = true := (rowQuick_ok quick5882).1
theorem fees5882 : scanFees sums 5882 6 raw5882 aux5882 = true := (rowQuick_ok quick5882).2
theorem rowOK5882 : Valid 5882 row5882 := valid alignment checked5882 schedule5882 fees5882
def raw5883 : ℕ := 0xffffffffef7ee63af8b940d1fb99dab200000000000000d6c64d88a88051eb31000000000000000000000000001576caffffffffef7ee63af8b940d1fb99dab200000000000000a8e20dda7c9857ce000000000001e0457200000000000d396affffffffef7ee63af8b940d1fb99dab2000000000000006491be4ff243b9ffa10000000006d9b58800000000000493e0ffffffffef7ee63af8b940d1fb99dab2000000000000001fd359821e3093442d0000000009b381380000000000011e75ffffffffef7ee63af8b940d1fb99dab200000000000000032e0d0dd07fdbd219000000000aa21f030000000000001a0affffffffef7ee63af8b940d1fb99dab20000000000000000017bb55de24f94ea000000000aba95000000000000000000
theorem checked5883 : Label.scan 6 raw5883 = true := by decide +kernel
def aux5883 : ℕ := 0xbb8d548000000000f75503634c2ee3579000000000ac0bd192677bb8d7f0000000002b02f46499deee3678000000000277078be4a4b935b4c0000000000f2bbfe1fdee116f10000000000009f3c1379
def row5883 := decode 6 raw5883 aux5883
theorem quick5883 : rowQuick 5883 5 raw5883 aux5883 = true := by decide +kernel
theorem schedule5883 : ready row5883 = true := (rowQuick_ok quick5883).1
theorem fees5883 : scanFees sums 5883 6 raw5883 aux5883 = true := (rowQuick_ok quick5883).2
theorem rowOK5883 : Valid 5883 row5883 := valid alignment checked5883 schedule5883 fees5883
def raw5884 : ℕ := 0xffffffffef7ee63af8b940f4dbbff85400000000000000d5ef8c32979562eaa0000000000000000000000000001576caffffffffef7ee63af8b940f4dbbff85400000000000000a8825f88e9f1e842d60000000001e053e400000000000d396affffffffef7ee63af8b940f4dbbff85400000000000000649543ab19c821a3840000000006d9bbdc00000000000493e0ffffffffef7ee63af8b940f4dbbff854000000000000001fd596ac790a1b639e0000000009b382e50000000000011e75ffffffffef7ee63af8b940f4dbbff85400000000000000032e5237f3ecbc04c4000000000aa21f2b0000000000001a0affffffffef7ee63af8b940f4dbbff8540000000000000000017bb3173238a7bb000000000aba95000000000000000000
theorem checked5884 : Label.scan 6 raw5884 = true := by decide +kernel
def aux5884 : ℕ := 0xbb8d54c000000000f75c73cc982ee357a000000000ac0ab8d38ecbb8d7f4000000002b02ae34e3b2ee367900000000027703861371b93db500000000000f2ba726946e136f20000000000009f3b0f15
def row5884 := decode 6 raw5884 aux5884
theorem quick5884 : rowQuick 5884 5 raw5884 aux5884 = true := by decide +kernel
theorem schedule5884 : ready row5884 = true := (rowQuick_ok quick5884).1
theorem fees5884 : scanFees sums 5884 6 raw5884 aux5884 = true := (rowQuick_ok quick5884).2
theorem rowOK5884 : Valid 5884 row5884 := valid alignment checked5884 schedule5884 fees5884
def raw5885 : ℕ := 0xffffffffef7ee63af8b9411790069b2900000000000000d515be0b1b0568ea27000000000000000000000000001576caffffffffef7ee63af8b9411790069b2900000000000000a82081e49995ebf68f0000000001e0625600000000000d396affffffffef7ee63af8b9411790069b290000000000000064987798ee5ca976d40000000006d9c23000000000000493e0ffffffffef7ee63af8b9411790069b29000000000000001fd7ccaf2863dec4220000000009b384930000000000011e75ffffffffef7ee63af8b9411790069b2900000000000000032e9633883ad051cf000000000aa21f530000000000001a0affffffffef7ee63af8b9411790069b290000000000000000017bb0d08221ba8c000000000aba95000000000000000000
theorem checked5885 : Label.scan 6 raw5885 = true := by decide +kernel
def aux5885 : ℕ := 0xbb8d550000000000f763e435e42ee357b000000000ac09a014b61bb8d7f8000000002b0268052d86ee367a000000000276ff811f99b945b540000000000f2b8e5ae42e156f30000000000009f3a0ab1
def row5885 := decode 6 raw5885 aux5885
theorem quick5885 : rowQuick 5885 5 raw5885 aux5885 = true := by decide +kernel
theorem schedule5885 : ready row5885 = true := (rowQuick_ok quick5885).1
theorem fees5885 : scanFees sums 5885 6 raw5885 aux5885 = true := (rowQuick_ok quick5885).2
theorem rowOK5885 : Valid 5885 row5885 := valid alignment checked5885 schedule5885 fees5885
def raw5886 : ℕ := 0xffffffffef7ee63af8b9413a186dc33100000000000000d438f8d99f09c2b9eb000000000000000000000000001576caffffffffef7ee63af8b9413a186dc33100000000000000a7bc71ba10272526670000000001e070c800000000000d396affffffffef7ee63af8b9413a186dc33100000000000000649b58a9ba5b9ee0820000000006d9c88400000000000493e0ffffffffef7ee63af8b9413a186dc331000000000000001fd9fc38d7e2155e980000000009b386400000000000011e75ffffffffef7ee63af8b9413a186dc33100000000000000032ed8e001e44b2403000000000aa21f7b0000000000001a0affffffffef7ee63af8b9413a186dc3310000000000000000017bae89d20acd5d000000000aba95000000000000000000
theorem checked5886 : Label.scan 6 raw5886 = true := by decide +kernel
def aux5886 : ℕ := 0xbb8d554000000000f76b549f302ee357c000000000ac088755dd6bb8d7fc000000002b0221d5775aee367b000000000276fb7b4e65b94db580000000000f2b759f7aee176f40000000000009f39064d
def row5886 := decode 6 raw5886 aux5886
theorem quick5886 : rowQuick 5886 5 raw5886 aux5886 = true := by decide +kernel
theorem schedule5886 : ready row5886 = true := (rowQuick_ok quick5886).1
theorem fees5886 : scanFees sums 5886 6 raw5886 aux5886 = true := (rowQuick_ok quick5886).2
theorem rowOK5886 : Valid 5886 row5886 := valid alignment checked5886 schedule5886 fees5886
def raw5887 : ℕ := 0xffffffffef7ee63af8b9415b5bb52f3500000000000000d3593d0b89247c1457000000000000000000000000001576caffffffffef7ee63af8b9415b5bb52f3500000000000000a7562f6e3a34c500730000000001e07f3900000000000d396affffffffef7ee63af8b9415b5bb52f3500000000000000649de363a70b05d3c10000000006d9ced800000000000493e0ffffffffef7ee63af8b9415b5bb52f35000000000000001fdc23ae267a09b7fb0000000009b387ed0000000000011e75ffffffffef7ee63af8b9415b5bb52f3500000000000000032f1a3e179118169b000000000aa21fa20000000000001a0affffffffef7ee63af8b9415b5bb52f350000000000000000017bac51b20937ad000000000aba95000000000000000000
theorem checked5887 : Label.scan 6 raw5887 = true := by decide +kernel
def aux5887 : ℕ := 0xbb8d558000000000f772c484a62ee357d000000000ac076eb99aebb8d800000000002b01dbae66baee367c000000000276f7757d32b955b5c0000000000f2b5cd3caae196f50000000000009f38086b
def row5887 := decode 6 raw5887 aux5887
theorem quick5887 : rowQuick 5887 5 raw5887 aux5887 = true := by decide +kernel
theorem schedule5887 : ready row5887 = true := (rowQuick_ok quick5887).1
theorem fees5887 : scanFees sums 5887 6 raw5887 aux5887 = true := (rowQuick_ok quick5887).2
theorem rowOK5887 : Valid 5887 row5887 := valid alignment checked5887 schedule5887 fees5887
def raw5888 : ℕ := 0xffffffffef7ee63af8b9417d8ce9bb9800000000000000d27698d106db16ff88000000000000000000000000001576caffffffffef7ee63af8b9417d8ce9bb9800000000000000a6ed93fe8efe844d640000000001e08dab00000000000d396affffffffef7ee63af8b9417d8ce9bb980000000000000064a016a844cba413bb0000000006d9d52c00000000000493e0ffffffffef7ee63af8b9417d8ce9bb98000000000000001fde43c2a84ae1d3a40000000009b3899a0000000000011e75ffffffffef7ee63af8b9417d8ce9bb9800000000000000032f5b424f917ce874000000000aa21fca0000000000001a0affffffffef7ee63af8b9417d8ce9bb980000000000000000017baa0b01f24a7e000000000aba95000000000000000000
theorem checked5888 : Label.scan 6 raw5888 = true := by decide +kernel
def aux5888 : ℕ := 0xbb8d55c000000000f77a34edf22ee357e000000000ac0655fac23bb8d804000000002b01957eb08eee367d000000000276f36fabffb95db600000000000f2b4418612e1b6f60000000000009f370407
def row5888 := decode 6 raw5888 aux5888
theorem quick5888 : rowQuick 5888 5 raw5888 aux5888 = true := by decide +kernel
theorem schedule5888 : ready row5888 = true := (rowQuick_ok quick5888).1
theorem fees5888 : scanFees sums 5888 6 raw5888 aux5888 = true := (rowQuick_ok quick5888).2
theorem rowOK5888 : Valid 5888 row5888 := valid alignment checked5888 schedule5888 fees5888
def raw5889 : ℕ := 0xffffffffef7ee63af8b9419f923ecd2f00000000000000d1911bd137b63bc348000000000000000000000000001576caffffffffef7ee63af8b9419f923ecd2f00000000000000a6829da6d0600fe5c70000000001e09c1d00000000000d396affffffffef7ee63af8b9419f923ecd2f0000000000000064a1ee6c0b67760a180000000006d9db8000000000000493e0ffffffffef7ee63af8b9419f923ecd2f000000000000001fe05d6ec1504f6b7c0000000009b38b480000000000011e75ffffffffef7ee63af8b9419f923ecd2f00000000000000032f9a27a02014985c000000000aa21ff20000000000001a0affffffffef7ee63af8b9419f923ecd2f0000000000000000017ba7c451db5d4e000000000aba95000000000000000000
theorem checked5889 : Label.scan 6 raw5889 = true := by decide +kernel
def aux5889 : ℕ := 0xbb8d560000000000f781a5573e2ee357f000000000ac053d3be98bb8d808000000002b014f4efa62ee367e000000000276ef6ab826b965b640000000000f2b2b4cb12e1d6f70000000000009f35ffa3
def row5889 := decode 6 raw5889 aux5889
theorem quick5889 : rowQuick 5889 5 raw5889 aux5889 = true := by decide +kernel
theorem schedule5889 : ready row5889 = true := (rowQuick_ok quick5889).1
theorem fees5889 : scanFees sums 5889 6 raw5889 aux5889 = true := (rowQuick_ok quick5889).2
theorem rowOK5889 : Valid 5889 row5889 := valid alignment checked5889 schedule5889 fees5889
def raw5890 : ℕ := 0xffffffffef7ee63af8b941c16bb463f900000000000000d0a8d3accd1af41297000000000000000000000000001576caffffffffef7ee63af8b941c16bb463f900000000000000a6155329000f0514470000000001e0aa8f00000000000d396affffffffef7ee63af8b941c16bb463f90000000000000064a3688298858cbc9d0000000006d9e1d400000000000493e0ffffffffef7ee63af8b941c16bb463f9000000000000001fe26dfe6ed347698e0000000009b38cf50000000000011e75ffffffffef7ee63af8b941c16bb463f900000000000000032fd8b413a9b0f02f000000000aa2201a0000000000001a0affffffffef7ee63af8b941c16bb463f90000000000000000017ba57da1c4701f000000000aba95000000000000000000
theorem checked5890 : Label.scan 6 raw5890 = true := by decide +kernel
def aux5890 : ℕ := 0xbb8d564000000000f78915c08a2ee3580000000000ac04247d10dbb8d80c000000002b01091f4436ee367f000000000276eb64e6f3b96db680000000000f2b129147ae1f6f80000000000009f34fb3f
def row5890 := decode 6 raw5890 aux5890
theorem quick5890 : rowQuick 5890 5 raw5890 aux5890 = true := by decide +kernel
theorem schedule5890 : ready row5890 = true := (rowQuick_ok quick5890).1
theorem fees5890 : scanFees sums 5890 6 raw5890 aux5890 = true := (rowQuick_ok quick5890).2
theorem rowOK5890 : Valid 5890 row5890 := valid alignment checked5890 schedule5890 fees5890
def raw5891 : ℕ := 0xffffffffef7ee63af8b941d831df9add00000000000000cfbda99e966f8e3c80000000000000000000000000001576caffffffffef7ee63af8b941d831df9add00000000000000a5a58cba456a8701a70000000001e0b56400000000000d396affffffffef7ee63af8b941d831df9add0000000000000064a4734919a750ff1f0000000006d9e69300000000000493e0ffffffffef7ee63af8b941d831df9add000000000000001fe476436a11228bf40000000009b38e370000000000011e75ffffffffef7ee63af8b941d831df9add00000000000000033015f3a500f180a5000000000aa220380000000000001a0affffffffef7ee63af8b941d831df9add0000000000000000017ba3c89db33e3c000000000aba95000000000000000000
theorem checked5891 : Label.scan 6 raw5891 = true := by decide +kernel
def aux5891 : ℕ := 0xbb8d568000000000f78ea9cd982ee3581000000000ac0351ff396bb8d810000000002b00d47fce5aee3680000000000276e860c163b975b6c0000000000f2b0000a6ee216f90000000000009f3437f4
def row5891 := decode 6 raw5891 aux5891
theorem quick5891 : rowQuick 5891 5 raw5891 aux5891 = true := by decide +kernel
theorem schedule5891 : ready row5891 = true := (rowQuick_ok quick5891).1
theorem fees5891 : scanFees sums 5891 6 raw5891 aux5891 = true := (rowQuick_ok quick5891).2
theorem rowOK5891 : Valid 5891 row5891 := valid alignment checked5891 schedule5891 fees5891
def raw5892 : ℕ := 0xffffffffef7ee63af8b941f9b9122b6700000000000000cecffccb2cb80109c4000000000000000000000000001576caffffffffef7ee63af8b941f9b9122b6700000000000000a5339a1d0ab3703b670000000001e0c3d600000000000d396affffffffef7ee63af8b941f9b9122b670000000000000064a529cc918276470e0000000006d9ece700000000000493e0ffffffffef7ee63af8b941f9b9122b67000000000000001fe6773f8aab70837f0000000009b38fe40000000000011e75ffffffffef7ee63af8b941f9b9122b6700000000000000033052fdb3a5851f7b000000000aa220600000000000001a0affffffffef7ee63af8b941f9b9122b670000000000000000017ba181ed9c510d000000000aba95000000000000000000
theorem checked5892 : Label.scan 6 raw5892 = true := by decide +kernel
def aux5892 : ℕ := 0xbb8d56c000000000f7961a36e42ee3582000000000ac02394060bbb8d814000000002b008e50182eee3681000000000276e45af030b97db700000000000f2ae7453d6e236fa0000000000009f333390
def row5892 := decode 6 raw5892 aux5892
theorem quick5892 : rowQuick 5892 5 raw5892 aux5892 = true := by decide +kernel
theorem schedule5892 : ready row5892 = true := (rowQuick_ok quick5892).1
theorem fees5892 : scanFees sums 5892 6 raw5892 aux5892 = true := (rowQuick_ok quick5892).2
theorem rowOK5892 : Valid 5892 row5892 := valid alignment checked5892 schedule5892 fees5892
def raw5893 : ℕ := 0xffffffffef7ee63af8b9421b1465412500000000000000cddfb6508c5d3f8f2d000000000000000000000000001576caffffffffef7ee63af8b9421b1465412500000000000000a4bf59b982789fe2ec0000000001e0d24800000000000d396affffffffef7ee63af8b9421b146541250000000000000064a57aa0e4e3569f9e0000000006d9f33b00000000000493e0ffffffffef7ee63af8b9421b14654125000000000000001fe86f0fd806a383ed0000000009b391910000000000011e75ffffffffef7ee63af8b9421b146541250000000000000003308dcb7d3122b51a000000000aa220880000000000001a0affffffffef7ee63af8b9421b146541250000000000000000017b9f3b3d8563dd000000000aba95000000000000000000
theorem checked5893 : Label.scan 6 raw5893 = true := by decide +kernel
def aux5893 : ℕ := 0xbb8d570000000000f79d8aa0302ee3583000000000ac012081880bb8d818000000002b0048206202ee3682000000000276e0551efdb985b740000000000f2ace89d42e256fb0000000000009f322f2c
def row5893 := decode 6 raw5893 aux5893
theorem quick5893 : rowQuick 5893 5 raw5893 aux5893 = true := by decide +kernel
theorem schedule5893 : ready row5893 = true := (rowQuick_ok quick5893).1
theorem fees5893 : scanFees sums 5893 6 raw5893 aux5893 = true := (rowQuick_ok quick5893).2
theorem rowOK5893 : Valid 5893 row5893 := valid alignment checked5893 schedule5893 fees5893
def raw5894 : ℕ := 0xffffffffef7ee63af8b9423c43d8dc1600000000000000cd274bf8511e26e916000000000000000000000000001583d0ffffffffef7ee63af8b9423c43d8dc1600000000000000a448cd44fac1ffe0000000000001e0e0b900000000000d396affffffffef7ee63af8b9423c43d8dc160000000000000064a56263e737a268fd0000000006d9f98f00000000000493e0ffffffffef7ee63af8b9423c43d8dc16000000000000001fea5e8b81343579300000000009b3933f0000000000011e75ffffffffef7ee63af8b9423c43d8dc16000000000000000330c84249367fc936000000000aa220b00000000000001a0affffffffef7ee63af8b9423c43d8dc160000000000000000017b9cf48d6e76ae000000000aba95000000000000000000
theorem checked5894 : Label.scan 6 raw5894 = true := by decide +kernel
def aux5894 : ℕ := 0xbb8d574000000000f92c65703baee3584000000000ac0007e5457bb8d81c000000002b0001f9515eee3683000000000276dc502b24b98db780000000000f2ab5be23ee276fc0000000000009f312ac8
def row5894 := decode 6 raw5894 aux5894
theorem quick5894 : rowQuick 5894 5 raw5894 aux5894 = true := by decide +kernel
theorem schedule5894 : ready row5894 = true := (rowQuick_ok quick5894).1
theorem fees5894 : scanFees sums 5894 6 raw5894 aux5894 = true := (rowQuick_ok quick5894).2
theorem rowOK5894 : Valid 5894 row5894 := valid alignment checked5894 schedule5894 fees5894
def raw5895 : ℕ := 0xffffffffef7ee63af8b9425d476cfc3a00000000000000cc3161a9045b7d3fd5000000000000000000000000001583d0ffffffffef7ee63af8b9425d476cfc3a00000000000000a3cffa4f5ff3aefc700000000001e0ef2b00000000000d396affffffffef7ee63af8b9425d476cfc3a0000000000000064a4def897154fe1b80000000006d9ffe300000000000493e0ffffffffef7ee63af8b9425d476cfc3a000000000000001fec44e4519cac24310000000009b394ec0000000000011e75ffffffffef7ee63af8b9425d476cfc3a0000000000000003310283312c661b79000000000aa220d80000000000001a0affffffffef7ee63af8b9425d476cfc3a0000000000000000017b9aaddd57897f000000000aba95000000000000000000
theorem checked5895 : Label.scan 6 raw5895 = true := by decide +kernel
def aux5895 : ℕ := 0xbb8d578000000000f933e19b926ee3585000000000abfeef266ccbb8d820000000002affbbc99b32ee3684000000000276d84a59f1b995b7c0000000000f2a9d02ba6e296fd0000000000009f302664
def row5895 := decode 6 raw5895 aux5895
theorem quick5895 : rowQuick 5895 5 raw5895 aux5895 = true := by decide +kernel
theorem schedule5895 : ready row5895 = true := (rowQuick_ok quick5895).1
theorem fees5895 : scanFees sums 5895 6 raw5895 aux5895 = true := (rowQuick_ok quick5895).2
theorem rowOK5895 : Valid 5895 row5895 := valid alignment checked5895 schedule5895 fees5895
def raw5896 : ℕ := 0xffffffffef7ee63af8b9427e1f21a19200000000000000cb3916e65171a227a7000000000000000000000000001583d0ffffffffef7ee63af8b9427e1f21a19200000000000000a353627fb8762a29180000000001e0fd9d00000000000d396affffffffef7ee63af8b9427e1f21a1920000000000000064a3ed7e7b15407c690000000006da063700000000000493e0ffffffffef7ee63af8b9427e1f21a192000000000000001fee20ef95e9528e6a0000000009b396990000000000011e75ffffffffef7ee63af8b9427e1f21a1920000000000000003313b7bee359c868a000000000aa221000000000000001a0affffffffef7ee63af8b9427e1f21a1920000000000000000017b98672d409c50000000000aba95000000000000000000
theorem checked5896 : Label.scan 6 raw5896 = true := by decide +kernel
def aux5896 : ℕ := 0xbb8d57c000000000f93b5dc6e92ee3587000000000abfdd667941bb8d824000000002aff7599e506ee3685000000000276d44488beb99db800000000000f2a8447512e2b6fe0000000000009f2f2200
def row5896 := decode 6 raw5896 aux5896
theorem quick5896 : rowQuick 5896 5 raw5896 aux5896 = true := by decide +kernel
theorem schedule5896 : ready row5896 = true := (rowQuick_ok quick5896).1
theorem fees5896 : scanFees sums 5896 6 raw5896 aux5896 = true := (rowQuick_ok quick5896).2
theorem rowOK5896 : Valid 5896 row5896 := valid alignment checked5896 schedule5896 fees5896
def raw5897 : ℕ := 0xffffffffef7ee63af8b9429ecaf6cc1d00000000000000ca3e80c746cafcac0d000000000000000000000000001583d0ffffffffef7ee63af8b9429ecaf6cc1d00000000000000a2d3b357793f2e08d00000000001e10c0f00000000000d396affffffffef7ee63af8b9429ecaf6cc1d0000000000000064a28acd4fa03ad80c0000000006da0c8b00000000000493e0ffffffffef7ee63af8b9429ecaf6cc1d000000000000001feff3e6986957b2f70000000009b398460000000000011e75ffffffffef7ee63af8b9429ecaf6cc1d000000000000000331732d5e49203cdc000000000aa221280000000000001a0affffffffef7ee63af8b9429ecaf6cc1d0000000000000000017b96207d29af21000000000aba95000000000000000000
theorem checked5897 : Label.scan 6 raw5897 = true := by decide +kernel
def aux5897 : ℕ := 0xbb8d580000000000f942d9f23feee3588000000000abfcbda8bb6bb8d828000000002aff2f6a2edaee3686000000000276d03eb78bb9a5b840000000000f2a6b8be7ae2d6ff0000000000009f2e1d9c
def row5897 := decode 6 raw5897 aux5897
theorem quick5897 : rowQuick 5897 5 raw5897 aux5897 = true := by decide +kernel
theorem schedule5897 : ready row5897 = true := (rowQuick_ok quick5897).1
theorem fees5897 : scanFees sums 5897 6 raw5897 aux5897 = true := (rowQuick_ok quick5897).2
theorem rowOK5897 : Valid 5897 row5897 := valid alignment checked5897 schedule5897 fees5897
def raw5898 : ℕ := 0xffffffffef7ee63af8b942be3789cdad00000000000000c941b44eee2b229e3c000000000000000000000000001583d0ffffffffef7ee63af8b942be3789cdad00000000000000a251d39a77eacbdfaf0000000001e11a8000000000000d396affffffffef7ee63af8b942be3789cdad0000000000000064a0b456e0f2f265b10000000006da12df00000000000493e0ffffffffef7ee63af8b942be3789cdad000000000000001ff1bc7bb7a118c9c00000000009b399f30000000000011e75ffffffffef7ee63af8b942be3789cdad000000000000000331aacacefacb9517000000000aa2214f0000000000001a0affffffffef7ee63af8b942be3789cdad0000000000000000017b93e85f64f64f000000000aba95000000000000000000
theorem checked5898 : Label.scan 6 raw5898 = true := by decide +kernel
def aux5898 : ℕ := 0xbb8d584000000000f94a5598f02ee3589000000000abfba50c78ebb8d82c000000002afee9431e3aee3687000000000276cc38e657b9adb880000000000f2a52c0376e2f7000000000000009f2d1fbb
def row5898 := decode 6 raw5898 aux5898
theorem quick5898 : rowQuick 5898 5 raw5898 aux5898 = true := by decide +kernel
theorem schedule5898 : ready row5898 = true := (rowQuick_ok quick5898).1
theorem fees5898 : scanFees sums 5898 6 raw5898 aux5898 = true := (rowQuick_ok quick5898).2
theorem rowOK5898 : Valid 5898 row5898 := valid alignment checked5898 schedule5898 fees5898
def raw5899 : ℕ := 0xffffffffef7ee63af8b942de8c2c722400000000000000c842c6a6fe99ccdeea000000000000000000000000001583d0ffffffffef7ee63af8b942de8c2c722400000000000000a1cdcc4aaf2d07f7880000000001e128f200000000000d396affffffffef7ee63af8b942de8c2c722400000000000000649e65e9897400d7b00000000006da193300000000000493e0ffffffffef7ee63af8b942de8c2c7224000000000000001ff37afabd5b17cfb30000000009b39ba10000000000011e75ffffffffef7ee63af8b942de8c2c7224000000000000000331e1f1e2b780278d000000000aa221770000000000001a0affffffffef7ee63af8b942de8c2c72240000000000000000017b91a1af4e091f000000000aba95000000000000000000
theorem checked5899 : Label.scan 6 raw5899 = true := by decide +kernel
def aux5899 : ℕ := 0xbb8d588000000000f951d1c446eee358a000000000abfa8c4da03bb8d830000000002afea313680eee3688000000000276c833f27fb9b5b8c0000000000f2a39f4876e317010000000000009f2c1b57
def row5899 := decode 6 raw5899 aux5899
theorem quick5899 : rowQuick 5899 5 raw5899 aux5899 = true := by decide +kernel
theorem schedule5899 : ready row5899 = true := (rowQuick_ok quick5899).1
theorem fees5899 : scanFees sums 5899 6 raw5899 aux5899 = true := (rowQuick_ok quick5899).2
theorem rowOK5899 : Valid 5899 row5899 := valid alignment checked5899 schedule5899 fees5899
#print axioms rowOK5850
#print axioms rowOK5899
end ContactsV3.Hats.Fast

end

section


/- AI-assisted. Each cut and penalty is checked against the original labels. -/
namespace ContactsV3.Hats.Fast
set_option maxHeartbeats 20000000
set_option maxRecDepth 32768
def raw5900 : ℕ := 0xffffffffef7ee63af8b942feb4ef9bce00000000000000c741cf68849735cbdf000000000000000000000000001583d0ffffffffef7ee63af8b942feb4ef9bce00000000000000a147a5addfa4e040e90000000001e1376400000000000d396affffffffef7ee63af8b942feb4ef9bce00000000000000649b9dc3f5bdc1fac30000000006da1f8700000000000493e0ffffffffef7ee63af8b942feb4ef9bce000000000000001ff52e34386bb3975f0000000009b39d4e0000000000011e75ffffffffef7ee63af8b942feb4ef9bce00000000000000033217f3ff8dc63e60000000000aa2219f0000000000001a0affffffffef7ee63af8b942feb4ef9bce0000000000000000017b8f5aff371bf0000000000aba95000000000000000000
theorem checked5900 : Label.scan 6 raw5900 = true := by decide +kernel
def aux5900 : ℕ := 0xbb8d58c000000000f9594def9daee358b000000000abf9738ec78bb8d834000000002afe5ce3b1e2ee3689000000000276c42e214cb9bdb900000000000f2a21391dee337020000000000009f2b16f3
def row5900 := decode 6 raw5900 aux5900
theorem quick5900 : rowQuick 5900 5 raw5900 aux5900 = true := by decide +kernel
theorem schedule5900 : ready row5900 = true := (rowQuick_ok quick5900).1
theorem fees5900 : scanFees sums 5900 6 raw5900 aux5900 = true := (rowQuick_ok quick5900).2
theorem rowOK5900 : Valid 5900 row5900 := valid alignment checked5900 schedule5900 fees5900
def raw5901 : ℕ := 0xffffffffef7ee63af8b9431eb1d34aac00000000000000c63ee39558d842d71f000000000000000000000000001583d0ffffffffef7ee63af8b9431eb1d34aac00000000000000a0bf67426c2424a4940000000001e145d600000000000d396affffffffef7ee63af8b9431eb1d34aac0000000000000064985fc1fd7d8ee0e30000000006da25db00000000000493e0ffffffffef7ee63af8b9431eb1d34aac000000000000001ff6d763570a7c29660000000009b39efb0000000000011e75ffffffffef7ee63af8b9431eb1d34aac0000000000000003324cd1e8c80a760f000000000aa221c70000000000001a0affffffffef7ee63af8b9431eb1d34aac0000000000000000017b8d144f202ec1000000000aba95000000000000000000
theorem checked5901 : Label.scan 6 raw5901 = true := by decide +kernel
def aux5901 : ℕ := 0xbb8d590000000000f960ca1af46ee358c000000000abf85acfeedbb8d838000000002afe16b3fbb6ee368a000000000276c0285018b9c5b940000000000f2a087db46e357030000000000009f2a128f
def row5901 := decode 6 raw5901 aux5901
theorem quick5901 : rowQuick 5901 5 raw5901 aux5901 = true := by decide +kernel
theorem schedule5901 : ready row5901 = true := (rowQuick_ok quick5901).1
theorem fees5901 : scanFees sums 5901 6 raw5901 aux5901 = true := (rowQuick_ok quick5901).2
theorem rowOK5901 : Valid 5901 row5901 := valid alignment checked5901 schedule5901 fees5901
def raw5902 : ℕ := 0xffffffffef7ee63af8b9433e82d77ebd00000000000000c53a1c3c6b64a7c7bc000000000000000000000000001583d0ffffffffef7ee63af8b9433e82d77ebd00000000000000a03519411121bf37930000000001e1544800000000000d396affffffffef7ee63af8b9433e82d77ebd000000000000006492535ae4ca3948c80000000006da2c2f00000000000493e0ffffffffef7ee63af8b9433e82d77ebd000000000000001ff8735fbc37b277010000000009b3a0a80000000000011e75ffffffffef7ee63af8b9433e82d77ebd000000000000000332817c2c130fb330000000000aa221ef0000000000001a0affffffffef7ee63af8b9433e82d77ebd0000000000000000017b8acd9f094191000000000aba95000000000000000000
theorem checked5902 : Label.scan 6 raw5902 = true := by decide +kernel
def aux5902 : ℕ := 0xbb8d594000000000f96846464b2ee358d000000000abf74211162bb8d83c000000002afdd084458aee368b000000000276bc227ee5b9cdb980000000000f29efc24b2e377040000000000009f290e2b
def row5902 := decode 6 raw5902 aux5902
theorem quick5902 : rowQuick 5902 5 raw5902 aux5902 = true := by decide +kernel
theorem schedule5902 : ready row5902 = true := (rowQuick_ok quick5902).1
theorem fees5902 : scanFees sums 5902 6 raw5902 aux5902 = true := (rowQuick_ok quick5902).2
theorem rowOK5902 : Valid 5902 row5902 := valid alignment checked5902 schedule5902 fees5902
def raw5903 : ℕ := 0xffffffffef7ee63af8b9435e27fc380100000000000000c4329c01597371a705000000000000000000000000001583d0ffffffffef7ee63af8b9435e27fc3801000000000000009fa8c643d21925c8950000000001e162b900000000000d396affffffffef7ee63af8b9435e27fc380100000000000000647759d1dfcc6f2e3e0000000006da328300000000000493e0ffffffffef7ee63af8b9435e27fc3801000000000000001ffa0432a1cef83ae50000000009b3a2560000000000011e75ffffffffef7ee63af8b9435e27fc3801000000000000000332b5d211c4df127d000000000aa222170000000000001a0affffffffef7ee63af8b9435e27fc38010000000000000000017b8886eef25463000000000aba95000000000000000000
theorem checked5903 : Label.scan 6 raw5903 = true := by decide +kernel
def aux5903 : ℕ := 0xbb8d598000000000f96fc1ecfbaee358e000000000abf62974d39bb8d840000000002afd8a5d34e6ee368c000000000276b81d8b0db9d5b9c0000000000f29d6f69aee397050000000000009f2809c7
def row5903 := decode 6 raw5903 aux5903
theorem quick5903 : rowQuick 5903 5 raw5903 aux5903 = true := by decide +kernel
theorem schedule5903 : ready row5903 = true := (rowQuick_ok quick5903).1
theorem fees5903 : scanFees sums 5903 6 raw5903 aux5903 = true := (rowQuick_ok quick5903).2
theorem rowOK5903 : Valid 5903 row5903 := valid alignment checked5903 schedule5903 fees5903
def raw5904 : ℕ := 0xffffffffef7ee63af8b9437da141767900000000000000c32820e44e2788852c000000000000000000000000001583d0ffffffffef7ee63af8b9437da1417679000000000000009edb6fb380608d33640000000001e6a0e400000000000d2c65ffffffffef7ee63af8b9437da141767900000000000000645b84387ca795e4750000000006da38d700000000000493e0ffffffffef7ee63af8b9437da1417679000000000000001ffb88d00e1f4fb90e0000000009b3a4030000000000011e75ffffffffef7ee63af8b9437da1417679000000000000000332e8e46c59ef97b0000000000aa2223f0000000000001a0affffffffef7ee63af8b9437da14176790000000000000000017b86403edb6733000000000aba95000000000000000000
theorem checked5904 : Label.scan 6 raw5904 = true := by decide +kernel
def aux5904 : ℕ := 0xbb8d59c000000000fdb3332bb4eee358f000000000aa3fd178e50bb8d844000000002a8ff45e3942ee368d000000000276b417b9d9b9ddba00000000000f29be3b316e3b7060000000000009f270563
def row5904 := decode 6 raw5904 aux5904
theorem quick5904 : rowQuick 5904 5 raw5904 aux5904 = true := by decide +kernel
theorem schedule5904 : ready row5904 = true := (rowQuick_ok quick5904).1
theorem fees5904 : scanFees sums 5904 6 raw5904 aux5904 = true := (rowQuick_ok quick5904).2
theorem rowOK5904 : Valid 5904 row5904 := valid alignment checked5904 schedule5904 fees5904
def raw5905 : ℕ := 0xffffffffef7ee63af8b9439ceea73a2400000000000000c24e8b0e96695f9619000000000000000000000000001590d5ffffffffef7ee63af8b9439ceea73a24000000000000009e4be1e387e234364c0000000001e6af4d00000000000d2c65ffffffffef7ee63af8b9439ceea73a2400000000000000643ecf6ff5c5f0e6830000000006da3f2b00000000000493e0ffffffffef7ee63af8b9439ceea73a24000000000000001ffcff674d1fbf7ee30000000009b3a5b00000000000011e75ffffffffef7ee63af8b9439ceea73a240000000000000003331bc3c6c1d036a0000000000aa222670000000000001a0affffffffef7ee63af8b9439ceea73a240000000000000000017b83f98ec47a04000000000aba95000000000000000000
theorem checked5905 : Label.scan 6 raw5905 = true := by decide +kernel
def aux5905 : ℕ := 0xbb8d5a0000000000ff46bcec5b2ee3590000000000aa3ebb96396bb8d848000000002a8faee58e5aee368e000000000276b011e8a6b9e5ba40000000000f29a57fc82e3d7070000000000009f2600ff
def row5905 := decode 6 raw5905 aux5905
theorem quick5905 : rowQuick 5905 5 raw5905 aux5905 = true := by decide +kernel
theorem schedule5905 : ready row5905 = true := (rowQuick_ok quick5905).1
theorem fees5905 : scanFees sums 5905 6 raw5905 aux5905 = true := (rowQuick_ok quick5905).2
theorem rowOK5905 : Valid 5905 row5905 := valid alignment checked5905 schedule5905 fees5905
def raw5906 : ℕ := 0xffffffffef7ee63af8b943bc102d830300000000000000c1408a692f479e55c8000000000000000000000000001590d5ffffffffef7ee63af8b943bc102d8303000000000000009d7b50d10514af214c0000000001ebf45600000000000d1f60ffffffffef7ee63af8b943bc102d83030000000000000064213a5f34065012280000000006da457f00000000000493e0ffffffffef7ee63af8b943bc102d8303000000000000001ffe68cee46d3d55160000000009b3a75d0000000000011e75ffffffffef7ee63af8b943bc102d83030000000000000003334e7020fcd00a55000000000aa2228f0000000000001a0affffffffef7ee63af8b943bc102d83030000000000000000017b81b2dead8cd5000000000aba95000000000000000000
theorem checked5906 : Label.scan 6 raw5906 = true := by decide +kernel
def aux5906 : ℕ := 0xbb8d5a4000000001039aa60a152ee3591000000000a8899a075e0bb8d84c000000002a226681d782ee368f000000000276ac0c1773b9edba80000000000f298cc45eae3f7080000000000009f24fc9b
def row5906 := decode 6 raw5906 aux5906
theorem quick5906 : rowQuick 5906 5 raw5906 aux5906 = true := by decide +kernel
theorem schedule5906 : ready row5906 = true := (rowQuick_ok quick5906).1
theorem fees5906 : scanFees sums 5906 6 raw5906 aux5906 = true := (rowQuick_ok quick5906).2
theorem rowOK5906 : Valid 5906 row5906 := valid alignment checked5906 schedule5906 fees5906
def raw5907 : ℕ := 0xffffffffef7ee63af8b943db05d4511500000000000000c0314374a9e259ff40000000000000000000000000001590d5ffffffffef7ee63af8b943db05d45115000000000000009ce52f679a85de2e970000000001ec02b700000000000d1f60ffffffffef7ee63af8b943db05d45115000000000000006402c4c6ff92951c2a0000000006da4bd300000000000493e0ffffffffef7ee63af8b943db05d45115000000000000001fffc425405fbb75280000000009b3a90b0000000000011e75ffffffffef7ee63af8b943db05d451150000000000000003337ffaf624544a9a000000000aa222b70000000000001a0affffffffef7ee63af8b943db05d451150000000000000000017b7f6c2e969fa6000000000aba95000000000000000000
theorem checked5907 : Label.scan 6 raw5907 = true := by decide +kernel
def aux5907 : ℕ := 0xbb8d5a800000000103a23c804a6ee3592000000000a88886db080bb8d850000000002a2221b6c202ee3690000000000276a807239ab9f5bac0000000000f2973f8ae6e417090000000000009f23f837
def row5907 := decode 6 raw5907 aux5907
theorem quick5907 : rowQuick 5907 5 raw5907 aux5907 = true := by decide +kernel
theorem schedule5907 : ready row5907 = true := (rowQuick_ok quick5907).1
theorem fees5907 : scanFees sums 5907 6 raw5907 aux5907 = true := (rowQuick_ok quick5907).2
theorem rowOK5907 : Valid 5907 row5907 := valid alignment checked5907 schedule5907 fees5907
def raw5908 : ℕ := 0xffffffffef7ee63af8b943f9cf9ba45a00000000000000bf20cecba3f99d16a1000000000000000000000000001590d5ffffffffef7ee63af8b943f9cf9ba45a000000000000009c11af533de20b261a0000000001f14e9e00000000000d125affffffffef7ee63af8b943f9cf9ba45a0000000000000063e36d9197ceefb82d0000000006da522700000000000493e0ffffffffef7ee63af8b943f9cf9ba45a00000000000000200110830eccd6f1480000000009b3aab80000000000011e75ffffffffef7ee63af8b943f9cf9ba45a000000000000000333b132c21bdf7119000000000aa222df0000000000001a0affffffffef7ee63af8b943f9cf9ba45a0000000000000000017b7d257e7fb277000000000aba95000000000000000000
theorem checked5908 : Label.scan 6 raw5908 = true := by decide +kernel
def aux5908 : ℕ := 0xbb8d5ac000000001080289289eeee3594000000000a6d48c44753bb8d8540000000029b523111d4eee3691000000000276a4015267b9fdbb00000000000f295b3d452e4370a0000000000009f22f3d3
def row5908 := decode 6 raw5908 aux5908
theorem quick5908 : rowQuick 5908 5 raw5908 aux5908 = true := by decide +kernel
theorem schedule5908 : ready row5908 = true := (rowQuick_ok quick5908).1
theorem fees5908 : scanFees sums 5908 6 raw5908 aux5908 = true := (rowQuick_ok quick5908).2
theorem rowOK5908 : Valid 5908 row5908 := valid alignment checked5908 schedule5908 fees5908
def raw5909 : ℕ := 0xffffffffef7ee63af8b944186d837cd300000000000000be0f47e144a4653b01000000000000000000000000001590d5ffffffffef7ee63af8b944186d837cd3000000000000009b78d970af71c42f720000000001f15cf600000000000d125affffffffef7ee63af8b944186d837cd30000000000000063c3344ccc22a006c50000000006da587b00000000000493e0ffffffffef7ee63af8b944186d837cd30000000000000020024dd47724fb9cb30000000009b3ac650000000000011e75ffffffffef7ee63af8b944186d837cd3000000000000000333e23821e038d2f8000000000aa223070000000000001a0affffffffef7ee63af8b944186d837cd30000000000000000017b7adece68c547000000000aba95000000000000000000
theorem checked5909 : Label.scan 6 raw5909 = true := by decide +kernel
def aux5909 : ℕ := 0xbb8d5b0000000001080a268be36ee3595000000000a6d37bed4d9bb8d8580000000029b4defb5366ee36920000000002769ffb8134ba05bb40000000000f294281dbae4570b0000000000009f21ef6f
def row5909 := decode 6 raw5909 aux5909
theorem quick5909 : rowQuick 5909 5 raw5909 aux5909 = true := by decide +kernel
theorem schedule5909 : ready row5909 = true := (rowQuick_ok quick5909).1
theorem fees5909 : scanFees sums 5909 6 raw5909 aux5909 = true := (rowQuick_ok quick5909).2
theorem rowOK5909 : Valid 5909 row5909 := valid alignment checked5909 schedule5909 fees5909
def raw5910 : ℕ := 0xffffffffef7ee63af8b94435d2e7ae2b00000000000000bcfcca0ffeef420a4c000000000000000000000000001590d5ffffffffef7ee63af8b94435d2e7ae2b000000000000009aa42c5707cbebe9860000000001f6afbc00000000000d0555ffffffffef7ee63af8b94435d2e7ae2b0000000000000063a216e6acba458f6f0000000006da5ecf00000000000493e0ffffffffef7ee63af8b94435d2e7ae2b0000000000000020037c03a9805f837b0000000009b3ae120000000000011e75ffffffffef7ee63af8b94435d2e7ae2b000000000000000334121d2c5448d546000000000aa2232e0000000000001a0affffffffef7ee63af8b94435d2e7ae2b0000000000000000017b78a6ae672f98000000000aba95000000000000000000
theorem checked5910 : Label.scan 6 raw5910 = true := by decide +kernel
def aux5910 : ℕ := 0xbb8d5b40000000010c76aa2f202ee3596000000000a520d3b99acbb8d85c00000000294834ee66b2ee36930000000002769bf5b001ba0dbb80000000000f2929b62b6e4770c0000000000009f20f18d
def row5910 := decode 6 raw5910 aux5910
theorem quick5910 : rowQuick 5910 5 raw5910 aux5910 = true := by decide +kernel
theorem schedule5910 : ready row5910 = true := (rowQuick_ok quick5910).1
theorem fees5910 : scanFees sums 5910 6 raw5910 aux5910 = true := (rowQuick_ok quick5910).2
theorem rowOK5910 : Valid 5910 row5910 := valid alignment checked5910 schedule5910 fees5910
def raw5911 : ℕ := 0xffffffffef7ee63af8b94454199ceafe00000000000000bbe96da401ec1d14aa000000000000000000000000001590d5ffffffffef7ee63af8b94454199ceafe000000000000009a08d7f9ead713b3120000000001f6be0c00000000000d0555ffffffffef7ee63af8b94454199ceafe000000000000006380175b552bb5097f0000000006da652300000000000493e0ffffffffef7ee63af8b94454199ceafe000000000000002004994591603395310000000009b3afc00000000000011e75ffffffffef7ee63af8b94454199ceafe00000000000000033441b003be4487c0000000000aa223560000000000001a0affffffffef7ee63af8b94454199ceafe0000000000000000017b765ffe504269000000000aba95000000000000000000
theorem checked5911 : Label.scan 6 raw5911 = true := by decide +kernel
def aux5911 : ℕ := 0xbb8d5b80000000010c7e4ef8a02ee3597000000000a51fc612121bb8d860000000002947f1848486ee369400000000027697f0bc28ba15bbc0000000000f2910ea7b6e4970d0000000000009f1fed29
def row5911 := decode 6 raw5911 aux5911
theorem quick5911 : rowQuick 5911 5 raw5911 aux5911 = true := by decide +kernel
theorem schedule5911 : ready row5911 = true := (rowQuick_ok quick5911).1
theorem fees5911 : scanFees sums 5911 6 raw5911 aux5911 = true := (rowQuick_ok quick5911).2
theorem rowOK5911 : Valid 5911 row5911 := valid alignment checked5911 schedule5911 fees5911
def raw5912 : ℕ := 0xffffffffef7ee63af8b944723472ad0500000000000000bad54f3697d621492e000000000000000000000000001590d5ffffffffef7ee63af8b944723472ad05000000000000009932e1dcc29bd9c5bc0000000001fc17b000000000000cf850ffffffffef7ee63af8b944723472ad0500000000000000635d329ca0866d929c0000000006da6b7700000000000493e0ffffffffef7ee63af8b944723472ad05000000000000002005a5a24b182758830000000009b3b16d0000000000011e75ffffffffef7ee63af8b944723472ad05000000000000000334711102ef0c973e000000000aa2237e0000000000001a0affffffffef7ee63af8b944723472ad050000000000000000017b74194e39553a000000000aba95000000000000000000
theorem checked5912 : Label.scan 6 raw5912 = true := by decide +kernel
def aux5912 : ℕ := 0xbb8d5bc00000000110f7388ce72ee3599000000000a36e60d98c4bb8d8640000000028db98366312ee369500000000027693eaeaf5ba1dbc00000000000f28f82f11ee4b70e0000000000009f1ee8c5
def row5912 := decode 6 raw5912 aux5912
theorem quick5912 : rowQuick 5912 5 raw5912 aux5912 = true := by decide +kernel
theorem schedule5912 : ready row5912 = true := (rowQuick_ok quick5912).1
theorem fees5912 : scanFees sums 5912 6 raw5912 aux5912 = true := (rowQuick_ok quick5912).2
theorem rowOK5912 : Valid 5912 row5912 := valid alignment checked5912 schedule5912 fees5912
def raw5913 : ℕ := 0xffffffffef7ee63af8b944902368f43f00000000000000b9c086e066dde60fa0000000000000000000000000001590d5ffffffffef7ee63af8b944902368f43f0000000000000098954a1bea216c983a0000000001fc25f700000000000cf850ffffffffef7ee63af8b944902368f43f0000000000000063396a3cd36b3a9f1e0000000006da71cb00000000000493e0ffffffffef7ee63af8b944902368f43f000000000000002006a0e72e228ca5a50000000009b3b31a0000000000011e75ffffffffef7ee63af8b944902368f43f000000000000000334a04029e6a103bf000000000aa223a60000000000001a0affffffffef7ee63af8b944902368f43f0000000000000000017b71d29e22680a000000000aba95000000000000000000
theorem checked5913 : Label.scan 6 raw5913 = true := by decide +kernel
def aux5913 : ℕ := 0xbb8d5c000000000110fee426156ee359a000000000a36d55fff30bb8d8680000000028db557ffcc2ee36960000000002768fe519c2ba25bc40000000000f28df73a86e4d70f0000000000009f1de461
def row5913 := decode 6 raw5913 aux5913
theorem quick5913 : rowQuick 5913 5 raw5913 aux5913 = true := by decide +kernel
theorem schedule5913 : ready row5913 = true := (rowQuick_ok quick5913).1
theorem fees5913 : scanFees sums 5913 6 raw5913 aux5913 = true := (rowQuick_ok quick5913).2
theorem rowOK5913 : Valid 5913 row5913 := valid alignment checked5913 schedule5913 fees5913
def raw5914 : ℕ := 0xffffffffef7ee63af8b944ade67fc0ad00000000000000b8ab2f927ea887a1b1000000000000000000000000001590d5ffffffffef7ee63af8b944ade67fc0ad0000000000000097be4128ccbcb89c89000000000201867800000000000ceb4affffffffef7ee63af8b944ade67fc0ad000000000000006314bdd03a781d37480000000006da781f00000000000493e0ffffffffef7ee63af8b944ade67fc0ad000000000000002007896ae2a48570420000000009b3b4c70000000000011e75ffffffffef7ee63af8b944ade67fc0ad000000000000000334ce50bb6cfbd70a000000000aa223ce0000000000001a0affffffffef7ee63af8b944ade67fc0ad0000000000000000017b6f8bee0b7adb000000000aba95000000000000000000
theorem checked5914 : Label.scan 6 raw5914 = true := by decide +kernel
def aux5914 : ℕ := 0xbb8d5c4000000001158463f5b2aee359b000000000a1bd24af40abb8d86c00000000286f492bd02aee36970000000002768bdf488eba2dbc80000000000f28c6b83f2e4f7100000000000009f1cdffd
def row5914 := decode 6 raw5914 aux5914
theorem quick5914 : rowQuick 5914 5 raw5914 aux5914 = true := by decide +kernel
theorem schedule5914 : ready row5914 = true := (rowQuick_ok quick5914).1
theorem fees5914 : scanFees sums 5914 6 raw5914 aux5914 = true := (rowQuick_ok quick5914).2
theorem rowOK5914 : Valid 5914 row5914 := valid alignment checked5914 schedule5914 fees5914
def raw5915 : ℕ := 0xffffffffef7ee63af8b944cb7db7124e00000000000000b795641aff951a049a000000000000000000000000001590d5ffffffffef7ee63af8b944cb7db7124e00000000000000971ea30cc697e3e21900000000020194b700000000000ceb4affffffffef7ee63af8b944cb7db7124e0000000000000062ef2d21f646e88f520000000006da7e7300000000000493e0ffffffffef7ee63af8b944cb7db7124e0000000000000020085fe7bdbd0ba9b70000000009b3b6750000000000011e75ffffffffef7ee63af8b944cb7db7124e000000000000000334fc2ff6eb7240f3000000000aa223f60000000000001a0affffffffef7ee63af8b944cb7db7124e0000000000000000017b6d453df48dac000000000aba95000000000000000000
theorem checked5915 : Label.scan 6 raw5915 = true := by decide +kernel
def aux5915 : ℕ := 0xbb8d5c8000000001158c16db262ee359c000000000a1bc1c7eaf6bb8d87000000000286f071fabdaee369800000000027687da54b6ba35bcc0000000000f28adec8eee517110000000000009f1bdb99
def row5915 := decode 6 raw5915 aux5915
theorem quick5915 : rowQuick 5915 5 raw5915 aux5915 = true := by decide +kernel
theorem schedule5915 : ready row5915 = true := (rowQuick_ok quick5915).1
theorem fees5915 : scanFees sums 5915 6 raw5915 aux5915 = true := (rowQuick_ok quick5915).2
theorem rowOK5915 : Valid 5915 row5915 := valid alignment checked5915 schedule5915 fees5915
def raw5916 : ℕ := 0xffffffffef7ee63af8b944e8e90ee92200000000000000b6aa20f32c581a0b4b00000000000000000000000000159ddaffffffffef7ee63af8b944e8e90ee9220000000000000096471ec27d6b270039000000000206fc1600000000000cde45ffffffffef7ee63af8b944e8e90ee9220000000000000062c8b85be9d028b31d0000000006da84c700000000000493e0ffffffffef7ee63af8b944e8e90ee92200000000000000200921a6029bef97af0000000009b3b8220000000000011e75ffffffffef7ee63af8b944e8e90ee92200000000000000033529bd984f6d6438000000000aa2241e0000000000001a0affffffffef7ee63af8b944e8e90ee9220000000000000000017b6afe8ddda07d000000000aba95000000000000000000
theorem checked5916 : Label.scan 6 raw5916 = true := by decide +kernel
def aux5916 : ℕ := 0xbb8d5cc0000000011bc44d522d2ee359e000000000a00d4a005f6bb8d874000000002803528017daee369900000000027683d48383ba3dbd00000000000f289531256e537120000000000009f1ad735
def row5916 := decode 6 raw5916 aux5916
theorem quick5916 : rowQuick 5916 5 raw5916 aux5916 = true := by decide +kernel
theorem schedule5916 : ready row5916 = true := (rowQuick_ok quick5916).1
theorem fees5916 : scanFees sums 5916 6 raw5916 aux5916 = true := (rowQuick_ok quick5916).2
theorem rowOK5916 : Valid 5916 row5916 := valid alignment checked5916 schedule5916 fees5916
def raw5917 : ℕ := 0xffffffffef7ee63af8b945062887452a00000000000000b5931e73208ac830e700000000000000000000000000159ddaffffffffef7ee63af8b945062887452a00000000000000956fca716f790394dd00000000020c6a5c00000000000cd140ffffffffef7ee63af8b945062887452a0000000000000062a1607e3754dedf0f0000000006da8b1b00000000000493e0ffffffffef7ee63af8b945062887452a000000000000002009d08d74c779d71e0000000009b3b9cf0000000000011e75ffffffffef7ee63af8b945062887452a0000000000000003355719f574330622000000000aa224460000000000001a0affffffffef7ee63af8b945062887452a0000000000000000017b68b7ddc6b34d000000000aba95000000000000000000
theorem checked5917 : Label.scan 6 raw5917 = true := by decide +kernel
def aux5917 : ℕ := 0xbb8d5d000000000120673194b5aee359f0000000009e5fc4472a8bb8d878000000002797f111caa2ee369a0000000002767fceb24fba45bd40000000000f287c75bc2e557130000000000009f19d2d1
def row5917 := decode 6 raw5917 aux5917
theorem quick5917 : rowQuick 5917 5 raw5917 aux5917 = true := by decide +kernel
theorem schedule5917 : ready row5917 = true := (rowQuick_ok quick5917).1
theorem fees5917 : scanFees sums 5917 6 raw5917 aux5917 = true := (rowQuick_ok quick5917).2
theorem rowOK5917 : Valid 5917 row5917 := valid alignment checked5917 schedule5917 fees5917
def raw5918 : ℕ := 0xffffffffef7ee63af8b945233c20266500000000000000b47bf8c8323db6f27f00000000000000000000000000159ddaffffffffef7ee63af8b945233c2026650000000000000094cdeee7ea42baa2b200000000020c788800000000000cd140ffffffffef7ee63af8b945233c20266500000000000000627926537142dd0cd90000000006da916f00000000000493e0ffffffffef7ee63af8b945233c20266500000000000000200a69cc71afaf92de0000000009b3bb7c0000000000011e75ffffffffef7ee63af8b945233c20266500000000000000033584450e5a113ef0000000000aa2246e0000000000001a0affffffffef7ee63af8b945233c2026650000000000000000017b66712dafc61e000000000aba95000000000000000000
theorem checked5918 : Label.scan 6 raw5918 = true := by decide +kernel
def aux5918 : ℕ := 0xbb8d5d4000000001206efcce1d2ee35a00000000009e5ec1c1868bb8d87c000000002797b07061a2ee369b0000000002767bc8e11cba4dbd80000000000f2863ba52ae577140000000000009f18ce6d
def row5918 := decode 6 raw5918 aux5918
theorem quick5918 : rowQuick 5918 5 raw5918 aux5918 = true := by decide +kernel
theorem schedule5918 : ready row5918 = true := (rowQuick_ok quick5918).1
theorem fees5918 : scanFees sums 5918 6 raw5918 aux5918 = true := (rowQuick_ok quick5918).2
theorem rowOK5918 : Valid 5918 row5918 := valid alignment checked5918 schedule5918 fees5918
def raw5919 : ℕ := 0xffffffffef7ee63af8b9454023d98cd400000000000000b364c79259ae749fe700000000000000000000000000159ddaffffffffef7ee63af8b9454023d98cd40000000000000093f672309ce766b2f6000000000211edab00000000000cc43affffffffef7ee63af8b9454023d98cd40000000000000062500a70e3dad31bca0000000006da97c300000000000493e0ffffffffef7ee63af8b9454023d98cd400000000000000200aee1f3935d4ef4f0000000009b3bd2a0000000000011e75ffffffffef7ee63af8b9454023d98cd4000000000000000335b0536b4421be0c000000000aa224960000000000001a0affffffffef7ee63af8b9454023d98cd40000000000000000017b642a7d98d8ef000000000aba95000000000000000000
theorem checked5919 : Label.scan 6 raw5919 = true := by decide +kernel
def aux5919 : ℕ := 0xbb8d5d8000000001251eb027de2ee35a20000000009cb27cc131cbb8d88000000000272c9f304c72ee369c00000000027677c3ed44ba55bdc0000000000f284aeea26e597150000000000009f17ca09
def row5919 := decode 6 raw5919 aux5919
theorem quick5919 : rowQuick 5919 5 raw5919 aux5919 = true := by decide +kernel
theorem schedule5919 : ready row5919 = true := (rowQuick_ok quick5919).1
theorem fees5919 : scanFees sums 5919 6 raw5919 aux5919 = true := (rowQuick_ok quick5919).2
theorem rowOK5919 : Valid 5919 row5919 := valid alignment checked5919 schedule5919 fees5919
def raw5920 : ℕ := 0xffffffffef7ee63af8b9455cdfb3787600000000000000b24da5432251d843b200000000000000000000000000159ddaffffffffef7ee63af8b9455cdfb3787600000000000000931f5889c2d3f2e1cd00000000021769b400000000000cb735ffffffffef7ee63af8b9455cdfb378760000000000000062260dd6852e0008330000000006da9e1700000000000493e0ffffffffef7ee63af8b9455cdfb3787600000000000000200b5bfeba38b7de560000000009b3bed70000000000011e75ffffffffef7ee63af8b9455cdfb37876000000000000000335dc3106209a797a000000000aa224be0000000000001a0affffffffef7ee63af8b9455cdfb378760000000000000000017b61e3cd81ebc0000000000aba95000000000000000000
theorem checked5920 : Label.scan 6 raw5920 = true := by decide +kernel
def aux5920 : ℕ := 0xbb8d5dc00000000129dafaed906ee35a30000000009b07a047b78bb8d8840000000026c1e811ede2ee369d00000000027673be1c10ba5dbe00000000000f283233392e5b7160000000000009f16c5a5
def row5920 := decode 6 raw5920 aux5920
theorem quick5920 : rowQuick 5920 5 raw5920 aux5920 = true := by decide +kernel
theorem schedule5920 : ready row5920 = true := (rowQuick_ok quick5920).1
theorem fees5920 : scanFees sums 5920 6 raw5920 aux5920 = true := (rowQuick_ok quick5920).2
theorem rowOK5920 : Valid 5920 row5920 := valid alignment checked5920 schedule5920 fees5920
def raw5921 : ℕ := 0xffffffffef7ee63af8b9457868e9400800000000000000b136abb8398722a27c00000000000000000000000000159ddaffffffffef7ee63af8b9457868e9400800000000000000927bce08863f3b650c00000000021777cf00000000000cb735ffffffffef7ee63af8b9457868e940080000000000000061fb314edb281ddd910000000006daa46b00000000000493e0ffffffffef7ee63af8b9457868e9400800000000000000200bb2131ec97ba6900000000009b3c0840000000000011e75ffffffffef7ee63af8b9457868e9400800000000000000033607bd9fb9cc16b3000000000aa224e50000000000001a0affffffffef7ee63af8b9457868e940080000000000000000017b5fabafbd32ee000000000aba95000000000000000000
theorem checked5921 : Label.scan 6 raw5921 = true := by decide +kernel
def aux5921 : ℕ := 0xbb8d5e000000000129e2d3c326eee35a40000000009b06a31c8f3bb8d8880000000026c1a8c723ceee369e0000000002766fb84addba65be40000000000f28196788ee5d7170000000000009f15c7c4
def row5921 := decode 6 raw5921 aux5921
theorem quick5921 : rowQuick 5921 5 raw5921 aux5921 = true := by decide +kernel
theorem schedule5921 : ready row5921 = true := (rowQuick_ok quick5921).1
theorem fees5921 : scanFees sums 5921 6 raw5921 aux5921 = true := (rowQuick_ok quick5921).2
theorem rowOK5921 : Valid 5921 row5921 := valid alignment checked5921 schedule5921 fees5921
def raw5922 : ℕ := 0xffffffffef7ee63af8b9458a9027bc5600000000000000b01fca83fca0547b1800000000000000000000000000159ddaffffffffef7ee63af8b9458a9027bc560000000000000091a4c354709cd1a51c00000000021cf73000000000000caa30ffffffffef7ee63af8b9458a9027bc560000000000000061cf68f6f03d4a0e890000000006daa92a00000000000493e0ffffffffef7ee63af8b9458a9027bc5600000000000000200bf0a1057aa91de90000000009b3c1c60000000000011e75ffffffffef7ee63af8b9458a9027bc560000000000000003363338334ea65cee000000000aa225030000000000001a0affffffffef7ee63af8b9458a9027bc560000000000000000017b5df6abac010a000000000aba95000000000000000000
theorem checked5922 : Label.scan 6 raw5922 = true := by decide +kernel
def aux5922 : ℕ := 0xbb8d5e40000000012ea9f5eb5e2ee35a6000000000995d618c688bb8d88c00000000265758631a22ee369f0000000002766cb4254dba6dbe80000000000f2806d6e82e5f7180000000000009f150479
def row5922 := decode 6 raw5922 aux5922
theorem quick5922 : rowQuick 5922 5 raw5922 aux5922 = true := by decide +kernel
theorem schedule5922 : ready row5922 = true := (rowQuick_ok quick5922).1
theorem fees5922 : scanFees sums 5922 6 raw5922 aux5922 = true := (rowQuick_ok quick5922).2
theorem rowOK5922 : Valid 5922 row5922 := valid alignment checked5922 schedule5922 fees5922
def raw5923 : ℕ := 0xffffffffef7ee63af8b945a6ce6b967000000000000000af0969f4f493dc6a7500000000000000000000000000159ddaffffffffef7ee63af8b945a6ce6b96700000000000000090ce671654fa0021a700000000022280fd00000000000c9d2affffffffef7ee63af8b945a6ce6b96700000000000000061a2d2bbba52309b200000000006daaf7e00000000000493e0ffffffffef7ee63af8b945a6ce6b967000000000000000200c16aee6f0bc360b0000000009b3c3730000000000011e75ffffffffef7ee63af8b945a6ce6b96700000000000000003365e638af8d2ab84000000000aa2252b0000000000001a0affffffffef7ee63af8b945a6ce6b96700000000000000000017b5baffb9513db000000000aba95000000000000000000
theorem checked5923 : Label.scan 6 raw5923 = true := by decide +kernel
def aux5923 : ℕ := 0xbb8d5e8000000001338009dadf2ee35a700000000097b52b9fe93bb8d8900000000025ed4ae7fa4eee36a000000000027668ae541aba75bec0000000000f27ee1b7eae617190000000000009f140015
def row5923 := decode 6 raw5923 aux5923
theorem quick5923 : rowQuick 5923 5 raw5923 aux5923 = true := by decide +kernel
theorem schedule5923 : ready row5923 = true := (rowQuick_ok quick5923).1
theorem fees5923 : scanFees sums 5923 6 raw5923 aux5923 = true := (rowQuick_ok quick5923).2
theorem rowOK5923 : Valid 5923 row5923 := valid alignment checked5923 schedule5923 fees5923
def raw5924 : ℕ := 0xffffffffef7ee63af8b945c2e0cff5be00000000000000adf37ab9af494bd65800000000000000000000000000159ddaffffffffef7ee63af8b945c2e0cff5be000000000000009029bb3ed207505cf80000000002228f0700000000000c9d2affffffffef7ee63af8b945c2e0cff5be00000000000000617561527f2e52045b0000000006dab5d200000000000493e0ffffffffef7ee63af8b945c2e0cff5be00000000000000200c235ae073715f080000000009b3c5210000000000011e75ffffffffef7ee63af8b945c2e0cff5be0000000000000003368874001d87ea08000000000aa225530000000000001a0affffffffef7ee63af8b945c2e0cff5be0000000000000000017b59694b7e26ac000000000aba95000000000000000000
theorem checked5924 : Label.scan 6 raw5924 = true := by decide +kernel
def aux5924 : ℕ := 0xbb8d5ec0000000013387f0154d2ee35a800000000097b433c166cbb8d8940000000025ed0cf059b2ee36a100000000027664a96042ba7dbf00000000000f27d54fceae6371a0000000000009f12fbb1
def row5924 := decode 6 raw5924 aux5924
theorem quick5924 : rowQuick 5924 5 raw5924 aux5924 = true := by decide +kernel
theorem schedule5924 : ready row5924 = true := (rowQuick_ok quick5924).1
theorem fees5924 : scanFees sums 5924 6 raw5924 aux5924 = true := (rowQuick_ok quick5924).2
theorem rowOK5924 : Valid 5924 row5924 := valid alignment checked5924 schedule5924 fees5924
def raw5925 : ℕ := 0xffffffffef7ee63af8b945dec754da4000000000000000acde138af0f498850f00000000000000000000000000159ddaffffffffef7ee63af8b945dec754da40000000000000008f5375646ec789ced00000000002281fb000000000000c9025ffffffffef7ee63af8b945dec754da40000000000000006146b99e0a89339d110000000006dabc2600000000000493e0ffffffffef7ee63af8b945dec754da4000000000000000200c16943e5ca4e0000000000009b3c6ce0000000000011e75ffffffffef7ee63af8b945dec754da40000000000000000336b254472ef107c5000000000aa2257b0000000000001a0affffffffef7ee63af8b945dec754da400000000000000000017b57229b67397c000000000aba95000000000000000000
theorem checked5925 : Label.scan 6 raw5925 = true := by decide +kernel
def aux5925 : ℕ := 0xbb8d5f0000000001386ad2a5772ee35aa000000000960d75894f4bb8d8980000000025835d6253d2ee36a200000000027660a38f0eba85bf40000000000f27bc94652e6571b0000000000009f11f74d
def row5925 := decode 6 raw5925 aux5925
theorem quick5925 : rowQuick 5925 5 raw5925 aux5925 = true := by decide +kernel
theorem schedule5925 : ready row5925 = true := (rowQuick_ok quick5925).1
theorem fees5925 : scanFees sums 5925 6 raw5925 aux5925 = true := (rowQuick_ok quick5925).2
theorem rowOK5925 : Valid 5925 row5925 := valid alignment checked5925 schedule5925 fees5925
def raw5926 : ℕ := 0xffffffffef7ee63af8b945fa81fa43f400000000000000abee4868f47e6ccdee0000000000000000000000000015aae0ffffffffef7ee63af8b945fa81fa43f4000000000000008e7dcc5861756ea08e00000000022db73f00000000000c8320ffffffffef7ee63af8b945fa81fa43f4000000000000006116bcf26e60b2c30e0000000006dac27a00000000000493e0ffffffffef7ee63af8b945fa81fa43f400000000000000200bee6035b9dc97590000000009b3c87b0000000000011e75ffffffffef7ee63af8b945fa81fa43f4000000000000000336dc04602c72eca4000000000aa225a30000000000001a0affffffffef7ee63af8b945fa81fa43f40000000000000000017b54dbeb504c4e000000000aba95000000000000000000
theorem checked5926 : Label.scan 6 raw5926 = true := by decide +kernel
def aux5926 : ℕ := 0xbb8d5f40000000013f20a6b0842ee35ab00000000094681d6f8f0bb8d89c00000000251a075be3c2ee36a30000000002765c9dbddbba8dbf80000000000f27a3d8fbae6771c0000000000009f10f2e9
def row5926 := decode 6 raw5926 aux5926
theorem quick5926 : rowQuick 5926 5 raw5926 aux5926 = true := by decide +kernel
theorem schedule5926 : ready row5926 = true := (rowQuick_ok quick5926).1
theorem fees5926 : scanFees sums 5926 6 raw5926 aux5926 = true := (rowQuick_ok quick5926).2
theorem rowOK5926 : Valid 5926 row5926 := valid alignment checked5926 schedule5926 fees5926
def raw5927 : ℕ := 0xffffffffef7ee63af8b9461610c032dc00000000000000aad983964da08fdfc70000000000000000000000000015aae0ffffffffef7ee63af8b9461610c032dc000000000000008da8e4fa4c48003fc300000000023355b300000000000c761affffffffef7ee63af8b9461610c032dc0000000000000060e5eefb08c1c798b80000000006dac8ce00000000000493e0ffffffffef7ee63af8b9461610c032dc00000000000000200baaf53a4a730ac60000000009b3ca280000000000011e75ffffffffef7ee63af8b9461610c032dc00000000000000033705844b165b2f78000000000aa225cb0000000000001a0affffffffef7ee63af8b9461610c032dc0000000000000000017b52953b395f1f000000000aba95000000000000000000
theorem checked5927 : Label.scan 6 raw5927 = true := by decide +kernel
def aux5927 : ℕ := 0xbb8d5f80000000014422467a476ee35ad00000000092c41d2ba88bb8d8a00000000024b1074aea22ee36a40000000002765897eca8ba95bfc0000000000f278b1d926e6971d0000000000009f0fee85
def row5927 := decode 6 raw5927 aux5927
theorem quick5927 : rowQuick 5927 5 raw5927 aux5927 = true := by decide +kernel
theorem schedule5927 : ready row5927 = true := (rowQuick_ok quick5927).1
theorem fees5927 : scanFees sums 5927 6 raw5927 aux5927 = true := (rowQuick_ok quick5927).2
theorem rowOK5927 : Valid 5927 row5927 := valid alignment checked5927 schedule5927 fees5927
def raw5928 : ℕ := 0xffffffffef7ee63af8b9463173a6a6f800000000000000a9c55f500842550f920000000000000000000000000015aae0ffffffffef7ee63af8b9463173a6a6f8000000000000008d03d22d1172f9feb600000000023363a200000000000c761affffffffef7ee63af8b9463173a6a6f80000000000000060b452b13ca4cd02510000000006dacf2200000000000493e0ffffffffef7ee63af8b9463173a6a6f800000000000000200b4a5b3a913f96f50000000009b3cbd60000000000011e75ffffffffef7ee63af8b9463173a6a6f80000000000000003372eb42e8c06c6b5000000000aa225f30000000000001a0affffffffef7ee63af8b9463173a6a6f80000000000000000017b504e8b2271ef000000000aba95000000000000000000
theorem checked5928 : Label.scan 6 raw5928 = true := by decide +kernel
def aux5928 : ℕ := 0xbb8d5fc000000001442a4adf74eee35ae00000000092c32d556c0bb8d8a40000000024b0cb555b02ee36a50000000002765492f8cfba9dc000000000000f277251e22e6b71e0000000000009f0eea21
def row5928 := decode 6 raw5928 aux5928
theorem quick5928 : rowQuick 5928 5 raw5928 aux5928 = true := by decide +kernel
theorem schedule5928 : ready row5928 = true := (rowQuick_ok quick5928).1
theorem fees5928 : scanFees sums 5928 6 raw5928 aux5928 = true := (rowQuick_ok quick5928).2
theorem rowOK5928 : Valid 5928 row5928 := valid alignment checked5928 schedule5928 fees5928
def raw5929 : ℕ := 0xffffffffef7ee63af8b9464caaada04700000000000000a8b1f31cf7ee3021b10000000000000000000000000015aae0ffffffffef7ee63af8b9464caaada047000000000000008c2ffa8f4b9e19777c00000000023908f200000000000c6915ffffffffef7ee63af8b9464caaada047000000000000006081424f96d4b233540000000006dad57600000000000493e0ffffffffef7ee63af8b9464caaada04700000000000000200acca5702bd0cda80000000009b3cd830000000000011e75ffffffffef7ee63af8b9464caaada04700000000000000033756ead96eb6a142000000000aa2261b0000000000001a0affffffffef7ee63af8b9464caaada0470000000000000000017b4e07db0b84c0000000000aba95000000000000000000
theorem checked5929 : Label.scan 6 raw5929 = true := by decide +kernel
def aux5929 : ℕ := 0xbb8d6000000000014938f0189eaee35af0000000009120b114ad5bb8d8a80000000024482c452b56ee36a6000000000276508d279cbaa5c040000000000f27599678ae6d71f0000000000009f0de5bd
def row5929 := decode 6 raw5929 aux5929
theorem quick5929 : rowQuick 5929 5 raw5929 aux5929 = true := by decide +kernel
theorem schedule5929 : ready row5929 = true := (rowQuick_ok quick5929).1
theorem fees5929 : scanFees sums 5929 6 raw5929 aux5929 = true := (rowQuick_ok quick5929).2
theorem rowOK5929 : Valid 5929 row5929 := valid alignment checked5929 schedule5929 fees5929
def raw5930 : ℕ := 0xffffffffef7ee63af8b94667b5d51ec900000000000000a79f546ad7e18813980000000000000000000000000015aae0ffffffffef7ee63af8b94667b5d51ec9000000000000008b5d135edb3cea138a00000000023eb52600000000000c5c10ffffffffef7ee63af8b94667b5d51ec900000000000000604c9794bc3382981e0000000006dadbca00000000000493e0ffffffffef7ee63af8b94667b5d51ec900000000000000200a30c6197b40073f0000000009b3cf300000000000011e75ffffffffef7ee63af8b94667b5d51ec90000000000000003377dc99d937ed4f0000000000aa226430000000000001a0affffffffef7ee63af8b94667b5d51ec90000000000000000017b4bc12af49791000000000aba95000000000000000000
theorem checked5930 : Label.scan 6 raw5930 = true := by decide +kernel
def aux5930 : ℕ := 0xbb8d6040000000014e54c7ac2e2ee35b10000000008f7fa7cd7b0bb8d8ac0000000023dfe9f35ec2ee36a70000000002764c875669baadc080000000000f2740db0f6e6f7200000000000009f0ce159
def row5930 := decode 6 raw5930 aux5930
theorem quick5930 : rowQuick 5930 5 raw5930 aux5930 = true := by decide +kernel
theorem schedule5930 : ready row5930 = true := (rowQuick_ok quick5930).1
theorem fees5930 : scanFees sums 5930 6 raw5930 aux5930 = true := (rowQuick_ok quick5930).2
theorem rowOK5930 : Valid 5930 row5930 := valid alignment checked5930 schedule5930 fees5930
def raw5931 : ℕ := 0xffffffffef7ee63af8b94682951d227f00000000000000a68d97b58bc066f4320000000000000000000000000015aae0ffffffffef7ee63af8b94682951d227f000000000000008a8b26e7ac0a794ec4000000000244684000000000000c4f0affffffffef7ee63af8b94682951d227f00000000000000601728e3af80e16cd00000000006dae21e00000000000493e0ffffffffef7ee63af8b94682951d227f0000000000000020089f6546b568b5ac0000000009b3d0dd0000000000011e75ffffffffef7ee63af8b94682951d227f000000000000000337a4795b98a9a9d9000000000aa2266b0000000000001a0affffffffef7ee63af8b94682951d227f0000000000000000017b497a7addaa62000000000aba95000000000000000000
theorem checked5931 : Label.scan 6 raw5931 = true := by decide +kernel
def aux5931 : ℕ := 0xbb8d608000000001537e07de582ee35b20000000008de0031ca1bbb8d8b000000000237800c7286eee36a800000000027648818536bab5c0c0000000000f27281fa5ee717210000000000009f0bdcf5
def row5931 := decode 6 raw5931 aux5931
theorem quick5931 : rowQuick 5931 5 raw5931 aux5931 = true := by decide +kernel
theorem schedule5931 : ready row5931 = true := (rowQuick_ok quick5931).1
theorem fees5931 : scanFees sums 5931 6 raw5931 aux5931 = true := (rowQuick_ok quick5931).2
theorem rowOK5931 : Valid 5931 row5931 := valid alignment checked5931 schedule5931 fees5931
def raw5932 : ℕ := 0xffffffffef7ee63af8b9469c47f13a0400000000000000a57cd1f042636b9f7d0000000000000000000000000015aae0ffffffffef7ee63af8b9469c47f13a040000000000000089ba4670bfd087819e00000000024a223e00000000000c4205ffffffffef7ee63af8b9469c47f13a04000000000000005fe1016c6cd473f7070000000006dae87200000000000493e0ffffffffef7ee63af8b9469c47f13a04000000000000002001ef5c189f44c7300000000009b3d28a0000000000011e75ffffffffef7ee63af8b9469c47f13a04000000000000000337cb19a19c00414b000000000aa226920000000000001a0affffffffef7ee63af8b9469c47f13a040000000000000000017b47425adc14b2000000000aba95000000000000000000
theorem checked5932 : Label.scan 6 raw5932 = true := by decide +kernel
def aux5932 : ℕ := 0xbb8d60c00000000158b47827b0eee35b40000000008c41ec3ff61bb8d8b40000000023107b0ffd86ee36a9000000000276447bb402babdc100000000000f270f53f5ae737220000000000009f0adf13
def row5932 := decode 6 raw5932 aux5932
theorem quick5932 : rowQuick 5932 5 raw5932 aux5932 = true := by decide +kernel
theorem schedule5932 : ready row5932 = true := (rowQuick_ok quick5932).1
theorem fees5932 : scanFees sums 5932 6 raw5932 aux5932 = true := (rowQuick_ok quick5932).2
theorem rowOK5932 : Valid 5932 row5932 := valid alignment checked5932 schedule5932 fees5932
def raw5933 : ℕ := 0xffffffffef7ee63af8b946b6d006a21400000000000000a46d15ae557a38a63e0000000000000000000000000015aae0ffffffffef7ee63af8b946b6d006a2140000000000000088ea58497502afa1b200000000024fe32000000000000c3500ffffffffef7ee63af8b946b6d006a214000000000000005faa2568a04271b8e60000000006daeec600000000000493e0ffffffffef7ee63af8b946b6d006a214000000000000001ffb05f30cab3faeb60000000009b3d4380000000000011e75ffffffffef7ee63af8b946b6d006a214000000000000000337f083621a94b8eb000000000aa226ba0000000000001a0affffffffef7ee63af8b946b6d006a2140000000000000000017b44fbaac52783000000000aba95000000000000000000
theorem checked5933 : Label.scan 6 raw5933 = true := by decide +kernel
def aux5933 : ℕ := 0xbb8d6100000000015df84d45c02ee35b50000000008aa554fb6b0bb8d8b80000000022a9553edac2ee36aa0000000002764076c02abac5c140000000000f26f68845ae757230000000000009f09daaf
def row5933 := decode 6 raw5933 aux5933
theorem quick5933 : rowQuick 5933 5 raw5933 aux5933 = true := by decide +kernel
theorem schedule5933 : ready row5933 = true := (rowQuick_ok quick5933).1
theorem fees5933 : scanFees sums 5933 6 raw5933 aux5933 = true := (rowQuick_ok quick5933).2
theorem rowOK5933 : Valid 5933 row5933 := valid alignment checked5933 schedule5933 fees5933
def raw5934 : ℕ := 0xffffffffef7ee63af8b946d12c3c8f5800000000000000a35e776a5ffde4806e0000000000000000000000000015aae0ffffffffef7ee63af8b946d12c3c8f580000000000000087ef7c2a9cc948b01c00000000025b6be500000000000c1af5ffffffffef7ee63af8b946d12c3c8f58000000000000005f729908ebbff826530000000006daf51a00000000000493e0ffffffffef7ee63af8b946d12c3c8f58000000000000001ff3e103f2bcc666ed0000000009b3d5e50000000000011e75ffffffffef7ee63af8b946d12c3c8f5800000000000000033816a645f3548b72000000000aa226e20000000000001a0affffffffef7ee63af8b946d12c3c8f580000000000000000017b42b4faae3a54000000000aba95000000000000000000
theorem checked5934 : Label.scan 6 raw5934 = true := by decide +kernel
def aux5934 : ℕ := 0xbb8d61400000000168a063df63aee35b700000000087718110d17bb8d8bc0000000021dc6044345eee36ab0000000002763c70eef7bacdc180000000000f26ddccdc2e777240000000000009f08d64b
def row5934 := decode 6 raw5934 aux5934
theorem quick5934 : rowQuick 5934 5 raw5934 aux5934 = true := by decide +kernel
theorem schedule5934 : ready row5934 = true := (rowQuick_ok quick5934).1
theorem fees5934 : scanFees sums 5934 6 raw5934 aux5934 = true := (rowQuick_ok quick5934).2
theorem rowOK5934 : Valid 5934 row5934 := valid alignment checked5934 schedule5934 fees5934
def raw5935 : ℕ := 0xffffffffef7ee63af8b946eb5c9301cf00000000000000a25109d643715ba0000000000000000000000000000015aae0ffffffffef7ee63af8b946eb5c9301cf00000000000000874d155c1e4725e62700000000025b799200000000000c1af5ffffffffef7ee63af8b946eb5c9301cf000000000000005f3a61e6aa2017a7340000000006dafb6e00000000000493e0ffffffffef7ee63af8b946eb5c9301cf000000000000001fec8146811556a6c40000000009b3d7920000000000011e75ffffffffef7ee63af8b946eb5c9301cf0000000000000003383bb2bd7d1ae20d000000000aa2270a0000000000001a0affffffffef7ee63af8b946eb5c9301cf0000000000000000017b406e4a974d24000000000aba95000000000000000000
theorem checked5935 : Label.scan 6 raw5935 = true := by decide +kernel
def aux5935 : ℕ := 0xbb8d61800000000168a8903270aee35b80000000008770a3d2ac3bb8d8c00000000021dc28f4ab0eee36ac000000000276386b1dc3bad5c1c0000000000f26c51172ae797250000000000009f07d1e7
def row5935 := decode 6 raw5935 aux5935
theorem quick5935 : rowQuick 5935 5 raw5935 aux5935 = true := by decide +kernel
theorem schedule5935 : ready row5935 = true := (rowQuick_ok quick5935).1
theorem fees5935 : scanFees sums 5935 6 raw5935 aux5935 = true := (rowQuick_ok quick5935).2
theorem rowOK5935 : Valid 5935 row5935 := valid alignment checked5935 schedule5935 fees5935
def raw5936 : ℕ := 0xffffffffef7ee63af8b947056109f97a00000000000000a1648724973006e39d0000000000000000000000000015b7e5ffffffffef7ee63af8b947056109f97a0000000000000086aaa38419cc4e461700000000025b873f00000000000c1af5ffffffffef7ee63af8b947056109f97a000000000000005f0184e47a6724af320000000006db01c200000000000493e0ffffffffef7ee63af8b947056109f97a000000000000001fe4e66e55ae0f550d0000000009b3d93f0000000000011e75ffffffffef7ee63af8b947056109f97a0000000000000003385fa98c0207c533000000000aa227320000000000001a0affffffffef7ee63af8b947056109f97a0000000000000000017b3e279a805ff5000000000aba95000000000000000000
theorem checked5936 : Label.scan 6 raw5936 = true := by decide +kernel
def aux5936 : ℕ := 0xbb8d61c0000000016a9bd702f12ee35b9000000000876fc694870bb8d8c40000000021dbf1a521c2ee36ad00000000027634654c90baddc200000000000f26ac56096e7b7260000000000009f06cd83
def row5936 := decode 6 raw5936 aux5936
theorem quick5936 : rowQuick 5936 5 raw5936 aux5936 = true := by decide +kernel
theorem schedule5936 : ready row5936 = true := (rowQuick_ok quick5936).1
theorem fees5936 : scanFees sums 5936 6 raw5936 aux5936 = true := (rowQuick_ok quick5936).2
theorem rowOK5936 : Valid 5936 row5936 := valid alignment checked5936 schedule5936 fees5936
def raw5937 : ℕ := 0xffffffffef7ee63af8b9471f39a1765800000000000000a0592f02b3eee12cd60000000000000000000000000015b7e5ffffffffef7ee63af8b9471f39a176580000000000000085b4c509036512e1780000000002672b9400000000000c00eaffffffffef7ee63af8b9471f39a17658000000000000005ec806d6648ca142790000000006db081600000000000493e0ffffffffef7ee63af8b9471f39a17658000000000000001fdd0fd179aeadff700000000009b3daed0000000000011e75ffffffffef7ee63af8b9471f39a176580000000000000003388439b36dac864f000000000aa2275a0000000000001a0affffffffef7ee63af8b9471f39a176580000000000000000017b3be0ea6972c5000000000aba95000000000000000000
theorem checked5937 : Label.scan 6 raw5937 = true := by decide +kernel
def aux5937 : ℕ := 0xbb8d6200000000017583c56f21eee35bb000000000844223dfdc5bb8d8c800000000211088f7f716ee36ae000000000276306058b8bae5c240000000000f26938a592e7d7270000000000009f05c91f
def row5937 := decode 6 raw5937 aux5937
theorem quick5937 : rowQuick 5937 5 raw5937 aux5937 = true := by decide +kernel
theorem schedule5937 : ready row5937 = true := (rowQuick_ok quick5937).1
theorem fees5937 : scanFees sums 5937 6 raw5937 aux5937 = true := (rowQuick_ok quick5937).2
theorem rowOK5937 : Valid 5937 row5937 := valid alignment checked5937 schedule5937 fees5937
def raw5938 : ℕ := 0xffffffffef7ee63af8b94738e6597869000000000000009f4f3e392c01bc9e3e0000000000000000000000000015b7e5ffffffffef7ee63af8b94738e6597869000000000000008513ab5fe9852e5c42000000000267392e00000000000c00eaffffffffef7ee63af8b94738e6597869000000000000005e8deeacd65c18c4ea0000000006db0e6a00000000000493e0ffffffffef7ee63af8b94738e6597869000000000000001fd4fd206ed74f253e0000000009b3dc9a0000000000011e75ffffffffef7ee63af8b94738e6597869000000000000000338a7d44645839f5f000000000aa227820000000000001a0affffffffef7ee63af8b94738e65978690000000000000000017b399a3a528597000000000aba95000000000000000000
theorem checked5938 : Label.scan 6 raw5938 = true := by decide +kernel
def aux5938 : ℕ := 0xbb8d624000000001758c079c41eee35bc00000000084414bd3816bb8d8cc00000000211052f4e05aee36af0000000002762c5a8784baedc280000000000f267aceefae7f7280000000000009f04c4bb
def row5938 := decode 6 raw5938 aux5938
theorem quick5938 : rowQuick 5938 5 raw5938 aux5938 = true := by decide +kernel
theorem schedule5938 : ready row5938 = true := (rowQuick_ok quick5938).1
theorem fees5938 : scanFees sums 5938 6 raw5938 aux5938 = true := (rowQuick_ok quick5938).2
theorem rowOK5938 : Valid 5938 row5938 := valid alignment checked5938 schedule5938 fees5938
def raw5939 : ℕ := 0xffffffffef7ee63af8b947526731ffae000000000000009e46b92a5284ace9460000000000000000000000000015b7e5ffffffffef7ee63af8b947526731ffae000000000000008421c151734d05f6e9000000000272f92500000000000be6e0ffffffffef7ee63af8b947526731ffae000000000000005e53413a6681cdb7790000000006db14be00000000000493e0ffffffffef7ee63af8b947526731ffae000000000000001fccad32bb4a93bebc0000000009b3de470000000000011e75ffffffffef7ee63af8b947526731ffae000000000000000338cb215fce67f144000000000aa227aa0000000000001a0affffffffef7ee63af8b947526731ffae0000000000000000017b37538a3b9867000000000aba95000000000000000000
theorem checked5939 : Label.scan 6 raw5939 = true := by decide +kernel
def aux5939 : ℕ := 0xbb8d62800000000180aabf312beee35be000000000811a08866c0bb8d8d000000000204682219b02ee36b00000000002762854b651baf5c2c0000000000f266213866e817290000000000009f03c057
def row5939 := decode 6 raw5939 aux5939
theorem quick5939 : rowQuick 5939 5 raw5939 aux5939 = true := by decide +kernel
theorem schedule5939 : ready row5939 = true := (rowQuick_ok quick5939).1
theorem fees5939 : scanFees sums 5939 6 raw5939 aux5939 = true := (rowQuick_ok quick5939).2
theorem rowOK5939 : Valid 5939 row5939 := valid alignment checked5939 schedule5939 fees5939
def raw5940 : ℕ := 0xffffffffef7ee63af8b9476bbc2b0c26000000000000009d3faab19d495e9aa40000000000000000000000000015b7e5ffffffffef7ee63af8b9476bbc2b0c26000000000000008382314f250738b93000000000027306ac00000000000be6e0ffffffffef7ee63af8b9476bbc2b0c26000000000000005e1805593cce3140700000000006db1b1200000000000493e0ffffffffef7ee63af8b9476bbc2b0c26000000000000001fc420bf61065ab7730000000009b3dff40000000000011e75ffffffffef7ee63af8b9476bbc2b0c26000000000000000338ed79d75e0d74b8000000000aa227d20000000000001a0affffffffef7ee63af8b9476bbc2b0c260000000000000000017b350cda24ab38000000000aba95000000000000000000
theorem checked5940 : Label.scan 6 raw5940 = true := by decide +kernel
def aux5940 : ℕ := 0xbb8d62c00000000180b30bd8d5eee35bf0000000008119359c480bb8d8d40000000020464d671202ee36b1000000000276244ee51ebafdc300000000000f2649581cee8372a0000000000009f02bbf3
def row5940 := decode 6 raw5940 aux5940
theorem quick5940 : rowQuick 5940 5 raw5940 aux5940 = true := by decide +kernel
theorem schedule5940 : ready row5940 = true := (rowQuick_ok quick5940).1
theorem fees5940 : scanFees sums 5940 6 raw5940 aux5940 = true := (rowQuick_ok quick5940).2
theorem rowOK5940 : Valid 5940 row5940 := valid alignment checked5940 schedule5940 fees5940
def raw5941 : ℕ := 0xffffffffef7ee63af8b94784e5449dd1000000000000009c3a3028e50fbf3a960000000000000000000000000015b7e5ffffffffef7ee63af8b94784e5449dd10000000000000081f4b602c4bb7effc8000000000296d1f400000000000b98c0ffffffffef7ee63af8b94784e5449dd1000000000000005ca7db01cbaa37f94f0000000006eec4e400000000000479d5ffffffffef7ee63af8b94784e5449dd1000000000000001fbb57ff352d0eecd80000000009b3e1a20000000000011e75ffffffffef7ee63af8b94784e5449dd10000000000000003390f8569990aa5fb000000000aa227fa0000000000001a0affffffffef7ee63af8b94784e5449dd10000000000000000017b32c62a0dbe0a000000000aba95000000000000000000
theorem checked5941 : Label.scan 6 raw5941 = true := by decide +kernel
def aux5941 : ℕ := 0xbb8d630000000001a34d6c0e446ee35c30000000007bb7bf10894bb8d8e4000000001eedefc42252ee36b20000000002531c571450bb05c340000000000f26308c6cae8572b0000000000009f01b78f
def row5941 := decode 6 raw5941 aux5941
theorem quick5941 : rowQuick 5941 5 raw5941 aux5941 = true := by decide +kernel
theorem schedule5941 : ready row5941 = true := (rowQuick_ok quick5941).1
theorem fees5941 : scanFees sums 5941 6 raw5941 aux5941 = true := (rowQuick_ok quick5941).2
theorem rowOK5941 : Valid 5941 row5941 := valid alignment checked5941 schedule5941 fees5941
def raw5942 : ℕ := 0xffffffffef7ee63af8b9479de27eb4b0000000000000009b3658a44190cc7bf80000000000000000000000000015b7e5ffffffffef7ee63af8b9479de27eb4b0000000000000008159494095bdaf4b26000000000296df4000000000000b98c0ffffffffef7ee63af8b9479de27eb4b0000000000000005c6d12fe8f95b5014e0000000006eecb1800000000000479d5ffffffffef7ee63af8b9479de27eb4b0000000000000001fb251b4ef5a3359c80000000009b3e34f0000000000011e75ffffffffef7ee63af8b9479de27eb4b0000000000000000339307def8fa3fd85000000000aa228220000000000001a0affffffffef7ee63af8b9479de27eb4b00000000000000000017b307f79f6d0da000000000aba95000000000000000000
theorem checked5942 : Label.scan 6 raw5942 = true := by decide +kernel
def aux5942 : ℕ := 0xbb8d634000000001a355d570442ee35c40000000007bb6f5033d2bb8d8e8000000001eedbd40cf4aee36b3000000000253188a6868bb0dc380000000000f2617d1036e8772c0000000000009f00b32b
def row5942 := decode 6 raw5942 aux5942
theorem quick5942 : rowQuick 5942 5 raw5942 aux5942 = true := by decide +kernel
theorem schedule5942 : ready row5942 = true := (rowQuick_ok quick5942).1
theorem fees5942 : scanFees sums 5942 6 raw5942 aux5942 = true := (rowQuick_ok quick5942).2
theorem rowOK5942 : Valid 5942 row5942 := valid alignment checked5942 schedule5942 fees5942
def raw5943 : ℕ := 0xffffffffef7ee63af8b947b6b3d950c3000000000000009a342fa83f2475b4450000000000000000000000000015b7e5ffffffffef7ee63af8b947b6b3d950c3000000000000008070f9f530267f6b1f0000000002a30e0500000000000b7eb5ffffffffef7ee63af8b947b6b3d950c3000000000000005c31cd623932e414380000000006eed14c00000000000479d5ffffffffef7ee63af8b947b6b3d950c3000000000000001fa90e2a6a888e760f0000000009b3e4fc0000000000011e75ffffffffef7ee63af8b947b6b3d950c3000000000000000339512a35f3f35d55000000000aa2284a0000000000001a0affffffffef7ee63af8b947b6b3d950c30000000000000000017b2e38c9dfe3aa000000000aba95000000000000000000
theorem checked5943 : Label.scan 6 raw5943 = true := by decide +kernel
def aux5943 : ℕ := 0xbb8d638000000001af558e3bdf2ee35c6000000000789d2123e88bb8d8ec000000001e274848fa22ee36b400000000025314bdbc80bb15c3c0000000000f25ff1599ee8972d0000000000009effaec7
def row5943 := decode 6 raw5943 aux5943
theorem quick5943 : rowQuick 5943 5 raw5943 aux5943 = true := by decide +kernel
theorem schedule5943 : ready row5943 = true := (rowQuick_ok quick5943).1
theorem fees5943 : scanFees sums 5943 6 raw5943 aux5943 = true := (rowQuick_ok quick5943).2
theorem rowOK5943 : Valid 5943 row5943 := valid alignment checked5943 schedule5943 fees5943
def raw5944 : ℕ := 0xffffffffef7ee63af8b947ce5f2dcdb2000000000000009933c3d4a1f8aa81570000000000000000000000000015b7e5ffffffffef7ee63af8b947ce5f2dcdb2000000000000007fd762b4fcb7073bf20000000002a31b3e00000000000b7eb5ffffffffef7ee63af8b947ce5f2dcdb2000000000000005bf6108135fa6202000000000006eed77f00000000000479d5ffffffffef7ee63af8b947ce5f2dcdb2000000000000001f9f8ca86233bbd8050000000009b3e6a90000000000011e75ffffffffef7ee63af8b947ce5f2dcdb200000000000000033971c8c5e301f899000000000aa228710000000000001a0affffffffef7ee63af8b947ce5f2dcdb20000000000000000017b2c00ac1b2ad8000000000aba95000000000000000000
theorem checked5944 : Label.scan 6 raw5944 = true := by decide +kernel
def aux5944 : ℕ := 0xbb8d63c000000001af5e011e9a2ee35c7000000000789c5bf2f38bb8d8f0000000001e2716fcbce2ee36b500000000025310f1e770bb1dc400000000000f25e649e9ae8b72e0000000000009efeb0e6
def row5944 := decode 6 raw5944 aux5944
theorem quick5944 : rowQuick 5944 5 raw5944 aux5944 = true := by decide +kernel
theorem schedule5944 : ready row5944 = true := (rowQuick_ok quick5944).1
theorem fees5944 : scanFees sums 5944 6 raw5944 aux5944 = true := (rowQuick_ok quick5944).2
theorem rowOK5944 : Valid 5944 row5944 := valid alignment checked5944 schedule5944 fees5944
def raw5945 : ℕ := 0xffffffffef7ee63af8b947e6d955e3af0000000000000098508a6f9d84f7686c0000000000000000000000000015c4eaffffffffef7ee63af8b947e6d955e3af000000000000007ef29470cc1aa299070000000002af65a100000000000b64aaffffffffef7ee63af8b947e6d955e3af000000000000005bb9e3b0a0a19a72a50000000006eeddb300000000000479d5ffffffffef7ee63af8b947e6d955e3af000000000000001f95cdd9142a0e4dbd0000000009b3e8570000000000011e75ffffffffef7ee63af8b947e6d955e3af00000000000000033991367498dcfff9000000000aa228990000000000001a0affffffffef7ee63af8b947e6d955e3af0000000000000000017b29b9fc043da9000000000aba95000000000000000000
theorem checked5945 : Label.scan 6 raw5945 = true := by decide +kernel
def aux5945 : ℕ := 0xbb8d640000000001bdc6a3fc842ee35ca000000000758973ed6bfbb8d8f4000000001d625cfb5afeee36b60000000002530d261260bb25c440000000000f25cd7e39ae8d72f0000000000009efdac82
def row5945 := decode 6 raw5945 aux5945
theorem quick5945 : rowQuick 5945 5 raw5945 aux5945 = true := by decide +kernel
theorem schedule5945 : ready row5945 = true := (rowQuick_ok quick5945).1
theorem fees5945 : scanFees sums 5945 6 raw5945 aux5945 = true := (rowQuick_ok quick5945).2
theorem rowOK5945 : Valid 5945 row5945 := valid alignment checked5945 schedule5945 fees5945
def raw5946 : ℕ := 0xffffffffef7ee63af8b947ff279e7ee10000000000000097534bdc8a38470dae0000000000000000000000000015c4eaffffffffef7ee63af8b947ff279e7ee1000000000000007e10458a837a0ea0d10000000002bbcbb600000000000b4aa0ffffffffef7ee63af8b947ff279e7ee1000000000000005b7d4e39edb3ef2ed10000000006eee3e700000000000479d5ffffffffef7ee63af8b947ff279e7ee1000000000000001f8bd1116d00cd8bb50000000009b3ea040000000000011e75ffffffffef7ee63af8b947ff279e7ee1000000000000000339af9331992bde8a000000000aa228c10000000000001a0affffffffef7ee63af8b947ff279e7ee10000000000000000017b27734bed507a000000000aba95000000000000000000
theorem checked5946 : Label.scan 6 raw5946 = true := by decide +kernel
def aux5946 : ℕ := 0xbb8d644000000001ca43e799e9eee35cc0000000007290f9e67a7bb8d8f8000000001c9f6951fedeee36b700000000025309596678bb2dc480000000000f25b4c2d02e8f7300000000000009efca81e
def row5946 := decode 6 raw5946 aux5946
theorem quick5946 : rowQuick 5946 5 raw5946 aux5946 = true := by decide +kernel
theorem schedule5946 : ready row5946 = true := (rowQuick_ok quick5946).1
theorem fees5946 : scanFees sums 5946 6 raw5946 aux5946 = true := (rowQuick_ok quick5946).2
theorem rowOK5946 : Valid 5946 row5946 := valid alignment checked5946 schedule5946 fees5946
def raw5947 : ℕ := 0xffffffffef7ee63af8b948174a079f45000000000000009657eeefae95ebabb30000000000000000000000000015c4eaffffffffef7ee63af8b948174a079f45000000000000007d7a46f82343e90fab0000000002bbd8c600000000000b4aa0ffffffffef7ee63af8b948174a079f45000000000000005b40551a544d38f8360000000006eeea1b00000000000479d5ffffffffef7ee63af8b948174a079f45000000000000001f81968c97da3290330000000009b3ebb10000000000011e75ffffffffef7ee63af8b948174a079f45000000000000000339ccdfc02ea71853000000000aa228e90000000000001a0affffffffef7ee63af8b948174a079f450000000000000000017b252c9bd6634b000000000aba95000000000000000000
theorem checked5947 : Label.scan 6 raw5947 = true := by decide +kernel
def aux5947 : ℕ := 0xbb8d648000000001ca4c757053eee35cd00000000072931d5c14fbb8d8fc000000001c9f3a91ce6aee36b8000000000253058cba90bb35c4c0000000000f259c0766ae917310000000000009efba3ba
def row5947 := decode 6 raw5947 aux5947
theorem quick5947 : rowQuick 5947 5 raw5947 aux5947 = true := by decide +kernel
theorem schedule5947 : ready row5947 = true := (rowQuick_ok quick5947).1
theorem fees5947 : scanFees sums 5947 6 raw5947 aux5947 = true := (rowQuick_ok quick5947).2
theorem rowOK5947 : Valid 5947 row5947 := valid alignment checked5947 schedule5947 fees5947
def raw5948 : ℕ := 0xffffffffef7ee63af8b9482f409144de00000000000000955e7e4261631b69240000000000000000000000000015c4eaffffffffef7ee63af8b9482f409144de000000000000007c9c62e7f84da98e920000000002c85a7800000000000b3095ffffffffef7ee63af8b9482f409144de000000000000005b02ff7f18cce22e6c0000000006eef04f00000000000479d5ffffffffef7ee63af8b9482f409144de000000000000001f771e0490b41cd6de0000000009b3ed5e0000000000011e75ffffffffef7ee63af8b9482f409144de000000000000000339e9e1d403b6f433000000000aa229110000000000001a0affffffffef7ee63af8b9482f409144de0000000000000000017b22e5ebbf761b000000000aba95000000000000000000
theorem checked5948 : Label.scan 6 raw5948 = true := by decide +kernel
def aux5948 : ℕ := 0xbb8d64c000000001d70498369daee35cf00000000075c1260da76bb8d900000000001bde0e813b42ee36b900000000025301c00ea8bb3dc500000000000f25834bfd6e937320000000000009efa9f56
def row5948 := decode 6 raw5948 aux5948
theorem quick5948 : rowQuick 5948 5 raw5948 aux5948 = true := by decide +kernel
theorem schedule5948 : ready row5948 = true := (rowQuick_ok quick5948).1
theorem fees5948 : scanFees sums 5948 6 raw5948 aux5948 = true := (rowQuick_ok quick5948).2
theorem rowOK5948 : Valid 5948 row5948 := valid alignment checked5948 schedule5948 fees5948
def raw5949 : ℕ := 0xffffffffef7ee63af8b948470b3b6fa90000000000000094670465b21a7107740000000000000000000000000015c4eaffffffffef7ee63af8b948470b3b6fa9000000000000007b78b4574f558ae57e0000000002e1a41700000000000afc80ffffffffef7ee63af8b948470b3b6fa9000000000000005993ad538594372b61000000000702b4d80000000000045fcaffffffffef7ee63af8b948470b3b6fa9000000000000001f6c68a2a716e8cd320000000009b3ef0c0000000000011e75ffffffffef7ee63af8b948470b3b6fa900000000000000033a06b8a66d9af80e000000000aa229390000000000001a0affffffffef7ee63af8b948470b3b6fa90000000000000000017b209f3ba888ec000000000aba95000000000000000000
theorem checked5949 : Label.scan 6 raw5949 = true := by decide +kernel
def aux5949 : ℕ := 0xbb8d650000000001f11e285e98aee35d20000000007c478a17a62bb8d910000000001b4d7a3d853aee36ba000000000230e4cee1d1bb45c540000000000f256a804d2e957330000000000009ef99af2
def row5949 := decode 6 raw5949 aux5949
theorem quick5949 : rowQuick 5949 5 raw5949 aux5949 = true := by decide +kernel
theorem schedule5949 : ready row5949 = true := (rowQuick_ok quick5949).1
theorem fees5949 : scanFees sums 5949 6 raw5949 aux5949 = true := (rowQuick_ok quick5949).2
theorem rowOK5949 : Valid 5949 row5949 := valid alignment checked5949 schedule5949 fees5949
#print axioms rowOK5900
#print axioms rowOK5949
end ContactsV3.Hats.Fast

end

section


/- AI-assisted. Each cut and penalty is checked against the original labels. -/
namespace ContactsV3.Hats.Fast
set_option maxHeartbeats 20000000
set_option maxRecDepth 32768
def raw5950 : ℕ := 0xffffffffef7ee63af8b9485eaa061fa800000000000000937189f3b0dc3e65ab0000000000000000000000000015c4eaffffffffef7ee63af8b9485eaa061fa8000000000000007aa093b2dcdfc43b100000000002ee78ec00000000000ae275ffffffffef7ee63af8b9485eaa061fa80000000000000059572c903f4b9ecd49000000000702baec0000000000045fcaffffffffef7ee63af8b9485eaa061fa8000000000000001f6174cfaf3c4e8b1b0000000009b3f0b90000000000011e75ffffffffef7ee63af8b9485eaa061fa800000000000000033a219d0bf5d906a6000000000aa229610000000000001a0affffffffef7ee63af8b9485eaa061fa80000000000000000017b1e588b919bbd000000000aba95000000000000000000
theorem checked5950 : Label.scan 6 raw5950 = true := by decide +kernel
def aux5950 : ℕ := 0xbb8d654000000001fe896f59bdeee35d40000000007fa25bd66f7bb8d914000000001a8e8f0c1602ee36bb000000000230e139ba85bb4dc580000000000f2551c4e3ae977340000000000009ef8968e
def row5950 := decode 6 raw5950 aux5950
theorem quick5950 : rowQuick 5950 5 raw5950 aux5950 = true := by decide +kernel
theorem schedule5950 : ready row5950 = true := (rowQuick_ok quick5950).1
theorem fees5950 : scanFees sums 5950 6 raw5950 aux5950 = true := (rowQuick_ok quick5950).2
theorem rowOK5950 : Valid 5950 row5950 := valid alignment checked5950 schedule5950 fees5950
def raw5951 : ℕ := 0xffffffffef7ee63af8b948761cf154da00000000000000927e18775f5970a45d0000000000000000000000000015c4eaffffffffef7ee63af8b948761cf154da000000000000007a11539ba1fe940e830000000002ee85aa00000000000ae275ffffffffef7ee63af8b948761cf154da00000000000000591a610d2db2cd5288000000000702c1000000000000045fcaffffffffef7ee63af8b948761cf154da000000000000001f564492a766d06c0c0000000009b3f2660000000000011e75ffffffffef7ee63af8b948761cf154da00000000000000033a3b54d2f31eac49000000000aa229890000000000001a0affffffffef7ee63af8b948761cf154da0000000000000000017b1c11db7aae8e000000000aba95000000000000000000
theorem checked5951 : Label.scan 6 raw5951 = true := by decide +kernel
def aux5951 : ℕ := 0xbb8d658000000001fe921a72ab6ee35d50000000007fa4869caadbb8d918000000001a8e63a94e76ee36bc000000000230dda49338bb55c5c0000000000f2539097a6e997350000000000009ef7922a
def row5951 := decode 6 raw5951 aux5951
theorem quick5951 : rowQuick 5951 5 raw5951 aux5951 = true := by decide +kernel
theorem schedule5951 : ready row5951 = true := (rowQuick_ok quick5951).1
theorem fees5951 : scanFees sums 5951 6 raw5951 aux5951 = true := (rowQuick_ok quick5951).2
theorem rowOK5951 : Valid 5951 row5951 := valid alignment checked5951 schedule5951 fees5951
def raw5952 : ℕ := 0xffffffffef7ee63af8b9488d63fd0f4000000000000000918cb781ee98e8e7d70000000000000000000000000015c4eaffffffffef7ee63af8b9488d63fd0f4000000000000000793dc47f2f025e15b00000000002fb761900000000000ac86affffffffef7ee63af8b9488d63fd0f400000000000000058dd53b6c5f30b9d18000000000702c7130000000000045fcaffffffffef7ee63af8b9488d63fd0f40000000000000001f4ad746cc7eb15be10000000009b3f4130000000000011e75ffffffffef7ee63af8b9488d63fd0f4000000000000000033a54c3ece69f2301000000000aa229b10000000000001a0affffffffef7ee63af8b9488d63fd0f400000000000000000017b19cb2b63c15f000000000aba95000000000000000000
theorem checked5952 : Label.scan 6 raw5952 = true := by decide +kernel
def aux5952 : ℕ := 0xbb8d65c0000000020c3a2f5a882ee35d7000000000830e8bd6a20bb8d91c0000000019d163542c42ee36bd000000000230da103c40bb5dc600000000000f25204e10ee9b7360000000000009ef68dc6
def row5952 := decode 6 raw5952 aux5952
theorem quick5952 : rowQuick 5952 5 raw5952 aux5952 = true := by decide +kernel
theorem schedule5952 : ready row5952 = true := (rowQuick_ok quick5952).1
theorem fees5952 : scanFees sums 5952 6 raw5952 aux5952 = true := (rowQuick_ok quick5952).2
theorem rowOK5952 : Valid 5952 row5952 := valid alignment checked5952 schedule5952 fees5952
def raw5953 : ℕ := 0xffffffffef7ee63af8b948a47f294ed900000000000000909d700c0cfc6cb5b20000000000000000000000000015c4eaffffffffef7ee63af8b948a47f294ed90000000000000078b0e5ff68013e398f0000000002fb82c300000000000ac86affffffffef7ee63af8b948a47f294ed90000000000000058a0099bb626f7afa1000000000702cd270000000000045fcaffffffffef7ee63af8b948a47f294ed9000000000000001f3f2ca98598e32c880000000009b3f5c10000000000011e75ffffffffef7ee63af8b948a47f294ed900000000000000033a6d45983bab7888000000000aa229d90000000000001a0affffffffef7ee63af8b948a47f294ed90000000000000000017b17847b4cd430000000000aba95000000000000000000
theorem checked5953 : Label.scan 6 raw5953 = true := by decide +kernel
def aux5953 : ℕ := 0xbb8d6600000000020c42e175582ee35d80000000008310b85d560bb8d9200000000019d1391f1e82ee36be000000000230d67be549bb65c640000000000f25078260ae9d7370000000000009ef58962
def row5953 := decode 6 raw5953 aux5953
theorem quick5953 : rowQuick 5953 5 raw5953 aux5953 = true := by decide +kernel
theorem schedule5953 : ready row5953 = true := (rowQuick_ok quick5953).1
theorem fees5953 : scanFees sums 5953 6 raw5953 aux5953 = true := (rowQuick_ok quick5953).2
theorem rowOK5953 : Valid 5953 row5953 := valid alignment checked5953 schedule5953 fees5953
def raw5954 : ℕ := 0xffffffffef7ee63af8b948b1e08b1598000000000000008fc7cc21522375b2720000000000000000000000000015d1f0ffffffffef7ee63af8b948b1e08b15980000000000000077e10fa7af9476a6f20000000003088ba500000000000aae60ffffffffef7ee63af8b948b1e08b15980000000000000058627d5ecb0ac0f21b000000000702d1b60000000000045fcaffffffffef7ee63af8b948b1e08b1598000000000000001f334550d280b9c2f20000000009b3f7030000000000011e75ffffffffef7ee63af8b948b1e08b159800000000000000033a839986d033f49c000000000aa229f70000000000001a0affffffffef7ee63af8b948b1e08b15980000000000000000017b15cf773ba24c000000000aba95000000000000000000
theorem checked5954 : Label.scan 6 raw5954 = true := by decide +kernel
def aux5954 : ℕ := 0xbb8d6640000000021c9dffd1bd2ee35db00000000087277ff46f4bb8d9240000000019163a643bfaee36bf000000000230d3cc3be5bb6dc680000000000f24f4f1bfee9f7380000000000009ef4c617
def row5954 := decode 6 raw5954 aux5954
theorem quick5954 : rowQuick 5954 5 raw5954 aux5954 = true := by decide +kernel
theorem schedule5954 : ready row5954 = true := (rowQuick_ok quick5954).1
theorem fees5954 : scanFees sums 5954 6 raw5954 aux5954 = true := (rowQuick_ok quick5954).2
theorem rowOK5954 : Valid 5954 row5954 := valid alignment checked5954 schedule5954 fees5954
def raw5955 : ℕ := 0xffffffffef7ee63af8b948c7b57bf271000000000000008edc681db919469e340000000000000000000000000015d1f0ffffffffef7ee63af8b948c7b57bf271000000000000007756aefec7922e7457000000000308983900000000000aae60ffffffffef7ee63af8b948c7b57bf271000000000000005824d003a38f53c121000000000702d7c90000000000045fcaffffffffef7ee63af8b948c7b57bf271000000000000001f2722fcec9e5103a40000000009b3f8b00000000000011e75ffffffffef7ee63af8b948c7b57bf27100000000000000033a99e5c69dda4e16000000000aa22a1e0000000000001a0affffffffef7ee63af8b948c7b57bf2710000000000000000017b1397573a0c9d000000000aba95000000000000000000
theorem checked5955 : Label.scan 6 raw5955 = true := by decide +kernel
def aux5955 : ℕ := 0xbb8d6680000000021ca6c186b12ee35dc0000000008729b061ac4bb8d928000000001916115f1e62ee36c0000000000230d037e4edbb75c6c0000000000f24dc260feea17390000000000009ef3c835
def row5955 := decode 6 raw5955 aux5955
theorem quick5955 : rowQuick 5955 5 raw5955 aux5955 = true := by decide +kernel
theorem schedule5955 : ready row5955 = true := (rowQuick_ok quick5955).1
theorem fees5955 : scanFees sums 5955 6 raw5955 aux5955 = true := (rowQuick_ok quick5955).2
theorem rowOK5955 : Valid 5955 row5955 := valid alignment checked5955 schedule5955 fees5955
def raw5956 : ℕ := 0xffffffffef7ee63af8b948de53120af2000000000000008df33213c01fc1e2c60000000000000000000000000015d1f0ffffffffef7ee63af8b948de53120af2000000000000007607fe9d8a5ad6022b000000000330498800000000000a6040ffffffffef7ee63af8b948de53120af20000000000000056b7c453ee0a04ac39000000000716b73000000000000445c0ffffffffef7ee63af8b948de53120af2000000000000001f1ac56aad84a089c90000000009b3fa5d0000000000011e75ffffffffef7ee63af8b948de53120af200000000000000033aae083e79ec0b0d000000000aa22a460000000000001a0affffffffef7ee63af8b948de53120af20000000000000000017b1150a7231f6d000000000aba95000000000000000000
theorem checked5956 : Label.scan 6 raw5956 = true := by decide +kernel
def aux5956 : ℕ := 0xbb8d66c00000000247daa7f9582ee35e000000000091f6a9fe560bb8d9340000000017cdec49e402ee36c100000000020fa0b5624cbb7dc700000000000f24c36aa66ea373a0000000000009ef2c3d1
def row5956 := decode 6 raw5956 aux5956
theorem quick5956 : rowQuick 5956 5 raw5956 aux5956 = true := by decide +kernel
theorem schedule5956 : ready row5956 = true := (rowQuick_ok quick5956).1
theorem fees5956 : scanFees sums 5956 6 raw5956 aux5956 = true := (rowQuick_ok quick5956).2
theorem rowOK5956 : Valid 5956 row5956 := valid alignment checked5956 schedule5956 fees5956
def raw5957 : ℕ := 0xffffffffef7ee63af8b948f4c4c8a8a6000000000000008d0c30be417a26cd840000000000000000000000000015d1f0ffffffffef7ee63af8b948f4c4c8a8a60000000000000075824f37e06b064fbc00000000033055dc00000000000a6040ffffffffef7ee63af8b948f4c4c8a8a600000000000000567b369b0e5e27d1f0000000000716bd2400000000000445c0ffffffffef7ee63af8b948f4c4c8a8a6000000000000001f0e2d30d9ed1282270000000009b3fc0a0000000000011e75ffffffffef7ee63af8b948f4c4c8a8a600000000000000033ac121ff8b61a754000000000aa22a6e0000000000001a0affffffffef7ee63af8b948f4c4c8a8a60000000000000000017b0f09f70c323e000000000aba95000000000000000000
theorem checked5957 : Label.scan 6 raw5957 = true := by decide +kernel
def aux5957 : ℕ := 0xbb8d67000000000247e37952342ee35e100000000091f8de548d0bb8d9380000000017cdc560f402ee36c200000000020f9d561dd9bb85c740000000000f24aaaf3ceea573b0000000000009ef1bf6d
def row5957 := decode 6 raw5957 aux5957
theorem quick5957 : rowQuick 5957 5 raw5957 aux5957 = true := by decide +kernel
theorem schedule5957 : ready row5957 = true := (rowQuick_ok quick5957).1
theorem fees5957 : scanFees sums 5957 6 raw5957 aux5957 = true := (rowQuick_ok quick5957).2
theorem rowOK5957 : Valid 5957 row5957 := valid alignment checked5957 schedule5957 fees5957
def raw5958 : ℕ := 0xffffffffef7ee63af8b9490b0a9fcb8d000000000000008c276936f4391941fa0000000000000000000000000015d1f0ffffffffef7ee63af8b9490b0a9fcb8d0000000000000074bcebcb11a708fbb400000000033dd09c00000000000a4635ffffffffef7ee63af8b9490b0a9fcb8d00000000000000563e8c52d2a99615bf000000000716c31700000000000445c0ffffffffef7ee63af8b9490b0a9fcb8d000000000000001f015a9992a05e66f10000000009b3fdb80000000000011e75ffffffffef7ee63af8b9490b0a9fcb8d00000000000000033ad333cd1ca80021000000000aa22a960000000000001a0affffffffef7ee63af8b9490b0a9fcb8d0000000000000000017b0cc346f5450f000000000aba95000000000000000000
theorem checked5958 : Label.scan 6 raw5958 = true := by decide +kernel
def aux5958 : ℕ := 0xbb8d67400000000256ce52015f6ee35e400000000095b3948057dbb8d93c0000000017177108d23aee36c300000000020f99f86d0bbb8dc780000000000f2491e38ceea773c0000000000009ef0bb09
def row5958 := decode 6 raw5958 aux5958
theorem quick5958 : rowQuick 5958 5 raw5958 aux5958 = true := by decide +kernel
theorem schedule5958 : ready row5958 = true := (rowQuick_ok quick5958).1
theorem fees5958 : scanFees sums 5958 6 raw5958 aux5958 = true := (rowQuick_ok quick5958).2
theorem rowOK5958 : Valid 5958 row5958 := valid alignment checked5958 schedule5958 fees5958
def raw5959 : ℕ := 0xffffffffef7ee63af8b94921249773a8000000000000008b436cce2c29bb3a300000000000000000000000000015d1f0ffffffffef7ee63af8b94921249773a8000000000000007439d9f890d785d8e500000000033ddcd900000000000a4635ffffffffef7ee63af8b94921249773a8000000000000005601cbe2c6113bd673000000000716c90a00000000000445c0ffffffffef7ee63af8b94921249773a8000000000000001ef44dd83ff29038a30000000009b3ff650000000000011e75ffffffffef7ee63af8b94921249773a800000000000000033ae400defb274277000000000aa22abe0000000000001a0affffffffef7ee63af8b94921249773a80000000000000000017b0a7c96de57e0000000000aba95000000000000000000
theorem checked5959 : Label.scan 6 raw5959 = true := by decide +kernel
def aux5959 : ℕ := 0xbb8d67800000000256d726d2586ee35e500000000095b5c9b4961bb8d9400000000017174b49f26aee36c400000000020f9699f26bbb8dc7c0000000000f247928236ea973d0000000000009eefb6a5
def row5959 := decode 6 raw5959 aux5959
theorem quick5959 : rowQuick 5959 5 raw5959 aux5959 = true := by decide +kernel
theorem schedule5959 : ready row5959 = true := (rowQuick_ok quick5959).1
theorem fees5959 : scanFees sums 5959 6 raw5959 aux5959 = true := (rowQuick_ok quick5959).2
theorem rowOK5959 : Valid 5959 row5959 := valid alignment checked5959 schedule5959 fees5959
def raw5960 : ℕ := 0xffffffffef7ee63af8b9493712afa0f6000000000000008a616fdb44bfd085ad0000000000000000000000000015d1f0ffffffffef7ee63af8b9493712afa0f60000000000000073793288798a41097100000000034b732e00000000000a2c2affffffffef7ee63af8b9493712afa0f60000000000000055c4fbd9d385f41cab000000000716cefd00000000000445c0ffffffffef7ee63af8b9493712afa0f6000000000000001ee708ed4c75f1946a0000000009b401120000000000011e75ffffffffef7ee63af8b9493712afa0f600000000000000033af2e69cbc33a198000000000aa22ae60000000000001a0affffffffef7ee63af8b9493712afa0f60000000000000000017b0835e6c76ab1000000000aba95000000000000000000
theorem checked5960 : Label.scan 6 raw5960 = true := by decide +kernel
def aux5960 : ℕ := 0xbb8d67c0000000026602091bb96ee35e700000000099808246ee5bb8d94400000000166311bafdbaee36c500000000020f933b77cabb8dc800000000000f24606cb9eeab73e0000000000009eeeb241
def row5960 := decode 6 raw5960 aux5960
theorem quick5960 : rowQuick 5960 5 raw5960 aux5960 = true := by decide +kernel
theorem schedule5960 : ready row5960 = true := (rowQuick_ok quick5960).1
theorem fees5960 : scanFees sums 5960 6 raw5960 aux5960 = true := (rowQuick_ok quick5960).2
theorem rowOK5960 : Valid 5960 row5960 := valid alignment checked5960 schedule5960 fees5960
def raw5961 : ℕ := 0xffffffffef7ee63af8b9494cd4e85378000000000000008981b4291f383258190000000000000000000000000015d1f0ffffffffef7ee63af8b9494cd4e853780000000000000072bb6d759d127e01c5000000000359252d00000000000a1220ffffffffef7ee63af8b9494cd4e853780000000000000055882212897129da7f000000000716d4f000000000000445c0ffffffffef7ee63af8b9494cd4e85378000000000000001ed98cf9cd65f08b390000000009b402bf0000000000011e75ffffffffef7ee63af8b9494cd4e8537800000000000000033b00a8a2a848c0ef000000000aa22b0e0000000000001a0affffffffef7ee63af8b9494cd4e853780000000000000000017b05ef36b07d81000000000aba95000000000000000000
theorem checked5961 : Label.scan 6 raw5961 = true := by decide +kernel
def aux5961 : ℕ := 0xbb8d680000000002756d419c792ee35e90000000009d5b50671e4bb8d9480000000015b0fe004d22ee36c600000000020f8fdcfd2abb8dc840000000000f2447b150aead73f0000000000009eedaddd
def row5961 := decode 6 raw5961 aux5961
theorem quick5961 : rowQuick 5961 5 raw5961 aux5961 = true := by decide +kernel
theorem schedule5961 : ready row5961 = true := (rowQuick_ok quick5961).1
theorem fees5961 : scanFees sums 5961 6 raw5961 aux5961 = true := (rowQuick_ok quick5961).2
theorem rowOK5961 : Valid 5961 row5961 := valid alignment checked5961 schedule5961 fees5961
def raw5962 : ℕ := 0xffffffffef7ee63af8b949626b418b2d0000000000000088a43e75df24d51d4a0000000000000000000000000015d1f0ffffffffef7ee63af8b949626b418b2d0000000000000071c269c7cd91c5470c000000000374d047000000000009de0affffffffef7ee63af8b949626b418b2d00000000000000541b85a67a030051bd00000000072acf4b0000000000042bb5ffffffffef7ee63af8b949626b418b2d000000000000001ecbd9c875556012380000000009b4046d0000000000011e75ffffffffef7ee63af8b949626b418b2d00000000000000033b0c6746256e3dae000000000aa22b360000000000001a0affffffffef7ee63af8b949626b418b2d0000000000000000017b03a886999052000000000aba95000000000000000000
theorem checked5962 : Label.scan 6 raw5962 = true := by decide +kernel
def aux5962 : ℕ := 0xbb8d68400000000294fefb384ceee35ed000000000a53fbece133bb8d958000000001523c1d27456ee36c70000000001ef4e5980a0bb8dc880000000000f242ee5a06eaf7400000000000009eeca979
def row5962 := decode 6 raw5962 aux5962
theorem quick5962 : rowQuick 5962 5 raw5962 aux5962 = true := by decide +kernel
theorem schedule5962 : ready row5962 = true := (rowQuick_ok quick5962).1
theorem fees5962 : scanFees sums 5962 6 raw5962 aux5962 = true := (rowQuick_ok quick5962).2
theorem rowOK5962 : Valid 5962 row5962 := valid alignment checked5962 schedule5962 fees5962
def raw5963 : ℕ := 0xffffffffef7ee63af8b94977d5bb48160000000000000087ddc235537eb715d70000000000000000000000000015def5ffffffffef7ee63af8b94977d5bb4816000000000000007146c23af458fad015000000000374dc2b000000000009de0affffffffef7ee63af8b94977d5bb48160000000000000053e003fc04ff2fd54100000000072ad51e0000000000042bb5ffffffffef7ee63af8b94977d5bb4816000000000000001ebdf065427b74c9be0000000009b4061a0000000000011e75ffffffffef7ee63af8b94977d5bb481600000000000000033b1642caa2853eca000000000aa22b5e0000000000001a0affffffffef7ee63af8b94977d5bb48160000000000000000017b0161d682a323000000000aba95000000000000000000
theorem checked5963 : Label.scan 6 raw5963 = true := by decide +kernel
def aux5963 : ℕ := 0xbb8d68800000000297d7e4a1b7eee35ee000000000a5f5f9286dfbb8d95c0000000015239f439eb2ee36c80000000001ef4b2f42c0bb8dc8c0000000000f24162a36eeb17410000000000009eeba515
def row5963 := decode 6 raw5963 aux5963
theorem quick5963 : rowQuick 5963 5 raw5963 aux5963 = true := by decide +kernel
theorem schedule5963 : ready row5963 = true := (rowQuick_ok quick5963).1
theorem fees5963 : scanFees sums 5963 6 raw5963 aux5963 = true := (rowQuick_ok quick5963).2
theorem rowOK5963 : Valid 5963 row5963 := valid alignment checked5963 schedule5963 fees5963
def raw5964 : ℕ := 0xffffffffef7ee63af8b9498d14558a310000000000000087048a5a6b95e27aaf0000000000000000000000000015def5ffffffffef7ee63af8b9498d14558a31000000000000007090a613581bb785f4000000000382e127000000000009c400ffffffffef7ee63af8b9498d14558a310000000000000053a48791a8204640be00000000072adaf00000000000042bb5ffffffffef7ee63af8b9498d14558a31000000000000001eafd1f19d755239ac0000000009b407c70000000000011e75ffffffffef7ee63af8b9498d14558a3100000000000000033b1edf8a80e650ad000000000aa22b860000000000001a0affffffffef7ee63af8b9498d14558a310000000000000000017aff1b266bb5f4000000000aba95000000000000000000
theorem checked5964 : Label.scan 6 raw5964 = true := by decide +kernel
def aux5964 : ℕ := 0xbb8d68c000000002a8134f37056ee35f0000000000aa04d3cdc15bb8d960000000001474af7285e6ee36c90000000001ef4805c830bb8dc900000000000f23fd6ecdaeb37420000000000009eeaa0b1
def row5964 := decode 6 raw5964 aux5964
theorem quick5964 : rowQuick 5964 5 raw5964 aux5964 = true := by decide +kernel
theorem schedule5964 : ready row5964 = true := (rowQuick_ok quick5964).1
theorem fees5964 : scanFees sums 5964 6 raw5964 aux5964 = true := (rowQuick_ok quick5964).2
theorem rowOK5964 : Valid 5964 row5964 := valid alignment checked5964 schedule5964 fees5964
def raw5965 : ℕ := 0xffffffffef7ee63af8b949a22710518100000000000000862da182114236d91d0000000000000000000000000015def5ffffffffef7ee63af8b949a227105181000000000000006fdcf61c601d7f64a200000000039101cc000000000009a9f5ffffffffef7ee63af8b949a22710518100000000000000536916847f804045e100000000072ae0c30000000000042bb5ffffffffef7ee63af8b949a227105181000000000000001ea180e2075c0a810e0000000009b409740000000000011e75ffffffffef7ee63af8b949a22710518100000000000000033b259bd9e80eb97b000000000aa22bae0000000000001a0affffffffef7ee63af8b949a2271051810000000000000000017afcd47654c8c5000000000aba95000000000000000000
theorem checked5965 : Label.scan 6 raw5965 = true := by decide +kernel
def aux5965 : ℕ := 0xbb8d690000000002b891aef3c02ee35f2000000000ae246bbcf00bb8d9640000000013c7fd084fc2ee36ca0000000001ef44db8a50bb8dc940000000000f23e4b3642eb57430000000000009ee99c4d
def row5965 := decode 6 raw5965 aux5965
theorem quick5965 : rowQuick 5965 5 raw5965 aux5965 = true := by decide +kernel
theorem schedule5965 : ready row5965 = true := (rowQuick_ok quick5965).1
theorem fees5965 : scanFees sums 5965 6 raw5965 aux5965 = true := (rowQuick_ok quick5965).2
theorem rowOK5965 : Valid 5965 row5965 := valid alignment checked5965 schedule5965 fees5965
def raw5966 : ℕ := 0xffffffffef7ee63af8b949b61fd68f140000000000000085590b97319133da350000000000000000000000000015def5ffffffffef7ee63af8b949b61fd68f14000000000000006f65ed2200c70fec810000000003910d81000000000009a9f5ffffffffef7ee63af8b949b61fd68f1400000000000000532db811efba95d18a00000000072ae6950000000000042bb5ffffffffef7ee63af8b949b61fd68f14000000000000001e92fc1312473747d80000000009b40b210000000000011e75ffffffffef7ee63af8b949b61fd68f1400000000000000033b2a3c0870030923000000000aa22bd50000000000001a0affffffffef7ee63af8b949b61fd68f140000000000000000017afa9c58900ff2000000000aba95000000000000000000
theorem checked5966 : Label.scan 6 raw5966 = true := by decide +kernel
def aux5966 : ℕ := 0xbb8d694000000002b89a9d7b502ee35f3000000000ae26a75ed40bb8d9680000000013c7dcb21d02ee36cb0000000001ef41b20fc0bb8dc980000000000f23cbe7b3eeb77440000000000009ee89e6c
def row5966 := decode 6 raw5966 aux5966
theorem quick5966 : rowQuick 5966 5 raw5966 aux5966 = true := by decide +kernel
theorem schedule5966 : ready row5966 = true := (rowQuick_ok quick5966).1
theorem fees5966 : scanFees sums 5966 6 raw5966 aux5966 = true := (rowQuick_ok quick5966).2
theorem rowOK5966 : Valid 5966 row5966 := valid alignment checked5966 schedule5966 fees5966
def raw5967 : ℕ := 0xffffffffef7ee63af8b949cadb5ed04e000000000000008486c9bb672f6e7c4b0000000000000000000000000015def5ffffffffef7ee63af8b949cadb5ed04e000000000000006eb67457e72e7ca5e400000000039f49b70000000000098feaffffffffef7ee63af8b949cadb5ed04e0000000000000052f271c6363321760e00000000072aec680000000000042bb5ffffffffef7ee63af8b949cadb5ed04e000000000000001e8446d2ef37078e4e0000000009b40ccf0000000000011e75ffffffffef7ee63af8b949cadb5ed04e00000000000000033b2ce0a09626dd0d000000000aa22bfd0000000000001a0affffffffef7ee63af8b949cadb5ed04e0000000000000000017af855a87922c3000000000aba95000000000000000000
theorem checked5967 : Label.scan 6 raw5967 = true := by decide +kernel
def aux5967 : ℕ := 0xbb8d698000000002c95c42ba3e2ee35f6000000000b25710ae8f8bb8d96c00000000131d74ead2aaee36cc0000000001ef3e889530bb8dc9c0000000000f23b31c03eeb97450000000000009ee79a08
def row5967 := decode 6 raw5967 aux5967
theorem quick5967 : rowQuick 5967 5 raw5967 aux5967 = true := by decide +kernel
theorem schedule5967 : ready row5967 = true := (rowQuick_ok quick5967).1
theorem fees5967 : scanFees sums 5967 6 raw5967 aux5967 = true := (rowQuick_ok quick5967).2
theorem rowOK5967 : Valid 5967 row5967 := valid alignment checked5967 schedule5967 fees5967
def raw5968 : ℕ := 0xffffffffef7ee63af8b949df6b0796bd0000000000000083b6dc75f05d81ef160000000000000000000000000015def5ffffffffef7ee63af8b949df6b0796bd0000000000000082e483018bb510b06f000000000007729e0000000000154fbaffffffffef7ee63af8b949df6b0796bd000000000000006dd14ac27acbaf1bd60000000003bc09a80000000000095bd5ffffffffef7ee63af8b949df6b0796bd00000000000000518724574e5123ad9400000000073f01b400000000000411aaffffffffef7ee63af8b949df6b0796bd000000000000001e7561ca16e444ec2c0000000009b40e7c0000000000011e75ffffffffef7ee63af8b949df6b0796bd00000000000000033b2d8b1ba3edf24d000000000aa22c250000000000001a0affffffffef7ee63af8b949df6b0796bd0000000000000000017af60ef8623594000000000aba95000000000000000000
theorem checked5968 : Label.scan 7 raw5968 = true := by decide +kernel
def aux5968 : ℕ := 0x2ee35a70000000000010aaf6b1bbb8d6a0000000002c4a395799f6ee35f9000000000b128e55e67dbb8d97c0000000012934aef2206ee36cd0000000001cfedbb5f5abb8dca00000000000f239a609a6ebb7460000000000009ee695a4
def row5968 := decode 7 raw5968 aux5968
theorem quick5968 : rowQuick 5968 6 raw5968 aux5968 = true := by decide +kernel
theorem schedule5968 : ready row5968 = true := (rowQuick_ok quick5968).1
theorem fees5968 : scanFees sums 5968 7 raw5968 aux5968 = true := (rowQuick_ok quick5968).2
theorem rowOK5968 : Valid 5968 row5968 := valid alignment checked5968 schedule5968 fees5968
def raw5969 : ℕ := 0xffffffffef7ee63af8b949f3ced0e25e0000000000000082e946102071b2befe0000000000000000000000000015def5ffffffffef7ee63af8b949f3ced0e25e000000000000008135fc0b5d5baed0dd00000000001395ab000000000014b37affffffffef7ee63af8b949f3ced0e25e000000000000006d277f42c47f53e4160000000003ca98e900000000000941caffffffffef7ee63af8b949f3ced0e25e00000000000000514d625a32fc7694ff00000000073f076600000000000411aaffffffffef7ee63af8b949f3ced0e25e000000000000001e664e048017e5e5210000000009b410290000000000011e75ffffffffef7ee63af8b949f3ced0e25e00000000000000033b2c3d1adac217df000000000aa22c4d0000000000001a0affffffffef7ee63af8b949f3ced0e25e0000000000000000017af3c8484b4865000000000aba95000000000000000000
theorem checked5969 : Label.scan 7 raw5969 = true := by decide +kernel
def aux5969 : ℕ := 0x2ee35a8000000000005ba4de88bbb8d6a8000000002a8379ea98a2ee35fc000000000aa0de7aa628bb8d9800000000011ec6bb63fa2ee36ce0000000001cfeac47a58bb8dca40000000000f2381a530eebd7470000000000009ee59140
def row5969 := decode 7 raw5969 aux5969
theorem quick5969 : rowQuick 5969 6 raw5969 aux5969 = true := by decide +kernel
theorem schedule5969 : ready row5969 = true := (rowQuick_ok quick5969).1
theorem fees5969 : scanFees sums 5969 7 raw5969 aux5969 = true := (rowQuick_ok quick5969).2
theorem rowOK5969 : Valid 5969 row5969 := valid alignment checked5969 schedule5969 fees5969
def raw5970 : ℕ := 0xffffffffef7ee63af8b94a0806bab33300000000000000821e064117b54431370000000000000000000000000015def5ffffffffef7ee63af8b94a0806bab3330000000000000080398764e424b70d5500000000001748040000000000148c6affffffffef7ee63af8b94a0806bab333000000000000006cb7f189f9096e800f0000000003caa44100000000000941caffffffffef7ee63af8b94a0806bab333000000000000005113c5dae16667ab5200000000073f0d1800000000000411aaffffffffef7ee63af8b94a0806bab333000000000000001e570e6a84b1c48e080000000009b411d60000000000011e75ffffffffef7ee63af8b94a0806bab33300000000000000033b2819bfb0f976d5000000000aa22c750000000000001a0affffffffef7ee63af8b94a0806bab3330000000000000000017af18198345b36000000000aba95000000000000000000
theorem checked5970 : Label.scan 7 raw5970 = true := by decide +kernel
def aux5970 : ℕ := 0x2ee35a9000000000007b26e588bbb8d6ac0000000029c91f624822ee35fd000000000a7247d89208bb8d9840000000011ec4e686ae2ee36cf0000000001cfe7cd9556bb8dca80000000000f2368e9c7aebf7480000000000009ee48cdc
def row5970 := decode 7 raw5970 aux5970
theorem quick5970 : rowQuick 5970 6 raw5970 aux5970 = true := by decide +kernel
theorem schedule5970 : ready row5970 = true := (rowQuick_ok quick5970).1
theorem fees5970 : scanFees sums 5970 7 raw5970 aux5970 = true := (rowQuick_ok quick5970).2
theorem rowOK5970 : Valid 5970 row5970 := valid alignment checked5970 schedule5970 fees5970
def raw5971 : ℕ := 0xffffffffef7ee63af8b94a1c12c5093c00000000000000816732ae3e79e4a7400000000000000000000000000015ebfaffffffffef7ee63af8b94a1c12c5093c000000000000007ebda9cb8f9fafa895000000000025360d0000000000140a35ffffffffef7ee63af8b94a1c12c5093c000000000000006c112cae93912668aa0000000003d94f1000000000000927c0ffffffffef7ee63af8b94a1c12c5093c0000000000000050da51cae27c9a480000000000073f12c900000000000411aaffffffffef7ee63af8b94a1c12c5093c000000000000001e47a2441626c276b90000000009b413840000000000011e75ffffffffef7ee63af8b94a1c12c5093c00000000000000033b21e35257dafc2f000000000aa22c9d0000000000001a0affffffffef7ee63af8b94a1c12c5093c0000000000000000017aef3ae81d6e06000000000aba95000000000000000000
theorem checked5971 : Label.scan 7 raw5971 = true := by decide +kernel
def aux5971 : ℕ := 0x2ee35aa00000000001181cc4141bb8d6b400000000284fa9821462ee35ff000000000a13ea608518bb8d988000000001147dc2db7eaee36d00000000001cfe4d829eebb8dcac0000000000f23501e176ec17490000000000009ee38878
def row5971 := decode 7 raw5971 aux5971
theorem quick5971 : rowQuick 5971 6 raw5971 aux5971 = true := by decide +kernel
theorem schedule5971 : ready row5971 = true := (rowQuick_ok quick5971).1
theorem fees5971 : scanFees sums 5971 7 raw5971 aux5971 = true := (rowQuick_ok quick5971).2
theorem rowOK5971 : Valid 5971 row5971 := valid alignment checked5971 schedule5971 fees5971
def raw5972 : ℕ := 0xffffffffef7ee63af8b94a2ff2efe4780000000000000080a05439b689b328b80000000000000000000000000015ebfaffffffffef7ee63af8b94a2ff2efe478000000000000007dca7efae8d872125f000000000029f79a000000000013e325ffffffffef7ee63af8b94a2ff2efe478000000000000006ba38080a35eb0f67e0000000003d95a5000000000000927c0ffffffffef7ee63af8b94a2ff2efe4780000000000000050a10c5ea5f0d09a3000000000073f187b00000000000411aaffffffffef7ee63af8b94a2ff2efe478000000000000001e380cce7f7b5be0fd0000000009b415310000000000011e75ffffffffef7ee63af8b94a2ff2efe47800000000000000033b19b9e0e64ed726000000000aa22cc50000000000001a0affffffffef7ee63af8b94a2ff2efe4780000000000000000017aecf4380680d7000000000aba95000000000000000000
theorem checked5972 : Label.scan 7 raw5972 = true := by decide +kernel
def aux5972 : ℕ := 0x2ee35ab0000000000155876f4c9bb8d6bc00000000278c6c68e3d2ee36000000000009e31b1a38f4bb8d98c000000001147bfed09b6ee36d10000000001cfe1e144ecbb8dcb00000000000f233762adeec374a0000000000009ee28414
def row5972 := decode 7 raw5972 aux5972
theorem quick5972 : rowQuick 5972 6 raw5972 aux5972 = true := by decide +kernel
theorem schedule5972 : ready row5972 = true := (rowQuick_ok quick5972).1
theorem fees5972 : scanFees sums 5972 7 raw5972 aux5972 = true := (rowQuick_ok quick5972).2
theorem rowOK5972 : Valid 5972 row5972 := valid alignment checked5972 schedule5972 fees5972
def raw5973 : ℕ := 0xffffffffef7ee63af8b94a43a73b44e7000000000000007fdbcdf445592185830000000000000000000000000015ebfaffffffffef7ee63af8b94a43a73b44e7000000000000007b685259f49e6e3e3f0000000000561ae7000000000012b7aaffffffffef7ee63af8b94a43a73b44e7000000000000006a93511645d7c7f9c9000000000405ea64000000000008d9a0ffffffffef7ee63af8b94a43a73b44e7000000000000004f358653a0a78ab5b500000000075348d7000000000003f7a0ffffffffef7ee63af8b94a43a73b44e7000000000000001e284f1f0348103db90000000009b416de0000000000011e75ffffffffef7ee63af8b94a43a73b44e700000000000000033b0ea306d85a6020000000000aa22ced0000000000001a0affffffffef7ee63af8b94a43a73b44e70000000000000000017aeaad87ef93a8000000000aba95000000000000000000
theorem checked5973 : Label.scan 7 raw5973 = true := by decide +kernel
def aux5973 : ℕ := 0x2ee35ac000000000044fa45150cbb8d6cc000000002460e63180e6ee3606000000000918398c6039bb8d99800000000101fc72d8602ee36d20000000001b1843d228cbb8dcb40000000000f231ea744aec574b0000000000009ee17fb0
def row5973 := decode 7 raw5973 aux5973
theorem quick5973 : rowQuick 5973 6 raw5973 aux5973 = true := by decide +kernel
theorem schedule5973 : ready row5973 = true := (rowQuick_ok quick5973).1
theorem fees5973 : scanFees sums 5973 7 raw5973 aux5973 = true := (rowQuick_ok quick5973).2
theorem rowOK5973 : Valid 5973 row5973 := valid alignment checked5973 schedule5973 fees5973
def raw5974 : ℕ := 0xffffffffef7ee63af8b94a572fa72a8a000000000000007f19a0051d1c6a40ed0000000000000000000000000015ebfaffffffffef7ee63af8b94a572fa72a8a000000000000007a81a6ea7d502d63dd00000000005cfac6000000000012909affffffffef7ee63af8b94a572fa72a8a000000000000006a2a3cc826a9159116000000000405f55b000000000008d9a0ffffffffef7ee63af8b94a572fa72a8a000000000000004efde2b6de9a66e8c50000000007534e68000000000003f7a0ffffffffef7ee63af8b94a572fa72a8a000000000000001e186b1f423f7008b70000000009b4188b0000000000011e75ffffffffef7ee63af8b94a572fa72a8a00000000000000033b00bf83c65ee799000000000aa22d150000000000001a0affffffffef7ee63af8b94a572fa72a8a0000000000000000017ae866d7d8a679000000000aba95000000000000000000
theorem checked5974 : Label.scan 7 raw5974 = true := by decide +kernel
def aux5974 : ℕ := 0x2ee35ad00000000004e08151b10bb8d6d400000000238e8467a386ee36070000000008e3a119e8e1bb8d99c00000000101facd17a02ee36d30000000001b18177e7b9bb8dcb80000000000f2305ebdb2ec774c0000000000009ee07b4c
def row5974 := decode 7 raw5974 aux5974
theorem quick5974 : rowQuick 5974 6 raw5974 aux5974 = true := by decide +kernel
theorem schedule5974 : ready row5974 = true := (rowQuick_ok quick5974).1
theorem fees5974 : scanFees sums 5974 7 raw5974 aux5974 = true := (rowQuick_ok quick5974).2
theorem rowOK5974 : Valid 5974 row5974 := valid alignment checked5974 schedule5974 fees5974
def raw5975 : ℕ := 0xffffffffef7ee63af8b94a6a8c339560000000000000007e59c8b5269a41480c0000000000000000000000000015ebfaffffffffef7ee63af8b94a6a8c339560000000000000007930927a1dcf32d5be000000000072efed0000000000121b6affffffffef7ee63af8b94a6a8c33956000000000000000698c9dc4f76201ca230000000004150ebc000000000008bf95ffffffffef7ee63af8b94a6a8c339560000000000000004ec678c72ab8606d9a00000000075353f9000000000003f7a0ffffffffef7ee63af8b94a6a8c339560000000000000001e08625cb6b1d2d2f10000000009b41a390000000000011e75ffffffffef7ee63af8b94a6a8c33956000000000000000033af0d0bf10051eef000000000aa22d3d0000000000001a0affffffffef7ee63af8b94a6a8c3395600000000000000000017ae62027c1b94a000000000aba95000000000000000000
theorem checked5975 : Label.scan 7 raw5975 = true := by decide +kernel
def aux5975 : ℕ := 0x2ee35ae00000000006d9cd7a154bb8d6dc000000002200bc1e373eee36090000000008802f078dcfbb8d9a0000000000f81975eae66ee36d40000000001b17eb36330bb8dcbc0000000000f22ed202aeec974d0000000000009edf76e8
def row5975 := decode 7 raw5975 aux5975
theorem quick5975 : rowQuick 5975 6 raw5975 aux5975 = true := by decide +kernel
theorem schedule5975 : ready row5975 = true := (rowQuick_ok quick5975).1
theorem fees5975 : scanFees sums 5975 7 raw5975 aux5975 = true := (rowQuick_ok quick5975).2
theorem rowOK5975 : Valid 5975 row5975 := valid alignment checked5975 schedule5975 fees5975
def raw5976 : ℕ := 0xffffffffef7ee63af8b94a7dbce08569000000000000007d9c4828c9140f8f050000000000000000000000000015ebfaffffffffef7ee63af8b94a7dbce08569000000000000007864eefc332689e7780000000000782a9d0000000000120160ffffffffef7ee63af8b94a7dbce08569000000000000006926496a8ca177fdd1000000000415199a000000000008bf95ffffffffef7ee63af8b94a7dbce08569000000000000004e8f4c6d222c80a78f0000000007535989000000000003f7a0ffffffffef7ee63af8b94a7dbce08569000000000000001df836b8af712c0e730000000009b41be60000000000011e75ffffffffef7ee63af8b94a7dbce0856900000000000000033ade19aa0413fd25000000000aa22d650000000000001a0affffffffef7ee63af8b94a7dbce085690000000000000000017ae3d977aacc1b000000000aba95000000000000000000
theorem checked5976 : Label.scan 7 raw5976 = true := by decide +kernel
def aux5976 : ℕ := 0x2ee35af000000000075a7c5091dbb8d6e40000000021721d04bfa2ee360a00000000085c87412fe8bb8d9a4000000000f817e01f8beee36d50000000001b17beedea8bb8dcc00000000000f22d464c1aecb74e0000000000009ede7284
def row5976 := decode 7 raw5976 aux5976
theorem quick5976 : rowQuick 5976 6 raw5976 aux5976 = true := by decide +kernel
theorem schedule5976 : ready row5976 = true := (rowQuick_ok quick5976).1
theorem fees5976 : scanFees sums 5976 7 raw5976 aux5976 = true := (rowQuick_ok quick5976).2
theorem rowOK5976 : Valid 5976 row5976 := valid alignment checked5976 schedule5976 fees5976
def raw5977 : ℕ := 0xffffffffef7ee63af8b94a90c1adfaa6000000000000007ce11bc20ba92ba7790000000000000000000000000015ebfaffffffffef7ee63af8b94a90c1adfaa60000000000000076686e933c99811de50000000000aeb4d900000000001109faffffffffef7ee63af8b94a90c1adfaa6000000000000006824d5f9d9f7e05d3f000000000442f61a0000000000087175ffffffffef7ee63af8b94a90c1adfaa6000000000000004d2215eac287f7605f000000000767a515000000000003dd95ffffffffef7ee63af8b94a90c1adfaa6000000000000001de7ea1926c00d40280000000009b41d930000000000011e75ffffffffef7ee63af8b94a90c1adfaa600000000000000033ac87e837b41d5c8000000000aa22d8d0000000000001a0affffffffef7ee63af8b94a90c1adfaa60000000000000000017ae192c793deec000000000aba95000000000000000000
theorem checked5977 : Label.scan 7 raw5977 = true := by decide +kernel
def aux5977 : ℕ := 0x2ee35b00000000000d543c2e480bb8d6f8000000001ec3eccc7ecaee36100000000007b0fb331fb2bb8d9b4000000000e638c7f3ca2ee36d6000000000194121c4470bb8dcc40000000000f22bba9582ecd74f0000000000009edd6e20
def row5977 := decode 7 raw5977 aux5977
theorem quick5977 : rowQuick 5977 6 raw5977 aux5977 = true := by decide +kernel
theorem schedule5977 : ready row5977 = true := (rowQuick_ok quick5977).1
theorem fees5977 : scanFees sums 5977 7 raw5977 aux5977 = true := (rowQuick_ok quick5977).2
theorem rowOK5977 : Valid 5977 row5977 := valid alignment checked5977 schedule5977 fees5977
def raw5978 : ℕ := 0xffffffffef7ee63af8b94aa2b33fad7a000000000000007c2841ce82d12ddef20000000000000000000000000015ebfaffffffffef7ee63af8b94aa2b33fad7a0000000000000075958bbd7c8b6ce4460000000000b844b7000000000010e2eaffffffffef7ee63af8b94aa2b33fad7a0000000000000067c301a162bc92303000000000044300ad0000000000087175ffffffffef7ee63af8b94aa2b33fad7a000000000000004cec9a0814e71a6d85000000000767aa84000000000003dd95ffffffffef7ee63af8b94aa2b33fad7a000000000000001dd77eda906df452480000000009b41f400000000000011e75ffffffffef7ee63af8b94aa2b33fad7a00000000000000033a3f8ff7ca9c7ad4000000000aa22db40000000000001a0affffffffef7ee63af8b94aa2b33fad7a0000000000000000017adf5aa792493b000000000aba95000000000000000000
theorem checked5978 : Label.scan 7 raw5978 = true := by decide +kernel
def aux5978 : ℕ := 0x2ee35b10000000000e7f7606e9cbb8d700000000001de7bb0f7d72ee3611000000000779eec3df5cbb8d9b8000000000e6374f71122ee36d70000000001940f87b6e0bb8dcc80000000000f22a2dda7eecf7500000000000009edc703e
def row5978 := decode 7 raw5978 aux5978
theorem quick5978 : rowQuick 5978 6 raw5978 aux5978 = true := by decide +kernel
theorem schedule5978 : ready row5978 = true := (rowQuick_ok quick5978).1
theorem fees5978 : scanFees sums 5978 7 raw5978 aux5978 = true := (rowQuick_ok quick5978).2
theorem rowOK5978 : Valid 5978 row5978 := valid alignment checked5978 schedule5978 fees5978
def raw5979 : ℕ := 0xffffffffef7ee63af8b94ab560da8711000000000000007b817059f7b57180c10000000000000000000000000015f900ffffffffef7ee63af8b94ab560da871100000000000000747d9d17892458b25d0000000000cf71c800000000001087c5ffffffffef7ee63af8b94ab560da871100000000000000672f4b3e5750945eb20000000004528897000000000008576affffffffef7ee63af8b94ab560da8711000000000000004cb76407c92ebaa013000000000767aff4000000000003dd95ffffffffef7ee63af8b94ab560da8711000000000000001dc6f758fd6832c9720000000009b420ee0000000000011e75ffffffffef7ee63af8b94ab560da871100000000000000033993e25c3d68647e000000000aa22ddc0000000000001a0affffffffef7ee63af8b94ab560da87110000000000000000017add13f77b5c0c000000000aba95000000000000000000
theorem checked5979 : Label.scan 7 raw5979 = true := by decide +kernel
def aux5979 : ℕ := 0x2ee35b200000000011a3e7c2046bb8d70c000000001cc28a57eb9aee3613000000000730a295fae6bb8d9bc000000000dcc2da8b566ee36d80000000001940cf32950bb8dccc0000000000f228a11f7eed17510000000000009edb6bda
def row5979 := decode 7 raw5979 aux5979
theorem quick5979 : rowQuick 5979 6 raw5979 aux5979 = true := by decide +kernel
theorem schedule5979 : ready row5979 = true := (rowQuick_ok quick5979).1
theorem fees5979 : scanFees sums 5979 7 raw5979 aux5979 = true := (rowQuick_ok quick5979).2
theorem rowOK5979 : Valid 5979 row5979 := valid alignment checked5979 schedule5979 fees5979
def raw5980 : ℕ := 0xffffffffef7ee63af8b94ac7e295e5dc000000000000007accd642831bf1b7020000000000000000000000000015f900ffffffffef7ee63af8b94ac7e295e5dc0000000000000073c24ca417596cd6df0000000000d65b0e0000000000106dbaffffffffef7ee63af8b94ac7e295e5dc0000000000000066cf8c107cf6202d720000000004529311000000000008576affffffffef7ee63af8b94ac7e295e5dc000000000000004c8278bada988a4387000000000767b564000000000003dd95ffffffffef7ee63af8b94ac7e295e5dc000000000000001db652cb68ca34076c0000000009b4229b0000000000011e75ffffffffef7ee63af8b94ac7e295e5dc000000000000000338e35298f59cd765000000000aa22e040000000000001a0affffffffef7ee63af8b94ac7e295e5dc0000000000000000017adacd47646edd000000000aba95000000000000000000
theorem checked5980 : Label.scan 7 raw5980 = true := by decide +kernel
def aux5980 : ℕ := 0x2ee35b30000000001291954dff5bb8d710000000001c2f83b9c2f2ee361400000000070be0ee70bcbb8d9c0000000000dcc171aca12ee36d90000000001940a5debf8bb8dcd00000000000f2271568e6ed37520000000000009eda6776
def row5980 := decode 7 raw5980 aux5980
theorem quick5980 : rowQuick 5980 6 raw5980 aux5980 = true := by decide +kernel
theorem schedule5980 : ready row5980 = true := (rowQuick_ok quick5980).1
theorem fees5980 : scanFees sums 5980 7 raw5980 aux5980 = true := (rowQuick_ok quick5980).2
theorem rowOK5980 : Valid 5980 row5980 := valid alignment checked5980 schedule5980 fees5980
def raw5981 : ℕ := 0xffffffffef7ee63af8b94ada3871c9da000000000000007a1a8b5c8eeaac69bd0000000000000000000000000015f900ffffffffef7ee63af8b94ada3871c9da000000000000007205f6dede5f027e8d0000000001130f4400000000000f96e2ffffffffef7ee63af8b94ada3871c9da0000000000000065d95188ecc7a11400000000000481bbe8000000000008094affffffffef7ee63af8b94ada3871c9da000000000000004b13993695dbd393dd00000000077c1c1c000000000003c38affffffffef7ee63af8b94ada3871c9da000000000000001da5962bdbd256affa0000000009b424480000000000011e75ffffffffef7ee63af8b94ada3871c9da0000000000000003382cac8587ed4f19000000000aa22e2c0000000000001a0affffffffef7ee63af8b94ada3871c9da0000000000000000017ad886974d81ae000000000aba95000000000000000000
theorem checked5981 : Label.scan 7 raw5981 = true := by decide +kernel
def aux5981 : ℕ := 0x2ee35b40000000001b6f1eaf47ebb8d7280000000019ecb748d562ee361a00000000067b2dd23558bb8d9d0000000000cb938862b02ee36da000000000177970d41e7bb8dcd40000000000f22589b24eed57530000000000009ed96312
def row5981 := decode 7 raw5981 aux5981
theorem quick5981 : rowQuick 5981 6 raw5981 aux5981 = true := by decide +kernel
theorem schedule5981 : ready row5981 = true := (rowQuick_ok quick5981).1
theorem fees5981 : scanFees sums 5981 7 raw5981 aux5981 = true := (rowQuick_ok quick5981).2
theorem rowOK5981 : Valid 5981 row5981 := valid alignment checked5981 schedule5981 fees5981
def raw5982 : ℕ := 0xffffffffef7ee63af8b94aec626e330c00000000000000796a8b8633c06f5fca0000000000000000000000000015f900ffffffffef7ee63af8b94aec626e330c0000000000000071543eeacff441223f00000000011af96600000000000f7cd8ffffffffef7ee63af8b94aec626e330c00000000000000657deb7e16734789f0000000000481c615000000000008094affffffffef7ee63af8b94aec626e330c000000000000004ae068d08c3c36a63a00000000077c216a000000000003c38affffffffef7ee63af8b94aec626e330c000000000000001d94c202c3d189cca60000000009b425f50000000000011e75ffffffffef7ee63af8b94aec626e330c000000000000000337700d40d57de7a3000000000aa22e540000000000001a0affffffffef7ee63af8b94aec626e330c0000000000000000017ad63fe736947f000000000aba95000000000000000000
theorem checked5982 : Label.scan 7 raw5982 = true := by decide +kernel
def aux5982 : ℕ := 0x2ee35b50000000001cac55a17fcbb8d730000000001958a9c12616ee361b0000000006562a704985bb8d9d4000000000cb923b668c2ee36db00000000017794a6fd9abb8dcd80000000000f223fdfbbaed77540000000000009ed85eae
def row5982 := decode 7 raw5982 aux5982
theorem quick5982 : rowQuick 5982 6 raw5982 aux5982 = true := by decide +kernel
theorem schedule5982 : ready row5982 = true := (rowQuick_ok quick5982).1
theorem fees5982 : scanFees sums 5982 7 raw5982 aux5982 = true := (rowQuick_ok quick5982).2
theorem rowOK5982 : Valid 5982 row5982 := valid alignment checked5982 schedule5982 fees5982
def raw5983 : ℕ := 0xffffffffef7ee63af8b94afe608b21710000000000000078bcd43b04130208030000000000000000000000000015f900ffffffffef7ee63af8b94afe608b21710000000000000070558fe93746eb17ca0000000001354ec100000000000f2835ffffffffef7ee63af8b94afe608b21710000000000000064f26192481e0c735a000000000491bc7f000000000007ef40ffffffffef7ee63af8b94afe608b2171000000000000004aad886df9a53ad56400000000077c26b9000000000003c38affffffffef7ee63af8b94afe608b2171000000000000001d83d988717c39c9e40000000009b427a30000000000011e75ffffffffef7ee63af8b94afe608b2171000000000000000336ad34208b09e515000000000aa22e7c0000000000001a0affffffffef7ee63af8b94afe608b21710000000000000000017ad3f9371fa750000000000aba95000000000000000000
theorem checked5983 : Label.scan 7 raw5983 = true := by decide +kernel
def aux5983 : ℕ := 0x2ee35b600000000020f077210c3bb8d73c0000000018466fa896daee361e0000000006119bea25b6bb8d9d8000000000c291b67433eee36dc0000000001779240b94dbb8dcdc0000000000f2227140b6ed97550000000000009ed75a4a
def row5983 := decode 7 raw5983 aux5983
theorem quick5983 : rowQuick 5983 6 raw5983 aux5983 = true := by decide +kernel
theorem schedule5983 : ready row5983 = true := (rowQuick_ok quick5983).1
theorem fees5983 : scanFees sums 5983 7 raw5983 aux5983 = true := (rowQuick_ok quick5983).2
theorem rowOK5983 : Valid 5983 row5983 := valid alignment checked5983 schedule5983 fees5983
def raw5984 : ℕ := 0xffffffffef7ee63af8b94b1032c895090000000000000078116360a7ec0c900b0000000000000000000000000015f900ffffffffef7ee63af8b94b1032c89509000000000000006faa999e213a28799900000000013daed200000000000f0e2affffffffef7ee63af8b94b1032c895090000000000000064999feaa73845fefa000000000491c692000000000007ef40ffffffffef7ee63af8b94b1032c89509000000000000004a7afcdef7e6cd7c1a00000000077c2c07000000000003c38affffffffef7ee63af8b94b1032c89509000000000000001d72dda7f88dcc3cda0000000009b429500000000000011e75ffffffffef7ee63af8b94b1032c89509000000000000000335e46d28249fc751000000000aa22ea40000000000001a0affffffffef7ee63af8b94b1032c895090000000000000000017ad1b28708ba21000000000aba95000000000000000000
theorem checked5984 : Label.scan 7 raw5984 = true := by decide +kernel
def aux5984 : ℕ := 0x2ee35b7000000000225611205e3bb8d7440000000017b38be63582ee361f0000000005ece2f98d60bb8d9dc000000000c290782c832ee36dd0000000001778fda7500bb8dce00000000000f220e58a1eedb7560000000000009ed655e6
def row5984 := decode 7 raw5984 aux5984
theorem quick5984 : rowQuick 5984 6 raw5984 aux5984 = true := by decide +kernel
theorem schedule5984 : ready row5984 = true := (rowQuick_ok quick5984).1
theorem fees5984 : scanFees sums 5984 7 raw5984 aux5984 = true := (rowQuick_ok quick5984).2
theorem rowOK5984 : Valid 5984 row5984 := valid alignment checked5984 schedule5984 fees5984
def raw5985 : ℕ := 0xffffffffef7ee63af8b94b18f53d8ba00000000000000077680ea996360cc3df0000000000000000000000000015f900ffffffffef7ee63af8b94b18f53d8ba0000000000000006e6e7bacf8f633a9ff00000000016b294f00000000000e8572ffffffffef7ee63af8b94b18f53d8ba00000000000000063e1370b84e659e89e0000000004b1f9b6000000000007bb2affffffffef7ee63af8b94b18f53d8ba000000000000000490a1eb1afe8708568000000000790aca0000000000003a980ffffffffef7ee63af8b94b18f53d8ba0000000000000001d61cf4aa714ed39820000000009b42a920000000000011e75ffffffffef7ee63af8b94b18f53d8ba000000000000000033515a500749ddbb1000000000aa22ec20000000000001a0affffffffef7ee63af8b94b18f53d8ba00000000000000000017acffd82f7883d000000000aba95000000000000000000
theorem checked5985 : Label.scan 7 raw5985 = true := by decide +kernel
def aux5985 : ℕ := 0x2ee35b80000000002a4838a19b5bb8d75800000000163faec5e2faee362300000000058febb178bebb8d9ec000000000bad7d6c5966ee36de00000000015c163333dabb8dce40000000000f21fbc8012edd7570000000000009ed5929b
def row5985 := decode 7 raw5985 aux5985
theorem quick5985 : rowQuick 5985 6 raw5985 aux5985 = true := by decide +kernel
theorem schedule5985 : ready row5985 = true := (rowQuick_ok quick5985).1
theorem fees5985 : scanFees sums 5985 7 raw5985 aux5985 = true := (rowQuick_ok quick5985).2
theorem rowOK5985 : Valid 5985 row5985 := valid alignment checked5985 schedule5985 fees5985
def raw5986 : ℕ := 0xffffffffef7ee63af8b94b2a7537f8f90000000000000076cf1cea10584373f200000000000000000000000000160605ffffffffef7ee63af8b94b2a7537f8f9000000000000006d8eae30bc4d2bb1fd00000000018436c800000000000e3dd5ffffffffef7ee63af8b94b2a7537f8f900000000000000635c83f2741562aaee0000000004c24300000000000007a120ffffffffef7ee63af8b94b2a7537f8f90000000000000048d95396e5f1889c2d000000000790b1cd000000000003a980ffffffffef7ee63af8b94b2a7537f8f9000000000000001d50b2a192dea227b90000000009b42c3f0000000000011e75ffffffffef7ee63af8b94b2a7537f8f900000000000000033440cd226760378d000000000aa22eea0000000000001a0affffffffef7ee63af8b94b2a7537f8f90000000000000000017acdb6d2e09b0e000000000aba95000000000000000000
theorem checked5986 : Label.scan 7 raw5986 = true := by decide +kernel
def aux5986 : ℕ := 0x2ee35b90000000002f344c3a160bb8d76400000000157063a0c39aee362600000000055c18e830e6bb8d9f0000000000b223a540b22ee36df00000000015c13f98a3abb8dce80000000000f21e30c97eedf7580000000000009ed48e37
def row5986 := decode 7 raw5986 aux5986
theorem quick5986 : rowQuick 5986 6 raw5986 aux5986 = true := by decide +kernel
theorem schedule5986 : ready row5986 = true := (rowQuick_ok quick5986).1
theorem fees5986 : scanFees sums 5986 7 raw5986 aux5986 = true := (rowQuick_ok quick5986).2
theorem rowOK5986 : Valid 5986 row5986 := valid alignment checked5986 schedule5986 fees5986
def raw5987 : ℕ := 0xffffffffef7ee63af8b94b3bc952eb8500000000000000762a2f13c91f24110900000000000000000000000000160605ffffffffef7ee63af8b94b3bc952eb85000000000000006ca9fcc1f6459750f50000000001a0798900000000000defb5ffffffffef7ee63af8b94b3bc952eb850000000000000062d7cc8c92ebd880960000000004d2a7e80000000000078715ffffffffef7ee63af8b94b3bc952eb850000000000000048a8e22d7f4208972f000000000790b6fa000000000003a980ffffffffef7ee63af8b94b3bc952eb85000000000000001d3f8972da359ff1a30000000009b42dec0000000000011e75ffffffffef7ee63af8b94b3bc952eb8500000000000000033366010d963b32b5000000000aa22f120000000000001a0affffffffef7ee63af8b94b3bc952eb850000000000000000017acb7022c9addf000000000aba95000000000000000000
theorem checked5987 : Label.scan 7 raw5987 = true := by decide +kernel
def aux5987 : ℕ := 0x2ee35ba00000000034a0637f034bb8d77000000000147b786d9362ee362800000000051ede1b64d8bb8d9f4000000000a99d8d74f7eee36e000000000015c11bfe09abb8dcec0000000000f21ca512e6ee17590000000000009ed389d3
def row5987 := decode 7 raw5987 aux5987
theorem quick5987 : rowQuick 5987 6 raw5987 aux5987 = true := by decide +kernel
theorem schedule5987 : ready row5987 = true := (rowQuick_ok quick5987).1
theorem fees5987 : scanFees sums 5987 7 raw5987 aux5987 = true := (rowQuick_ok quick5987).2
theorem rowOK5987 : Valid 5987 row5987 := valid alignment checked5987 schedule5987 fees5987
def raw5988 : ℕ := 0xffffffffef7ee63af8b94b4cf18e63450000000000000075877a99751059716200000000000000000000000000160605ffffffffef7ee63af8b94b4cf18e6345000000000000006c0dc4a7b80e3be0490000000001aa269200000000000dd5aaffffffffef7ee63af8b94b4cf18e6345000000000000006285e2146614ed2bb90000000004d2b1920000000000078715ffffffffef7ee63af8b94b4cf18e6345000000000000004878cbf938848a5d57000000000790bc27000000000003a980ffffffffef7ee63af8b94b4cf18e6345000000000000001d2e558c34179c56cc0000000009b42f9a0000000000011e75ffffffffef7ee63af8b94b4cf18e6345000000000000000332852f2603f31230000000000aa22f3a0000000000001a0affffffffef7ee63af8b94b4cf18e63450000000000000000017ac92972b2c0b0000000000aba95000000000000000000
theorem checked5988 : Label.scan 7 raw5988 = true := by decide +kernel
def aux5988 : ℕ := 0x2ee35bb0000000003686cd1c57abb8d7780000000013eb72f2e702ee36290000000004fadcbcb9c0bb8d9f8000000000a99c77dc9beee36e100000000015c0f86d9bdbb8dcf00000000000f21b1857e2ee375a0000000000009ed2856f
def row5988 := decode 7 raw5988 aux5988
theorem quick5988 : rowQuick 5988 6 raw5988 aux5988 = true := by decide +kernel
theorem schedule5988 : ready row5988 = true := (rowQuick_ok quick5988).1
theorem fees5988 : scanFees sums 5988 7 raw5988 aux5988 = true := (rowQuick_ok quick5988).2
theorem rowOK5988 : Valid 5988 row5988 := valid alignment checked5988 schedule5988 fees5988
def raw5989 : ℕ := 0xffffffffef7ee63af8b94b5d0c7356340000000000000074e6fcbd4f80a1064000000000000000000000000000160605ffffffffef7ee63af8b94b5d0c735634000000000000006afe32b10e8cbc9fa20000000001d6d50a00000000000d607affffffffef7ee63af8b94b5d0c7356340000000000000061c5becb264b0f99840000000004f3c48d0000000000075300ffffffffef7ee63af8b94b5d0c735634000000000000004706029070fcd042110000000007a5593e0000000000038f75ffffffffef7ee63af8b94b5d0c735634000000000000001d1d18b265b325bf8e0000000009b431470000000000011e75ffffffffef7ee63af8b94b5d0c7356340000000000000003319e744692b19570000000000aa22f610000000000001a0affffffffef7ee63af8b94b5d0c7356340000000000000000017ac6f154ee07dd000000000aba95000000000000000000
theorem checked5989 : Label.scan 7 raw5989 = true := by decide +kernel
def aux5989 : ℕ := 0x2ee35bc0000000003f9c7d1479cbb8d78c0000000012d79105cb72ee362e0000000004b5e44172dcbb8da08000000000a2378c18f1eee36e20000000001418f5b7e40bb8dcf40000000000f2198b9ce2ee375b0000000000009ed1878e
def row5989 := decode 7 raw5989 aux5989
theorem quick5989 : rowQuick 5989 6 raw5989 aux5989 = true := by decide +kernel
theorem schedule5989 : ready row5989 = true := (rowQuick_ok quick5989).1
theorem fees5989 : scanFees sums 5989 7 raw5989 aux5989 = true := (rowQuick_ok quick5989).2
theorem rowOK5989 : Valid 5989 row5989 := valid alignment checked5989 schedule5989 fees5989
def raw5990 : ℕ := 0xffffffffef7ee63af8b94b6ddd7c47df000000000000007448b1f03d91c255f000000000000000000000000000160605ffffffffef7ee63af8b94b6ddd7c47df000000000000006a259e32f7799e6e100000000001f5dc2000000000000d125affffffffef7ee63af8b94b6ddd7c47df0000000000000061376ac15a5c1db83e0000000005047c4900000000000738f5ffffffffef7ee63af8b94b6ddd7c47df0000000000000046d7aeb1866af7a6a00000000007a55e490000000000038f75ffffffffef7ee63af8b94b6ddd7c47df000000000000001d0bd4be1e0f03616a0000000009b432f40000000000011e75ffffffffef7ee63af8b94b6ddd7c47df000000000000000330b0a0ef2b383156000000000aa22f890000000000001a0affffffffef7ee63af8b94b6ddd7c47df0000000000000000017ac4aaa4d71aae000000000aba95000000000000000000
theorem checked5990 : Label.scan 7 raw5990 = true := by decide +kernel
def aux5990 : ℕ := 0x2ee35bd000000000463240b1a58bb8d7980000000011e1bb54f132ee36310000000004786ed53c4cbb8da0c0000000009a02ba30002ee36e30000000001418d4d5ec0bb8dcf80000000000f217ffe64aee375c0000000000009ed0832a
def row5990 := decode 7 raw5990 aux5990
theorem quick5990 : rowQuick 5990 6 raw5990 aux5990 = true := by decide +kernel
theorem schedule5990 : ready row5990 = true := (rowQuick_ok quick5990).1
theorem fees5990 : scanFees sums 5990 7 raw5990 aux5990 = true := (rowQuick_ok quick5990).2
theorem rowOK5990 : Valid 5990 row5990 := valid alignment checked5990 schedule5990 fees5990
def raw5991 : ℕ := 0xffffffffef7ee63af8b94b7e82a5bebe0000000000000073ac9731b82b57f5bb00000000000000000000000000160605ffffffffef7ee63af8b94b7e82a5bebe0000000000000069a42dbeb7c081165d0000000001fb2c3400000000000d0555ffffffffef7ee63af8b94b7e82a5bebe0000000000000060ea70dc26260aaf6600000000050485a100000000000738f5ffffffffef7ee63af8b94b7e82a5bebe0000000000000046a9b943596d6ba3ce0000000007a563540000000000038f75ffffffffef7ee63af8b94b7e82a5bebe000000000000001cfa8bde547fad5b920000000009b434a10000000000011e75ffffffffef7ee63af8b94b7e82a5bebe00000000000000032fbcd9a6da6d46c0000000000aa22fb10000000000001a0affffffffef7ee63af8b94b7e82a5bebe0000000000000000017ac263f4c02d7e000000000aba95000000000000000000
theorem checked5991 : Label.scan 7 raw5991 = true := by decide +kernel
def aux5991 : ℕ := 0x2ee35be0000000004757aa098f0bb8d7a00000000011d5ea8263c2ee3632000000000466d5795938bb8da100000000009a01be30482ee36e40000000001418b3f3f40bb8dcfc0000000000f216742fb2ee375d0000000000009ecf7ec6
def row5991 := decode 7 raw5991 aux5991
theorem quick5991 : rowQuick 5991 6 raw5991 aux5991 = true := by decide +kernel
theorem schedule5991 : ready row5991 = true := (rowQuick_ok quick5991).1
theorem fees5991 : scanFees sums 5991 7 raw5991 aux5991 = true := (rowQuick_ok quick5991).2
theorem rowOK5991 : Valid 5991 row5991 := valid alignment checked5991 schedule5991 fees5991
def raw5992 : ℕ := 0xffffffffef7ee63af8b94b8efbefbad0000000000000007312a60715d1fc4e4300000000000000000000000000160605ffffffffef7ee63af8b94b8efbefbad00000000000000068d2ab628b650d901a00000000021b56c000000000000cb735ffffffffef7ee63af8b94b8efbefbad000000000000000605a9e9010ba72a85800000000051558dd0000000000071eeaffffffffef7ee63af8b94b8efbefbad000000000000000467c26d8d41e2a80d40000000007a568600000000000038f75ffffffffef7ee63af8b94b8efbefbad0000000000000001ce94050d95ace91b80000000009b4364f0000000000011e75ffffffffef7ee63af8b94b8efbefbad000000000000000032ec1ef6b637da919000000000aa22fd90000000000001a0affffffffef7ee63af8b94b8efbefbad00000000000000000017ac01d44a9404f000000000aba95000000000000000000
theorem checked5992 : Label.scan 7 raw5992 = true := by decide +kernel
def aux5992 : ℕ := 0x2ee35bf0000000004e705d93f00bb8d7b000000000139c1764fc02ee3634000000000429d6c435a0bb8da1400000000091fd30a43e2ee36e500000000014189311fc0bb8dd000000000000f214e774b2ee375e0000000000009ece7a62
def row5992 := decode 7 raw5992 aux5992
theorem quick5992 : rowQuick 5992 6 raw5992 aux5992 = true := by decide +kernel
theorem schedule5992 : ready row5992 = true := (rowQuick_ok quick5992).1
theorem fees5992 : scanFees sums 5992 7 raw5992 aux5992 = true := (rowQuick_ok quick5992).2
theorem rowOK5992 : Valid 5992 row5992 := valid alignment checked5992 schedule5992 fees5992
def raw5993 : ℕ := 0xffffffffef7ee63af8b94b9f495a3c150000000000000072873c2ef38b9ab0e00000000000000000000000000016130affffffffef7ee63af8b94b9f495a3c150000000000000067e462056f27bd0a67000000000247ba5600000000000c4f0affffffffef7ee63af8b94b9f495a3c15000000000000005f787175bb1571b228000000000537491e000000000006ead5ffffffffef7ee63af8b94b9f495a3c15000000000000004506e5d4e3f05319ba0000000007ba20a0000000000003756affffffffef7ee63af8b94b9f495a3c15000000000000001cd7f367c4677a36940000000009b437fc0000000000011e75ffffffffef7ee63af8b94b9f495a3c1500000000000000032dc269080b9a4f31000000000aa230010000000000001a0affffffffef7ee63af8b94b9f495a3c150000000000000000017abdd694925320000000000aba95000000000000000000
theorem checked5993 : Label.scan 7 raw5993 = true := by decide +kernel
def aux5993 : ℕ := 0x2ee35c00000000005911debf600bb8d7c000000000164477afd802ee36390000000003f4fe51abdabb8da240000000008af5fb47d5aee36e600000000012805ba50c3bb8dd040000000000f2135bbe1aee375f0000000000009ecd75fe
def row5993 := decode 7 raw5993 aux5993
theorem quick5993 : rowQuick 5993 6 raw5993 aux5993 = true := by decide +kernel
theorem schedule5993 : ready row5993 = true := (rowQuick_ok quick5993).1
theorem fees5993 : scanFees sums 5993 7 raw5993 aux5993 = true := (rowQuick_ok quick5993).2
theorem rowOK5993 : Valid 5993 row5993 := valid alignment checked5993 schedule5993 fees5993
def raw5994 : ℕ := 0xffffffffef7ee63af8b94baf6ae5428e0000000000000071f15dcec33c153adc0000000000000000000000000016130affffffffef7ee63af8b94baf6ae5428e000000000000006716f2e081bc0a68fa00000000026a2c2300000000000c00eaffffffffef7ee63af8b94baf6ae5428e000000000000005edc4956bd9f3e0e070000000005486f43000000000006d0caffffffffef7ee63af8b94baf6ae5428e0000000000000044db12424955010cdf0000000007ba2589000000000003756affffffffef7ee63af8b94baf6ae5428e000000000000001cc6a75c75548712830000000009b439a90000000000011e75ffffffffef7ee63af8b94baf6ae5428e00000000000000032cbaaef459ee6d36000000000aa230290000000000001a0affffffffef7ee63af8b94baf6ae5428e0000000000000000017abb8fe47b65f1000000000aba95000000000000000000
theorem checked5994 : Label.scan 7 raw5994 = true := by decide +kernel
def aux5994 : ℕ := 0x2ee35c10000000006145f6f7e98bb8d7d00000000018517dbdfa62ee363c0000000003b855ff9900bb8da2800000000083479413c42ee36e700000000012803d600a8bb8dd080000000000f211d00782ee37600000000000009ecc719a
def row5994 := decode 7 raw5994 aux5994
theorem quick5994 : rowQuick 5994 6 raw5994 aux5994 = true := by decide +kernel
theorem schedule5994 : ready row5994 = true := (rowQuick_ok quick5994).1
theorem fees5994 : scanFees sums 5994 7 raw5994 aux5994 = true := (rowQuick_ok quick5994).2
theorem rowOK5994 : Valid 5994 row5994 := valid alignment checked5994 schedule5994 fees5994
def raw5995 : ℕ := 0xffffffffef7ee63af8b94bbf6090ce3a00000000000000715c6cb7a79c598eb00000000000000000000000000016130affffffffef7ee63af8b94bbf6090ce3a00000000000000668ef11a1404fbed9c000000000275e7f400000000000be6e0ffffffffef7ee63af8b94bbf6090ce3a000000000000005e95adebddd45d372e000000000548782c000000000006d0caffffffffef7ee63af8b94bbf6090ce3a0000000000000044afa2f245eb733beb0000000007ba2a72000000000003756affffffffef7ee63af8b94bbf6090ce3a000000000000001cb55f35d8541921ab0000000009b43b560000000000011e75ffffffffef7ee63af8b94bbf6090ce3a00000000000000032bae35e22ab7814d000000000aa230510000000000001a0affffffffef7ee63af8b94bbf6090ce3a0000000000000000017ab949346478c2000000000aba95000000000000000000
theorem checked5995 : Label.scan 7 raw5995 = true := by decide +kernel
def aux5995 : ℕ := 0x2ee35c2000000000641eeaf7f82bb8d7d8000000001907babdfe0aee363d000000000396c9e54d34bb8da2c0000000008346bd3bc42ee36e800000000012801f1b08dbb8dd0c0000000000f2104450eeee37610000000000009ecb6d36
def row5995 := decode 7 raw5995 aux5995
theorem quick5995 : rowQuick 5995 6 raw5995 aux5995 = true := by decide +kernel
theorem schedule5995 : ready row5995 = true := (rowQuick_ok quick5995).1
theorem fees5995 : scanFees sums 5995 7 raw5995 aux5995 = true := (rowQuick_ok quick5995).2
theorem rowOK5995 : Valid 5995 row5995 := valid alignment checked5995 schedule5995 fees5995
def raw5996 : ℕ := 0xffffffffef7ee63af8b94bcf2a5cdf1a0000000000000070c912abcb418df8ad0000000000000000000000000016130affffffffef7ee63af8b94bcf2a5cdf1a0000000000000065a749fef06a6e81a00000000002a5c43500000000000b7eb5ffffffffef7ee63af8b94bcf2a5cdf1a000000000000005d9850239192f3bee700000000056b0e570000000000069cb5ffffffffef7ee63af8b94bcf2a5cdf1a000000000000004336cad2f02e3a17590000000007cefdfc0000000000035b60ffffffffef7ee63af8b94bcf2a5cdf1a000000000000001ca41b73c0851c77430000000009b43d040000000000011e75ffffffffef7ee63af8b94bcf2a5cdf1a00000000000000032a9996c09a886d17000000000aa230790000000000001a0affffffffef7ee63af8b94bcf2a5cdf1a0000000000000000017ab702844d8b93000000000aba95000000000000000000
theorem checked5996 : Label.scan 7 raw5996 = true := by decide +kernel
def aux5996 : ℕ := 0x2ee35c30000000007009822b267bb8d7f0000000001c02608ac99eee3642000000000361d4fe8100bb8da3c0000000007c7f9f676ceee36e900000000010f7d91af16bb8dd100000000000f20eb795eaee37620000000000009eca68d2
def row5996 := decode 7 raw5996 aux5996
theorem quick5996 : rowQuick 5996 6 raw5996 aux5996 = true := by decide +kernel
theorem schedule5996 : ready row5996 = true := (rowQuick_ok quick5996).1
theorem fees5996 : scanFees sums 5996 7 raw5996 aux5996 = true := (rowQuick_ok quick5996).2
theorem rowOK5996 : Valid 5996 row5996 := valid alignment checked5996 schedule5996 fees5996
def raw5997 : ℕ := 0xffffffffef7ee63af8b94bdec849752d000000000000007037d117db9437652a0000000000000000000000000016130affffffffef7ee63af8b94bdec849752d0000000000000064e4485476a4ab13e40000000002cad04b00000000000b3095ffffffffef7ee63af8b94bdec849752d000000000000005cf097ac8e0397c3e400000000057c874500000000000682aaffffffffef7ee63af8b94bdec849752d00000000000000430d1545fe73e13efe0000000007cf02c30000000000035b60ffffffffef7ee63af8b94bdec849752d000000000000001c92dd519a01b4b90d0000000009b43eb10000000000011e75ffffffffef7ee63af8b94bdec849752d000000000000000329805b3b531ebac5000000000aa230a10000000000001a0affffffffef7ee63af8b94bdec849752d0000000000000000017ab4bbd4369e64000000000aba95000000000000000000
theorem checked5997 : Label.scan 7 raw5997 = true := by decide +kernel
def aux5997 : ℕ := 0x2ee35c40000000007991d605a12bb8d800000000001e647581684aee3645000000000326db6c7a60bb8da40000000000752af21e46eee36ea00000000010f7bd572dfbb8dd140000000000f20d2bdf52ee37630000000000009ec9646e
def row5997 := decode 7 raw5997 aux5997
theorem quick5997 : rowQuick 5997 6 raw5997 aux5997 = true := by decide +kernel
theorem schedule5997 : ready row5997 = true := (rowQuick_ok quick5997).1
theorem fees5997 : scanFees sums 5997 7 raw5997 aux5997 = true := (rowQuick_ok quick5997).2
theorem rowOK5997 : Valid 5997 row5997 := valid alignment checked5997 schedule5997 fees5997
def raw5998 : ℕ := 0xffffffffef7ee63af8b94bee3a569074000000000000006fa8a628b268ceed8a0000000000000000000000000016130affffffffef7ee63af8b94bee3a569074000000000000006485d29b5e6494e3360000000002cadd4800000000000b3095ffffffffef7ee63af8b94bee3a569074000000000000005cae944cf8a219407700000000057c8fd900000000000682aaffffffffef7ee63af8b94bee3a5690740000000000000042e3c4658e04a08b5d0000000007cf078a0000000000035b60ffffffffef7ee63af8b94bee3a569074000000000000001c81a7e09ad5808ac50000000009b4405e0000000000011e75ffffffffef7ee63af8b94bee3a5690740000000000000003285f0739bac9f372000000000aa230c90000000000001a0affffffffef7ee63af8b94bee3a5690740000000000000000017ab275241fb134000000000aba95000000000000000000
theorem checked5998 : Label.scan 7 raw5998 = true := by decide +kernel
def aux5998 : ℕ := 0x2ee35c500000000079940b82c7abb8d804000000001e6502e0b1eaee3646000000000326d643ba07bb8da44000000000752a325902eee36eb00000000010f7a1936a7bb8dd180000000000f20ba028beee37640000000000009ec8600a
def row5998 := decode 7 raw5998 aux5998
theorem quick5998 : rowQuick 5998 6 raw5998 aux5998 = true := by decide +kernel
theorem schedule5998 : ready row5998 = true := (rowQuick_ok quick5998).1
theorem fees5998 : scanFees sums 5998 7 raw5998 aux5998 = true := (rowQuick_ok quick5998).2
theorem rowOK5998 : Valid 5998 row5998 := valid alignment checked5998 schedule5998 fees5998
def raw5999 : ℕ := 0xffffffffef7ee63af8b94bfd808430ed000000000000006f1b8c59f9fa60d3410000000000000000000000000016130affffffffef7ee63af8b94bfd808430ed0000000000000063c80871fd7bddc27f0000000002f0e2fa00000000000ae275ffffffffef7ee63af8b94bfd808430ed000000000000005c04162a0dc2470e1700000000058e244100000000000668a0ffffffffef7ee63af8b94bfd808430ed0000000000000042bada0673eb35ae8a0000000007cf0c510000000000035b60ffffffffef7ee63af8b94bfd808430ed000000000000001c707c6b176c1429b00000000009b4420b0000000000011e75ffffffffef7ee63af8b94bfd808430ed00000000000000032737d9124ee4119d000000000aa230f10000000000001a0affffffffef7ee63af8b94bfd808430ed0000000000000000017ab02e7408c406000000000aba95000000000000000000
theorem checked5999 : Label.scan 7 raw5999 = true := by decide +kernel
def aux5999 : ℕ := 0x2ee35c600000000083a28603ee1bb8d8140000000020e8a180fb86ee36490000000002ece17377c5bb8da480000000006e09432d402ee36ec00000000010f785cfa70bb8dd1c0000000000f20a147226ee37650000000000009ec75ba6
def row5999 := decode 7 raw5999 aux5999
theorem quick5999 : rowQuick 5999 6 raw5999 aux5999 = true := by decide +kernel
theorem schedule5999 : ready row5999 = true := (rowQuick_ok quick5999).1
theorem fees5999 : scanFees sums 5999 7 raw5999 aux5999 = true := (rowQuick_ok quick5999).2
theorem rowOK5999 : Valid 5999 row5999 := valid alignment checked5999 schedule5999 fees5999
#print axioms rowOK5950
#print axioms rowOK5999
end ContactsV3.Hats.Fast

end
