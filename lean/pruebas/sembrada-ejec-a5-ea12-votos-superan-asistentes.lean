-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.ConstitucionLofl
open LeyesEc.Ejecutable.A5.ConstitucionLofl

-- Falsa (P0-07, Astra #1): imposible ratificar con 100 votos y 1 asistente
example :
    evaluarObjecionPresidencial ⟨.parcial, .ratificar, 137, 1, 100, ⟨2026, 1, 1⟩, ⟨2026, 1, 2⟩, false, .sinInconstitucionalidad, none⟩ =
      .ratificadoConsensuado := by
  decide +kernel
