-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A5

-- Falsa (P0-06, Astra #18): 6–10 SBU con SBU=USD 460 son 276.000–460.000 centavos, nunca 600–1.000
example :
    evaluarProfundoA5 (.loeopArtistasInternacionales ⟨true, false, false, false, true, true, true, true⟩ 46000) =
      .sancion ⟨ElectoralParticipacion.slugLOEOP, "art-278"⟩ 600 1000 := by
  decide +kernel
