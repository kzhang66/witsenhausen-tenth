module

public import WitsBounds.C3AreaFrontData
public import WitsBounds.C3AreaBatch2000
public import WitsBounds.C3AreaBatch2010
public import WitsBounds.C3AreaBatch2020
public import WitsBounds.C3AreaBatch2030
public import WitsBounds.C3AreaBatch2040

@[expose] public section

/- AI-assisted. Check the two bounds for every raw state. -/
namespace ContactsV3.Hats.Fast
set_option maxRecDepth 32768
set_option maxHeartbeats 18000000
theorem creditOK2000 : Bound frontier 2000 row2000 :=
  cap_ok (i := 2000) (n := 274) (x := Label.raw2000) (u := aux2000) (by decide +kernel)
theorem creditOK2001 : Bound frontier 2001 row2001 :=
  cap_ok (i := 2001) (n := 274) (x := Label.raw2001) (u := aux2001) (by decide +kernel)
theorem creditOK2002 : Bound frontier 2002 row2002 :=
  cap_ok (i := 2002) (n := 274) (x := Label.raw2002) (u := aux2002) (by decide +kernel)
theorem creditOK2003 : Bound frontier 2003 row2003 :=
  cap_ok (i := 2003) (n := 274) (x := Label.raw2003) (u := aux2003) (by decide +kernel)
theorem creditOK2004 : Bound frontier 2004 row2004 :=
  cap_ok (i := 2004) (n := 274) (x := Label.raw2004) (u := aux2004) (by decide +kernel)
theorem creditOK2005 : Bound frontier 2005 row2005 :=
  cap_ok (i := 2005) (n := 273) (x := Label.raw2005) (u := aux2005) (by decide +kernel)
theorem creditOK2006 : Bound frontier 2006 row2006 :=
  cap_ok (i := 2006) (n := 273) (x := Label.raw2006) (u := aux2006) (by decide +kernel)
theorem creditOK2007 : Bound frontier 2007 row2007 :=
  cap_ok (i := 2007) (n := 273) (x := Label.raw2007) (u := aux2007) (by decide +kernel)
theorem creditOK2008 : Bound frontier 2008 row2008 :=
  cap_ok (i := 2008) (n := 273) (x := Label.raw2008) (u := aux2008) (by decide +kernel)
theorem creditOK2009 : Bound frontier 2009 row2009 :=
  cap_ok (i := 2009) (n := 273) (x := Label.raw2009) (u := aux2009) (by decide +kernel)
theorem creditOK2010 : Bound frontier 2010 row2010 :=
  cap_ok (i := 2010) (n := 273) (x := Label.raw2010) (u := aux2010) (by decide +kernel)
theorem creditOK2011 : Bound frontier 2011 row2011 :=
  cap_ok (i := 2011) (n := 273) (x := Label.raw2011) (u := aux2011) (by decide +kernel)
theorem creditOK2012 : Bound frontier 2012 row2012 :=
  cap_ok (i := 2012) (n := 273) (x := Label.raw2012) (u := aux2012) (by decide +kernel)
theorem creditOK2013 : Bound frontier 2013 row2013 :=
  cap_ok (i := 2013) (n := 273) (x := Label.raw2013) (u := aux2013) (by decide +kernel)
theorem creditOK2014 : Bound frontier 2014 row2014 :=
  cap_ok (i := 2014) (n := 273) (x := Label.raw2014) (u := aux2014) (by decide +kernel)
theorem creditOK2015 : Bound frontier 2015 row2015 :=
  cap_ok (i := 2015) (n := 273) (x := Label.raw2015) (u := aux2015) (by decide +kernel)
theorem creditOK2016 : Bound frontier 2016 row2016 :=
  cap_ok (i := 2016) (n := 273) (x := Label.raw2016) (u := aux2016) (by decide +kernel)
theorem creditOK2017 : Bound frontier 2017 row2017 :=
  cap_ok (i := 2017) (n := 273) (x := Label.raw2017) (u := aux2017) (by decide +kernel)
theorem creditOK2018 : Bound frontier 2018 row2018 :=
  cap_ok (i := 2018) (n := 273) (x := Label.raw2018) (u := aux2018) (by decide +kernel)
theorem creditOK2019 : Bound frontier 2019 row2019 :=
  cap_ok (i := 2019) (n := 273) (x := Label.raw2019) (u := aux2019) (by decide +kernel)
theorem creditOK2020 : Bound frontier 2020 row2020 :=
  cap_ok (i := 2020) (n := 273) (x := Label.raw2020) (u := aux2020) (by decide +kernel)
theorem creditOK2021 : Bound frontier 2021 row2021 :=
  cap_ok (i := 2021) (n := 273) (x := Label.raw2021) (u := aux2021) (by decide +kernel)
theorem creditOK2022 : Bound frontier 2022 row2022 :=
  cap_ok (i := 2022) (n := 273) (x := Label.raw2022) (u := aux2022) (by decide +kernel)
theorem creditOK2023 : Bound frontier 2023 row2023 :=
  cap_ok (i := 2023) (n := 273) (x := Label.raw2023) (u := aux2023) (by decide +kernel)
