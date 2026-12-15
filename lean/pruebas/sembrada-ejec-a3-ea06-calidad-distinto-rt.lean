-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A3.LeyesEspecialesA3
open LeyesEc.Ejecutable.A3.LeyesEspecialesA3

-- Falsa (EA06 dirección 2): mismo año calendario con distinto Reglamento Técnico diverge entre art. 56 y art. 56-3
example :
    esReincidenteCalidadArt56 ⟨⟨2026, 2, 1⟩, ⟨2026, 5, 1⟩, true, false⟩ =
    esReincidenteCalidadArt56i3 ⟨⟨2026, 2, 1⟩, ⟨2026, 5, 1⟩, true, false⟩ := by decide +kernel
