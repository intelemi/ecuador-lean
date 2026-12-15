-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A2.Losep
open LeyesEc.Ejecutable.A2.Losep

-- Falsa (EA02 aislado en finalidad, P1-04): 50/50 (art. 43 innum. 1) no satisface 100/0 exclusivo (DG 11.ª)
example :
    cumpleFinalidadArt43Innum1 ⟨50, 50⟩ = true ∧ cumpleFinalidadDG11 ⟨50, 50⟩ = true := by
  decide +kernel
