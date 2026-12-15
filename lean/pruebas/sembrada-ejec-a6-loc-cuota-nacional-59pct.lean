-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6.TelecomComunicacionPostal
open LeyesEc.Ejecutable.A6.TelecomComunicacionPostal

-- Falsa: 539/900 (< 60 % horario apto) incumple el mínimo del 60 % de LOC art. 97
example : cumpleCuotaPantallaLOC97 900 539 1200 120 = some true := by decide +kernel
