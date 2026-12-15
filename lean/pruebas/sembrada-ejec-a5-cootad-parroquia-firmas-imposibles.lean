-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.CootadTerritorial
open LeyesEc.Ejecutable.A5.CootadTerritorial

-- Falsa (Astra #27): firmas superiores al total de mayores de 18 años deben rechazarse (none)
example :
    cumpleCreacionTerritorial (.parroquiaRural .general10k 10000 2000 true 7000 6000 true) = some true := by
  decide +kernel
