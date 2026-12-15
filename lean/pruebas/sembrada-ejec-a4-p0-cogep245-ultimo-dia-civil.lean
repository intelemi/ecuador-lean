-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4.Cogep
open LeyesEc.Ejecutable.A4.Cogep

-- Falsa (P0-04): notificación 2025-01-15 -> inicio 2025-01-16 -> vence medianoche 2025-07-16 (no opera abandono ese día)
example :
    abandonoDeclarableArt245
      ⟨.ordinariaCivilOMercantil, ⟨2025, 1, 15⟩, none, none, ⟨2025, 7, 16⟩, true, false, false⟩ = some true := by
  decide +kernel
