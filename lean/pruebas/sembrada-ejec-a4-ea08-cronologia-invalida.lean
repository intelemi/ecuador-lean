-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4.TransitoEspecialesA4
open LeyesEc.Ejecutable.A4.TransitoEspecialesA4

-- Falsa (P1-01): perder el día 500 y recuperar el día 790 viola la suspensión obligatoria de 365 días
example : cronologia3CiclosArt98aValida ⟨1, 61, 62, 426, 500, 790, false⟩ = true := by decide +kernel
