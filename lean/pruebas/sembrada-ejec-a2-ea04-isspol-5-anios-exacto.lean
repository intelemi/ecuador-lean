-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A2.IssfaIsspol
open LeyesEc.Ejecutable.A2.IssfaIsspol

-- Falsa (EA04 ISSPOL): (5 años, 0 días) en régimen permanente cae en discontinuidad literal de cuantía
example : clasificarCuantiaMontepioIsspol .ingresoPostOct2016 ⟨5, 0⟩ = .montepioBaseInvalidez := by
  decide +kernel
