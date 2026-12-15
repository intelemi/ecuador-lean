-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.ConstitucionLofl
open LeyesEc.Ejecutable.A5.ConstitucionLofl

-- Falsa (EA12): 80 de 137 votos alcanza mayoría absoluta (70) pero NO mayoría calificada (92)
example :
    evaluarObjecionPresidencial ⟨.parcial, .ratificar, 137, 137, 80, ⟨2025, 3, 1⟩, ⟨2025, 3, 20⟩, false, .sinInconstitucionalidad, none⟩ =
      .ratificadoConsensuado := by
  decide +kernel
