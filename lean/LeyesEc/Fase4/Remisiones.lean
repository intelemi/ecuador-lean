-- Generado por scripts/generar_lean_fase4_remisiones.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Fase4.Base
import LeyesEc.Corpus.C00
import LeyesEc.Corpus.C01
import LeyesEc.Corpus.C02
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C06
import LeyesEc.Corpus.C10
import LeyesEc.Corpus.C11
import LeyesEc.Corpus.C13
import LeyesEc.Corpus.C16
import LeyesEc.Corpus.C17
import LeyesEc.Corpus.C18
import LeyesEc.Corpus.C21

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Fase4
open LeyesEc LeyesEc.Corpus

def aristasInexistentes : List (String × String × String × String) := [
  ("codigo-de-la-ninez-y-adolescencia", "art-149", "codigo-de-la-ninez-y-adolescencia", "art-129"),
  ("codigo-de-la-ninez-y-adolescencia", "art-149", "codigo-de-la-ninez-y-adolescencia", "art-131"),
  ("codigo-de-la-ninez-y-adolescencia", "art-286", "codigo-de-la-ninez-y-adolescencia", "art-131"),
  ("codigo-organico-monetario-y-financiero", "art-130", "codigo-organico-monetario-y-financiero", "art-14-1"),
  ("codigo-tributario", "art-279", "codigo-tributario", "art-215"),
  ("ley-organica-de-transporte-terrestre-transito-y-seguridad-vial", "art-81", "ley-organica-de-transporte-terrestre-transito-y-seguridad-vial", "art-4-1"),
  ("ley-organica-del-sistema-nacional-de-contratacion-publica", "art-68", "ley-organica-del-sistema-nacional-de-contratacion-publica", "art-58-3"),
  ("ley-organica-de-la-funcion-legislativa", "art-95-2", "codigo-organico-monetario-y-financiero", "art-13-2")
]

def aristasDerogadas : List (String × String × String × String) := [
  ("ley-organica-de-regulacion-y-control-del-poder-de-mercado", "art-64-1", "ley-organica-de-regulacion-y-control-del-poder-de-mercado", "art-27"),
  ("ley-de-seguridad-social", "disposicion-transitoria-decimosegunda", "ley-de-seguridad-social", "art-277")
]

def aristasSubunidades : List (String × String × String × String × String × List Nat) := [
  ("ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion", "art-5", "ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion", "art-1", "raiz", [1]),
  ("ley-organica-de-regulacion-y-control-del-poder-de-mercado", "art-64-1", "ley-organica-de-regulacion-y-control-del-poder-de-mercado", "art-78", "numeral 1 (infracciones leves)", [1]),
  ("ley-para-la-concesion-de-la-loteria-del-futbol", "disposicion-transitoria-quinta", "ley-para-la-concesion-de-la-loteria-del-futbol", "art-18", "raiz", [2]),
  ("ley-organica-de-las-personas-adultas-mayores", "art-60", "ley-organica-de-las-personas-adultas-mayores", "art-60", "raiz", [1]),
  ("ley-de-companias", "art-450", "codigo-civil", "art-2398", "raiz", [4]),
  ("ley-organica-del-servicio-exterior", "art-128", "ley-organica-del-servicio-publico", "art-30", "raiz", [3]),
  ("ley-de-camaras-de-comercio", "art-8", "codigo-de-comercio", "art-3", "raiz", [8, 16])
]

def aristasRelativasDesfasadas : List (String × String × String × String) := [
  ("codigo-del-trabajo", "art-153", "art-152-innum-1", "art-152"),
  ("codigo-tributario", "art-95", "art-94-innum-1", "art-94"),
  ("codigo-tributario", "art-144", "art-143-innum-1", "art-143"),
  ("ley-de-hidrocarburos", "art-2", "art-1-a", "art-1"),
  ("ley-de-seguridad-social", "art-221", "art-220-1", "art-220"),
  ("ley-organica-de-transporte-terrestre-transito-y-seguridad-vial", "art-182", "art-181-1", "art-181")
]

