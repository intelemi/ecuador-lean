-- Generado por scripts/generar_lean_reglas.py desde reglas/ (sha256 corpus: 2f1dd56f5159, reglas: 40a518956582). No editar a mano.

import LeyesEc.Reglas
open LeyesEc.Reglas LeyesEc.Reglas.Conflictos

example : indiceReglas.length = 420 := reglas_cobertura_420
example : resumenFronteraGlobal.reglas = resumenIndiceReglas.cuantitativas := reglas_frontera_iguala_cuantitativas
example : resumenConflictos.paresReales + resumenConflictos.letrasCifras + resumenConflictos.rangosInvertidos + resumenConflictos.tablasDiscontinuidades = resumenConflictos.totalReales := conflictos_balance_reales
