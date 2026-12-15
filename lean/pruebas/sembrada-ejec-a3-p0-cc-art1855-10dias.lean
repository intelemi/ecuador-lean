-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A3.Normas01
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A3.Normas01

-- Falsa (P0-01): CC art. 1855 (no puede oponer después de 9 días) nunca puede devolver .cumple para 10 días
example :
    (evaluarNorma modelo_codigo_civil
      { filtroArticulo := some "art-1855", plazoCantidad := some 10, unidadPlazo := .dias }).any
      (fun v => match v with | .cumple _ _ => true | _ => false) = true := by
  decide +kernel
