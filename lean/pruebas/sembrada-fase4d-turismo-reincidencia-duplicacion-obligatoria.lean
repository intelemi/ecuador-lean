-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Frontera A6 (Turismo art. 52): si la autoridad decide NO duplicar, el mínimo sigue siendo 100, NO 200.
import LeyesEc.Fase4
open LeyesEc.Fase4
example : turismoMultaRangoUsd false true (some false) = .determinado (200, 400) := by decide +kernel
