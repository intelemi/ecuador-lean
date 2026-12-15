-- Generado por scripts/generar_lean_tecnica.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Tecnica.Base
import LeyesEc.Tecnica.TablasEscalas
import LeyesEc.Corpus.C00
import LeyesEc.Corpus.C01
import LeyesEc.Corpus.C02
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C06
import LeyesEc.Corpus.C11
import LeyesEc.Corpus.C12
import LeyesEc.Corpus.C13
import LeyesEc.Corpus.C15
import LeyesEc.Corpus.C16
import LeyesEc.Corpus.C17
import LeyesEc.Corpus.C19
import LeyesEc.Corpus.C20
import LeyesEc.Corpus.C21

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Tecnica
open LeyesEc LeyesEc.Corpus

def aristasAutorref : List (String × String) := [
  ("codigo-de-la-ninez-y-adolescencia", "art-182"),
  ("ley-organica-de-economia-circular-inclusiva", "art-53"),
  ("ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen", "art-26")
]

def aristasRelativas : List (String × String × Bool) := [
  ("codigo-civil", "art-1051", false),
  ("codigo-del-trabajo", "art-180", true),
  ("ley-de-seguridad-social", "art-177", false),
  ("ley-organica-de-defensa-del-consumidor", "art-85", false),
  ("ley-organica-de-salud", "art-150", false)
]

def aristasSubrefs : List (String × String × String × Nat) := [
  ("codigo-organico-monetario-y-financiero", "art-255", "art-14", 37),
  ("codigo-organico-monetario-y-financiero", "art-394", "art-14", 26),
  ("ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca", "disposicion-transitoria-octava", "art-15", 27),
  ("ley-para-la-concesion-de-la-loteria-del-futbol", "disposicion-transitoria-sexta", "art-18", 7)
]

def aristasDepsInconst : List (String × String × String × String) := [
  ("ley-de-camaras-de-mineria-del-ecuador", "art-5", "ley-de-camaras-de-mineria-del-ecuador", "art-2")
]

def aristasDepsDerog : List (String × String × String × String) := [
  ("codigo-civil", "art-1069", "codigo-civil", "art-1050"),
  ("codigo-de-la-ninez-y-adolescencia", "art-285", "codigo-de-la-ninez-y-adolescencia", "art-277"),
  ("codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion", "art-508", "ley-organica-de-regulacion-y-control-del-poder-de-mercado", "art-27"),
  ("codigo-organico-monetario-y-financiero", "art-78", "codigo-organico-monetario-y-financiero", "art-73"),
  ("codigo-organico-monetario-y-financiero", "art-114", "codigo-organico-monetario-y-financiero", "art-277"),
  ("codigo-organico-monetario-y-financiero", "art-284", "codigo-organico-monetario-y-financiero", "art-192"),
  ("codigo-organico-monetario-y-financiero", "art-289", "codigo-organico-monetario-y-financiero", "art-192"),
  ("codigo-organico-monetario-y-financiero", "art-303", "codigo-organico-monetario-y-financiero", "art-192"),
  ("codigo-tributario", "art-56", "codigo-tributario", "art-247"),
  ("codigo-tributario", "art-176", "codigo-tributario", "art-248"),
  ("codigo-tributario", "art-287", "codigo-tributario", "art-230"),
  ("codigo-tributario", "art-287", "codigo-tributario", "art-231"),
  ("codigo-tributario", "art-287", "codigo-tributario", "art-232"),
  ("codigo-tributario", "art-288", "codigo-tributario", "art-270"),
  ("codigo-tributario", "art-306", "codigo-tributario", "art-229"),
  ("codigo-tributario", "art-307", "codigo-tributario", "art-221"),
  ("codigo-tributario", "art-308", "codigo-tributario", "art-278"),
  ("ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos", "art-32", "ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos", "art-9"),
  ("ley-de-hidrocarburos", "art-3", "ley-de-hidrocarburos", "art-7"),
  ("ley-de-produccion-importacion-comercializacion-y-expendio-de-me", "art-22", "ley-de-produccion-importacion-comercializacion-y-expendio-de-me", "art-10"),
  ("ley-organica-de-economia-popular-y-solidaria", "art-170", "ley-organica-de-economia-popular-y-solidaria", "art-85"),
  ("ley-organica-de-empresas-publicas", "art-29", "codigo-del-trabajo", "art-568"),
  ("ley-organica-de-la-funcion-legislativa", "art-95-2", "codigo-organico-monetario-y-financiero", "art-47-3"),
  ("ley-organica-de-salud", "art-225", "ley-organica-de-salud", "art-252"),
  ("ley-organica-de-salud", "art-241", "ley-organica-de-salud", "art-115"),
  ("ley-organica-de-salud", "art-242", "ley-organica-de-salud", "art-40"),
  ("ley-organica-de-salud", "art-246", "ley-organica-de-salud", "art-41"),
  ("ley-organica-de-salud", "art-247", "ley-organica-de-salud", "art-116"),
  ("ley-organica-de-salud", "art-248", "ley-organica-de-salud", "art-42"),
  ("ley-organica-de-salud", "art-250", "ley-organica-de-salud", "art-149"),
  ("ley-organica-para-el-fomento-productivo-atraccion-de-inversiones", "disposicion-general-decima", "ley-de-regimen-tributario-interno", "art-9-3"),
  ("ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento", "disposicion-general-sexta", "ley-de-regimen-tributario-interno", "art-9-3"),
  ("ley-para-la-transformacion-economica-del-ecuador-ley-trole-i", "disposicion-general-decima-septima", "ley-para-la-transformacion-economica-del-ecuador-ley-trole-i", "art-27")
]

