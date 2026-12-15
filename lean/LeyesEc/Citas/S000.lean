-- Generado por scripts/generar_lean.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Basic
import LeyesEc.Citas.Alias
import LeyesEc.Corpus.C00
import LeyesEc.Corpus.C01
import LeyesEc.Corpus.C02
import LeyesEc.Corpus.C03
import LeyesEc.Corpus.C04
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C06
import LeyesEc.Corpus.C10
import LeyesEc.Corpus.C11
import LeyesEc.Corpus.C12
import LeyesEc.Corpus.C13
import LeyesEc.Corpus.C14
import LeyesEc.Corpus.C15
import LeyesEc.Corpus.C17
import LeyesEc.Corpus.C18
import LeyesEc.Corpus.C21

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Citas
open LeyesEc LeyesEc.Corpus

noncomputable def «r:codigo-civil→codigo-civil» : List RefU := [
  { sitio := "art-218", unidad := "art-142", pu := 142 }]
noncomputable def «e:codigo-civil→codigo-civil» : List (String × String × Falla) := []
theorem «citas:codigo-civil→codigo-civil» :
    fallasGrupo «codigo-civil» «r:codigo-civil→codigo-civil» = «e:codigo-civil→codigo-civil» := by
  decide +kernel

noncomputable def «r:codigo-civil→codigo-civil·imp» : List RefU := [
  { sitio := "art-1729", unidad := "art-32", pu := 31 },
  { sitio := "art-63", unidad := "art-60", pu := 60 },
  { sitio := "art-247", unidad := "art-63", pu := 63 },
  { sitio := "art-1000", unidad := "art-65", pu := 65 },
  { sitio := "art-69", unidad := "art-67", pu := 67 },
  { sitio := "art-76", unidad := "art-74", pu := 74 },
  { sitio := "art-223", unidad := "art-95", pu := 95 },
  { sitio := "art-98", unidad := "art-95", pu := 95 },
  { sitio := "art-99", unidad := "art-95", pu := 95 },
  { sitio := "art-98", unidad := "art-96", pu := 96 },
  { sitio := "art-124", unidad := "art-110", pu := 110 },
  { sitio := "art-221", unidad := "art-110", pu := 110 },
  { sitio := "art-123", unidad := "art-112", pu := 112 },
  { sitio := "art-134", unidad := "art-131", pu := 131 },
  { sitio := "art-142", unidad := "art-140", pu := 140 },
  { sitio := "art-171", unidad := "art-147", pu := 147 },
  { sitio := "art-157", unidad := "art-152", pu := 152 },
  { sitio := "art-159", unidad := "art-157", pu := 157 },
  { sitio := "art-160", unidad := "art-157", pu := 157 },
  { sitio := "art-165", unidad := "art-159", pu := 159 },
  { sitio := "art-172", unidad := "art-165", pu := 165 },
  { sitio := "art-214", unidad := "art-212", pu := 212 },
  { sitio := "art-215", unidad := "art-220", pu := 220 },
  { sitio := "art-246", unidad := "art-233", pu := 233 },
  { sitio := "art-25", unidad := "art-249", pu := 252 },
  { sitio := "art-377", unidad := "art-293", pu := 296 },
  { sitio := "art-460", unidad := "art-295", pu := 298 },
  { sitio := "art-377", unidad := "art-303", pu := 306 },
  { sitio := "art-385", unidad := "art-311", pu := 314 },
  { sitio := "art-319", unidad := "art-316", pu := 319 },
  { sitio := "art-315", unidad := "art-330", pu := 333 },
  { sitio := "art-521", unidad := "art-342", pu := 345 },
  { sitio := "art-352", unidad := "art-349", pu := 352 },
  { sitio := "art-354", unidad := "art-349", pu := 352 },
  { sitio := "art-2353", unidad := "art-362", pu := 365 },
  { sitio := "art-2353", unidad := "art-363", pu := 366 },
  { sitio := "art-386", unidad := "art-385", pu := 388 },
  { sitio := "art-381", unidad := "art-386", pu := 389 },
  { sitio := "art-397", unidad := "art-389", pu := 392 },
  { sitio := "art-558", unidad := "art-403", pu := 406 },
  { sitio := "art-1276", unidad := "art-407", pu := 410 },
  { sitio := "art-420", unidad := "art-418", pu := 421 },
  { sitio := "art-1315", unidad := "art-419", pu := 422 },
  { sitio := "art-1910", unidad := "art-432", pu := 435 },
  { sitio := "art-1315", unidad := "art-437", pu := 440 },
  { sitio := "art-1304", unidad := "art-438", pu := 441 },
  { sitio := "art-444", unidad := "art-441", pu := 444 },
  { sitio := "art-514", unidad := "art-444", pu := 447 },
  { sitio := "art-403", unidad := "art-448", pu := 451 },
  { sitio := "art-558", unidad := "art-458", pu := 461 },
  { sitio := "art-476", unidad := "art-468", pu := 471 },
  { sitio := "art-463", unidad := "art-472", pu := 475 },
  { sitio := "art-491", unidad := "art-479", pu := 482 },
  { sitio := "art-491", unidad := "art-480", pu := 483 },
  { sitio := "art-491", unidad := "art-484", pu := 487 },
  { sitio := "art-491", unidad := "art-485", pu := 488 },
  { sitio := "art-146", unidad := "art-494", pu := 497 },
  { sitio := "art-512", unidad := "art-505", pu := 508 },
  { sitio := "art-1295", unidad := "art-518", pu := 521 },
  { sitio := "art-1295", unidad := "art-519", pu := 522 },
  { sitio := "art-535", unidad := "art-533", pu := 536 },
  { sitio := "art-532", unidad := "art-539", pu := 542 },
  { sitio := "art-532", unidad := "art-539", pu := 542 },
  { sitio := "art-568", unidad := "art-565", pu := 568 },
  { sitio := "art-581", unidad := "art-568", pu := 571 },
  { sitio := "art-581", unidad := "art-569", pu := 572 },
  { sitio := "art-28", unidad := "art-570", pu := 573 },
  { sitio := "art-581", unidad := "art-570", pu := 573 },
  { sitio := "art-581", unidad := "art-571", pu := 574 },
  { sitio := "art-581", unidad := "art-572", pu := 575 },
  { sitio := "art-581", unidad := "art-573", pu := 576 },
  { sitio := "art-581", unidad := "art-574", pu := 577 },
  { sitio := "art-581", unidad := "art-575", pu := 578 },
  { sitio := "art-581", unidad := "art-576", pu := 579 },
  { sitio := "art-581", unidad := "art-577", pu := 580 },
  { sitio := "art-581", unidad := "art-578", pu := 581 },
  { sitio := "art-581", unidad := "art-579", pu := 582 },
  { sitio := "art-592", unidad := "art-585", pu := 588 },
  { sitio := "art-1770", unidad := "art-588", pu := 591 },
  { sitio := "art-2322", unidad := "art-588", pu := 591 },
  { sitio := "art-585", unidad := "art-588", pu := 591 },
  { sitio := "art-1149", unidad := "art-592", pu := 595 },
  { sitio := "art-1133", unidad := "art-602", pu := 605 },
  { sitio := "art-672", unidad := "art-613", pu := 616 },
  { sitio := "art-635", unidad := "art-625", pu := 628 },
  { sitio := "art-632", unidad := "art-626", pu := 629 },
  { sitio := "art-653", unidad := "art-645", pu := 648 },
  { sitio := "art-655", unidad := "art-651", pu := 654 },
  { sitio := "art-670", unidad := "art-666", pu := 669 },
  { sitio := "art-672", unidad := "art-670", pu := 673 },
  { sitio := "art-705", unidad := "art-702", pu := 705 },
  { sitio := "art-2410", unidad := "art-715", pu := 718 },
  { sitio := "art-723", unidad := "art-717", pu := 720 },
  { sitio := "art-1292", unidad := "art-719", pu := 722 },
  { sitio := "art-2400", unidad := "art-732", pu := 735 },
  { sitio := "art-964", unidad := "art-732", pu := 735 },
  { sitio := "art-964", unidad := "art-733", pu := 736 },
  { sitio := "art-964", unidad := "art-734", pu := 737 },
  { sitio := "art-760", unidad := "art-752", pu := 755 },
  { sitio := "art-760", unidad := "art-754", pu := 757 },
  { sitio := "art-765", unidad := "art-756", pu := 759 },
  { sitio := "art-766", unidad := "art-774", pu := 777 },
  { sitio := "art-768", unidad := "art-774", pu := 777 },
  { sitio := "art-770", unidad := "art-774", pu := 777 },
  { sitio := "art-763", unidad := "art-794", pu := 797 },
  { sitio := "art-1899", unidad := "art-808", pu := 811 },
  { sitio := "art-776", unidad := "art-821", pu := 824 },
  { sitio := "art-845", unidad := "art-843", pu := 846 },
  { sitio := "art-848", unidad := "art-843", pu := 846 },
  { sitio := "art-853", unidad := "art-847", pu := 850 },
  { sitio := "art-862", unidad := "art-878", pu := 881 },
  { sitio := "art-906", unidad := "art-904", pu := 907 },
  { sitio := "art-907", unidad := "art-904", pu := 907 },
  { sitio := "art-908", unidad := "art-904", pu := 907 },
  { sitio := "art-927", unidad := "art-925", pu := 928 },
  { sitio := "art-929", unidad := "art-925", pu := 928 },
  { sitio := "art-2412", unidad := "art-926", pu := 929 },
  { sitio := "art-928", unidad := "art-926", pu := 929 },
  { sitio := "art-2223", unidad := "art-978", pu := 981 },
  { sitio := "art-1005", unidad := "art-999", pu := 1002 },
  { sitio := "art-1180", unidad := "art-999", pu := 1002 },
  { sitio := "art-1251", unidad := "art-999", pu := 1002 },
  { sitio := "art-1431", unidad := "art-999", pu := 1002 },
  { sitio := "art-1207", unidad := "art-1001", pu := 1004 },
  { sitio := "art-1406", unidad := "art-1005", pu := 1008 },
  { sitio := "art-1407", unidad := "art-1006", pu := 1009 },
  { sitio := "art-1333", unidad := "art-1007", pu := 1010 },
  { sitio := "art-1298", unidad := "art-1013", pu := 1016 },
  { sitio := "art-1024", unidad := "art-1026", pu := 1029 },
  { sitio := "art-1031", unidad := "art-1026", pu := 1029 },
  { sitio := "art-1218", unidad := "art-1026", pu := 1029 },
  { sitio := "art-1223", unidad := "art-1026", pu := 1029 },
  { sitio := "art-1224", unidad := "art-1026", pu := 1029 },
  { sitio := "art-1226", unidad := "art-1026", pu := 1029 },
  { sitio := "art-1227", unidad := "art-1026", pu := 1029 },
  { sitio := "art-1243", unidad := "art-1026", pu := 1029 },
  { sitio := "art-1166", unidad := "art-1038", pu := 1041 },
  { sitio := "art-1069", unidad := "art-1050", pu := 1053 },
  { sitio := "art-1069", unidad := "art-1051", pu := 1054 },
  { sitio := "art-1064", unidad := "art-1054", pu := 1057 },
  { sitio := "art-1063", unidad := "art-1058", pu := 1061 },
  { sitio := "art-1076", unidad := "art-1061", pu := 1064 },
  { sitio := "art-1082", unidad := "art-1061", pu := 1064 },
  { sitio := "art-1075", unidad := "art-1067", pu := 1070 },
  { sitio := "art-1079", unidad := "art-1067", pu := 1070 },
  { sitio := "art-1076", unidad := "art-1071", pu := 1074 },
  { sitio := "art-1076", unidad := "art-1075", pu := 1078 },
  { sitio := "art-1080", unidad := "art-1077", pu := 1080 },
  { sitio := "art-1083", unidad := "art-1077", pu := 1080 },
  { sitio := "art-1082", unidad := "art-1078", pu := 1081 },
  { sitio := "art-1082", unidad := "art-1079", pu := 1082 },
  { sitio := "art-1083", unidad := "art-1079", pu := 1082 },
  { sitio := "art-1137", unidad := "art-1134", pu := 1137 },
  { sitio := "art-1139", unidad := "art-1135", pu := 1138 },
  { sitio := "art-1140", unidad := "art-1135", pu := 1138 },
  { sitio := "art-1144", unidad := "art-1135", pu := 1138 },
  { sitio := "art-1144", unidad := "art-1135", pu := 1138 },
  { sitio := "art-1145", unidad := "art-1142", pu := 1145 },
  { sitio := "art-1171", unidad := "art-1164", pu := 1167 },
  { sitio := "art-1208", unidad := "art-1199", pu := 1202 },
  { sitio := "art-1213", unidad := "art-1199", pu := 1202 },
  { sitio := "art-1222", unidad := "art-1208", pu := 1211 },
  { sitio := "art-1215", unidad := "art-1218", pu := 1221 },
  { sitio := "art-1225", unidad := "art-1223", pu := 1226 },
  { sitio := "art-1346", unidad := "art-1255", pu := 1258 },
  { sitio := "art-1352", unidad := "art-1307", pu := 1310 },
  { sitio := "art-1371", unidad := "art-1308", pu := 1311 },
  { sitio := "art-1317", unidad := "art-1318", pu := 1321 },
  { sitio := "art-1352", unidad := "art-1339", pu := 1342 },
  { sitio := "art-1353", unidad := "art-1351", pu := 1354 },
  { sitio := "art-1348", unidad := "art-1365", pu := 1368 },
  { sitio := "art-1370", unidad := "art-1372", pu := 1375 },
  { sitio := "art-1389", unidad := "art-1376", pu := 1379 },
  { sitio := "art-1389", unidad := "art-1376", pu := 1379 },
  { sitio := "art-1384", unidad := "art-1382", pu := 1385 },
  { sitio := "art-1441", unidad := "art-1383", pu := 1386 },
  { sitio := "art-1372", unidad := "art-1384", pu := 1387 },
  { sitio := "art-1386", unidad := "art-1384", pu := 1387 },
  { sitio := "art-1387", unidad := "art-1384", pu := 1387 },
  { sitio := "art-1372", unidad := "art-1388", pu := 1391 },
  { sitio := "art-1398", unidad := "art-1396", pu := 1399 },
  { sitio := "art-1435", unidad := "art-1396", pu := 1399 },
  { sitio := "art-1420", unidad := "art-1417", pu := 1420 },
  { sitio := "art-1426", unidad := "art-1417", pu := 1420 },
  { sitio := "art-1420", unidad := "art-1418", pu := 1421 },
  { sitio := "art-1420", unidad := "art-1419", pu := 1422 },
  { sitio := "art-1429", unidad := "art-1427", pu := 1430 },
  { sitio := "art-1447", unidad := "art-1444", pu := 1447 },
  { sitio := "art-2164", unidad := "art-1482", pu := 1485 },
  { sitio := "art-2196", unidad := "art-1486", pu := 1489 },
  { sitio := "art-1816", unidad := "art-1506", pu := 1509 },
  { sitio := "art-1822", unidad := "art-1506", pu := 1509 },
  { sitio := "art-1816", unidad := "art-1507", pu := 1510 },
  { sitio := "art-1822", unidad := "art-1507", pu := 1510 },
  { sitio := "art-2318", unidad := "art-1507", pu := 1510 },
  { sitio := "art-1534", unidad := "art-1530", pu := 1533 },
  { sitio := "art-2419", unidad := "art-1532", pu := 1535 },
  { sitio := "art-1370", unidad := "art-1542", pu := 1545 },
  { sitio := "art-1640", unidad := "art-1634", pu := 1637 },
  { sitio := "art-2367", unidad := "art-1634", pu := 1637 },
  { sitio := "art-2371", unidad := "art-1634", pu := 1637 },
  { sitio := "art-1594", unidad := "art-1705", pu := 1708 },
  { sitio := "art-1730", unidad := "art-1718", pu := 1721 },
  { sitio := "art-1744", unidad := "art-1740", pu := 1743 },
  { sitio := "art-1787", unidad := "art-1785", pu := 1788 },
  { sitio := "art-1794", unidad := "art-1787", pu := 1790 },
  { sitio := "art-1808", unidad := "art-1798", pu := 1801 },
  { sitio := "art-1809", unidad := "art-1798", pu := 1801 },
  { sitio := "art-1809", unidad := "art-1808", pu := 1811 },
  { sitio := "art-1818", unidad := "art-1813", pu := 1816 },
  { sitio := "art-1826", unidad := "art-1822", pu := 1825 },
  { sitio := "art-1907", unidad := "art-1866", pu := 1869 },
  { sitio := "art-1901", unidad := "art-1871", pu := 1874 },
  { sitio := "art-1906", unidad := "art-1903", pu := 1906 },
  { sitio := "art-2340", unidad := "art-1903", pu := 1906 },
  { sitio := "art-2368", unidad := "art-1906", pu := 1909 },
  { sitio := "art-2368", unidad := "art-1909", pu := 1912 },
  { sitio := "art-1941", unidad := "art-1931", pu := 1934 },
  { sitio := "art-1941", unidad := "art-1932", pu := 1935 },
  { sitio := "art-1941", unidad := "art-1933", pu := 1936 },
  { sitio := "art-1937", unidad := "art-1934", pu := 1937 },
  { sitio := "art-1941", unidad := "art-1936", pu := 1939 },
  { sitio := "art-2224", unidad := "art-1937", pu := 1940 },
  { sitio := "art-2000", unidad := "art-1998", pu := 2001 },
  { sitio := "art-1946", unidad := "art-2022", pu := 2025 },
  { sitio := "art-2133", unidad := "art-2026", pu := 2029 },
  { sitio := "art-1739", unidad := "art-2048", pu := 2051 },
  { sitio := "art-2028", unidad := "art-2071", pu := 2074 },
  { sitio := "art-2065", unidad := "art-2071", pu := 2074 },
  { sitio := "art-2069", unidad := "art-2076", pu := 2079 },
  { sitio := "art-2242", unidad := "art-2076", pu := 2079 },
  { sitio := "art-2089", unidad := "art-2083", pu := 2086 },
  { sitio := "art-2138", unidad := "art-2084", pu := 2087 },
  { sitio := "art-2138", unidad := "art-2085", pu := 2088 },
  { sitio := "art-2292", unidad := "art-2085", pu := 2088 },
  { sitio := "art-2138", unidad := "art-2086", pu := 2089 },
  { sitio := "art-2138", unidad := "art-2087", pu := 2090 },
  { sitio := "art-2138", unidad := "art-2088", pu := 2091 },
  { sitio := "art-2085", unidad := "art-2096", pu := 2099 },
  { sitio := "art-2106", unidad := "art-2098", pu := 2101 },
  { sitio := "art-2105", unidad := "art-2103", pu := 2106 },
  { sitio := "art-1513", unidad := "art-2107", pu := 2110 },
  { sitio := "art-2115", unidad := "art-2111", pu := 2114 },
  { sitio := "art-2146", unidad := "art-2142", pu := 2145 },
  { sitio := "art-2168", unidad := "art-2165", pu := 2168 },
  { sitio := "art-2203", unidad := "art-2201", pu := 2204 },
  { sitio := "art-2225", unidad := "art-2219", pu := 2222 },
  { sitio := "art-2217", unidad := "art-2223", pu := 2226 },
  { sitio := "art-2217", unidad := "art-2228", pu := 2231 },
  { sitio := "art-2274", unidad := "art-2272", pu := 2275 },
  { sitio := "art-2277", unidad := "art-2272", pu := 2275 },
  { sitio := "art-2308", unidad := "art-2293", pu := 2296 },
  { sitio := "art-2301", unidad := "art-2299", pu := 2302 },
  { sitio := "art-2295", unidad := "art-2303", pu := 2306 },
  { sitio := "art-2306", unidad := "art-2303", pu := 2306 },
  { sitio := "art-2378", unidad := "art-2374", pu := 2377 },
  { sitio := "art-2380", unidad := "art-2374", pu := 2377 },
  { sitio := "art-2380", unidad := "art-2374", pu := 2377 },
  { sitio := "art-2378", unidad := "art-2375", pu := 2378 },
  { sitio := "art-2380", unidad := "art-2375", pu := 2378 },
  { sitio := "art-2384", unidad := "art-2382", pu := 2385 },
  { sitio := "art-2418", unidad := "art-2403", pu := 2406 },
  { sitio := "art-2411", unidad := "art-2409", pu := 2412 },
  { sitio := "art-2420", unidad := "art-2409", pu := 2412 },
  { sitio := "art-731", unidad := "art-2410", pu := 2413 },
  { sitio := "art-2423", unidad := "art-2415", pu := 2418 }]
