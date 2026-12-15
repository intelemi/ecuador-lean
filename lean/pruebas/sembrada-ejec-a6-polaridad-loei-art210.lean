-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6.Normas03
open LeyesEc.Ejecutable
open LeyesEc.Ejecutable.A6.Normas03

-- Falsa: LOEI art. 210 debe abstener en el evaluador genérico (no emitir cumple)
example :
    (evaluarNorma modelo_ley_organica_de_educacion_intercultural
      { filtroArticulo := some "art-210", plazoCantidad := some 30, unidadPlazo := .dias }).any
      (fun v => match v with | .cumple _ _ => true | _ => false) = true := by decide +kernel
