-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4.Normas04
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A4.Normas04

-- Falsa (P0-13): FFAA art. 120 (denegación condicionada de baja voluntaria) nunca puede devolver .cumple por 2 meses
example :
    (evaluarNorma modelo_ley_organica_de_personal_y_disciplina_de_las_fuerzas_armadas
      { filtroArticulo := some "art-120", plazoCantidad := some 2, unidadPlazo := .meses }).any
      (fun v => match v with | .cumple _ _ => true | _ => false) = true := by
  decide +kernel
