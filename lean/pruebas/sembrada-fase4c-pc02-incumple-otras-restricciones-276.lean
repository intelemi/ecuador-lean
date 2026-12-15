-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Debe fallar (condición aislada): si incumple otras restricciones del art. 276 (nums. 1–3, 5–6), no existe conflicto.
import LeyesEc.Fase4
open LeyesEc.Fase4

theorem debe_fallar : esContradiccionFacilidadPagoArt276_278COA true true true false false 1000 100 12 = true := by decide +kernel
