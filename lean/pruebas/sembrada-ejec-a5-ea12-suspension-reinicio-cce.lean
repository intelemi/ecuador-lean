-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.ConstitucionLofl
open LeyesEc.Ejecutable.A5.ConstitucionLofl

-- Falsa (P1-08, Astra #5): con dictamen notificado el 2025-02-20, el 2025-03-10 está dentro de los 30 días reiniciados
example :
    evaluarObjecionPresidencial ⟨.parcial, .ratificar, 137, 137, 92, ⟨2025, 1, 1⟩, ⟨2025, 3, 10⟩, true, .sinInconstitucionalidad, some ⟨2025, 2, 20⟩⟩ =
      .allanamientoTacitoPorPlazo30d := by
  decide +kernel
