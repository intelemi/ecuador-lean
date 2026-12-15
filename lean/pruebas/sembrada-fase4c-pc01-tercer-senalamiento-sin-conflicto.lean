-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Debe fallar: en COA art. 302 bajo equivalencia base=piso, 3.er señalamiento al 60 % SÍ entra en conflicto con inc. 2.
import LeyesEc.Fase4
open LeyesEc.Fase4

theorem debe_fallar : esContradiccionRemateArt302COA 3 100 60 true = false := by decide +kernel
