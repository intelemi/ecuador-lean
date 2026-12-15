-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.ElectoralParticipacion
open LeyesEc.Ejecutable.A5.ElectoralParticipacion

-- Falsa (Astra #22): evento mixto (obra + artistas) es concurso de dos hechos, no hecho único
example :
    evaluarInfraccionArtistasLOEOP ⟨true, false, true, false, true, true, true, true⟩ =
      .solapamientoEA14ConcurrenciaFavorabilidad := by
  decide +kernel