theorem creditOK2024 : Bound frontier 2024 row2024 :=
  cap_ok (i := 2024) (n := 273) (x := Label.raw2024) (u := aux2024) (by decide +kernel)
theorem creditOK2025 : Bound frontier 2025 row2025 :=
  cap_ok (i := 2025) (n := 273) (x := Label.raw2025) (u := aux2025) (by decide +kernel)
theorem creditOK2026 : Bound frontier 2026 row2026 :=
  cap_ok (i := 2026) (n := 273) (x := Label.raw2026) (u := aux2026) (by decide +kernel)
theorem creditOK2027 : Bound frontier 2027 row2027 :=
  cap_ok (i := 2027) (n := 273) (x := Label.raw2027) (u := aux2027) (by decide +kernel)
theorem creditOK2028 : Bound frontier 2028 row2028 :=
  cap_ok (i := 2028) (n := 273) (x := Label.raw2028) (u := aux2028) (by decide +kernel)
theorem creditOK2029 : Bound frontier 2029 row2029 :=
  cap_ok (i := 2029) (n := 273) (x := Label.raw2029) (u := aux2029) (by decide +kernel)
theorem creditOK2030 : Bound frontier 2030 row2030 :=
  cap_ok (i := 2030) (n := 273) (x := Label.raw2030) (u := aux2030) (by decide +kernel)
theorem creditOK2031 : Bound frontier 2031 row2031 :=
  cap_ok (i := 2031) (n := 273) (x := Label.raw2031) (u := aux2031) (by decide +kernel)
theorem creditOK2032 : Bound frontier 2032 row2032 :=
  cap_ok (i := 2032) (n := 273) (x := Label.raw2032) (u := aux2032) (by decide +kernel)
theorem creditOK2033 : Bound frontier 2033 row2033 :=
  cap_ok (i := 2033) (n := 273) (x := Label.raw2033) (u := aux2033) (by decide +kernel)
theorem creditOK2034 : Bound frontier 2034 row2034 :=
  cap_ok (i := 2034) (n := 273) (x := Label.raw2034) (u := aux2034) (by decide +kernel)
theorem creditOK2035 : Bound frontier 2035 row2035 :=
  cap_ok (i := 2035) (n := 273) (x := Label.raw2035) (u := aux2035) (by decide +kernel)
theorem creditOK2036 : Bound frontier 2036 row2036 :=
  cap_ok (i := 2036) (n := 273) (x := Label.raw2036) (u := aux2036) (by decide +kernel)
theorem creditOK2037 : Bound frontier 2037 row2037 :=
  cap_ok (i := 2037) (n := 273) (x := Label.raw2037) (u := aux2037) (by decide +kernel)
theorem creditOK2038 : Bound frontier 2038 row2038 :=
  cap_ok (i := 2038) (n := 272) (x := Label.raw2038) (u := aux2038) (by decide +kernel)
theorem creditOK2039 : Bound frontier 2039 row2039 :=
  cap_ok (i := 2039) (n := 272) (x := Label.raw2039) (u := aux2039) (by decide +kernel)
theorem creditOK2040 : Bound frontier 2040 row2040 :=
  cap_ok (i := 2040) (n := 272) (x := Label.raw2040) (u := aux2040) (by decide +kernel)
theorem creditOK2041 : Bound frontier 2041 row2041 :=
  cap_ok (i := 2041) (n := 272) (x := Label.raw2041) (u := aux2041) (by decide +kernel)
theorem creditOK2042 : Bound frontier 2042 row2042 :=
  cap_ok (i := 2042) (n := 272) (x := Label.raw2042) (u := aux2042) (by decide +kernel)
theorem creditOK2043 : Bound frontier 2043 row2043 :=
  cap_ok (i := 2043) (n := 272) (x := Label.raw2043) (u := aux2043) (by decide +kernel)
theorem creditOK2044 : Bound frontier 2044 row2044 :=
  cap_ok (i := 2044) (n := 272) (x := Label.raw2044) (u := aux2044) (by decide +kernel)
theorem creditOK2045 : Bound frontier 2045 row2045 :=
  cap_ok (i := 2045) (n := 272) (x := Label.raw2045) (u := aux2045) (by decide +kernel)
theorem creditOK2046 : Bound frontier 2046 row2046 :=
  cap_ok (i := 2046) (n := 272) (x := Label.raw2046) (u := aux2046) (by decide +kernel)
theorem creditOK2047 : Bound frontier 2047 row2047 :=
  cap_ok (i := 2047) (n := 272) (x := Label.raw2047) (u := aux2047) (by decide +kernel)
theorem creditOK2048 : Bound frontier 2048 row2048 :=
  cap_ok (i := 2048) (n := 272) (x := Label.raw2048) (u := aux2048) (by decide +kernel)
theorem creditOK2049 : Bound frontier 2049 row2049 :=
  cap_ok (i := 2049) (n := 272) (x := Label.raw2049) (u := aux2049) (by decide +kernel)
end ContactsV3.Hats.Fast
