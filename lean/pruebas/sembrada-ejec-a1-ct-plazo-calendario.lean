-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
open LeyesEc.Ejecutable

-- Falsa (P1-03): una regla de días hábiles rechaza un contexto de días calendario
def reglaHabil20 : ReglaEjecutable :=
  ⟨"ct-115-test", "art-115", .plazo, "general", .diasHabiles,
   none, some ⟨.le, 20, 1⟩, false, true, "plazo_reclamo"⟩

example :
    evaluarRegla "codigo-tributario" reglaHabil20
      { plazoCantidad := some 20, unidadPlazo := .dias, tipoPlazo := .calendario } =
      .cumple ⟨"codigo-tributario", "art-115"⟩ "ct-115-test" := by
  decide +kernel
