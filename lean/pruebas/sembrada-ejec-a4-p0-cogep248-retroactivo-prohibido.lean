-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4.Cogep
open LeyesEc.Ejecutable.A4.Cogep

-- Falsa (P0-05): COGEP art. 248 inc. 2 prohíbe declarar el abandono retroactivamente tras petición posterior
example :
    abandonoDeclarableArt245
      ⟨.ordinariaCivilOMercantil, ⟨2025, 1, 15⟩, none, none, ⟨2025, 7, 17⟩, true, false, true⟩ = some true := by
  decide +kernel