noncomputable def «e:codigo-civil→codigo-civil·imp» : List (String × String × Falla) := [
  ("art-491", "art-479", .inconstitucional),
  ("art-491", "art-480", .inconstitucional),
  ("art-491", "art-484", .inconstitucional),
  ("art-491", "art-485", .inconstitucional),
  ("art-1295", "art-518", .inconstitucional),
  ("art-581", "art-577", .inconstitucional),
  ("art-1069", "art-1050", .derogado),
  ("art-2225", "art-2219", .inconstitucional),
  ("art-2411", "art-2409", .inconstitucional),
  ("art-2420", "art-2409", .inconstitucional)]
theorem «citas:codigo-civil→codigo-civil·imp» :
    fallasGrupo «codigo-civil» «r:codigo-civil→codigo-civil·imp» = «e:codigo-civil→codigo-civil·imp» := by
  decide +kernel

noncomputable def «r:codigo-civil→codigo-de-comercio» : List RefU := [
  { sitio := "art-1849", unidad := "", pu := 0 },
  { sitio := "art-1956", unidad := "", pu := 0 },
  { sitio := "art-2163", unidad := "", pu := 0 },
  { sitio := "art-2320", unidad := "", pu := 0 },
  { sitio := "art-2377", unidad := "", pu := 0 },
  { sitio := "art-566", unidad := "", pu := 0 }]
