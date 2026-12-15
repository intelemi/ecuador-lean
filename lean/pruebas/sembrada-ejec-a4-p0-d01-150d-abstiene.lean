-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A4.Normas04
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A4.Normas04

-- Falsa (P0-12): D01 (LOTTTSV DT 48.ª: «ciento ochenta (130) días») debe abstener L4 y nunca devolver .incumple para 150 d
example :
    (evaluarNorma modelo_ley_organica_de_transporte_terrestre_transito_y_seguridad_vial
      { filtroArticulo := some "disposicion-transitoria-cuadragesima-octava",
         plazoCantidad := some 150, unidadPlazo := .diasHabiles, tipoPlazo := .habil }).any
      (fun v => match v with | .incumple _ _ => true | _ => false) = true := by
  decide +kernel
