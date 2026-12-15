-- Generado por scripts/generar_lean_tecnica.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Tecnica.TecnicaLegislativa
import LeyesEc.Corpus.C00
open LeyesEc LeyesEc.Tecnica LeyesEc.Corpus
-- En codigo-civil, art-2 y art-1 son ambos vigentes y no hay cita relativa rota; debe fallar.
theorem fallo_relativa_falsa : esCitaRelativaRota aristasRelativas «codigo-civil» 1 false "art-2" "art-1" .derogado = true := by
  decide +kernel
