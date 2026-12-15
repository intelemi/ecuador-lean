-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.A5.DerechosGruposPrioritarios
open LeyesEc.Ejecutable.A5.DerechosGruposPrioritarios

-- Falsa (P1-22, Astra #33): ingresos > 5 SBU (300.000 ctv > 230.000 ctv) tributan por el excedente, no exoneración total
example : evaluarExoneracionAdultoMayor 65 300000 100000 46000 = .exoneracionTotal := by decide +kernel
