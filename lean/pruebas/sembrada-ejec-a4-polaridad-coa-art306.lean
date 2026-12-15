-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4.Normas01
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A4.Normas01

-- Falsa: COA art. 306 debe abstener L4 en evaluador genérico y nunca emitir .cumple
example :
    (evaluarNorma modelo_codigo_organico_administrativo
      { filtroArticulo := some "art-306", plazoCantidad := some 48, unidadPlazo := .horas }).any
      (fun v => match v with | .cumple _ _ => true | _ => false) = true := by
  decide +kernel
