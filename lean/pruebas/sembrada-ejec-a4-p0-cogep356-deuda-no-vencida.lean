-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4.Cogep
open LeyesEc.Ejecutable.A4.Cogep

-- Falsa (P0-07): COGEP art. 356 exige deuda líquida, exigible y de plazo vencido
example : monitorioAdmisibleCOGEP ⟨100000, 46000, false, false, true⟩ = some true := by decide +kernel
