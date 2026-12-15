-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.ElectoralParticipacion
open LeyesEc.Ejecutable.A5.ElectoralParticipacion

-- Falsa (P0-04, Astra #20): participación proselitista fuera del período electoral no activa sanción art. 279
example :
    evaluarInfraccionArtistasLOEOP ⟨true, false, false, true, false, false, false, true⟩ =
      .soloMuyGraveArt279 11 50 := by
  decide +kernel
