-- Generado por scripts/generar_lean_fase6_cruces_transversales.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C02
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C11

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6B: Muta una de las 7 leyes de escalafón (Economistas art. 8) a `.derogado` en `MN6_03` (debe fallar).
example : esEscalafonBajoSBU6B [(mutarEstadoUnidad6 «ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc» "art-8" .derogado, 7, "art-8"), («ley-de-escalafon-y-sueldos-de-los-administradores-profesionales-d», 7, "art-8"), («ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador», 13, "art-14"), («ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador», 10, "art-11"), («ley-de-escalafon-y-sueldos-de-los-ingenieros-en-geologia-minas-y», 7, "art-8"), («ley-de-escalafon-y-sueldos-de-los-ingenieros-quimicos-del-ecuador», 7, "art-8"), («ley-de-escalafon-y-sueldos-del-periodista-profesional», 6, "art-7")] [(«constitucion-de-la-republica-del-ecuador», 327, "art-328"), («codigo-del-trabajo», 94, "art-81"), («codigo-del-trabajo», 133, "art-117"), («codigo-del-trabajo», 149, "art-133"), («codigo-organico-monetario-y-financiero», 581, "disposicion-general-tercera")] 12 400 46000 true true true = true := by
  decide +kernel