/-- Catálogo indexado 1-a-1 de todos los hallazgos certificados (`id`, `familia`, `claveArista`). -/
def catalogoFase4A : List (String × String × String) := [
  ("RM01", "INT_INEXISTENTE", "inex:codigo-de-la-ninez-y-adolescencia:art-149->codigo-de-la-ninez-y-adolescencia:art-129"),
  ("RM02", "INT_INEXISTENTE", "inex:codigo-de-la-ninez-y-adolescencia:art-149->codigo-de-la-ninez-y-adolescencia:art-131"),
  ("RM03", "INT_INEXISTENTE", "inex:codigo-de-la-ninez-y-adolescencia:art-286->codigo-de-la-ninez-y-adolescencia:art-131"),
  ("RM04", "INT_INEXISTENTE", "inex:codigo-organico-monetario-y-financiero:art-130->codigo-organico-monetario-y-financiero:art-14-1"),
  ("RM05", "INT_INEXISTENTE", "inex:codigo-tributario:art-279->codigo-tributario:art-215"),
  ("RM06", "INT_INEXISTENTE", "inex:ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-81->ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-4-1"),
  ("RM07", "INT_INEXISTENTE", "inex:ley-organica-del-sistema-nacional-de-contratacion-publica:art-68->ley-organica-del-sistema-nacional-de-contratacion-publica:art-58-3"),
  ("RM08", "INT_DEROGADO", "der:ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-64-1->ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-27"),
  ("RM09", "INT_DEROGADO", "der:ley-de-seguridad-social:disposicion-transitoria-decimosegunda->ley-de-seguridad-social:art-277"),
  ("RM10", "INT_DEROGADO", "sub:ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion:art-5->ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion:art-1[raiz:1]"),
  ("RM11", "INT_DEROGADO", "sub:ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-64-1->ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-78[numeral 1 (infracciones leves):1]"),
  ("RM12", "INT_SUBUNIDAD_HUECO", "sub:ley-para-la-concesion-de-la-loteria-del-futbol:disposicion-transitoria-quinta->ley-para-la-concesion-de-la-loteria-del-futbol:art-18[raiz:2]"),
  ("RM13", "INT_SUBUNIDAD_HUECO", "sub:ley-organica-de-las-personas-adultas-mayores:art-60->ley-organica-de-las-personas-adultas-mayores:art-60[raiz:1]"),
  ("RM14", "REL_DESFASADA", "rel:codigo-del-trabajo:art-153->art-152-innum-1|art-152"),
  ("RM15", "REL_DESFASADA", "rel:codigo-tributario:art-95->art-94-innum-1|art-94"),
  ("RM16", "REL_DESFASADA", "rel:codigo-tributario:art-144->art-143-innum-1|art-143"),
  ("RM17", "REL_DESFASADA", "rel:ley-de-hidrocarburos:art-2->art-1-a|art-1"),
  ("RM18", "REL_DESFASADA", "rel:ley-de-seguridad-social:art-221->art-220-1|art-220"),
  ("RM19", "REL_DESFASADA", "rel:ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-182->art-181-1|art-181"),
  ("RM20", "EXT_ROTA_O_DEROGADA", "inex:ley-organica-de-la-funcion-legislativa:art-95-2->codigo-organico-monetario-y-financiero:art-13-2"),
  ("RM21", "EXT_ROTA_O_DEROGADA", "sub:ley-de-companias:art-450->codigo-civil:art-2398[raiz:4]"),
  ("RM22", "EXT_ROTA_O_DEROGADA", "sub:ley-organica-del-servicio-exterior:art-128->ley-organica-del-servicio-publico:art-30[raiz:3]"),
  ("RM23", "EXT_ROTA_O_DEROGADA", "sub:ley-de-camaras-de-comercio:art-8->codigo-de-comercio:art-3[raiz:8,16]")
]

private def fmtNatList (xs : List Nat) : String :=
  String.intercalate "," (xs.map toString)

/-- Proyección canónica de todas las aristas presentes en las cuatro tablas verificadas. -/
def clavesAristasTablas : List String :=
  (aristasInexistentes.map (fun a => s!"inex:{a.1}:{a.2.1}->{a.2.2.1}:{a.2.2.2}")) ++
  (aristasDerogadas.map (fun a => s!"der:{a.1}:{a.2.1}->{a.2.2.1}:{a.2.2.2}")) ++
  (aristasSubunidades.map (fun a => s!"sub:{a.1}:{a.2.1}->{a.2.2.1}:{a.2.2.2.1}[{a.2.2.2.2.1}:{fmtNatList a.2.2.2.2.2}]")) ++
  (aristasRelativasDesfasadas.map (fun a => s!"rel:{a.1}:{a.2.1}->{a.2.2.1}|{a.2.2.2}"))

