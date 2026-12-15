-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6.TelecomComunicacionPostal
open LeyesEc.Ejecutable.A6.TelecomComunicacionPostal

-- Falsa: asignación pública del 11 % infringe el tope del 10 % de LOC art. 106
example : cumpleEspectroLOC106 34 11 55 = true := by decide +kernel