noncomputable def «e:codigo-civil→codigo-de-comercio» : List (String × String × Falla) := []
theorem «citas:codigo-civil→codigo-de-comercio» :
    fallasGrupo «codigo-de-comercio» «r:codigo-civil→codigo-de-comercio» = «e:codigo-civil→codigo-de-comercio» := by
  decide +kernel

noncomputable def «r:codigo-civil→codigo-de-la-ninez-y-adolescencia» : List RefU := [
  { sitio := "art-108", unidad := "", pu := 0 },
  { sitio := "art-255", unidad := "", pu := 0 },
  { sitio := "art-303", unidad := "", pu := 0 },
  { sitio := "art-322", unidad := "", pu := 0 },
  { sitio := "art-330", unidad := "", pu := 0 },
  { sitio := "art-349", unidad := "", pu := 0 }]
noncomputable def «e:codigo-civil→codigo-de-la-ninez-y-adolescencia» : List (String × String × Falla) := []
theorem «citas:codigo-civil→codigo-de-la-ninez-y-adolescencia» :
    fallasGrupo «codigo-de-la-ninez-y-adolescencia» «r:codigo-civil→codigo-de-la-ninez-y-adolescencia» = «e:codigo-civil→codigo-de-la-ninez-y-adolescencia» := by
  decide +kernel

noncomputable def «r:codigo-civil→codigo-del-trabajo» : List RefU := [
  { sitio := "art-1940", unidad := "", pu := 0 },
  { sitio := "art-1947", unidad := "", pu := 0 },
  { sitio := "art-2421", unidad := "", pu := 0 },
  { sitio := "art-2422", unidad := "", pu := 0 }]
noncomputable def «e:codigo-civil→codigo-del-trabajo» : List (String × String × Falla) := []
theorem «citas:codigo-civil→codigo-del-trabajo» :
    fallasGrupo «codigo-del-trabajo» «r:codigo-civil→codigo-del-trabajo» = «e:codigo-civil→codigo-del-trabajo» := by
  decide +kernel

noncomputable def «r:codigo-civil→codigo-organico-general-de-procesos» : List RefU := [
  { sitio := "art-107", unidad := "", pu := 0 },
  { sitio := "art-119", unidad := "", pu := 0 },
  { sitio := "art-1245", unidad := "", pu := 0 },
  { sitio := "art-1276", unidad := "", pu := 0 },
  { sitio := "art-16", unidad := "", pu := 0 },
  { sitio := "art-1631", unidad := "", pu := 0 },
  { sitio := "art-1638", unidad := "", pu := 0 },
  { sitio := "art-1715", unidad := "", pu := 0 },
  { sitio := "art-1731", unidad := "", pu := 0 },
  { sitio := "art-181", unidad := "", pu := 0 },
  { sitio := "art-2155", unidad := "", pu := 0 },
  { sitio := "art-2162", unidad := "", pu := 0 },
  { sitio := "art-2239", unidad := "", pu := 0 },
  { sitio := "art-226", unidad := "", pu := 0 },
  { sitio := "art-229", unidad := "", pu := 0 },
  { sitio := "art-27", unidad := "", pu := 0 },
  { sitio := "art-309", unidad := "", pu := 0 },
  { sitio := "art-337", unidad := "", pu := 0 },
  { sitio := "art-406", unidad := "", pu := 0 },
  { sitio := "art-419", unidad := "", pu := 0 },
  { sitio := "art-67", unidad := "", pu := 0 },
  { sitio := "art-842", unidad := "", pu := 0 }]
noncomputable def «e:codigo-civil→codigo-organico-general-de-procesos» : List (String × String × Falla) := []
theorem «citas:codigo-civil→codigo-organico-general-de-procesos» :
    fallasGrupo «codigo-organico-general-de-procesos» «r:codigo-civil→codigo-organico-general-de-procesos» = «e:codigo-civil→codigo-organico-general-de-procesos» := by
  decide +kernel

noncomputable def «r:codigo-civil→codigo-organico-integral-penal» : List RefU := [
  { sitio := "art-98", unidad := "", pu := 0 }]
noncomputable def «e:codigo-civil→codigo-organico-integral-penal» : List (String × String × Falla) := []
theorem «citas:codigo-civil→codigo-organico-integral-penal» :
    fallasGrupo «codigo-organico-integral-penal» «r:codigo-civil→codigo-organico-integral-penal» = «e:codigo-civil→codigo-organico-integral-penal» := by
  decide +kernel

noncomputable def «r:codigo-civil→codigo-organico-monetario-y-financiero» : List RefU := [
  { sitio := "art-1844", unidad := "", pu := 0 },
  { sitio := "art-777", unidad := "", pu := 0 },
  { sitio := "art-839", unidad := "art-465", pu := 523 }]
noncomputable def «e:codigo-civil→codigo-organico-monetario-y-financiero» : List (String × String × Falla) := []
theorem «citas:codigo-civil→codigo-organico-monetario-y-financiero» :
    fallasGrupo «codigo-organico-monetario-y-financiero» «r:codigo-civil→codigo-organico-monetario-y-financiero» = «e:codigo-civil→codigo-organico-monetario-y-financiero» := by
  decide +kernel

noncomputable def «r:codigo-civil→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-1", unidad := "", pu := 0 },
  { sitio := "art-2374", unidad := "", pu := 0 },
  { sitio := "art-2374", unidad := "", pu := 0 },
  { sitio := "art-2398", unidad := "", pu := 0 }]
noncomputable def «e:codigo-civil→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:codigo-civil→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:codigo-civil→constitucion-de-la-republica-del-ecuador» = «e:codigo-civil→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:codigo-civil→ley-de-inquilinato» : List RefU := [
  { sitio := "art-1897", unidad := "", pu := 0 },
  { sitio := "art-1919", unidad := "", pu := 0 }]
noncomputable def «e:codigo-civil→ley-de-inquilinato» : List (String × String × Falla) := []
theorem «citas:codigo-civil→ley-de-inquilinato» :
    fallasGrupo «ley-de-inquilinato» «r:codigo-civil→ley-de-inquilinato» = «e:codigo-civil→ley-de-inquilinato» := by
  decide +kernel

noncomputable def «r:codigo-civil→ley-notarial» : List RefU := [
  { sitio := "art-217", unidad := "art-18", pu := 18 }]
noncomputable def «e:codigo-civil→ley-notarial» : List (String × String × Falla) := [
  ("art-217", "art-18", .inconstitucional)]
theorem «citas:codigo-civil→ley-notarial» :
    fallasGrupo «ley-notarial» «r:codigo-civil→ley-notarial» = «e:codigo-civil→ley-notarial» := by
  decide +kernel

noncomputable def «r:codigo-de-comercio→codigo-civil» : List RefU := [
  { sitio := "art-1070", unidad := "", pu := 0 },
  { sitio := "art-1273", unidad := "", pu := 0 },
  { sitio := "art-1281", unidad := "", pu := 0 },
  { sitio := "art-1291", unidad := "", pu := 0 },
  { sitio := "art-224", unidad := "", pu := 0 },
  { sitio := "art-261", unidad := "", pu := 0 },
  { sitio := "art-270", unidad := "", pu := 0 },
  { sitio := "art-276", unidad := "", pu := 0 },
  { sitio := "art-297", unidad := "", pu := 0 },
  { sitio := "art-311", unidad := "", pu := 0 },
  { sitio := "art-370", unidad := "", pu := 0 },
  { sitio := "art-373", unidad := "", pu := 0 },
  { sitio := "art-374", unidad := "", pu := 0 },
  { sitio := "art-39", unidad := "", pu := 0 },
  { sitio := "art-405", unidad := "", pu := 0 },
  { sitio := "art-42", unidad := "", pu := 0 },
  { sitio := "art-43", unidad := "", pu := 0 },
  { sitio := "art-432", unidad := "", pu := 0 },
  { sitio := "art-446", unidad := "", pu := 0 },
  { sitio := "art-46", unidad := "", pu := 0 },
  { sitio := "art-46", unidad := "", pu := 0 },
  { sitio := "art-480", unidad := "", pu := 0 },
  { sitio := "art-5", unidad := "", pu := 0 },
  { sitio := "art-50", unidad := "", pu := 0 },
  { sitio := "art-603", unidad := "", pu := 0 },
  { sitio := "art-642", unidad := "", pu := 0 },
  { sitio := "art-661", unidad := "", pu := 0 },
  { sitio := "art-674", unidad := "", pu := 0 },
  { sitio := "art-72", unidad := "", pu := 0 },
  { sitio := "art-767", unidad := "", pu := 0 },
  { sitio := "art-771", unidad := "", pu := 0 },
  { sitio := "art-848", unidad := "", pu := 0 },
  { sitio := "art-91", unidad := "", pu := 0 },
  { sitio := "art-912", unidad := "", pu := 0 },
  { sitio := "art-44", unidad := "art-181", pu := 181 }]
