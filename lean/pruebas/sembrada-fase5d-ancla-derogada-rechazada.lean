-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5.CodigosAmpliado

-- Prueba sembrada negativa Fase 5D: Intenta aceptar como vigente `libro-ii-...--art-7` del COMF que está `.derogado` (debe fallar).
example : todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-organico-monetario-y-financiero» [("libro-ii-ley-de-mercado-de-valores-codif--art-7", idxComfLibro2Art7Derogado)] = true := by
  decide +kernel
