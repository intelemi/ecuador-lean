-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4.Coa
open LeyesEc.Ejecutable.A4.Coa

-- Falsa (P0-11): COA art. 297 («plazo, no mayor a cinco días») debe figurar en anomaliasTipadoCOA
example : anomaliasTipadoCOA.any (fun n => n.articuloId == "art-297") = false := by decide +kernel
