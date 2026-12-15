-- Generado por scripts/generar_lean_fase6_deriva_rebote.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C11
import LeyesEc.Corpus.C13

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

-- Prueba sembrada negativa Fase 6A: Inyecta frontera de igualdad exacta (`20250320 = 20250320`) para probar desigualdad cronológica estricta `>` en `CC6_03` (debe fallar).
example : esReboteCCReformaPostExpulsion6 «ley-de-fortalecimiento-y-sostenibilidad-crediticia» 4 "disposicion-reformatoria-segunda" «ley-de-seguridad-social» 30 "art-28-1" 20250320 20250320 true true true = true := by
  decide +kernel
