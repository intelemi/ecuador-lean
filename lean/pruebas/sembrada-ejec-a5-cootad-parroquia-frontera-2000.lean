-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.CootadTerritorial
open LeyesEc.Ejecutable.A5.CootadTerritorial

-- Falsa (P0-10, Astra #26): parroquia fronteriza justificada con 2.000 hab sí cumple la excepción art. 26
example :
    cumpleCreacionTerritorial (.parroquiaRural (.amazonicoOFronterizoJustificado2k true) 2000 500 false 0 0 true) = some false := by
  decide +kernel