def aristasDepsTodas : List (String × String × String × String) := aristasDepsInconst ++ aristasDepsDerog

/-- LC01: ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj art-68 (sesenta vs 65 anios_edad) -/
theorem tec_LC01_letras_cifras : unidadActivaEn «ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj» 67 "art-68" = true ∧ (60 : Int) ≠ (65 : Int) := by
  decide +kernel

/-- RC01: codigo-de-la-ninez-y-adolescencia art-182 (autorreferencia circular cerrada) -/
theorem tec_RC01_autorreferencia : esAutorreferenciaActiva aristasAutorref «codigo-de-la-ninez-y-adolescencia» 219 "art-182" = true := by
  decide +kernel

/-- RC02: ley-organica-de-economia-circular-inclusiva art-53 (autorreferencia circular cerrada) -/
theorem tec_RC02_autorreferencia : esAutorreferenciaActiva aristasAutorref «ley-organica-de-economia-circular-inclusiva» 52 "art-53" = true := by
  decide +kernel

/-- RC03: ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen art-26 (autorreferencia circular cerrada) -/
theorem tec_RC03_autorreferencia : esAutorreferenciaActiva aristasAutorref «ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen» 25 "art-26" = true := by
  decide +kernel

/-- CR01: codigo-civil art-1051 --(en el artículo anterior)--> art-1050 (derogado) -/
theorem tec_CR01_relativa_rota : esCitaRelativaRota aristasRelativas «codigo-civil» 1054 false "art-1051" "art-1050" .derogado = true := by
  decide +kernel

/-- CR02: codigo-del-trabajo art-180 --(en el artículo siguiente)--> art-181 (derogado) -/
theorem tec_CR02_relativa_rota : esCitaRelativaRota aristasRelativas «codigo-del-trabajo» 208 true "art-180" "art-181" .derogado = true := by
  decide +kernel

/-- CR03: ley-de-seguridad-social art-177 --(del artículo anterior)--> art-176 (inconstitucional) -/
theorem tec_CR03_relativa_rota : esCitaRelativaRota aristasRelativas «ley-de-seguridad-social» 183 false "art-177" "art-176" .inconstitucional = true := by
  decide +kernel

/-- CR04: ley-organica-de-defensa-del-consumidor art-85 --(en el artículo anterior)--> art-84 (derogado) -/
theorem tec_CR04_relativa_rota : esCitaRelativaRota aristasRelativas «ley-organica-de-defensa-del-consumidor» 93 false "art-85" "art-84" .derogado = true := by
  decide +kernel

/-- CR05: ley-organica-de-salud art-150 --(del artículo precedente)--> art-149 (derogado) -/
theorem tec_CR05_relativa_rota : esCitaRelativaRota aristasRelativas «ley-organica-de-salud» 154 false "art-150" "art-149" .derogado = true := by
  decide +kernel

