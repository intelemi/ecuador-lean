-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4.DisciplinarioSeguridad
open LeyesEc.Ejecutable.A4.DisciplinarioSeguridad

-- Falsa (P1-02/03): en 365 días exactos existe conflicto en régimen general y CSVP art. 293 sigue vía especial
example :
    evaluarSegundaFaltaGraveCOESCOP ⟨⟨2025, 1, 1⟩, ⟨2026, 1, 1⟩, 2, false⟩ = .fueraDeVentana365dNoActivaArts47_48 ∨
    evaluarSegundaFaltaGraveCOESCOP ⟨⟨2025, 3, 1⟩, ⟨2025, 9, 1⟩, 2, true⟩ = .conflictoEA10Arts47Vs48 := by
  decide +kernel
