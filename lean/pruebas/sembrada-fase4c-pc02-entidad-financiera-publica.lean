-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Debe fallar (condición aislada): en entidades financieras públicas aplica la excepción expresa de COA art. 276.
import LeyesEc.Fase4
open LeyesEc.Fase4

theorem debe_fallar : esContradiccionFacilidadPagoArt276_278COA true true true true true 1000 100 12 = true := by decide +kernel
