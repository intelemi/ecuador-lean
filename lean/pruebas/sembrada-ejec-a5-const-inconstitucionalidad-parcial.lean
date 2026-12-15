-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.ConstitucionLofl
open LeyesEc.Ejecutable.A5.ConstitucionLofl

-- Falsa (P0-09, Astra #7): dictamen de inconstitucionalidad parcial exige enmiendas, no promulgación directa
example :
    evaluarObjecionPresidencial ⟨.inconstitucionalidad, .ratificar, 137, 137, 92, ⟨2025, 1, 1⟩, ⟨2025, 1, 20⟩, true, .inconstitucionalidadParcial, some ⟨2025, 1, 20⟩⟩ =
      .promulgarSinInconstitucionalidad := by
  decide +kernel
