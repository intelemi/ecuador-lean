-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

-- Debe fallar (condición aislada): con plazo de 25 meses (> 24 de art. 277), no se cumplen requisitos de art. 278.
import LeyesEc.Fase4
open LeyesEc.Fase4

theorem debe_fallar : esContradiccionFacilidadPagoArt276_278COA true true true false true 1000 100 25 = true := by decide +kernel