/-- CI01: codigo-organico-monetario-y-financiero art-255 -> art-14 (numeral 37, subunidades reales=[1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17]) -/
theorem tec_CI01_subref_rota : esSubrefRotaActiva aristasSubrefs «codigo-organico-monetario-y-financiero» 303 "art-255" 14 "art-14" 37 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17] = true := by
  decide +kernel

/-- CI02: codigo-organico-monetario-y-financiero art-394 -> art-14 (numeral 26, subunidades reales=[1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17]) -/
theorem tec_CI02_subref_rota : esSubrefRotaActiva aristasSubrefs «codigo-organico-monetario-y-financiero» 444 "art-394" 14 "art-14" 26 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17] = true := by
  decide +kernel

/-- CI03: ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca disposicion-transitoria-octava -> art-15 (numeral 27, subunidades reales=[]) -/
theorem tec_CI03_subref_rota : esSubrefRotaActiva aristasSubrefs «ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca» 243 "disposicion-transitoria-octava" 14 "art-15" 27 [] = true := by
  decide +kernel

/-- CI04: ley-para-la-concesion-de-la-loteria-del-futbol disposicion-transitoria-sexta -> art-18 (literal g), subunidades reales=[]) -/
theorem tec_CI04_subref_rota : esSubrefRotaActiva aristasSubrefs «ley-para-la-concesion-de-la-loteria-del-futbol» 24 "disposicion-transitoria-sexta" 17 "art-18" 7 [] = true := by
  decide +kernel

/-- DI01: ley-de-camaras-de-mineria-del-ecuador art-5 -> ley-de-camaras-de-mineria-del-ecuador art-2 (inconstitucional) -/
theorem tec_DI01_dep_muerta : esDependenciaMuerta aristasDepsTodas «ley-de-camaras-de-mineria-del-ecuador» 4 "art-5" «ley-de-camaras-de-mineria-del-ecuador» 1 "art-2" .inconstitucional = true := by
  decide +kernel

/-- DD01: codigo-civil art-1069 -> codigo-civil art-1050 (derogado) -/
theorem tec_DD01_dep_muerta : esDependenciaMuerta aristasDepsTodas «codigo-civil» 1072 "art-1069" «codigo-civil» 1053 "art-1050" .derogado = true := by
  decide +kernel

/-- DD02: codigo-de-la-ninez-y-adolescencia art-285 -> codigo-de-la-ninez-y-adolescencia art-277 (derogado) -/
theorem tec_DD02_dep_muerta : esDependenciaMuerta aristasDepsTodas «codigo-de-la-ninez-y-adolescencia» 325 "art-285" «codigo-de-la-ninez-y-adolescencia» 317 "art-277" .derogado = true := by
  decide +kernel

/-- DD03: codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion art-508 -> ley-organica-de-regulacion-y-control-del-poder-de-mercado art-27 (derogado) -/
theorem tec_DD03_dep_muerta : esDependenciaMuerta aristasDepsTodas «codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion» 513 "art-508" «ley-organica-de-regulacion-y-control-del-poder-de-mercado» 26 "art-27" .derogado = true := by
  decide +kernel

/-- DD04: codigo-organico-monetario-y-financiero art-78 -> codigo-organico-monetario-y-financiero art-73 (derogado) -/
theorem tec_DD04_dep_muerta : esDependenciaMuerta aristasDepsTodas «codigo-organico-monetario-y-financiero» 102 "art-78" «codigo-organico-monetario-y-financiero» 97 "art-73" .derogado = true := by
  decide +kernel

/-- DD05: codigo-organico-monetario-y-financiero art-114 -> codigo-organico-monetario-y-financiero art-277 (derogado) -/
theorem tec_DD05_dep_muerta : esDependenciaMuerta aristasDepsTodas «codigo-organico-monetario-y-financiero» 142 "art-114" «codigo-organico-monetario-y-financiero» 326 "art-277" .derogado = true := by
  decide +kernel

