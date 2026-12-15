-- Generado por scripts/generar_lean_fase5_caceria.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5

set_option maxRecDepth 200000
set_option maxHeartbeats 0

open LeyesEc LeyesEc.Corpus LeyesEc.Fase5

-- Mutación unitaria sobre LD04: falla si `art-391` del COIP no perteneciera a tránsito (`sucesorEsTransito = false`).
example : esCitaDerogadaRutaIncompatible5 «ley-organica-de-defensa-del-consumidor» 95 "art-87" «codigo-organico-integral-penal» 872 "disposicion-derogatoria-segunda" "codigo de procedimiento penal" «codigo-organico-integral-penal» 431 "art-391" true false false true = true := by
  decide