/-- RM01 (INT_INEXISTENTE): codigo-de-la-ninez-y-adolescencia:art-149 → codigo-de-la-ninez-y-adolescencia:art-129 (ausente en corpus) -/
theorem f4_RM01_inexistente : esRemisionInexistente aristasInexistentes «codigo-de-la-ninez-y-adolescencia» 177 "art-149" «codigo-de-la-ninez-y-adolescencia» "art-129" = true := by
  decide +kernel

/-- RM02 (INT_INEXISTENTE): codigo-de-la-ninez-y-adolescencia:art-149 → codigo-de-la-ninez-y-adolescencia:art-131 (ausente en corpus) -/
theorem f4_RM02_inexistente : esRemisionInexistente aristasInexistentes «codigo-de-la-ninez-y-adolescencia» 177 "art-149" «codigo-de-la-ninez-y-adolescencia» "art-131" = true := by
  decide +kernel

/-- RM03 (INT_INEXISTENTE): codigo-de-la-ninez-y-adolescencia:art-286 → codigo-de-la-ninez-y-adolescencia:art-131 (ausente en corpus) -/
theorem f4_RM03_inexistente : esRemisionInexistente aristasInexistentes «codigo-de-la-ninez-y-adolescencia» 326 "art-286" «codigo-de-la-ninez-y-adolescencia» "art-131" = true := by
  decide +kernel

/-- RM04 (INT_INEXISTENTE): codigo-organico-monetario-y-financiero:art-130 → codigo-organico-monetario-y-financiero:art-14-1 (ausente en corpus) -/
theorem f4_RM04_inexistente : esRemisionInexistente aristasInexistentes «codigo-organico-monetario-y-financiero» 159 "art-130" «codigo-organico-monetario-y-financiero» "art-14-1" = true := by
  decide +kernel

/-- RM05 (INT_INEXISTENTE): codigo-tributario:art-279 → codigo-tributario:art-215 (ausente en corpus) -/
theorem f4_RM05_inexistente : esRemisionInexistente aristasInexistentes «codigo-tributario» 308 "art-279" «codigo-tributario» "art-215" = true := by
  decide +kernel

/-- RM06 (INT_INEXISTENTE): ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-81 → ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-4-1 (ausente en corpus) -/
theorem f4_RM06_inexistente : esRemisionInexistente aristasInexistentes «ley-organica-de-transporte-terrestre-transito-y-seguridad-vial» 127 "art-81" «ley-organica-de-transporte-terrestre-transito-y-seguridad-vial» "art-4-1" = true := by
  decide +kernel

/-- RM07 (INT_INEXISTENTE): ley-organica-del-sistema-nacional-de-contratacion-publica:art-68 → ley-organica-del-sistema-nacional-de-contratacion-publica:art-58-3 (ausente en corpus) -/
theorem f4_RM07_inexistente : esRemisionInexistente aristasInexistentes «ley-organica-del-sistema-nacional-de-contratacion-publica» 68 "art-68" «ley-organica-del-sistema-nacional-de-contratacion-publica» "art-58-3" = true := by
  decide +kernel

/-- RM08 (INT_DEROGADO): ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-64-1 → ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-27 (.derogado) -/
theorem f4_RM08_derogado : esRemisionDerogada aristasDerogadas «ley-organica-de-regulacion-y-control-del-poder-de-mercado» 66 "art-64-1" «ley-organica-de-regulacion-y-control-del-poder-de-mercado» 26 "art-27" .derogado = true := by
  decide +kernel

/-- RM09 (INT_DEROGADO): ley-de-seguridad-social:disposicion-transitoria-decimosegunda → ley-de-seguridad-social:art-277 (.derogado) -/
theorem f4_RM09_derogado : esRemisionDerogada aristasDerogadas «ley-de-seguridad-social» 370 "disposicion-transitoria-decimosegunda" «ley-de-seguridad-social» 318 "art-277" .derogado = true := by
  decide +kernel

/-- RM10 (INT_DEROGADO): ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion:art-5 → ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion:art-1 (literal a), ámbito `raiz`) -/
theorem f4_RM10_subunidad : esRemisionSubunidadRota aristasSubunidades «ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion» 4 "art-5" «ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion» 0 "art-1" "raiz" [1] [3] [1, 2] true = true := by
  decide +kernel

