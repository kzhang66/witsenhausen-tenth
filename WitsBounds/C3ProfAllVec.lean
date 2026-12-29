module

public import WitsBounds.BatchProfAuth0
public import WitsBounds.BatchProfAuth1
public import WitsBounds.BatchProfAuth2
public import WitsBounds.BatchProfAuth3
public import WitsBounds.BatchProfAuth4
public import WitsBounds.BatchProfAuth5
public import WitsBounds.BatchProfAuth6

@[expose] public section

/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem encoded : Range (Represent views Fast.checkedRows) 0 6001 := (merge (merge (merge (merge (merge correct0 (merge correct100 correct200)) (merge (merge correct300 correct400) (merge correct500 correct600))) (merge (merge (merge correct700 correct800) (merge correct900 correct1000)) (merge (merge correct1100 correct1200) (merge correct1300 correct1400)))) (merge (merge (merge correct1500 (merge correct1600 correct1700)) (merge (merge correct1800 correct1900) (merge correct2000 correct2100))) (merge (merge (merge correct2200 correct2300) (merge correct2400 correct2500)) (merge (merge correct2600 correct2700) (merge correct2800 correct2900))))) (merge (merge (merge (merge correct3000 (merge correct3100 correct3200)) (merge (merge correct3300 correct3400) (merge correct3500 correct3600))) (merge (merge (merge correct3700 correct3800) (merge correct3900 correct4000)) (merge (merge correct4100 correct4200) (merge correct4300 correct4400)))) (merge (merge (merge (merge correct4500 correct4600) (merge correct4700 correct4800)) (merge (merge correct4900 correct5000) (merge correct5100 correct5200))) (merge (merge (merge correct5300 correct5400) (merge correct5500 correct5600)) (merge (merge correct5700 correct5800) (merge correct5900 correct6000))))))
#print axioms encoded
end
end ContactsV3.Hats.Check
