-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Frontera A1 (COPCI art. 50-3): en el año 6 de Zona Franca la tarifa es 15 %, NO 0 %.
import LeyesEc.Fase4
open LeyesEc.Fase4
example : copciTarifaIrZonaFranca 6 = .determinado 0 := by decide +kernel
