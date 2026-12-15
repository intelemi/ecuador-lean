-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Debe fallar (condición aislada): si se retira la hipótesis base=piso admisible, PC01 no dispara contradicción.
import LeyesEc.Fase4
open LeyesEc.Fase4

theorem debe_fallar : esContradiccionRemateArt302COA 3 100 60 false = true := by decide +kernel
