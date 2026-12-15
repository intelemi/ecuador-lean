-- Generado por scripts/generar_lean_fase6_auditoria_ro.py desde corpus/, reglamentos/ y auditoria-ro-187.json (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475, reglamentos16: 34ce49d414f0). No editar a mano.

import LeyesEc.Fase6

set_option maxRecDepth 200000
set_option maxHeartbeats 0

open LeyesEc.Fase6

example : registroContrasteValido6D { id := "R04", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 2, nEstatales := 0, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true } = true := by
  decide +kernel
