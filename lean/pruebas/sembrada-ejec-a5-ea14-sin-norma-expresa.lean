-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.ElectoralParticipacion
open LeyesEc.Ejecutable.A5.ElectoralParticipacion

-- Falsa (P0-04, Astra #21): sin infracción de norma expresa (art. 207 / art. 330.4) no cabe sanción
example :
    evaluarInfraccionArtistasLOEOP ⟨true, false, true, false, false, true, true, false⟩ =
      .solapamientoEA14ConcurrenciaFavorabilidad := by
  decide +kernel
