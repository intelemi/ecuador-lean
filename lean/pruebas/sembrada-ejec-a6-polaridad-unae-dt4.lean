-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6.Normas01
open LeyesEc.Ejecutable
open LeyesEc.Ejecutable.A6.Normas01

-- Falsa: UNAE DT4 («plazo máximo de 180 días anteriores a...») debe abstener en evaluador genérico
example :
    (evaluarNorma modelo_ley_de_creacion_de_la_universidad_nacional_de_educacion_unae
      { filtroArticulo := some "disposicion-transitoria-cuarta", plazoCantidad := some 180, unidadPlazo := .dias }).any
      (fun v => match v with | .cumple _ _ => true | _ => false) = true := by decide +kernel
