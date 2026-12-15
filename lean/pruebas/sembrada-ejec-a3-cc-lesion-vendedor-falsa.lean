-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A3.CodigoCivil
open LeyesEc.Ejecutable.A3.CodigoCivil

-- Falsa: vender un inmueble a USD 49,99 con justo precio USD 100,00 (< mitad) sí causa lesión enorme
example : evaluarLesionEnormeCC 4999 10000 true false = .sinLesionEnorme := by decide +kernel
