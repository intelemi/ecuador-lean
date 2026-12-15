-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.CootadTerritorial
open LeyesEc.Ejecutable.A5.CootadTerritorial

-- Falsa (P0-10, Astra #23): una región con 21 % del territorio nacional incumple COOTAD art. 15 (≤ 20 %)
example : cumpleCreacionTerritorial (.region 2 true 52500 250000 1000000 18000000 true) = some true := by decide +kernel
