-- Generado por scripts/generar_lean_fase4_cruces.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4
open LeyesEc.Fase4

-- Condición aislada: si el delito está en las exclusiones del inciso final de COIP art. 61, sale del supuesto común.
theorem sembrada_negativa : (esContradiccionExpulsionFamiliar catalogoFase4B LeyesEc.Corpus.«codigo-organico-integral-penal» 65 "art-61" LeyesEc.Corpus.«ley-organica-de-movilidad-humana» 178 "art-147" { testigoIX01 with delitoNoExcluidoArt61 := false } 24 0) = true := by
  decide +kernel
