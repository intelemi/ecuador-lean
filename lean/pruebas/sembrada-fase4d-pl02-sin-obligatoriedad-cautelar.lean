-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Condición aislada PL02: sin hipótesis de obligatoriedad cautelar, desobedecer sería lícito.
import LeyesEc.Fase4
open LeyesEc.Fase4
example : esAntinomiaDeonticaPL02 true true false = true := by decide +kernel
