-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A3.LeyesEspecialesA3
open LeyesEc.Ejecutable.A3.LeyesEspecialesA3

-- Falsa (EA06 dirección 1): cruce de año calendario (2025-11-01 -> 2026-02-01) diverge entre art. 56 y art. 56-3
example :
    esReincidenteCalidadArt56 ⟨⟨2025, 11, 1⟩, ⟨2026, 2, 1⟩, true, true⟩ =
    esReincidenteCalidadArt56i3 ⟨⟨2025, 11, 1⟩, ⟨2026, 2, 1⟩, true, true⟩ := by decide +kernel
