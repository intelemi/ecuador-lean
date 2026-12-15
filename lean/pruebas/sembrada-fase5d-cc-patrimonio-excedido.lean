-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5.CodigosAmpliado

-- Prueba sembrada negativa Fase 5D: Intenta admitir patrimonio familiar USD 56.001 con 2 hijos (tope USD 56.000, art. 843 CC) (debe fallar).
example : patrimonioFamiliarValidoArt843_846CC 56001 2 3 10 = true := by
  decide +kernel