/-- RM11 (INT_DEROGADO): ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-64-1 → ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-78 (numeral 1, literal a), ámbito `numeral 1 (infracciones leves)`) -/
theorem f4_RM11_subunidad : esRemisionSubunidadRota aristasSubunidades «ley-organica-de-regulacion-y-control-del-poder-de-mercado» 66 "art-64-1" «ley-organica-de-regulacion-y-control-del-poder-de-mercado» 80 "art-78" "numeral 1 (infracciones leves)" [1] [3, 4, 5, 6, 7, 8] [1, 2] true = true := by
  decide +kernel

/-- RM12 (INT_SUBUNIDAD_HUECO): ley-para-la-concesion-de-la-loteria-del-futbol:disposicion-transitoria-quinta → ley-para-la-concesion-de-la-loteria-del-futbol:art-18 (literal b), ámbito `raiz`) -/
theorem f4_RM12_subunidad : esRemisionSubunidadRota aristasSubunidades «ley-para-la-concesion-de-la-loteria-del-futbol» 23 "disposicion-transitoria-quinta" «ley-para-la-concesion-de-la-loteria-del-futbol» 17 "art-18" "raiz" [2] [] [] false = true := by
  decide +kernel

/-- RM13 (INT_SUBUNIDAD_HUECO): ley-organica-de-las-personas-adultas-mayores:art-60 → ley-organica-de-las-personas-adultas-mayores:art-60 (numeral 1, ámbito `raiz`) -/
theorem f4_RM13_subunidad : esRemisionSubunidadRota aristasSubunidades «ley-organica-de-las-personas-adultas-mayores» 59 "art-60" «ley-organica-de-las-personas-adultas-mayores» 59 "art-60" "raiz" [1] [] [] false = true := by
  decide +kernel

/-- RM14 (REL_DESFASADA): codigo-del-trabajo:art-153 → ady=art-152-innum-1 (hist=art-152) -/
theorem f4_RM14_relativa_desfasada : esRelativaDesfasada aristasRelativasDesfasadas «codigo-del-trabajo» 175 "art-153" 174 "art-152-innum-1" 169 "art-152" false true = true := by
  decide +kernel

/-- RM15 (REL_DESFASADA): codigo-tributario:art-95 → ady=art-94-innum-1 (hist=art-94) -/
theorem f4_RM15_relativa_desfasada : esRelativaDesfasada aristasRelativasDesfasadas «codigo-tributario» 126 "art-95" 125 "art-94-innum-1" 124 "art-94" false true = true := by
  decide +kernel

/-- RM16 (REL_DESFASADA): codigo-tributario:art-144 → ady=art-143-innum-1 (hist=art-143) -/
theorem f4_RM16_relativa_desfasada : esRelativaDesfasada aristasRelativasDesfasadas «codigo-tributario» 177 "art-144" 176 "art-143-innum-1" 175 "art-143" false true = true := by
  decide +kernel

/-- RM17 (REL_DESFASADA): ley-de-hidrocarburos:art-2 → ady=art-1-a (hist=art-1) -/
theorem f4_RM17_relativa_desfasada : esRelativaDesfasada aristasRelativasDesfasadas «ley-de-hidrocarburos» 2 "art-2" 1 "art-1-a" 0 "art-1" false true = true := by
  decide +kernel

/-- RM18 (REL_DESFASADA): ley-de-seguridad-social:art-221 → ady=art-220-1 (hist=art-220) -/
theorem f4_RM18_relativa_desfasada : esRelativaDesfasada aristasRelativasDesfasadas «ley-de-seguridad-social» 247 "art-221" 246 "art-220-1" 245 "art-220" false true = true := by
  decide +kernel

/-- RM19 (REL_DESFASADA): ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-182 → ady=art-181-1 (hist=art-181) -/
theorem f4_RM19_relativa_desfasada : esRelativaDesfasada aristasRelativasDesfasadas «ley-organica-de-transporte-terrestre-transito-y-seguridad-vial» 254 "art-182" 253 "art-181-1" 252 "art-181" false true = true := by
  decide +kernel

