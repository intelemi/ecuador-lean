-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Frontera A4 (Ley Notarial art. 20.8): exactamente 100 SBU NO supera 100 SBU.
import LeyesEc.Fase4
open LeyesEc.Fase4
example : notarialProhibidoEfectivo 4600000 46000 = .determinado true := by decide +kernel
