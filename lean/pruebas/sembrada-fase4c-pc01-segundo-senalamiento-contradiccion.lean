-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Debe fallar (condición aislada): en 2.º señalamiento no aplica inc. 3, luego no hay conflicto PC01.
import LeyesEc.Fase4
open LeyesEc.Fase4

theorem debe_fallar : esContradiccionRemateArt302COA 2 100 60 true = true := by decide +kernel
