-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.CootadTerritorial
open LeyesEc.Ejecutable.A5.CootadTerritorial

-- Falsa (P1-19, Astra #30): con 9 legisladores + 1 ejecutivo (denom=10) y legislador denunciado, 6 votos (< 7) no remueven
example : apruebaRemocionGAD336 ⟨9, true, false, 6, false⟩ = some true := by decide +kernel