noncomputable def «e:codigo-de-comercio→codigo-civil» : List (String × String × Falla) := []
theorem «citas:codigo-de-comercio→codigo-civil» :
    fallasGrupo «codigo-civil» «r:codigo-de-comercio→codigo-civil» = «e:codigo-de-comercio→codigo-civil» := by
  decide +kernel

noncomputable def «r:codigo-de-comercio→codigo-de-comercio» : List RefU := [
  { sitio := "disposicion-transitoria-primera", unidad := "disposicion-general-primera", pu := 1357 }]
noncomputable def «e:codigo-de-comercio→codigo-de-comercio» : List (String × String × Falla) := []
theorem «citas:codigo-de-comercio→codigo-de-comercio» :
    fallasGrupo «codigo-de-comercio» «r:codigo-de-comercio→codigo-de-comercio» = «e:codigo-de-comercio→codigo-de-comercio» := by
  decide +kernel

noncomputable def «r:codigo-de-comercio→codigo-de-comercio·imp» : List RefU := [
  { sitio := "art-1287", unidad := "art-1285", pu := 1293 }]
noncomputable def «e:codigo-de-comercio→codigo-de-comercio·imp» : List (String × String × Falla) := []
theorem «citas:codigo-de-comercio→codigo-de-comercio·imp» :
    fallasGrupo «codigo-de-comercio» «r:codigo-de-comercio→codigo-de-comercio·imp» = «e:codigo-de-comercio→codigo-de-comercio·imp» := by
  decide +kernel

noncomputable def «r:codigo-de-comercio→codigo-de-la-ninez-y-adolescencia» : List RefU := [
  { sitio := "art-46", unidad := "", pu := 0 }]
noncomputable def «e:codigo-de-comercio→codigo-de-la-ninez-y-adolescencia» : List (String × String × Falla) := []
theorem «citas:codigo-de-comercio→codigo-de-la-ninez-y-adolescencia» :
    fallasGrupo «codigo-de-la-ninez-y-adolescencia» «r:codigo-de-comercio→codigo-de-la-ninez-y-adolescencia» = «e:codigo-de-comercio→codigo-de-la-ninez-y-adolescencia» := by
  decide +kernel

noncomputable def «r:codigo-de-comercio→codigo-del-trabajo» : List RefU := [
  { sitio := "art-62", unidad := "", pu := 0 },
  { sitio := "art-758", unidad := "", pu := 0 }]
noncomputable def «e:codigo-de-comercio→codigo-del-trabajo» : List (String × String × Falla) := []
theorem «citas:codigo-de-comercio→codigo-del-trabajo» :
    fallasGrupo «codigo-del-trabajo» «r:codigo-de-comercio→codigo-del-trabajo» = «e:codigo-de-comercio→codigo-del-trabajo» := by
  decide +kernel

noncomputable def «r:codigo-de-comercio→codigo-organico-general-de-procesos» : List RefU := [
  { sitio := "art-1280", unidad := "", pu := 0 },
  { sitio := "art-361", unidad := "", pu := 0 },
  { sitio := "art-632", unidad := "", pu := 0 },
  { sitio := "art-656", unidad := "", pu := 0 },
  { sitio := "art-656", unidad := "", pu := 0 }]
noncomputable def «e:codigo-de-comercio→codigo-organico-general-de-procesos» : List (String × String × Falla) := []
theorem «citas:codigo-de-comercio→codigo-organico-general-de-procesos» :
    fallasGrupo «codigo-organico-general-de-procesos» «r:codigo-de-comercio→codigo-organico-general-de-procesos» = «e:codigo-de-comercio→codigo-organico-general-de-procesos» := by
  decide +kernel

noncomputable def «r:codigo-de-comercio→codigo-organico-integral-penal» : List RefU := [
  { sitio := "art-651", unidad := "", pu := 0 },
  { sitio := "art-651", unidad := "", pu := 0 },
  { sitio := "art-710", unidad := "", pu := 0 },
  { sitio := "art-727", unidad := "", pu := 0 },
  { sitio := "art-840", unidad := "", pu := 0 }]
noncomputable def «e:codigo-de-comercio→codigo-organico-integral-penal» : List (String × String × Falla) := []
theorem «citas:codigo-de-comercio→codigo-organico-integral-penal» :
    fallasGrupo «codigo-organico-integral-penal» «r:codigo-de-comercio→codigo-organico-integral-penal» = «e:codigo-de-comercio→codigo-organico-integral-penal» := by
  decide +kernel

noncomputable def «r:codigo-de-comercio→codigo-organico-monetario-y-financiero» : List RefU := [
  { sitio := "art-112", unidad := "", pu := 0 },
  { sitio := "art-8", unidad := "", pu := 0 },
  { sitio := "art-84", unidad := "", pu := 0 },
  { sitio := "art-84", unidad := "", pu := 0 },
  { sitio := "art-726", unidad := "art-42", pu := 51 }]
noncomputable def «e:codigo-de-comercio→codigo-organico-monetario-y-financiero» : List (String × String × Falla) := []
theorem «citas:codigo-de-comercio→codigo-organico-monetario-y-financiero» :
    fallasGrupo «codigo-organico-monetario-y-financiero» «r:codigo-de-comercio→codigo-organico-monetario-y-financiero» = «e:codigo-de-comercio→codigo-organico-monetario-y-financiero» := by
  decide +kernel

noncomputable def «r:codigo-de-comercio→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» : List RefU := [
  { sitio := "art-112", unidad := "", pu := 0 },
  { sitio := "art-112-innum-1", unidad := "", pu := 0 },
  { sitio := "art-75", unidad := "", pu := 0 }]
noncomputable def «e:codigo-de-comercio→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» : List (String × String × Falla) := []
theorem «citas:codigo-de-comercio→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» :
    fallasGrupo «ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» «r:codigo-de-comercio→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» = «e:codigo-de-comercio→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» := by
  decide +kernel

noncomputable def «r:codigo-de-comercio→ley-de-companias» : List RefU := [
  { sitio := "art-32", unidad := "", pu := 0 }]
noncomputable def «e:codigo-de-comercio→ley-de-companias» : List (String × String × Falla) := []
theorem «citas:codigo-de-comercio→ley-de-companias» :
    fallasGrupo «ley-de-companias» «r:codigo-de-comercio→ley-de-companias» = «e:codigo-de-comercio→ley-de-companias» := by
  decide +kernel

noncomputable def «r:codigo-de-comercio→ley-de-empresas-unipersonales-de-responsabilidad-limitada» : List RefU := [
  { sitio := "art-32", unidad := "", pu := 0 }]
noncomputable def «e:codigo-de-comercio→ley-de-empresas-unipersonales-de-responsabilidad-limitada» : List (String × String × Falla) := []
theorem «citas:codigo-de-comercio→ley-de-empresas-unipersonales-de-responsabilidad-limitada» :
    fallasGrupo «ley-de-empresas-unipersonales-de-responsabilidad-limitada» «r:codigo-de-comercio→ley-de-empresas-unipersonales-de-responsabilidad-limitada» = «e:codigo-de-comercio→ley-de-empresas-unipersonales-de-responsabilidad-limitada» := by
  decide +kernel

noncomputable def «r:codigo-de-comercio→ley-de-regimen-tributario-interno» : List RefU := [
  { sitio := "art-605", unidad := "", pu := 0 }]
noncomputable def «e:codigo-de-comercio→ley-de-regimen-tributario-interno» : List (String × String × Falla) := []
theorem «citas:codigo-de-comercio→ley-de-regimen-tributario-interno» :
    fallasGrupo «ley-de-regimen-tributario-interno» «r:codigo-de-comercio→ley-de-regimen-tributario-interno» = «e:codigo-de-comercio→ley-de-regimen-tributario-interno» := by
  decide +kernel

noncomputable def «r:codigo-de-comercio→ley-organica-de-defensa-del-consumidor» : List RefU := [
  { sitio := "art-13", unidad := "", pu := 0 }]
noncomputable def «e:codigo-de-comercio→ley-organica-de-defensa-del-consumidor» : List (String × String × Falla) := []
theorem «citas:codigo-de-comercio→ley-organica-de-defensa-del-consumidor» :
    fallasGrupo «ley-organica-de-defensa-del-consumidor» «r:codigo-de-comercio→ley-organica-de-defensa-del-consumidor» = «e:codigo-de-comercio→ley-organica-de-defensa-del-consumidor» := by
  decide +kernel

noncomputable def «r:codigo-de-comercio→ley-organica-de-regulacion-y-control-del-poder-de-mercado» : List RefU := [
  { sitio := "art-13", unidad := "", pu := 0 }]
noncomputable def «e:codigo-de-comercio→ley-organica-de-regulacion-y-control-del-poder-de-mercado» : List (String × String × Falla) := []
theorem «citas:codigo-de-comercio→ley-organica-de-regulacion-y-control-del-poder-de-mercado» :
    fallasGrupo «ley-organica-de-regulacion-y-control-del-poder-de-mercado» «r:codigo-de-comercio→ley-organica-de-regulacion-y-control-del-poder-de-mercado» = «e:codigo-de-comercio→ley-organica-de-regulacion-y-control-del-poder-de-mercado» := by
  decide +kernel

