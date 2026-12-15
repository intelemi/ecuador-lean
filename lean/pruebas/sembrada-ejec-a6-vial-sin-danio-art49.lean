-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A6.SectoresProductivosTransporte
open LeyesEc.Ejecutable.A6.SectoresProductivosTransporte

-- Falsa (P0-02/P0-03): vehículo estacionado sin perjuicio/daño a la infraestructura (art. 49) NO es falta grave 52.f
example :
    evaluarDispositivosVial ⟨false, true, false, false, false⟩ = .graveArt52fDe2a4SBU := by decide +kernel
