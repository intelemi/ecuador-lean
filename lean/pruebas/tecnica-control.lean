-- Generado por scripts/generar_lean_tecnica.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Tecnica
open LeyesEc.Tecnica

example : esHueco tramos_ET01 9 = true := tec_ET01_hueco
example : esHueco tramos_ET02 500000000 = true := tec_ET02_hueco
example : esInversionEnTabla tramos_ET03 20000 20001 = true := tec_ET03_inversion_1
example : todosUnicos todosIdsHallazgos = true := tecnica_ids_unicos
example : resumenTecnica.totalHallazgosNuevos = 54 := tecnica_total_exacto
