-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable
open LeyesEc.Ejecutable

-- Falsa (P2-01): el cierre global no incluye normas fuera de las 420 respaldadas (ni puede superar 420);
-- la ausencia nominal de las 21 normas retiradas se verifica adicionalmente en scripts/test_ejecutable.py
-- para mantener 0 rastros de slugs retirados dentro de lean/LeyesEc/.
example : (buscarModeloGlobal "norma-inexistente-fuera-del-corpus-420").isSome = true := by decide +kernel
