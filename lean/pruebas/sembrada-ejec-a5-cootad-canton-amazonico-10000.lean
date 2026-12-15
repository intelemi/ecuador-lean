-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.CootadTerritorial
open LeyesEc.Ejecutable.A5.CootadTerritorial

-- Falsa (P0-10, Astra #24): cantón amazónico/fronterizo con 10.000 habitantes sí cumple la excepción del art. 22
example : cumpleCreacionTerritorial (.canton .amazonicoOFronterizo10k 10000 3000 10 true true) = some false := by decide +kernel