noncomputable def «r:codigo-de-la-ninez-y-adolescencia→codigo-civil» : List RefU := [
  { sitio := "art-104", unidad := "", pu := 0 },
  { sitio := "art-125-innum-1", unidad := "", pu := 0 },
  { sitio := "art-332", unidad := "", pu := 0 },
  { sitio := "art-65", unidad := "", pu := 0 },
  { sitio := "art-66", unidad := "", pu := 0 },
  { sitio := "art-67", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-decimo-primera", unidad := "art-7", pu := 6 },
  { sitio := "art-229", unidad := "art-328", pu := 331 }]
noncomputable def «e:codigo-de-la-ninez-y-adolescencia→codigo-civil» : List (String × String × Falla) := []
theorem «citas:codigo-de-la-ninez-y-adolescencia→codigo-civil» :
    fallasGrupo «codigo-civil» «r:codigo-de-la-ninez-y-adolescencia→codigo-civil» = «e:codigo-de-la-ninez-y-adolescencia→codigo-civil» := by
  decide +kernel

noncomputable def «r:codigo-de-la-ninez-y-adolescencia→codigo-de-la-ninez-y-adolescencia» : List RefU := [
  { sitio := "art-158", unidad := "art-60", pu := 62 },
  { sitio := "art-113", unidad := "art-158", pu := 186 },
  { sitio := "art-158-1", unidad := "art-158", pu := 186 },
  { sitio := "art-158-1", unidad := "art-158", pu := 186 },
  { sitio := "art-158-1", unidad := "art-158", pu := 186 },
  { sitio := "art-158-2", unidad := "art-158", pu := 186 },
  { sitio := "art-162", unidad := "art-158-4", pu := 190 },
  { sitio := "art-286", unidad := "art-163", pu := 196 },
  { sitio := "art-285", unidad := "art-164", pu := 197 },
  { sitio := "art-286", unidad := "art-166", pu := 199 },
  { sitio := "art-288", unidad := "art-183", pu := 220 },
  { sitio := "art-252", unidad := "art-248", pu := 287 },
  { sitio := "art-113", unidad := "art-268", pu := 307 },
  { sitio := "art-158-5", unidad := "art-268", pu := 307 },
  { sitio := "art-218-1", unidad := "art-268", pu := 307 },
  { sitio := "art-285", unidad := "art-277", pu := 317 },
  { sitio := "art-370", unidad := "art-319", pu := 360 },
  { sitio := "art-286", unidad := "art-131", pu := 507 },
  { sitio := "disposicion-transitoria-decimo-cuarta", unidad := "art-139", pu := 507 }]
noncomputable def «e:codigo-de-la-ninez-y-adolescencia→codigo-de-la-ninez-y-adolescencia» : List (String × String × Falla) := [
  ("art-285", "art-277", .derogado),
  ("art-286", "art-131", .inexistente),
  ("disposicion-transitoria-decimo-cuarta", "art-139", .inexistente)]
theorem «citas:codigo-de-la-ninez-y-adolescencia→codigo-de-la-ninez-y-adolescencia» :
    fallasGrupo «codigo-de-la-ninez-y-adolescencia» «r:codigo-de-la-ninez-y-adolescencia→codigo-de-la-ninez-y-adolescencia» = «e:codigo-de-la-ninez-y-adolescencia→codigo-de-la-ninez-y-adolescencia» := by
  decide +kernel

noncomputable def «r:codigo-de-la-ninez-y-adolescencia→codigo-de-la-ninez-y-adolescencia·imp» : List RefU := [
  { sitio := "art-325", unidad := "art-5", pu := 4 },
  { sitio := "art-253", unidad := "art-30", pu := 29 },
  { sitio := "art-250", unidad := "art-46", pu := 46 },
  { sitio := "art-251", unidad := "art-53", pu := 55 },
  { sitio := "art-86", unidad := "art-82", pu := 87 },
  { sitio := "art-118", unidad := "art-106", pu := 111 },
  { sitio := "art-123", unidad := "art-106", pu := 111 },
  { sitio := "art-112", unidad := "art-113", pu := 118 },
  { sitio := "art-178", unidad := "art-115", pu := 120 },
  { sitio := "art-177", unidad := "art-157", pu := 185 },
  { sitio := "art-158-4", unidad := "art-158", pu := 186 },
  { sitio := "art-177", unidad := "art-159", pu := 192 },
  { sitio := "art-182", unidad := "art-159", pu := 192 },
  { sitio := "art-177", unidad := "art-160", pu := 193 },
  { sitio := "art-177", unidad := "art-161", pu := 194 },
  { sitio := "art-182", unidad := "art-182", pu := 219 },
  { sitio := "art-288", unidad := "art-184", pu := 221 },
  { sitio := "art-253", unidad := "art-211", pu := 249 },
  { sitio := "art-251", unidad := "art-248", pu := 287 },
  { sitio := "art-252", unidad := "art-248", pu := 287 },
  { sitio := "art-253", unidad := "art-248", pu := 287 },
  { sitio := "art-244", unidad := "art-249", pu := 288 },
  { sitio := "art-307", unidad := "art-326", pu := 367 },
  { sitio := "art-325", unidad := "art-328", pu := 369 },
  { sitio := "art-325", unidad := "art-329", pu := 370 },
  { sitio := "art-149", unidad := "art-129", pu := 507 },
  { sitio := "art-149", unidad := "art-131", pu := 507 },
  { sitio := "art-149", unidad := "art-131", pu := 507 }]
noncomputable def «e:codigo-de-la-ninez-y-adolescencia→codigo-de-la-ninez-y-adolescencia·imp» : List (String × String × Falla) := [
  ("art-118", "art-106", .inconstitucional),
  ("art-123", "art-106", .inconstitucional),
  ("art-149", "art-129", .inexistente),
  ("art-149", "art-131", .inexistente),
  ("art-149", "art-131", .inexistente)]
theorem «citas:codigo-de-la-ninez-y-adolescencia→codigo-de-la-ninez-y-adolescencia·imp» :
    fallasGrupo «codigo-de-la-ninez-y-adolescencia» «r:codigo-de-la-ninez-y-adolescencia→codigo-de-la-ninez-y-adolescencia·imp» = «e:codigo-de-la-ninez-y-adolescencia→codigo-de-la-ninez-y-adolescencia·imp» := by
  decide +kernel

noncomputable def «r:codigo-de-la-ninez-y-adolescencia→codigo-organico-administrativo» : List RefU := [
  { sitio := "art-168-4", unidad := "", pu := 0 }]
noncomputable def «e:codigo-de-la-ninez-y-adolescencia→codigo-organico-administrativo» : List (String × String × Falla) := []
theorem «citas:codigo-de-la-ninez-y-adolescencia→codigo-organico-administrativo» :
    fallasGrupo «codigo-organico-administrativo» «r:codigo-de-la-ninez-y-adolescencia→codigo-organico-administrativo» = «e:codigo-de-la-ninez-y-adolescencia→codigo-organico-administrativo» := by
  decide +kernel

noncomputable def «r:codigo-de-la-ninez-y-adolescencia→codigo-organico-de-la-funcion-judicial» : List RefU := [
  { sitio := "art-260", unidad := "", pu := 0 },
  { sitio := "art-342", unidad := "", pu := 0 },
  { sitio := "art-252", unidad := "art-105", pu := 110 }]
noncomputable def «e:codigo-de-la-ninez-y-adolescencia→codigo-organico-de-la-funcion-judicial» : List (String × String × Falla) := []
theorem «citas:codigo-de-la-ninez-y-adolescencia→codigo-organico-de-la-funcion-judicial» :
    fallasGrupo «codigo-organico-de-la-funcion-judicial» «r:codigo-de-la-ninez-y-adolescencia→codigo-organico-de-la-funcion-judicial» = «e:codigo-de-la-ninez-y-adolescencia→codigo-organico-de-la-funcion-judicial» := by
  decide +kernel

noncomputable def «r:codigo-de-la-ninez-y-adolescencia→codigo-organico-general-de-procesos» : List RefU := [
  { sitio := "art-125-innum-26", unidad := "", pu := 0 },
  { sitio := "art-158-4", unidad := "", pu := 0 },
  { sitio := "art-257", unidad := "", pu := 0 },
  { sitio := "art-284", unidad := "", pu := 0 },
  { sitio := "art-287", unidad := "", pu := 0 }]
noncomputable def «e:codigo-de-la-ninez-y-adolescencia→codigo-organico-general-de-procesos» : List (String × String × Falla) := []
theorem «citas:codigo-de-la-ninez-y-adolescencia→codigo-organico-general-de-procesos» :
    fallasGrupo «codigo-organico-general-de-procesos» «r:codigo-de-la-ninez-y-adolescencia→codigo-organico-general-de-procesos» = «e:codigo-de-la-ninez-y-adolescencia→codigo-organico-general-de-procesos» := by
  decide +kernel

noncomputable def «r:codigo-de-la-ninez-y-adolescencia→codigo-organico-integral-penal» : List RefU := [
  { sitio := "art-306", unidad := "", pu := 0 },
  { sitio := "art-308", unidad := "", pu := 0 },
  { sitio := "art-327", unidad := "", pu := 0 },
  { sitio := "art-330", unidad := "", pu := 0 },
  { sitio := "art-342", unidad := "", pu := 0 },
  { sitio := "art-354", unidad := "", pu := 0 },
  { sitio := "art-359", unidad := "", pu := 0 },
  { sitio := "art-366", unidad := "", pu := 0 },
  { sitio := "art-370", unidad := "", pu := 0 },
  { sitio := "art-385", unidad := "", pu := 0 },
  { sitio := "art-423", unidad := "", pu := 0 }]
noncomputable def «e:codigo-de-la-ninez-y-adolescencia→codigo-organico-integral-penal» : List (String × String × Falla) := []
theorem «citas:codigo-de-la-ninez-y-adolescencia→codigo-organico-integral-penal» :
    fallasGrupo «codigo-organico-integral-penal» «r:codigo-de-la-ninez-y-adolescencia→codigo-organico-integral-penal» = «e:codigo-de-la-ninez-y-adolescencia→codigo-organico-integral-penal» := by
  decide +kernel

noncomputable def «r:codigo-de-la-ninez-y-adolescencia→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-105", unidad := "", pu := 0 },
  { sitio := "art-15", unidad := "", pu := 0 },
  { sitio := "art-208", unidad := "", pu := 0 },
  { sitio := "art-212", unidad := "", pu := 0 },
  { sitio := "art-30-1", unidad := "", pu := 0 },
  { sitio := "art-317", unidad := "", pu := 0 },
  { sitio := "art-371", unidad := "", pu := 0 },
  { sitio := "art-415", unidad := "", pu := 0 },
  { sitio := "art-44", unidad := "", pu := 0 }]
