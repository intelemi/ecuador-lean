-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.Normas06
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A5.Normas06

-- Falsa (Sección 7.2, Astra #36): LOEOP art. 136 («si duran más de un día...») no puede emitir .incumple para 1 día
example :
    (evaluarNorma modelo_ley_organica_electoral_y_de_organizaciones_politicas_de_la_republica_del_ecuador
      { filtroArticulo := some "art-136", plazoCantidad := some 1, unidadPlazo := .dias }).any
      (fun v => match v with | .incumple _ _ => true | _ => false) = true := by
  decide +kernel