/-- DD06: codigo-organico-monetario-y-financiero art-284 -> codigo-organico-monetario-y-financiero art-192 (derogado) -/
theorem tec_DD06_dep_muerta : esDependenciaMuerta aristasDepsTodas «codigo-organico-monetario-y-financiero» 333 "art-284" «codigo-organico-monetario-y-financiero» 237 "art-192" .derogado = true := by
  decide +kernel

/-- DD07: codigo-organico-monetario-y-financiero art-289 -> codigo-organico-monetario-y-financiero art-192 (derogado) -/
theorem tec_DD07_dep_muerta : esDependenciaMuerta aristasDepsTodas «codigo-organico-monetario-y-financiero» 338 "art-289" «codigo-organico-monetario-y-financiero» 237 "art-192" .derogado = true := by
  decide +kernel

/-- DD08: codigo-organico-monetario-y-financiero art-303 -> codigo-organico-monetario-y-financiero art-192 (derogado) -/
theorem tec_DD08_dep_muerta : esDependenciaMuerta aristasDepsTodas «codigo-organico-monetario-y-financiero» 352 "art-303" «codigo-organico-monetario-y-financiero» 237 "art-192" .derogado = true := by
  decide +kernel

/-- DD09: codigo-tributario art-56 -> codigo-tributario art-247 (derogado) -/
theorem tec_DD09_dep_muerta : esDependenciaMuerta aristasDepsTodas «codigo-tributario» 65 "art-56" «codigo-tributario» 276 "art-247" .derogado = true := by
  decide +kernel

/-- DD10: codigo-tributario art-176 -> codigo-tributario art-248 (derogado) -/
theorem tec_DD10_dep_muerta : esDependenciaMuerta aristasDepsTodas «codigo-tributario» 210 "art-176" «codigo-tributario» 277 "art-248" .derogado = true := by
  decide +kernel

/-- DD11: codigo-tributario art-287 -> codigo-tributario art-230 (derogado) -/
theorem tec_DD11_dep_muerta : esDependenciaMuerta aristasDepsTodas «codigo-tributario» 316 "art-287" «codigo-tributario» 258 "art-230" .derogado = true := by
  decide +kernel

/-- DD12: codigo-tributario art-287 -> codigo-tributario art-231 (derogado) -/
theorem tec_DD12_dep_muerta : esDependenciaMuerta aristasDepsTodas «codigo-tributario» 316 "art-287" «codigo-tributario» 259 "art-231" .derogado = true := by
  decide +kernel

/-- DD13: codigo-tributario art-287 -> codigo-tributario art-232 (derogado) -/
theorem tec_DD13_dep_muerta : esDependenciaMuerta aristasDepsTodas «codigo-tributario» 316 "art-287" «codigo-tributario» 260 "art-232" .derogado = true := by
  decide +kernel

/-- DD14: codigo-tributario art-288 -> codigo-tributario art-270 (derogado) -/
theorem tec_DD14_dep_muerta : esDependenciaMuerta aristasDepsTodas «codigo-tributario» 317 "art-288" «codigo-tributario» 299 "art-270" .derogado = true := by
  decide +kernel

/-- DD15: codigo-tributario art-306 -> codigo-tributario art-229 (derogado) -/
theorem tec_DD15_dep_muerta : esDependenciaMuerta aristasDepsTodas «codigo-tributario» 331 "art-306" «codigo-tributario» 257 "art-229" .derogado = true := by
  decide +kernel

/-- DD16: codigo-tributario art-307 -> codigo-tributario art-221 (derogado) -/
theorem tec_DD16_dep_muerta : esDependenciaMuerta aristasDepsTodas «codigo-tributario» 332 "art-307" «codigo-tributario» 251 "art-221" .derogado = true := by
  decide +kernel

/-- DD17: codigo-tributario art-308 -> codigo-tributario art-278 (derogado) -/
theorem tec_DD17_dep_muerta : esDependenciaMuerta aristasDepsTodas «codigo-tributario» 333 "art-308" «codigo-tributario» 307 "art-278" .derogado = true := by
  decide +kernel

/-- DD18: ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos art-32 -> ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos art-9 (derogado) -/
theorem tec_DD18_dep_muerta : esDependenciaMuerta aristasDepsTodas «ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» 34 "art-32" «ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» 8 "art-9" .derogado = true := by
  decide +kernel

