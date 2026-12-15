-- Generado por scripts/generar_lean.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Basic

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Integridad
open LeyesEc

-- ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co · articulo
noncomputable def n1601 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000, 11000, 12000, 13000, 14000, 15000, 16000, 17000, 18000, 19000, 20000, 21000, 22000, 23000, 24000, 25000, 26000, 27000, 28000, 29000, 30000, 31000, 32000, 33000, 34000, 35000, 36000, 37000, 38000, 39000, 40000, 41000, 42000, 43000, 44000, 45000, 46000, 47000, 48000, 49000, 50000, 51000, 52000, 53000, 54000, 55000, 56000, 57000, 58000, 59000, 60000, 61000, 62000, 63000, 64000, 65000, 66000, 67000, 68000, 69000, 70000, 71000, 72000, 73000, 74000, 75000, 76000, 77000, 78000, 79000, 80000, 81000, 82000, 83000, 84000, 85000, 86000, 87000, 88000, 89000, 90000, 91000, 92000, 93000, 94000, 95000, 96000, 97000, 98000, 99000, 100000, 101000, 102000, 103000]
noncomputable def espN1601 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num1601 : analizaNum true n1601 = espN1601 := by
  decide +kernel

-- ley-sustitutiva-a-la-ley-de-creacion-del-fondo-de-vialidad-para-l · articulo
noncomputable def n1602 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000]
noncomputable def espN1602 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num1602 : analizaNum true n1602 = espN1602 := by
  decide +kernel

-- ley-sustitutiva-a-la-ley-de-creacion-del-fondo-de-vialidad-para-l · disposicion-transitoria
noncomputable def n1603 : List Nat := [1000]
noncomputable def espN1603 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num1603 : analizaNum true n1603 = espN1603 := by
  decide +kernel

-- ley-sustitutiva-a-la-ley-de-ejercicio-profesional-de-los-economis · articulo
noncomputable def n1604 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000, 11000]
noncomputable def espN1604 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num1604 : analizaNum true n1604 = espN1604 := by
  decide +kernel

-- ley-sustitutiva-a-la-ley-de-ejercicio-profesional-de-los-economis · disposicion-final
noncomputable def n1605 : List Nat := [1000]
noncomputable def espN1605 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num1605 : analizaNum true n1605 = espN1605 := by
  decide +kernel

-- ley-sustitutiva-a-la-ley-de-ejercicio-profesional-de-los-economis · disposicion-transitoria
noncomputable def n1606 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN1606 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num1606 : analizaNum true n1606 = espN1606 := by
  decide +kernel

-- ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c · articulo
noncomputable def n1607 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000, 11000, 12000, 13000, 14000, 15000, 16000]
noncomputable def espN1607 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num1607 : analizaNum true n1607 = espN1607 := by
  decide +kernel

-- ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c · disposicion-final
noncomputable def n1608 : List Nat := [1000]
noncomputable def espN1608 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num1608 : analizaNum true n1608 = espN1608 := by
  decide +kernel

-- ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c · disposicion-general
noncomputable def n1609 : List Nat := [1000, 2000, 3000]
noncomputable def espN1609 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num1609 : analizaNum true n1609 = espN1609 := by
  decide +kernel

-- ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c · disposicion-transitoria
noncomputable def n1610 : List Nat := [1000, 2000]
noncomputable def espN1610 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num1610 : analizaNum true n1610 = espN1610 := by
  decide +kernel

noncomputable def resumenN013 : ResumenNum :=
  resumenDeInformes [espN1601, espN1602, espN1603, espN1604, espN1605, espN1606, espN1607, espN1608, espN1609, espN1610]
theorem resumen_N013_exacto : resumenN013 = { series := 10, todasOrdenadas := true, seriesConDuplicados := 0, totalDuplicados := 0, seriesConHuecos := 0, totalTramosHuecos := 0 } := by
  decide +kernel

end LeyesEc.Integridad
