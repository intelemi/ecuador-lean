-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A3.CodigoCivil
open LeyesEc.Ejecutable.A3.CodigoCivil

-- Falsa (P0-05): imposibilidad de obtener prueba escrita es excepción expresa del art. 1728 CC
example :
    evaluarPruebaTestimonialCC ⟨false, false, 50000, false, false, true, some false⟩ = some false := by
  decide +kernel
