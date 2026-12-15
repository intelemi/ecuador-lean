-- Generado por scripts/generar_lean_fase6_cruces_transversales.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C17
import LeyesEc.Corpus.C18

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6B: Muta `Transparencia Social:disposicion-reformatoria-primera` a `.derogado` en `CM6_01` (debe fallar).
example : esConflictoCompetencia6B [(«ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion», 33, "art-34"), («ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion», 62, "art-63"), («ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion», 229, "art-229")] [(«ley-organica-de-transparencia-social», 3, "art-4"), («ley-organica-de-transparencia-social», 5, "art-6"), («ley-organica-de-transparencia-social», 25, "disposicion-general-octava"), («ley-organica-de-transparencia-social», 26, "disposicion-general-novena"), (mutarEstadoUnidad6 «ley-organica-de-transparencia-social» "disposicion-reformatoria-primera" .derogado, 37, "disposicion-reformatoria-primera"), («ley-organica-de-transparencia-social», 38, "disposicion-reformatoria-segunda")] true true true true = true := by
  decide +kernel