/-- DD19: ley-de-hidrocarburos art-3 -> ley-de-hidrocarburos art-7 (derogado) -/
theorem tec_DD19_dep_muerta : esDependenciaMuerta aristasDepsTodas «ley-de-hidrocarburos» 3 "art-3" «ley-de-hidrocarburos» 7 "art-7" .derogado = true := by
  decide +kernel

/-- DD20: ley-de-produccion-importacion-comercializacion-y-expendio-de-me art-22 -> ley-de-produccion-importacion-comercializacion-y-expendio-de-me art-10 (derogado) -/
theorem tec_DD20_dep_muerta : esDependenciaMuerta aristasDepsTodas «ley-de-produccion-importacion-comercializacion-y-expendio-de-me» 21 "art-22" «ley-de-produccion-importacion-comercializacion-y-expendio-de-me» 9 "art-10" .derogado = true := by
  decide +kernel

/-- DD21: ley-organica-de-economia-popular-y-solidaria art-170 -> ley-organica-de-economia-popular-y-solidaria art-85 (derogado) -/
theorem tec_DD21_dep_muerta : esDependenciaMuerta aristasDepsTodas «ley-organica-de-economia-popular-y-solidaria» 186 "art-170" «ley-organica-de-economia-popular-y-solidaria» 92 "art-85" .derogado = true := by
  decide +kernel

/-- DD22: ley-organica-de-empresas-publicas art-29 -> codigo-del-trabajo art-568 (derogado) -/
theorem tec_DD22_dep_muerta : esDependenciaMuerta aristasDepsTodas «ley-organica-de-empresas-publicas» 28 "art-29" «codigo-del-trabajo» 628 "art-568" .derogado = true := by
  decide +kernel

/-- DD23: ley-organica-de-la-funcion-legislativa art-95-2 -> codigo-organico-monetario-y-financiero art-47-3 (derogado) -/
theorem tec_DD23_dep_muerta : esDependenciaMuerta aristasDepsTodas «ley-organica-de-la-funcion-legislativa» 106 "art-95-2" «codigo-organico-monetario-y-financiero» 59 "art-47-3" .derogado = true := by
  decide +kernel

/-- DD24: ley-organica-de-salud art-225 -> ley-organica-de-salud art-252 (derogado) -/
theorem tec_DD24_dep_muerta : esDependenciaMuerta aristasDepsTodas «ley-organica-de-salud» 229 "art-225" «ley-organica-de-salud» 256 "art-252" .derogado = true := by
  decide +kernel

/-- DD25: ley-organica-de-salud art-241 -> ley-organica-de-salud art-115 (derogado) -/
theorem tec_DD25_dep_muerta : esDependenciaMuerta aristasDepsTodas «ley-organica-de-salud» 245 "art-241" «ley-organica-de-salud» 119 "art-115" .derogado = true := by
  decide +kernel

/-- DD26: ley-organica-de-salud art-242 -> ley-organica-de-salud art-40 (derogado) -/
theorem tec_DD26_dep_muerta : esDependenciaMuerta aristasDepsTodas «ley-organica-de-salud» 246 "art-242" «ley-organica-de-salud» 39 "art-40" .derogado = true := by
  decide +kernel

/-- DD27: ley-organica-de-salud art-246 -> ley-organica-de-salud art-41 (derogado) -/
theorem tec_DD27_dep_muerta : esDependenciaMuerta aristasDepsTodas «ley-organica-de-salud» 250 "art-246" «ley-organica-de-salud» 40 "art-41" .derogado = true := by
  decide +kernel

/-- DD28: ley-organica-de-salud art-247 -> ley-organica-de-salud art-116 (derogado) -/
theorem tec_DD28_dep_muerta : esDependenciaMuerta aristasDepsTodas «ley-organica-de-salud» 251 "art-247" «ley-organica-de-salud» 120 "art-116" .derogado = true := by
  decide +kernel

/-- DD29: ley-organica-de-salud art-248 -> ley-organica-de-salud art-42 (derogado) -/
theorem tec_DD29_dep_muerta : esDependenciaMuerta aristasDepsTodas «ley-organica-de-salud» 252 "art-248" «ley-organica-de-salud» 41 "art-42" .derogado = true := by
  decide +kernel

