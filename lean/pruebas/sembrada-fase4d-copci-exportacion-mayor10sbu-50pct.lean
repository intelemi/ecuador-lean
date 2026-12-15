-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Frontera A1 (COPCI art. 194): exportación > 10 SBU paga 10 % SBU, NO 50 % SBU.
import LeyesEc.Fase4
open LeyesEc.Fase4
example : copciMultaAduanaSbu "art193_c" (some .exportacion) false = .determinado { num := 1, den := 2 } := by decide +kernel
