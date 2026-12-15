-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6.Normas03
open LeyesEc.Ejecutable
open LeyesEc.Ejecutable.A6.Normas03

-- Falsa (P0-01): Eficiencia Energética art. 7 («mitad más uno») debe abstener y JAMÁS aceptar 50 % exacto
example :
    (evaluarNorma modelo_ley_organica_de_eficiencia_energetica
      { filtroArticulo := some "art-7", tasaPuntosBaseNum := some 5000, tasaPuntosBaseDen := 1 }).any
      (fun v => match v with | .cumple _ _ => true | _ => false) = true := by decide +kernel