/-- DD30: ley-organica-de-salud art-250 -> ley-organica-de-salud art-149 (derogado) -/
theorem tec_DD30_dep_muerta : esDependenciaMuerta aristasDepsTodas «ley-organica-de-salud» 254 "art-250" «ley-organica-de-salud» 153 "art-149" .derogado = true := by
  decide +kernel

/-- DD31: ley-organica-para-el-fomento-productivo-atraccion-de-inversiones disposicion-general-decima -> ley-de-regimen-tributario-interno art-9-3 (derogado) -/
theorem tec_DD31_dep_muerta : esDependenciaMuerta aristasDepsTodas «ley-organica-para-el-fomento-productivo-atraccion-de-inversiones» 71 "disposicion-general-decima" «ley-de-regimen-tributario-interno» 20 "art-9-3" .derogado = true := by
  decide +kernel

/-- DD32: ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento disposicion-general-sexta -> ley-de-regimen-tributario-interno art-9-3 (derogado) -/
theorem tec_DD32_dep_muerta : esDependenciaMuerta aristasDepsTodas «ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento» 22 "disposicion-general-sexta" «ley-de-regimen-tributario-interno» 20 "art-9-3" .derogado = true := by
  decide +kernel

/-- DD33: ley-para-la-transformacion-economica-del-ecuador-ley-trole-i disposicion-general-decima-septima -> ley-para-la-transformacion-economica-del-ecuador-ley-trole-i art-27 (derogado) -/
theorem tec_DD33_dep_muerta : esDependenciaMuerta aristasDepsTodas «ley-para-la-transformacion-economica-del-ecuador-ley-trole-i» 119 "disposicion-general-decima-septima" «ley-para-la-transformacion-economica-del-ecuador-ley-trole-i» 26 "art-27" .derogado = true := by
  decide +kernel

def idsLetrasCifras : List String := ["LC01"]
def todosIdsHallazgos : List String := ["ET01", "ET02", "ET03", "ET04", "ET05", "ET06", "ET07", "LC01", "RC01", "RC02", "RC03", "CR01", "CR02", "CR03", "CR04", "CR05", "CI01", "CI02", "CI03", "CI04", "DI01", "DD01", "DD02", "DD03", "DD04", "DD05", "DD06", "DD07", "DD08", "DD09", "DD10", "DD11", "DD12", "DD13", "DD14", "DD15", "DD16", "DD17", "DD18", "DD19", "DD20", "DD21", "DD22", "DD23", "DD24", "DD25", "DD26", "DD27", "DD28", "DD29", "DD30", "DD31", "DD32", "DD33"]

def resumenTecnica : ResumenTecnica := {
  tablasEscalasDefectos := idsTablasDefectos.length,
  tablasEscalasLimpias := 11,
  repartosOk := 10,
  repartosRotos := 0,
  letrasCifrasNuevas := idsLetrasCifras.length,
  referenciasCirculares := aristasAutorref.length,
  citasRelativasRotas := aristasRelativas.length,
  citasSubunidadRotas := aristasSubrefs.length,
  depsInconstitucional := aristasDepsInconst.length,
  depsDerogado := aristasDepsDerog.length,
  totalHallazgosNuevos := todosIdsHallazgos.length
}

theorem tecnica_balance_hallazgos :
    resumenTecnica.tablasEscalasDefectos + resumenTecnica.repartosRotos +
    resumenTecnica.letrasCifrasNuevas + resumenTecnica.referenciasCirculares +
    resumenTecnica.citasRelativasRotas + resumenTecnica.citasSubunidadRotas +
    resumenTecnica.depsInconstitucional + resumenTecnica.depsDerogado =
    resumenTecnica.totalHallazgosNuevos := by
  decide +kernel

theorem tecnica_total_exacto : resumenTecnica.totalHallazgosNuevos = 54 := by
  decide +kernel

theorem tecnica_ids_unicos : todosUnicos todosIdsHallazgos = true := by
  decide +kernel

theorem tecnica_cero_repartos_rotos : resumenTecnica.repartosRotos = 0 := by
  decide +kernel

end LeyesEc.Tecnica
