-- Generado por scripts/generar_lean_tecnica.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Tecnica.TecnicaLegislativa
import LeyesEc.Corpus.C00
open LeyesEc LeyesEc.Tecnica LeyesEc.Corpus
-- Contraejemplo F01: art-1 del Código Civil NO tiene autocita en aristasAutorref; debe fallar.
theorem fallo_autorref_inventada : esAutorreferenciaActiva aristasAutorref «codigo-civil» 0 "art-1" = true := by
  decide +kernel
