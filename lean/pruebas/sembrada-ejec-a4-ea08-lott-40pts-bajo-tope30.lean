-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4.TransitoEspecialesA4
open LeyesEc.Ejecutable.A4.TransitoEspecialesA4

-- Falsa (EA08): 3 ciclos obligatorios art. 98-a suman 40 puntos (> tope absoluto 30 puntos art. 98 inc. 5)
example : art98aRespetaTopeArt98 3 = true := by decide +kernel
