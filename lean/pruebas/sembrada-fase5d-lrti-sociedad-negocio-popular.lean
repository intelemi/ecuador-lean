-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5.CodigosAmpliado

-- Prueba sembrada negativa Fase 5D: Intenta clasificar una sociedad como RIMPE Negocio Popular (solo personas naturales, art. 97-3 LRTI) (debe fallar).
example : clasificarRimpeArt97_3LRTI false false 10000 = .negocioPopular := by
  decide +kernel