/-- RM20 (EXT_ROTA_O_DEROGADA): ley-organica-de-la-funcion-legislativa:art-95-2 → codigo-organico-monetario-y-financiero:art-13-2 (ausente en corpus) -/
theorem f4_RM20_inexistente : esRemisionInexistente aristasInexistentes «ley-organica-de-la-funcion-legislativa» 106 "art-95-2" «codigo-organico-monetario-y-financiero» "art-13-2" = true := by
  decide +kernel

/-- RM21 (EXT_ROTA_O_DEROGADA): ley-de-companias:art-450 → codigo-civil:art-2398 (numeral 4o., ámbito `raiz`) -/
theorem f4_RM21_subunidad : esRemisionSubunidadRota aristasSubunidades «ley-de-companias» 694 "art-450" «codigo-civil» 2401 "art-2398" "raiz" [4] [] [] false = true := by
  decide +kernel

/-- RM22 (EXT_ROTA_O_DEROGADA): ley-organica-del-servicio-exterior:art-128 → ley-organica-del-servicio-publico:art-30 (literal c), ámbito `raiz`) -/
theorem f4_RM22_subunidad : esRemisionSubunidadRota aristasSubunidades «ley-organica-del-servicio-exterior» 128 "art-128" «ley-organica-del-servicio-publico» 35 "art-30" "raiz" [3] [] [] false = true := by
  decide +kernel

/-- RM23 (EXT_ROTA_O_DEROGADA): ley-de-camaras-de-comercio:art-8 → codigo-de-comercio:art-3 (numerales 8 y 16, ámbito `raiz`) -/
theorem f4_RM23_subunidad : esRemisionSubunidadRota aristasSubunidades «ley-de-camaras-de-comercio» 7 "art-8" «codigo-de-comercio» 2 "art-3" "raiz" [8, 16] [] [] false = true := by
  decide +kernel

def idsPorFamilia (fam : String) : List String :=
  (catalogoFase4A.filter (fun r => r.2.1 == fam)).map (fun r => r.1)

def todosIdsFase4A : List String := catalogoFase4A.map (fun r => r.1)
def clavesAristasCatalogo : List String := catalogoFase4A.map (fun r => r.2.2)

def resumenFase4A : ResumenFase4A :=
  let tot := catalogoFase4A.length
  {
    intInexistente := (idsPorFamilia "INT_INEXISTENTE").length,
    intDerogado := (idsPorFamilia "INT_DEROGADO").length,
    intSubunidadHueco := (idsPorFamilia "INT_SUBUNIDAD_HUECO").length,
    relDesfasada := (idsPorFamilia "REL_DESFASADA").length,
    extRotaODerogada := (idsPorFamilia "EXT_ROTA_O_DEROGADA").length,
    totalNuevosRM := tot,
    previosCertificados := erroresCertificadosPreviosA1A6,
    totalAcumulado := erroresCertificadosPreviosA1A6 + tot,
  }

theorem fase4a_balance_familias : resumenFase4A.intInexistente = 7 ∧ resumenFase4A.intDerogado = 4 ∧ resumenFase4A.intSubunidadHueco = 2 ∧ resumenFase4A.relDesfasada = 6 ∧ resumenFase4A.extRotaODerogada = 4 := by
  decide +kernel

theorem fase4a_total_exacto : resumenFase4A.totalNuevosRM = 23 ∧ resumenFase4A.totalNuevosRM = resumenFase4A.intInexistente + resumenFase4A.intDerogado + resumenFase4A.intSubunidadHueco + resumenFase4A.relDesfasada + resumenFase4A.extRotaODerogada := by
  decide +kernel

theorem fase4a_acumulado_exacto : resumenFase4A.previosCertificados = 97 ∧ resumenFase4A.totalAcumulado = 120 := by
  decide +kernel

theorem fase4a_ids_unicos : todosUnicosStr todosIdsFase4A = true := by
  decide +kernel

theorem fase4a_aristas_unicas : todosUnicosStr clavesAristasCatalogo = true ∧ todosUnicosStr clavesAristasTablas = true := by
  decide +kernel

theorem fase4a_correspondencia_completa : clavesAristasCatalogo.length = clavesAristasTablas.length ∧ clavesAristasCatalogo.all (fun k => clavesAristasTablas.contains k) = true ∧ clavesAristasTablas.all (fun k => clavesAristasCatalogo.contains k) = true := by
  decide +kernel

end LeyesEc.Fase4
