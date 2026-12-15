-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A5

-- Falsa (P1-20, Astra #17): con 50.001 empadronados en Galápagos, 0,40 * 50.001 * 1,30 = USD 26.000,52 (2.600.052 ctv), no 2.600.000
example :
    evaluarProfundoA5 (.loeopGastoAlcalde .administrativa40Ctv .amazoniaOGalapagos 50001) =
      .monto ⟨ElectoralParticipacion.slugLOEOP, "art-209"⟩ 2600000 := by
  decide +kernel
