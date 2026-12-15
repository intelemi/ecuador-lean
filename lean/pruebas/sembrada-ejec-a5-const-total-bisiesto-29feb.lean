-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.ConstitucionLofl
open LeyesEc.Ejecutable.A5.ConstitucionLofl

-- Falsa (Astra #8): objeción total de 2024-02-29 no cumple el año civil el 2025-02-27
example :
    evaluarObjecionPresidencial ⟨.total, .ratificar, 137, 137, 92, ⟨2024, 2, 29⟩, ⟨2025, 2, 27⟩, false, .sinInconstitucionalidad, none⟩ =
      .ratificadoConsensuado := by
  decide +kernel
