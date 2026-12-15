-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4.Normas02
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A4.Normas02

-- Falsa (P1-16): COIP art. 436 («Esta regla no se aplicará si son varios los directamente afectados») abstiene L4
example :
    (evaluarNorma modelo_codigo_organico_integral_penal
      { filtroArticulo := some "art-436", plazoCantidad := some 24, unidadPlazo := .horas }).any
      (fun v => match v with | .cumple _ _ => true | _ => false) = true := by
  decide +kernel