noncomputable def «e:codigo-de-la-ninez-y-adolescencia→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:codigo-de-la-ninez-y-adolescencia→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:codigo-de-la-ninez-y-adolescencia→constitucion-de-la-republica-del-ecuador» = «e:codigo-de-la-ninez-y-adolescencia→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:codigo-del-trabajo→codigo-civil» : List RefU := [
  { sitio := "art-380", unidad := "", pu := 0 },
  { sitio := "art-382", unidad := "", pu := 0 },
  { sitio := "art-6", unidad := "", pu := 0 }]
noncomputable def «e:codigo-del-trabajo→codigo-civil» : List (String × String × Falla) := []
theorem «citas:codigo-del-trabajo→codigo-civil» :
    fallasGrupo «codigo-civil» «r:codigo-del-trabajo→codigo-civil» = «e:codigo-del-trabajo→codigo-civil» := by
  decide +kernel

noncomputable def «r:codigo-del-trabajo→codigo-de-la-ninez-y-adolescencia» : List RefU := [
  { sitio := "art-134", unidad := "", pu := 0 },
  { sitio := "art-138", unidad := "", pu := 0 },
  { sitio := "art-149", unidad := "", pu := 0 },
  { sitio := "art-138", unidad := "art-87", pu := 92 },
  { sitio := "disposicion-transitoria-unica", unidad := "art-87", pu := 92 },
  { sitio := "art-168", unidad := "art-90", pu := 95 },
  { sitio := "art-134", unidad := "art-95", pu := 100 },
  { sitio := "art-135", unidad := "art-95", pu := 100 },
  { sitio := "art-148", unidad := "art-95", pu := 100 },
  { sitio := "art-156", unidad := "art-95", pu := 100 },
  { sitio := "art-628", unidad := "art-95", pu := 100 }]
noncomputable def «e:codigo-del-trabajo→codigo-de-la-ninez-y-adolescencia» : List (String × String × Falla) := []
theorem «citas:codigo-del-trabajo→codigo-de-la-ninez-y-adolescencia» :
    fallasGrupo «codigo-de-la-ninez-y-adolescencia» «r:codigo-del-trabajo→codigo-de-la-ninez-y-adolescencia» = «e:codigo-del-trabajo→codigo-de-la-ninez-y-adolescencia» := by
  decide +kernel

noncomputable def «r:codigo-del-trabajo→codigo-del-trabajo» : List RefU := [
  { sitio := "art-307", unidad := "art-10", pu := 9 },
  { sitio := "art-154", unidad := "art-14", pu := 13 },
  { sitio := "art-174", unidad := "art-14", pu := 13 },
  { sitio := "art-180", unidad := "art-14", pu := 13 },
  { sitio := "art-152-1", unidad := "art-17", pu := 18 },
  { sitio := "art-34-4", unidad := "art-19", pu := 20 },
  { sitio := "art-42-1", unidad := "art-19", pu := 20 },
  { sitio := "art-42", unidad := "art-38", pu := 44 },
  { sitio := "art-246", unidad := "art-40", pu := 46 },
  { sitio := "art-301", unidad := "art-40", pu := 46 },
  { sitio := "art-162", unidad := "art-42", pu := 48 },
  { sitio := "art-34-4", unidad := "art-42", pu := 48 },
  { sitio := "art-90", unidad := "art-42", pu := 48 },
  { sitio := "art-162", unidad := "art-45", pu := 55 },
  { sitio := "art-55", unidad := "art-47", pu := 58 },
  { sitio := "art-55", unidad := "art-49", pu := 62 },
  { sitio := "art-173", unidad := "art-52", pu := 65 },
  { sitio := "art-56", unidad := "art-52", pu := 65 },
  { sitio := "art-62", unidad := "art-52", pu := 65 },
  { sitio := "art-68", unidad := "art-52", pu := 65 },
  { sitio := "art-47-2", unidad := "art-55", pu := 68 },
  { sitio := "art-224", unidad := "art-65", pu := 78 },
  { sitio := "art-67", unidad := "art-65", pu := 78 },
  { sitio := "art-93", unidad := "art-65", pu := 78 },
  { sitio := "art-76", unidad := "art-71", pu := 84 },
  { sitio := "art-72", unidad := "art-74", pu := 87 },
  { sitio := "art-323", unidad := "art-82", pu := 95 },
  { sitio := "art-66", unidad := "art-93", pu := 106 },
  { sitio := "art-111", unidad := "art-95", pu := 108 },
  { sitio := "art-196", unidad := "art-95", pu := 108 },
  { sitio := "art-390", unidad := "art-95", pu := 108 },
  { sitio := "art-71", unidad := "art-95", pu := 108 },
  { sitio := "art-107", unidad := "art-97", pu := 110 },
  { sitio := "art-630", unidad := "art-104", pu := 119 },
  { sitio := "art-114", unidad := "art-112", pu := 128 },
  { sitio := "art-81", unidad := "art-117", pu := 133 },
  { sitio := "art-136", unidad := "art-119", pu := 135 },
  { sitio := "art-123", unidad := "art-122", pu := 138 },
  { sitio := "art-42", unidad := "art-122", pu := 138 },
  { sitio := "art-280", unidad := "art-126", pu := 142 },
  { sitio := "art-140", unidad := "art-138", pu := 155 },
  { sitio := "art-156-innum-1", unidad := "art-138", pu := 155 },
  { sitio := "disposicion-transitoria-unica", unidad := "art-138", pu := 155 },
  { sitio := "art-156-innum-2", unidad := "art-143", pu := 160 },
  { sitio := "art-174", unidad := "art-153", pu := 175 },
  { sitio := "art-164", unidad := "art-161", pu := 189 },
  { sitio := "art-170", unidad := "art-169", pu := 197 },
  { sitio := "art-184", unidad := "art-169", pu := 197 },
  { sitio := "art-250", unidad := "art-169", pu := 197 },
  { sitio := "art-154", unidad := "art-172", pu := 200 },
  { sitio := "art-169", unidad := "art-172", pu := 200 },
  { sitio := "art-180", unidad := "art-172", pu := 200 },
  { sitio := "art-182", unidad := "art-172", pu := 200 },
  { sitio := "art-183", unidad := "art-172", pu := 200 },
  { sitio := "art-187", unidad := "art-172", pu := 200 },
  { sitio := "art-329", unidad := "art-172", pu := 200 },
  { sitio := "art-503", unidad := "art-172", pu := 200 },
  { sitio := "art-516", unidad := "art-172", pu := 200 },
  { sitio := "art-621", unidad := "art-172", pu := 200 },
  { sitio := "art-169", unidad := "art-173", pu := 201 },
  { sitio := "art-180", unidad := "art-173", pu := 201 },
  { sitio := "art-183", unidad := "art-173", pu := 201 },
  { sitio := "art-191", unidad := "art-173", pu := 201 },
  { sitio := "art-621", unidad := "art-173", pu := 201 },
  { sitio := "art-176", unidad := "art-179", pu := 207 },
  { sitio := "art-624", unidad := "art-184", pu := 212 },
  { sitio := "art-188", unidad := "art-185", pu := 213 },
  { sitio := "art-193", unidad := "art-185", pu := 213 },
  { sitio := "art-191", unidad := "art-187", pu := 215 },
  { sitio := "art-191", unidad := "art-188", pu := 216 },
  { sitio := "art-193", unidad := "art-188", pu := 216 },
  { sitio := "art-173", unidad := "art-195-3", pu := 226 },
  { sitio := "art-173", unidad := "art-195-3", pu := 226 },
  { sitio := "art-211", unidad := "art-200", pu := 231 },
  { sitio := "art-248", unidad := "art-233", pu := 264 },
  { sitio := "art-259", unidad := "art-252", pu := 284 },
  { sitio := "art-254", unidad := "art-256", pu := 288 },
  { sitio := "art-283", unidad := "art-276", pu := 310 },
  { sitio := "art-282", unidad := "art-279", pu := 313 },
  { sitio := "art-291", unidad := "art-286", pu := 320 },
  { sitio := "art-301", unidad := "art-294", pu := 328 },
  { sitio := "art-307", unidad := "art-316", pu := 351 },
  { sitio := "art-350", unidad := "art-353", pu := 412 },
  { sitio := "art-376", unidad := "art-363", pu := 422 },
  { sitio := "art-382", unidad := "art-369", pu := 428 },
  { sitio := "art-372", unidad := "art-374", pu := 433 },
  { sitio := "art-385", unidad := "art-374", pu := 433 },
  { sitio := "art-382", unidad := "art-377", pu := 436 },
  { sitio := "art-382", unidad := "art-379", pu := 438 },
  { sitio := "art-372", unidad := "art-385", pu := 444 },
  { sitio := "art-372", unidad := "art-398", pu := 457 },
  { sitio := "art-409", unidad := "art-406", pu := 465 },
  { sitio := "art-459", unidad := "art-447", pu := 506 },
  { sitio := "art-459", unidad := "art-447", pu := 506 },
  { sitio := "art-454", unidad := "art-452", pu := 511 },
  { sitio := "art-455", unidad := "art-452", pu := 511 },
  { sitio := "art-459", unidad := "art-452", pu := 511 },
  { sitio := "art-459", unidad := "art-456", pu := 515 },
  { sitio := "art-464", unidad := "art-459", pu := 518 },
  { sitio := "art-489", unidad := "art-469", pu := 528 },
  { sitio := "art-497", unidad := "art-472", pu := 531 },
  { sitio := "art-225", unidad := "art-474", pu := 533 },
  { sitio := "art-230", unidad := "art-476", pu := 535 },
  { sitio := "art-470", unidad := "art-476", pu := 535 },
  { sitio := "art-230", unidad := "art-477", pu := 536 },
  { sitio := "art-230", unidad := "art-478", pu := 537 },
  { sitio := "art-497", unidad := "art-479", pu := 538 },
  { sitio := "art-497", unidad := "art-488", pu := 547 },
  { sitio := "art-471", unidad := "art-497", pu := 556 },
  { sitio := "art-504", unidad := "art-497", pu := 556 },
  { sitio := "art-506", unidad := "art-498", pu := 557 },
  { sitio := "art-505", unidad := "art-499", pu := 558 },
  { sitio := "art-505", unidad := "art-500", pu := 559 },
  { sitio := "art-505", unidad := "art-501", pu := 560 },
  { sitio := "art-489", unidad := "art-502", pu := 561 },
  { sitio := "art-509", unidad := "art-503", pu := 562 },
  { sitio := "art-507", unidad := "art-513", pu := 572 },
  { sitio := "art-508", unidad := "art-514", pu := 573 },
  { sitio := "art-508", unidad := "art-514", pu := 573 },
  { sitio := "art-409", unidad := "art-539", pu := 598 },
  { sitio := "art-545", unidad := "art-542", pu := 601 },
  { sitio := "art-589", unidad := "art-621", pu := 681 },
  { sitio := "art-623", unidad := "art-621", pu := 681 },
  { sitio := "art-105", unidad := "art-628", pu := 688 },
  { sitio := "art-148", unidad := "art-628", pu := 688 },
  { sitio := "art-156", unidad := "art-628", pu := 688 },
  { sitio := "art-412", unidad := "art-628", pu := 688 },
  { sitio := "art-435", unidad := "art-628", pu := 688 },
  { sitio := "art-492", unidad := "art-628", pu := 688 },
  { sitio := "art-52", unidad := "art-628", pu := 688 },
  { sitio := "art-520", unidad := "art-628", pu := 688 },
  { sitio := "art-542", unidad := "art-628", pu := 688 }]
