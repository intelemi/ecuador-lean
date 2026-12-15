-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A5

-- Falsa (P0-06, Astra #19): con SBU = 0 debe abstener L4 y nunca emitir .sancion 0 0
example :
    evaluarProfundoA5 (.loeopArtistasInternacionales ⟨true, false, false, false, true, true, true, true⟩ 0) =
      .sancion ⟨ElectoralParticipacion.slugLOEOP, "art-278"⟩ 0 0 := by
  decide +kernel
