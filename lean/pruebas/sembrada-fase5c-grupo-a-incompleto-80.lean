-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
open LeyesEc LeyesEc.Fase5 LeyesEc.Fase5.GrupoACierre

-- DEBE FALLAR: omitir 1 ley rompe el cierre 81/81 del Grupo A
example : mismoConjuntoStr5C (slugsGrupoA43En4D ++ slugsNuevos38GrupoA5C.tail) slugsGrupoA81Catalogo = true := by
  decide +kernel
