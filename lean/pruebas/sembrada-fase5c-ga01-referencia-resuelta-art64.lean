-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
open LeyesEc LeyesEc.Fase5 LeyesEc.Fase5.GrupoACierre

-- DEBE FALLAR: evaluar art. 64 inexistente no puede producir tope presupuestario determinado
example : reformaTributariaTopeCompensacionArt62 64 1 1000 true = .determinado (.topePresupuestarioHasta { num := 110000, den := 100 }) := by
  decide +kernel