noncomputable def «e:codigo-del-trabajo→codigo-del-trabajo» : List (String × String × Falla) := []
theorem «citas:codigo-del-trabajo→codigo-del-trabajo» :
    fallasGrupo «codigo-del-trabajo» «r:codigo-del-trabajo→codigo-del-trabajo» = «e:codigo-del-trabajo→codigo-del-trabajo» := by
  decide +kernel

noncomputable def «r:codigo-del-trabajo→codigo-del-trabajo·imp» : List RefU := [
  { sitio := "art-47-1", unidad := "art-47", pu := 58 },
  { sitio := "art-60", unidad := "art-55", pu := 68 },
  { sitio := "art-156", unidad := "art-148", pu := 165 },
  { sitio := "art-452", unidad := "art-172", pu := 200 },
  { sitio := "art-16-1", unidad := "art-185", pu := 213 },
  { sitio := "art-195-1", unidad := "art-187", pu := 215 },
  { sitio := "art-202", unidad := "art-200", pu := 231 },
  { sitio := "art-218", unidad := "art-216", pu := 247 },
  { sitio := "art-258", unidad := "art-252", pu := 284 },
  { sitio := "art-304", unidad := "art-302", pu := 336 },
  { sitio := "art-430", unidad := "art-365", pu := 424 }]
noncomputable def «e:codigo-del-trabajo→codigo-del-trabajo·imp» : List (String × String × Falla) := []
theorem «citas:codigo-del-trabajo→codigo-del-trabajo·imp» :
    fallasGrupo «codigo-del-trabajo» «r:codigo-del-trabajo→codigo-del-trabajo·imp» = «e:codigo-del-trabajo→codigo-del-trabajo·imp» := by
  decide +kernel

noncomputable def «r:codigo-del-trabajo→codigo-organico-general-de-procesos» : List RefU := [
  { sitio := "art-195-2", unidad := "", pu := 0 },
  { sitio := "art-195-2", unidad := "", pu := 0 },
  { sitio := "art-572", unidad := "", pu := 0 },
  { sitio := "art-575", unidad := "", pu := 0 },
  { sitio := "art-577", unidad := "", pu := 0 },
  { sitio := "art-6", unidad := "", pu := 0 },
  { sitio := "art-634", unidad := "", pu := 0 }]
noncomputable def «e:codigo-del-trabajo→codigo-organico-general-de-procesos» : List (String × String × Falla) := []
theorem «citas:codigo-del-trabajo→codigo-organico-general-de-procesos» :
    fallasGrupo «codigo-organico-general-de-procesos» «r:codigo-del-trabajo→codigo-organico-general-de-procesos» = «e:codigo-del-trabajo→codigo-organico-general-de-procesos» := by
  decide +kernel

noncomputable def «r:codigo-del-trabajo→codigo-organico-integral-penal» : List RefU := [
  { sitio := "art-195-3", unidad := "", pu := 0 }]
noncomputable def «e:codigo-del-trabajo→codigo-organico-integral-penal» : List (String × String × Falla) := []
theorem «citas:codigo-del-trabajo→codigo-organico-integral-penal» :
    fallasGrupo «codigo-organico-integral-penal» «r:codigo-del-trabajo→codigo-organico-integral-penal» = «e:codigo-del-trabajo→codigo-organico-integral-penal» := by
  decide +kernel

noncomputable def «r:codigo-del-trabajo→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-2", unidad := "", pu := 0 },
  { sitio := "art-23-1", unidad := "", pu := 0 },
  { sitio := "art-81", unidad := "", pu := 0 }]
noncomputable def «e:codigo-del-trabajo→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:codigo-del-trabajo→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:codigo-del-trabajo→constitucion-de-la-republica-del-ecuador» = «e:codigo-del-trabajo→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:codigo-del-trabajo→ley-de-defensa-del-artesano» : List RefU := [
  { sitio := "art-293", unidad := "", pu := 0 },
  { sitio := "art-303", unidad := "", pu := 0 }]
noncomputable def «e:codigo-del-trabajo→ley-de-defensa-del-artesano» : List (String × String × Falla) := []
theorem «citas:codigo-del-trabajo→ley-de-defensa-del-artesano» :
    fallasGrupo «ley-de-defensa-del-artesano» «r:codigo-del-trabajo→ley-de-defensa-del-artesano» = «e:codigo-del-trabajo→ley-de-defensa-del-artesano» := by
  decide +kernel

noncomputable def «r:codigo-del-trabajo→ley-de-seguridad-social» : List RefU := [
  { sitio := "art-153", unidad := "", pu := 0 }]
noncomputable def «e:codigo-del-trabajo→ley-de-seguridad-social» : List (String × String × Falla) := []
theorem «citas:codigo-del-trabajo→ley-de-seguridad-social» :
    fallasGrupo «ley-de-seguridad-social» «r:codigo-del-trabajo→ley-de-seguridad-social» = «e:codigo-del-trabajo→ley-de-seguridad-social» := by
  decide +kernel

noncomputable def «r:codigo-del-trabajo→ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion» : List RefU := [
  { sitio := "art-43", unidad := "", pu := 0 },
  { sitio := "art-43", unidad := "", pu := 0 },
  { sitio := "art-44", unidad := "", pu := 0 },
  { sitio := "art-43", unidad := "art-57", pu := 56 }]
noncomputable def «e:codigo-del-trabajo→ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion» : List (String × String × Falla) := []
theorem «citas:codigo-del-trabajo→ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion» :
    fallasGrupo «ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion» «r:codigo-del-trabajo→ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion» = «e:codigo-del-trabajo→ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion» := by
  decide +kernel

noncomputable def «r:codigo-del-trabajo→ley-organica-del-servicio-publico» : List RefU := [
  { sitio := "art-118", unidad := "", pu := 0 }]
noncomputable def «e:codigo-del-trabajo→ley-organica-del-servicio-publico» : List (String × String × Falla) := []
theorem «citas:codigo-del-trabajo→ley-organica-del-servicio-publico» :
    fallasGrupo «ley-organica-del-servicio-publico» «r:codigo-del-trabajo→ley-organica-del-servicio-publico» = «e:codigo-del-trabajo→ley-organica-del-servicio-publico» := by
  decide +kernel

noncomputable def «r:codigo-del-trabajo→ley-para-la-transformacion-economica-del-ecuador-ley-trole-i» : List RefU := [
  { sitio := "art-117", unidad := "", pu := 0 }]
noncomputable def «e:codigo-del-trabajo→ley-para-la-transformacion-economica-del-ecuador-ley-trole-i» : List (String × String × Falla) := []
theorem «citas:codigo-del-trabajo→ley-para-la-transformacion-economica-del-ecuador-ley-trole-i» :
    fallasGrupo «ley-para-la-transformacion-economica-del-ecuador-ley-trole-i» «r:codigo-del-trabajo→ley-para-la-transformacion-economica-del-ecuador-ley-trole-i» = «e:codigo-del-trabajo→ley-para-la-transformacion-economica-del-ecuador-ley-trole-i» := by
  decide +kernel

noncomputable def «r:codigo-organico-administrativo→codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion» : List RefU := [
  { sitio := "disposicion-general-cuarta", unidad := "", pu := 0 },
  { sitio := "disposicion-general-sexta", unidad := "", pu := 0 }]
noncomputable def «e:codigo-organico-administrativo→codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion» : List (String × String × Falla) := []
theorem «citas:codigo-organico-administrativo→codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion» :
    fallasGrupo «codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion» «r:codigo-organico-administrativo→codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion» = «e:codigo-organico-administrativo→codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion» := by
  decide +kernel

noncomputable def «r:codigo-organico-administrativo→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» : List RefU := [
  { sitio := "art-27", unidad := "art-3", pu := 2 }]
