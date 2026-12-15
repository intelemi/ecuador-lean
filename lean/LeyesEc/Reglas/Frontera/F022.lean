-- Generado por scripts/generar_lean_reglas.py desde reglas/ (sha256 corpus: 2f1dd56f5159, reglas: 40a518956582). No editar a mano.

import LeyesEc.Reglas.Base

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Reglas.Frontera.F022
open LeyesEc.Reglas

noncomputable def casosF022 : List Caso := [
  { cota := { lo := none, hi := some 300, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:disposicion-transitoria-decimo-quinta:001" }, puntos := [(299, true), (300, true), (301, false)] },
  { cota := { lo := none, hi := some 90, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-el-uso-y-proteccion-del-emblema-de-la-cruz-roja-y-de-la:art-12:001" }, puntos := [(89, true), (90, true), (91, false)] },
  { cota := { lo := some 6000, hi := some 6000, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-20:001" }, puntos := [(5999, false), (6000, true), (6001, false)] },
  { cota := { lo := some 5300, hi := some 5300, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-20:002" }, puntos := [(5299, false), (5300, true), (5301, false)] },
  { cota := { lo := some 4600, hi := some 4600, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-20:003" }, puntos := [(4599, false), (4600, true), (4601, false)] },
  { cota := { lo := some 4000, hi := some 4000, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-20:004" }, puntos := [(3999, false), (4000, true), (4001, false)] },
  { cota := { lo := some 3400, hi := some 3400, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-20:005" }, puntos := [(3399, false), (3400, true), (3401, false)] },
  { cota := { lo := some 2800, hi := some 2800, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-20:006" }, puntos := [(2799, false), (2800, true), (2801, false)] },
  { cota := { lo := some 2400, hi := some 2400, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-20:007" }, puntos := [(2399, false), (2400, true), (2401, false)] },
  { cota := { lo := some 1200, hi := some 1200, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-20:008" }, puntos := [(1199, false), (1200, true), (1201, false)] },
  { cota := { lo := some 5800, hi := some 5800, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-22:001" }, puntos := [(5799, false), (5800, true), (5801, false)] },
  { cota := { lo := some 5200, hi := some 5200, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-22:002" }, puntos := [(5199, false), (5200, true), (5201, false)] },
  { cota := { lo := some 4600, hi := some 4600, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-22:003" }, puntos := [(4599, false), (4600, true), (4601, false)] },
  { cota := { lo := some 4000, hi := some 4000, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-22:004" }, puntos := [(3999, false), (4000, true), (4001, false)] },
  { cota := { lo := some 3400, hi := some 3400, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-22:005" }, puntos := [(3399, false), (3400, true), (3401, false)] },
  { cota := { lo := some 2800, hi := some 2800, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-22:006" }, puntos := [(2799, false), (2800, true), (2801, false)] },
  { cota := { lo := some 2, hi := some 2, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-24:001" }, puntos := [(1, false), (2, true), (3, false)] },
  { cota := { lo := some 2, hi := none, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-24:002" }, puntos := [(1, false), (2, true), (3, true)] },
  { cota := { lo := none, hi := some 1, loEstricto := false, hiEstricto := true, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-25:001" }, puntos := [(0, true), (1, false), (2, false)] },
  { cota := { lo := some 1, hi := some 1, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-25:002" }, puntos := [(0, false), (1, true), (2, false)] },
  { cota := { lo := some 3, hi := some 3, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-27:001" }, puntos := [(2, false), (3, true), (4, false)] },
  { cota := { lo := some 1, hi := some 1, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-28:001" }, puntos := [(0, false), (1, true), (2, false)] },
  { cota := { lo := some 1, hi := none, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-57:001" }, puntos := [(0, false), (1, true), (2, true)] },
  { cota := { lo := some 4600, hi := some 4600, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-58:001" }, puntos := [(4599, false), (4600, true), (4601, false)] },
  { cota := { lo := some 2700, hi := some 2700, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-58:002" }, puntos := [(2699, false), (2700, true), (2701, false)] },
  { cota := { lo := some 3800, hi := some 3800, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-58:003" }, puntos := [(3799, false), (3800, true), (3801, false)] },
  { cota := { lo := some 2200, hi := some 2200, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-58:004" }, puntos := [(2199, false), (2200, true), (2201, false)] },
  { cota := { lo := some 5800, hi := some 5800, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-59:001" }, puntos := [(5799, false), (5800, true), (5801, false)] },
  { cota := { lo := some 4000, hi := some 4000, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-59:002" }, puntos := [(3999, false), (4000, true), (4001, false)] },
  { cota := { lo := some 3, hi := none, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-59:003" }, puntos := [(2, false), (3, true), (4, true)] },
  { cota := { lo := some 3, hi := none, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-59:004" }, puntos := [(2, false), (3, true), (4, true)] },
  { cota := { lo := some 4, hi := some 4, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-63:001" }, puntos := [(3, false), (4, true), (5, false)] },
  { cota := { lo := some 1, hi := none, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-68:001" }, puntos := [(0, false), (1, true), (2, true)] },
  { cota := { lo := some 3, hi := none, loEstricto := true, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-69:001" }, puntos := [(2, false), (3, false), (4, true)] },
  { cota := { lo := some 1, hi := none, loEstricto := true, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-71:001" }, puntos := [(0, false), (1, false), (2, true)] },
  { cota := { lo := some 4, hi := none, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-71:002" }, puntos := [(3, false), (4, true), (5, true)] },
  { cota := { lo := some 3, hi := some 3, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-71:003" }, puntos := [(2, false), (3, true), (4, false)] },
  { cota := { lo := none, hi := some 1, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-71:004" }, puntos := [(0, true), (1, true), (2, false)] },
  { cota := { lo := some 3, hi := some 3, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-71:005" }, puntos := [(2, false), (3, true), (4, false)] },
  { cota := { lo := some 3, hi := none, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-71:006" }, puntos := [(2, false), (3, true), (4, true)] },
  { cota := { lo := some 120, hi := some 120, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-72:001" }, puntos := [(119, false), (120, true), (121, false)] },
  { cota := { lo := some 3400, hi := some 3400, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-72:002" }, puntos := [(3399, false), (3400, true), (3401, false)] },
  { cota := { lo := some 2500, hi := some 2500, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-72:003" }, puntos := [(2499, false), (2500, true), (2501, false)] },
  { cota := { lo := none, hi := some 2, loEstricto := false, hiEstricto := true, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-73:001" }, puntos := [(1, true), (2, false), (3, false)] },
  { cota := { lo := none, hi := some 120, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-74:001" }, puntos := [(119, true), (120, true), (121, false)] },
  { cota := { lo := some 6, hi := none, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-75:001" }, puntos := [(5, false), (6, true), (7, true)] },
  { cota := { lo := none, hi := some 10, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-79:001" }, puntos := [(9, true), (10, true), (11, false)] },
  { cota := { lo := some 4, hi := some 4, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-81:001" }, puntos := [(3, false), (4, true), (5, false)] },
  { cota := { lo := some 40, hi := none, loEstricto := true, hiEstricto := false, excluye := false, fuente := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-93:001" }, puntos := [(39, false), (40, false), (41, true)] },
  { cota := { lo := some 1, hi := some 1, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sustitutiva-a-la-ley-de-creacion-del-fondo-de-vialidad-para-l:art-1:001" }, puntos := [(0, false), (1, true), (2, false)] },
  { cota := { lo := none, hi := some 30, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sustitutiva-a-la-ley-de-creacion-del-fondo-de-vialidad-para-l:art-1:002" }, puntos := [(29, true), (30, true), (31, false)] },
  { cota := { lo := some 50, hi := some 50, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sustitutiva-a-la-ley-de-creacion-del-fondo-de-vialidad-para-l:disposicion-transitoria-unica:001" }, puntos := [(49, false), (50, true), (51, false)] },
  { cota := { lo := some 1, hi := some 1, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sustitutiva-a-la-ley-de-ejercicio-profesional-de-los-economis:art-10:001" }, puntos := [(0, false), (1, true), (2, false)] },
  { cota := { lo := some 90, hi := some 90, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sustitutiva-a-la-ley-de-ejercicio-profesional-de-los-economis:disposicion-transitoria-tercera:001" }, puntos := [(89, false), (90, true), (91, false)] },
  { cota := { lo := some 2, hi := some 2, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c:art-8:001" }, puntos := [(1, false), (2, true), (3, false)] },
  { cota := { lo := some 1, hi := none, loEstricto := true, hiEstricto := false, excluye := false, fuente := "ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c:art-9:001" }, puntos := [(0, false), (1, false), (2, true)] },
  { cota := { lo := some 5, hi := none, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c:art-10:001" }, puntos := [(4, false), (5, true), (6, true)] },
  { cota := { lo := some 5, hi := none, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c:art-11:001" }, puntos := [(4, false), (5, true), (6, true)] },
  { cota := { lo := some 2, hi := some 2, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c:art-11:002" }, puntos := [(1, false), (2, true), (3, false)] },
  { cota := { lo := some 3, hi := none, loEstricto := true, hiEstricto := false, excluye := false, fuente := "ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c:art-12:001" }, puntos := [(2, false), (3, false), (4, true)] },
  { cota := { lo := some 40, hi := some 40, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c:art-14:001" }, puntos := [(39, false), (40, true), (41, false)] },
  { cota := { lo := some 5, hi := some 5, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c:art-14:002" }, puntos := [(4, false), (5, true), (6, false)] },
  { cota := { lo := none, hi := some 30, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c:disposicion-transitoria-primera:001" }, puntos := [(29, true), (30, true), (31, false)] }
]

noncomputable def resumenF022 : ResumenFrontera := analizaFrontera casosF022

theorem frontera_F022_ok : casosOk casosF022 = true := by
  decide +kernel

theorem frontera_F022_resumen : resumenF022 = { reglas := 63, puntos := 189, conExcluye := 0 } := by
  decide +kernel

end LeyesEc.Reglas.Frontera.F022
