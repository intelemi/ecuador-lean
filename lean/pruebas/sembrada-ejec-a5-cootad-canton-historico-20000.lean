-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.CootadTerritorial
open LeyesEc.Ejecutable.A5.CootadTerritorial

-- Falsa (P0-10, Astra #25): parroquia histórica de 20.000 hab / 200 años / pre-1830 sí cumple la excepción art. 22
example :
    cumpleCreacionTerritorial (.canton (.historicoAncestral20k 200 true true) 20000 5000 200 true true) = some false := by
  decide +kernel
