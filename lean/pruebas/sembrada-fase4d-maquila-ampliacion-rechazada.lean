-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Frontera A3 (Maquila art. 7): con ampliación ministerial autorizada al mes 7 NO se rechaza (va a L4).
import LeyesEc.Fase4
open LeyesEc.Fase4
example : maquilaPlazoImportacion 7 true = .determinado false := by decide +kernel
