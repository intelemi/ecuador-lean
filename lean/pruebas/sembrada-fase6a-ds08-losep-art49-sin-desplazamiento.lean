-- Generado por scripts/generar_lean_fase6_deriva_rebote.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C18

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6A: Supone que la referencia verdadera `LOSEP:art-48` no contiene el dominio exigido (`refTieneDominioExigido = false`) (debe fallar).
example : esDerivaSemanticaConRef6 «ley-organica-del-servicio-exterior» 169 "art-169" «ley-organica-del-servicio-publico» 55 "art-49" «ley-organica-del-servicio-publico» 54 "art-48" .modulado true false true false = true := by
  decide +kernel
