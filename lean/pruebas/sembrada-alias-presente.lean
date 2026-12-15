-- Generado por scripts/generar_lean.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Citas.Alias
open LeyesEc LeyesEc.Citas
example : fueraDelCorpus tablaAlias [("art-1", "codigo civil")] = true := by decide +kernel
