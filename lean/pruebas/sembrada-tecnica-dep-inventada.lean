-- Generado por scripts/generar_lean_tecnica.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Tecnica.TecnicaLegislativa
import LeyesEc.Corpus.C00
open LeyesEc LeyesEc.Tecnica LeyesEc.Corpus
-- Contraejemplo F02: art-1 del Código Civil NO cita al art-1050 en aristasDepsTodas; debe fallar.
theorem fallo_dep_inventada : esDependenciaMuerta aristasDepsTodas «codigo-civil» 0 "art-1" «codigo-civil» 1053 "art-1050" .derogado = true := by
  decide +kernel
