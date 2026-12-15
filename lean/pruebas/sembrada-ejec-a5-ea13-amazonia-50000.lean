-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5
open LeyesEc.Ejecutable LeyesEc.Ejecutable.A5

-- Falsa (P1-20, Astra #16): en Amazonía/Galápagos con 50.000 empadronados el tope es USD 26.000 (+30 %), no USD 20.000
example :
    evaluarProfundoA5 (.loeopGastoAlcalde .administrativa40Ctv .amazoniaOGalapagos 50000) =
      .monto ⟨ElectoralParticipacion.slugLOEOP, "art-209"⟩ 2000000 := by
  decide +kernel
