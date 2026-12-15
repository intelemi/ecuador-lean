-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Condición aislada PL01: si existiera 1 sanción legal leve, NO hay laguna punitiva.
import LeyesEc.Fase4
open LeyesEc.Fase4
example : esLagunaPunitivaPL01 true 5 1 true = true := by decide +kernel
