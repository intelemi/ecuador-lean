-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.ConstitucionLofl
open LeyesEc.Ejecutable.A5.ConstitucionLofl

-- Falsa (P0-08, Astra #3): el día 1 sin pronunciamiento no opera allanamiento tácito
example :
    evaluarObjecionPresidencial ⟨.parcial, .sinPronunciamiento, 137, 0, 0, ⟨2026, 1, 1⟩, ⟨2026, 1, 2⟩, false, .sinInconstitucionalidad, none⟩ =
      .allanamientoTacitoPorPlazo30d := by
  decide +kernel
