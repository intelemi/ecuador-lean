-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4
open LeyesEc.Fase4

example : resumenFase4A.totalNuevosRM = 23 := by decide +kernel
example : resumenFase4A.totalAcumulado = 120 := by decide +kernel
example : todosUnicosStr todosIdsFase4A = true := by decide +kernel
example : todosUnicosStr clavesAristasCatalogo = true := by decide +kernel
example : resumenFase4B.totalNuevosIX = 2 := by decide +kernel
example : resumenFase4B.totalAcumulado = 122 := by decide +kernel
example : idsPrevios120.length = 120 ∧ paresPreviosInterley120.length = 67 := by decide +kernel
example : noSolapaPrevios120 paresInterleyFase4B paresPreviosInterley120 = true := by decide +kernel
example : resumenFase4C.codigosProfundizados = 8 := by decide +kernel
example : resumenFase4C.totalAnclasNuevas = 157 := by decide +kernel
example : resumenFase4C.totalNuevosPC = 2 := by decide +kernel
example : resumenFase4C.totalAcumulado = 124 := by decide +kernel
example : sinSolapeAnclas todosIdsFase4C idsPrevios122 = true := by decide +kernel
example : resumenFase4D.leyesProfundizadas4D = 55 := by decide +kernel
example : resumenFase4D.leyesProfundasTotal = 146 := by decide +kernel
example : resumenFase4D.totalAnclasNuevas4D = 177 := by decide +kernel
example : resumenFase4D.totalNuevosPL = 2 := by decide +kernel
example : resumenFase4D.totalAcumulado = 126 := by decide +kernel
example : sinSolapeSlugs slugsNuevos55Fase4D slugsPrevios91A1A6 = true := by decide +kernel
example : sinSolapeAnclas todosIdsFase4D idsPrevios124 = true := by decide +kernel
