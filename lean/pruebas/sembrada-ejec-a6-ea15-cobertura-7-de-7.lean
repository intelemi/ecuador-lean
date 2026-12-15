-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6.EducacionCulturaDeporte
open LeyesEc.Ejecutable.A6.EducacionCulturaDeporte

-- Falsa (EA15): no todas las 7 faltas de art. 211 están cubiertas directamente en art. 212
example : todasFaltasArt211.all (fun f => (sancionDirectaArt212 f).isSome) = true := by decide +kernel