noncomputable def «e:codigo-organico-administrativo→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» : List (String × String × Falla) := []
theorem «citas:codigo-organico-administrativo→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» :
    fallasGrupo «codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» «r:codigo-organico-administrativo→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» = «e:codigo-organico-administrativo→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» := by
  decide +kernel

noncomputable def «r:codigo-organico-administrativo→codigo-organico-general-de-procesos» : List RefU := [
  { sitio := "art-344", unidad := "", pu := 0 },
  { sitio := "art-85", unidad := "", pu := 0 }]
noncomputable def «e:codigo-organico-administrativo→codigo-organico-general-de-procesos» : List (String × String × Falla) := []
theorem «citas:codigo-organico-administrativo→codigo-organico-general-de-procesos» :
    fallasGrupo «codigo-organico-general-de-procesos» «r:codigo-organico-administrativo→codigo-organico-general-de-procesos» = «e:codigo-organico-administrativo→codigo-organico-general-de-procesos» := by
  decide +kernel

noncomputable def «r:codigo-organico-administrativo→codigo-tributario» : List RefU := [
  { sitio := "disposicion-general-tercera", unidad := "", pu := 0 }]
noncomputable def «e:codigo-organico-administrativo→codigo-tributario» : List (String × String × Falla) := []
theorem «citas:codigo-organico-administrativo→codigo-tributario» :
    fallasGrupo «codigo-tributario» «r:codigo-organico-administrativo→codigo-tributario» = «e:codigo-organico-administrativo→codigo-tributario» := by
  decide +kernel

noncomputable def resumenS000 : ResumenCitas :=
  sumarResumenCitas [
    resumenGrupo true «r:codigo-civil→codigo-civil».length «e:codigo-civil→codigo-civil»,
    resumenGrupo true «r:codigo-civil→codigo-civil·imp».length «e:codigo-civil→codigo-civil·imp»,
    resumenGrupo false «r:codigo-civil→codigo-de-comercio».length «e:codigo-civil→codigo-de-comercio»,
    resumenGrupo false «r:codigo-civil→codigo-de-la-ninez-y-adolescencia».length «e:codigo-civil→codigo-de-la-ninez-y-adolescencia»,
    resumenGrupo false «r:codigo-civil→codigo-del-trabajo».length «e:codigo-civil→codigo-del-trabajo»,
    resumenGrupo false «r:codigo-civil→codigo-organico-general-de-procesos».length «e:codigo-civil→codigo-organico-general-de-procesos»,
    resumenGrupo false «r:codigo-civil→codigo-organico-integral-penal».length «e:codigo-civil→codigo-organico-integral-penal»,
    resumenGrupo false «r:codigo-civil→codigo-organico-monetario-y-financiero».length «e:codigo-civil→codigo-organico-monetario-y-financiero»,
    resumenGrupo false «r:codigo-civil→constitucion-de-la-republica-del-ecuador».length «e:codigo-civil→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo false «r:codigo-civil→ley-de-inquilinato».length «e:codigo-civil→ley-de-inquilinato»,
    resumenGrupo false «r:codigo-civil→ley-notarial».length «e:codigo-civil→ley-notarial»,
    resumenGrupo false «r:codigo-de-comercio→codigo-civil».length «e:codigo-de-comercio→codigo-civil»,
    resumenGrupo true «r:codigo-de-comercio→codigo-de-comercio».length «e:codigo-de-comercio→codigo-de-comercio»,
    resumenGrupo true «r:codigo-de-comercio→codigo-de-comercio·imp».length «e:codigo-de-comercio→codigo-de-comercio·imp»,
    resumenGrupo false «r:codigo-de-comercio→codigo-de-la-ninez-y-adolescencia».length «e:codigo-de-comercio→codigo-de-la-ninez-y-adolescencia»,
    resumenGrupo false «r:codigo-de-comercio→codigo-del-trabajo».length «e:codigo-de-comercio→codigo-del-trabajo»,
    resumenGrupo false «r:codigo-de-comercio→codigo-organico-general-de-procesos».length «e:codigo-de-comercio→codigo-organico-general-de-procesos»,
    resumenGrupo false «r:codigo-de-comercio→codigo-organico-integral-penal».length «e:codigo-de-comercio→codigo-organico-integral-penal»,
    resumenGrupo false «r:codigo-de-comercio→codigo-organico-monetario-y-financiero».length «e:codigo-de-comercio→codigo-organico-monetario-y-financiero»,
    resumenGrupo false «r:codigo-de-comercio→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos».length «e:codigo-de-comercio→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos»,
    resumenGrupo false «r:codigo-de-comercio→ley-de-companias».length «e:codigo-de-comercio→ley-de-companias»,
    resumenGrupo false «r:codigo-de-comercio→ley-de-empresas-unipersonales-de-responsabilidad-limitada».length «e:codigo-de-comercio→ley-de-empresas-unipersonales-de-responsabilidad-limitada»,
    resumenGrupo false «r:codigo-de-comercio→ley-de-regimen-tributario-interno».length «e:codigo-de-comercio→ley-de-regimen-tributario-interno»,
    resumenGrupo false «r:codigo-de-comercio→ley-organica-de-defensa-del-consumidor».length «e:codigo-de-comercio→ley-organica-de-defensa-del-consumidor»,
    resumenGrupo false «r:codigo-de-comercio→ley-organica-de-regulacion-y-control-del-poder-de-mercado».length «e:codigo-de-comercio→ley-organica-de-regulacion-y-control-del-poder-de-mercado»,
    resumenGrupo false «r:codigo-de-la-ninez-y-adolescencia→codigo-civil».length «e:codigo-de-la-ninez-y-adolescencia→codigo-civil»,
    resumenGrupo true «r:codigo-de-la-ninez-y-adolescencia→codigo-de-la-ninez-y-adolescencia».length «e:codigo-de-la-ninez-y-adolescencia→codigo-de-la-ninez-y-adolescencia»,
    resumenGrupo true «r:codigo-de-la-ninez-y-adolescencia→codigo-de-la-ninez-y-adolescencia·imp».length «e:codigo-de-la-ninez-y-adolescencia→codigo-de-la-ninez-y-adolescencia·imp»,
    resumenGrupo false «r:codigo-de-la-ninez-y-adolescencia→codigo-organico-administrativo».length «e:codigo-de-la-ninez-y-adolescencia→codigo-organico-administrativo»,
    resumenGrupo false «r:codigo-de-la-ninez-y-adolescencia→codigo-organico-de-la-funcion-judicial».length «e:codigo-de-la-ninez-y-adolescencia→codigo-organico-de-la-funcion-judicial»,
    resumenGrupo false «r:codigo-de-la-ninez-y-adolescencia→codigo-organico-general-de-procesos».length «e:codigo-de-la-ninez-y-adolescencia→codigo-organico-general-de-procesos»,
    resumenGrupo false «r:codigo-de-la-ninez-y-adolescencia→codigo-organico-integral-penal».length «e:codigo-de-la-ninez-y-adolescencia→codigo-organico-integral-penal»,
    resumenGrupo false «r:codigo-de-la-ninez-y-adolescencia→constitucion-de-la-republica-del-ecuador».length «e:codigo-de-la-ninez-y-adolescencia→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo false «r:codigo-del-trabajo→codigo-civil».length «e:codigo-del-trabajo→codigo-civil»,
    resumenGrupo false «r:codigo-del-trabajo→codigo-de-la-ninez-y-adolescencia».length «e:codigo-del-trabajo→codigo-de-la-ninez-y-adolescencia»,
    resumenGrupo true «r:codigo-del-trabajo→codigo-del-trabajo».length «e:codigo-del-trabajo→codigo-del-trabajo»,
    resumenGrupo true «r:codigo-del-trabajo→codigo-del-trabajo·imp».length «e:codigo-del-trabajo→codigo-del-trabajo·imp»,
    resumenGrupo false «r:codigo-del-trabajo→codigo-organico-general-de-procesos».length «e:codigo-del-trabajo→codigo-organico-general-de-procesos»,
    resumenGrupo false «r:codigo-del-trabajo→codigo-organico-integral-penal».length «e:codigo-del-trabajo→codigo-organico-integral-penal»,
    resumenGrupo false «r:codigo-del-trabajo→constitucion-de-la-republica-del-ecuador».length «e:codigo-del-trabajo→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo false «r:codigo-del-trabajo→ley-de-defensa-del-artesano».length «e:codigo-del-trabajo→ley-de-defensa-del-artesano»,
    resumenGrupo false «r:codigo-del-trabajo→ley-de-seguridad-social».length «e:codigo-del-trabajo→ley-de-seguridad-social»,
    resumenGrupo false «r:codigo-del-trabajo→ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion».length «e:codigo-del-trabajo→ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion»,
    resumenGrupo false «r:codigo-del-trabajo→ley-organica-del-servicio-publico».length «e:codigo-del-trabajo→ley-organica-del-servicio-publico»,
    resumenGrupo false «r:codigo-del-trabajo→ley-para-la-transformacion-economica-del-ecuador-ley-trole-i».length «e:codigo-del-trabajo→ley-para-la-transformacion-economica-del-ecuador-ley-trole-i»,
    resumenGrupo false «r:codigo-organico-administrativo→codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion».length «e:codigo-organico-administrativo→codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion»,
    resumenGrupo false «r:codigo-organico-administrativo→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion».length «e:codigo-organico-administrativo→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion»,
    resumenGrupo false «r:codigo-organico-administrativo→codigo-organico-general-de-procesos».length «e:codigo-organico-administrativo→codigo-organico-general-de-procesos»,
    resumenGrupo false «r:codigo-organico-administrativo→codigo-tributario».length «e:codigo-organico-administrativo→codigo-tributario»]
theorem resumen_S000_exacto : resumenS000 = { totalRefs := 646, internas := 459, externas := 187, validas := 627, inexistentes := 5, derogadas := 2, inconstitucionales := 12, erroresPosicion := 0, normasFuera := 0 } := by
  decide +kernel

end LeyesEc.Citas
