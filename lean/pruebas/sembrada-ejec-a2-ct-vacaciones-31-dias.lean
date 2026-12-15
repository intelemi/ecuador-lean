-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A2.CodigoTrabajo
open LeyesEc.Ejecutable.A2.CodigoTrabajo

-- Falsa (régimen legal supletorio sin mejora contractual): el art. 69 CT fija tope supletorio de 30 días
example : diasVacacionesLegalesMinimasSinMejoraCT 45 25 = 31 := by decide +kernel
