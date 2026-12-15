-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A2.LeyesEspecialesA2
open LeyesEc.Ejecutable.A2.LeyesEspecialesA2

-- Falsa (regresión P0-03): USD 253,00 (25300) vulnera el piso mínimo del 55 % sobre USD 460,01 (25300,55)
example : remuneracionReduccionAHCentavos 46001 5000 = some 25300 := by decide +kernel
