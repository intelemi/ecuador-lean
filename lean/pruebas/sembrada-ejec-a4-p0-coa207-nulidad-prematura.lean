-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4.Coa
open LeyesEc.Ejecutable.A4.Coa

-- Falsa (P0-08): antes de vencer los 30 días hábiles no ha nacido acto presunto (no puede calificarse inejecutable)
example : evaluarSilencioAdministrativoCOA ⟨false, none, false, true⟩ = .inejecutableVicioNulidad := by
  decide +kernel
