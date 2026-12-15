-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.ConstitucionLofl
open LeyesEc.Ejecutable.A5.ConstitucionLofl

-- Falsa (P0-07, Astra #2): sesión con 60 asistentes (< mayoría absoluta 70) carece de quórum (LOFL art. 7)
example :
    evaluarObjecionPresidencial ⟨.parcial, .allanarse, 137, 60, 60, ⟨2026, 1, 1⟩, ⟨2026, 1, 2⟩, false, .sinInconstitucionalidad, none⟩ =
      .allanadoEnmendado := by
  decide +kernel
