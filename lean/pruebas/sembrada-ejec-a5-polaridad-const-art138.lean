-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.Normas02
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A5.Normas02

-- Falsa: Constitución art. 138 abstiene L4 en evaluador genérico y nunca emite .cumple
example :
    (evaluarNorma modelo_constitucion_de_la_republica_del_ecuador
      { filtroArticulo := some "art-138", plazoCantidad := some 30, unidadPlazo := .dias }).any
      (fun v => match v with | .cumple _ _ => true | _ => false) = true := by
  decide +kernel
