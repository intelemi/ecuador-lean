-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4.Cogep
open LeyesEc.Ejecutable.A4.Cogep

-- Falsa (P0-06): COGEP art. 137 prohíbe apremio personal contra obligados subsidiarios y garantes
example :
    evaluarApremioPersonalCOGEP ⟨true, false, 3, false, false, false, 0⟩ = .apremioTotalHastaDias 30 := by
  decide +kernel
