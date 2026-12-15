-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Debe fallar: en COMF art. 165 el capital suscrito y pagado no puede exceder el capital autorizado.
import LeyesEc.Fase4
open LeyesEc.Fase4

theorem debe_fallar : cumpleCapitalSuscritoArt165COMF 100 150 = true := by decide +kernel
