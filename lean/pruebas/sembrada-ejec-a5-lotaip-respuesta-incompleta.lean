-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.LogjccGarantias
open LeyesEc.Ejecutable.A5.LogjccGarantias

-- Falsa (P1-15, Astra #32): entrega parcial o incompleta en plazo no es cumplimiento satisfactorio
example : evaluarAccesoInfoLOTAIP ⟨5, false, .parcialOIncompleta⟩ = .respondidoCompletaEnPlazo := by decide +kernel
