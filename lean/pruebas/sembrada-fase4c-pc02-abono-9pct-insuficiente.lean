-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Debe fallar (condición aislada): con abono del 9 % (< 10 %), COA art. 278 no habilita segunda facilidad.
import LeyesEc.Fase4
open LeyesEc.Fase4

theorem debe_fallar : esContradiccionFacilidadPagoArt276_278COA true true true false true 1000 90 12 = true := by decide +kernel
