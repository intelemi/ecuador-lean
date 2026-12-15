-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5.CodigosAmpliado

-- Prueba sembrada negativa Fase 5D: Intenta ampliar un término legal por acuerdo de partes (prohibido por art. 75 COGEP) (debe fallar).
example : modificacionTerminoPermitidaArt75_76COGEP true true true true false .ampliacion = true := by
  decide +kernel
