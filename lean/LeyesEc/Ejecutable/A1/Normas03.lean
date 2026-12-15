-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C13
import LeyesEc.Corpus.C14
import LeyesEc.Corpus.C15
import LeyesEc.Corpus.C16
import LeyesEc.Corpus.C17
import LeyesEc.Corpus.C19

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A1.Normas03

open LeyesEc.Ejecutable

def modelo_ley_de_regulacion_del_costo_maximo_efectivo_del_credito : ModeloNorma :=
  { slug := "ley-de-regulacion-del-costo-maximo-efectivo-del-credito"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 24
    totalUnidadesVigentes := 24
    articulosEjecutables := ["art-1", "art-2", "art-6", "art-9", "art-12", "art-14", "disposicion-general-segunda", "disposicion-general-cuarta", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"]
    articulosL4 := ["art-3", "art-4", "art-5", "art-13", "disposicion-general-tercera"]
    articulosEstructurales := ["art-7", "art-8", "art-10", "art-11", "art-15", "art-16", "disposicion-general-primera", "disposicion-transitoria-primera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-regulacion-del-costo-maximo-efectivo-del-credito:art-1:001", "art-1", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-regulacion-del-costo-maximo-efectivo-del-credito:art-2:001", "art-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-regulacion-del-costo-maximo-efectivo-del-credito:art-6:001", "art-6", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-regulacion-del-costo-maximo-efectivo-del-credito:art-9:001", "art-9", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-regulacion-del-costo-maximo-efectivo-del-credito:art-12:001", "art-12", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-regulacion-del-costo-maximo-efectivo-del-credito:art-14:001", "art-14", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-regulacion-del-costo-maximo-efectivo-del-credito:disposicion-general-segunda:001", "disposicion-general-segunda", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-regulacion-del-costo-maximo-efectivo-del-credito:disposicion-general-cuarta:001", "disposicion-general-cuarta", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-regulacion-del-costo-maximo-efectivo-del-credito:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regulacion-del-costo-maximo-efectivo-del-credito:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_del_banco_del_instituto_ecuatoriano_de_seguridad_social : ModeloNorma :=
  { slug := "ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 70
    totalUnidadesVigentes := 68
    articulosEjecutables := ["art-4", "art-4-1", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-13", "art-15", "art-22", "art-27", "disposicion-transitoria-tercera", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-11", "art-14", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-23", "art-24", "art-25", "art-26", "art-28", "art-29", "art-30", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena"]
    articulosEstructurales := ["art-12", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-cuarta", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-tercera", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-reformatoria-octava", "disposicion-reformatoria-novena", "disposicion-reformatoria-decima", "disposicion-reformatoria-decima-primera", "disposicion-reformatoria-decima-segunda", "disposicion-reformatoria-decima-tercera", "disposicion-reformatoria-decima-cuarta", "disposicion-derogatoria-decima-quinta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:art-4:001", "art-4", .obligacion, "institucion_financiera", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:art-4-1:001", "art-4-1", .plazo, "general", .meses, none, (some ⟨.le, 24, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:art-4-1:002", "art-4-1", .plazo, "administracion", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:art-4-1:003", "art-4-1", .tasa, "general", .puntosBase, none, (some ⟨.le, 10000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:art-5:001", "art-5", .obligacion, "institucion_financiera", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:art-6:001", "art-6", .tasa, "institucion_financiera", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:art-6:002", "art-6", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:art-7:001", "art-7", .obligacion, "institucion_financiera", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:art-8:001", "art-8", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:art-8:002", "art-8", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:art-9:001", "art-9", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:art-10:001", "art-10", .prohibicion, "institucion_financiera", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:art-13:001", "art-13", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:art-15:001", "art-15", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:art-22:001", "art-22", .prohibicion, "institucion_financiera", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:art-27:001", "art-27", .plazo, "institucion_financiera", .horas, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:disposicion-transitoria-quinta:002", "disposicion-transitoria-quinta", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelo_ley_del_registro_unico_de_contribuyentes : ModeloNorma :=
  { slug := "ley-del-registro-unico-de-contribuyentes"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 25
    totalUnidadesVigentes := 24
    articulosEjecutables := ["art-2", "art-3", "art-4", "art-6", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-19", "art-21", "art-24"]
    articulosL4 := ["art-1", "art-5", "art-7", "art-8", "art-9", "art-16", "art-17", "art-22", "art-23", "art-25"]
    articulosEstructurales := ["art-20"]
    reglas := [
      ⟨"ley-del-registro-unico-de-contribuyentes:art-2:001", "art-2", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-registro-unico-de-contribuyentes:art-3:001", "art-3", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-del-registro-unico-de-contribuyentes:art-4:001", "art-4", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-del-registro-unico-de-contribuyentes:art-4:002", "art-4", .umbral, "general", .centavosUsd, none, (some ⟨.le, 40000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-del-registro-unico-de-contribuyentes:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-registro-unico-de-contribuyentes:art-10:001", "art-10", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-registro-unico-de-contribuyentes:art-11:001", "art-11", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-registro-unico-de-contribuyentes:art-12:001", "art-12", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-registro-unico-de-contribuyentes:art-13:001", "art-13", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-registro-unico-de-contribuyentes:art-14:001", "art-14", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-del-registro-unico-de-contribuyentes:art-15:001", "art-15", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-del-registro-unico-de-contribuyentes:art-19:001", "art-19", .plazo, "general", .dias, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-del-registro-unico-de-contribuyentes:art-21:001", "art-21", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-del-registro-unico-de-contribuyentes:art-24:001", "art-24", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_especial_el_estado_ecuatoriano_asume_deudas_internas_y_extern : ModeloNorma :=
  { slug := "ley-especial-el-estado-ecuatoriano-asume-deudas-internas-y-extern"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 5
    totalUnidadesVigentes := 5
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5"]
    articulosEstructurales := []
    reglas := []
  }

def modelo_ley_especial_en_favor_de_los_damnificados_por_el_fenomeno_del_nin : ModeloNorma :=
  { slug := "ley-especial-en-favor-de-los-damnificados-por-el-fenomeno-del-nin"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 4
    totalUnidadesVigentes := 4
    articulosEjecutables := ["art-1"]
    articulosL4 := ["art-2", "art-3"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-especial-en-favor-de-los-damnificados-por-el-fenomeno-del-nin:art-1:001", "art-1", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 8, 1⟩), false, true, "no mayor de"⟩
    ]
  }

def modelo_ley_especial_que_asigna_recursos_adicionales_al_fondo_de_desarrol : ModeloNorma :=
  { slug := "ley-especial-que-asigna-recursos-adicionales-al-fondo-de-desarrol"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 4
    totalUnidadesVigentes := 4
    articulosEjecutables := ["art-1", "art-2"]
    articulosL4 := []
    articulosEstructurales := ["disposicion-transitoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-especial-que-asigna-recursos-adicionales-al-fondo-de-desarrol:art-1:001", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-especial-que-asigna-recursos-adicionales-al-fondo-de-desarrol:art-2:001", "art-2", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelo_ley_especial_que_reincorpora_al_personal_de_la_ex_policia_militar : ModeloNorma :=
  { slug := "ley-especial-que-reincorpora-al-personal-de-la-ex-policia-militar"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 2
    totalUnidadesVigentes := 2
    articulosEjecutables := ["art-1"]
    articulosL4 := ["art-2"]
    articulosEstructurales := []
    reglas := [
      ⟨"ley-especial-que-reincorpora-al-personal-de-la-ex-policia-militar:art-1:001", "art-1", .plazo, "militar_policial", .anios, none, (some ⟨.le, 15, 1⟩), false, true, "no exceda"⟩
    ]
  }

def modelo_ley_no_69_17 : ModeloNorma :=
  { slug := "ley-no-69-17"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 4
    totalUnidadesVigentes := 4
    articulosEjecutables := ["art-1", "art-2"]
    articulosL4 := ["art-3"]
    articulosEstructurales := ["art-4"]
    reglas := [
      ⟨"ley-no-69-17:art-1:001", "art-1", .tasa, "general", .porMil, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-no-69-17:art-1:002", "art-1", .umbral, "general", .otra, (some ⟨.ge, 200000, 1⟩), none, false, false, "en adelante"⟩,
      ⟨"ley-no-69-17:art-1:003", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-no-69-17:art-1:004", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-no-69-17:art-2:001", "art-2", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 10, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelo_ley_organica_de_educacion_financiera : ModeloNorma :=
  { slug := "ley-organica-de-educacion-financiera"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 18
    totalUnidadesVigentes := 18
    articulosEjecutables := ["art-7", "art-9", "art-10", "art-11", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-5", "art-6", "art-8", "disposicion-general-unica"]
    articulosEstructurales := ["art-3", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-educacion-financiera:art-7:001", "art-7", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-financiera:art-9:001", "art-9", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-financiera:art-10:001", "art-10", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-financiera:art-11:001", "art-11", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-educacion-financiera:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-financiera:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-educacion-financiera:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, true, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_eficiencia_economica_y_generacion_de_empleo : ModeloNorma :=
  { slug := "ley-organica-de-eficiencia-economica-y-generacion-de-empleo"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 185
    totalUnidadesVigentes := 185
    articulosEjecutables := ["art-3", "art-6", "art-13", "art-14", "art-15", "art-17", "art-18", "art-21", "art-30", "art-32", "art-35", "titulo-iv-zonas-francas--art-34", "titulo-iv-zonas-francas--art-40", "titulo-iv-zonas-francas--art-43", "titulo-iv-zonas-francas--art-45", "titulo-iv-zonas-francas--art-46", "titulo-iv-zonas-francas--art-48", "titulo-iv-zonas-francas--art-50-2", "titulo-iv-zonas-francas--art-50-3", "titulo-iv-zonas-francas--art-50-7", "titulo-iv-zonas-francas--art-50-9", "titulo-iv-zonas-francas--art-50-11", "titulo-iv-zonas-francas--art-50-15", "titulo-iv-zonas-francas--art-50-16", "titulo-iv-zonas-francas--art-50-18", "titulo-iv-zonas-francas--art-50-19", "titulo-iv-zonas-francas--art-50-24", "titulo-iv-zonas-francas--art-50-26", "titulo-iv-zonas-francas--art-50-27", "libro-ii-creacion-del-regimen-para-la-at--art-2", "libro-ii-creacion-del-regimen-para-la-at--art-4", "libro-ii-creacion-del-regimen-para-la-at--art-6", "libro-ii-creacion-del-regimen-para-la-at--art-8", "libro-ii-creacion-del-regimen-para-la-at--art-10", "libro-ii-creacion-del-regimen-para-la-at--art-12", "libro-ii-creacion-del-regimen-para-la-at--art-13", "libro-ii-creacion-del-regimen-para-la-at--art-15", "libro-ii-creacion-del-regimen-para-la-at--art-16", "libro-ii-creacion-del-regimen-para-la-at--art-17", "libro-ii-creacion-del-regimen-para-la-at--art-22", "libro-ii-creacion-del-regimen-para-la-at--art-24", "libro-ii-creacion-del-regimen-para-la-at--art-29", "libro-ii-creacion-del-regimen-para-la-at--art-30", "libro-ii-creacion-del-regimen-para-la-at--art-32", "libro-ii-creacion-del-regimen-para-la-at--art-34", "libro-ii-creacion-del-regimen-para-la-at--art-35", "libro-ii-creacion-del-regimen-para-la-at--art-36", "libro-ii-creacion-del-regimen-para-la-at--art-37", "libro-ii-creacion-del-regimen-para-la-at--art-38", "libro-ii-creacion-del-regimen-para-la-at--art-39", "libro-ii-creacion-del-regimen-para-la-at--art-40", "libro-ii-creacion-del-regimen-para-la-at--art-41", "libro-ii-creacion-del-regimen-para-la-at--art-42", "libro-ii-creacion-del-regimen-para-la-at--art-44", "libro-ii-creacion-del-regimen-para-la-at--art-45", "libro-ii-creacion-del-regimen-para-la-at--art-47", "libro-ii-creacion-del-regimen-para-la-at--art-48", "libro-ii-creacion-del-regimen-para-la-at--art-49", "libro-ii-creacion-del-regimen-para-la-at--art-50", "libro-ii-creacion-del-regimen-para-la-at--art-53", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-cuarta", "disposicion-general-novena", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-sexta", "disposicion-transitoria-octava", "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-tercera"]
    articulosL4 := ["art-1", "art-2", "art-8", "art-9", "art-10", "art-12", "art-19", "art-20", "art-22", "art-23", "art-26", "art-29", "art-34", "art-36", "art-39", "titulo-iv-zonas-francas--art-32", "titulo-iv-zonas-francas--art-33", "titulo-iv-zonas-francas--art-35", "titulo-iv-zonas-francas--art-36", "titulo-iv-zonas-francas--art-37", "titulo-iv-zonas-francas--art-38", "titulo-iv-zonas-francas--art-39", "titulo-iv-zonas-francas--art-41", "titulo-iv-zonas-francas--art-42", "titulo-iv-zonas-francas--art-44", "titulo-iv-zonas-francas--art-47", "titulo-iv-zonas-francas--art-49", "titulo-iv-zonas-francas--art-50", "titulo-iv-zonas-francas--art-50-1", "titulo-iv-zonas-francas--art-50-4", "titulo-iv-zonas-francas--art-50-5", "titulo-iv-zonas-francas--art-50-6", "titulo-iv-zonas-francas--art-50-8", "titulo-iv-zonas-francas--art-50-10", "titulo-iv-zonas-francas--art-50-12", "titulo-iv-zonas-francas--art-50-13", "titulo-iv-zonas-francas--art-50-14", "titulo-iv-zonas-francas--art-50-17", "titulo-iv-zonas-francas--art-50-20", "titulo-iv-zonas-francas--art-50-21", "titulo-iv-zonas-francas--art-50-22", "titulo-iv-zonas-francas--art-50-23", "titulo-iv-zonas-francas--art-50-25", "titulo-iv-zonas-francas--art-50-28", "art-46", "art-49", "art-50", "art-51", "art-52", "art-53", "libro-ii-creacion-del-regimen-para-la-at--art-3", "libro-ii-creacion-del-regimen-para-la-at--art-5", "libro-ii-creacion-del-regimen-para-la-at--art-7", "libro-ii-creacion-del-regimen-para-la-at--art-9", "libro-ii-creacion-del-regimen-para-la-at--art-11", "libro-ii-creacion-del-regimen-para-la-at--art-18", "libro-ii-creacion-del-regimen-para-la-at--art-19", "libro-ii-creacion-del-regimen-para-la-at--art-20", "libro-ii-creacion-del-regimen-para-la-at--art-21", "libro-ii-creacion-del-regimen-para-la-at--art-23", "libro-ii-creacion-del-regimen-para-la-at--art-25", "libro-ii-creacion-del-regimen-para-la-at--art-26", "libro-ii-creacion-del-regimen-para-la-at--art-28", "libro-ii-creacion-del-regimen-para-la-at--art-31", "libro-ii-creacion-del-regimen-para-la-at--art-33", "libro-ii-creacion-del-regimen-para-la-at--art-43", "libro-ii-creacion-del-regimen-para-la-at--art-46", "libro-ii-creacion-del-regimen-para-la-at--art-51", "libro-ii-creacion-del-regimen-para-la-at--art-52", "libro-ii-creacion-del-regimen-para-la-at--art-54", "libro-ii-creacion-del-regimen-para-la-at--art-55", "disposicion-general-tercera", "disposicion-general-quinta", "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-decima"]
    articulosEstructurales := ["art-4", "art-5", "art-7", "art-11", "art-16", "art-24", "art-25", "art-27", "art-28", "art-31", "art-33", "art-37", "art-38", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-47", "art-48", "libro-ii-creacion-del-regimen-para-la-at--art-1", "libro-ii-creacion-del-regimen-para-la-at--art-14", "libro-ii-creacion-del-regimen-para-la-at--art-27", "disposicion-general-sexta", "disposicion-transitoria-quinta", "disposicion-transitoria-septima", "disposicion-transitoria-novena", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera", "disposicion-derogatoria-cuarta", "disposicion-derogatoria-quinta", "disposicion-derogatoria-sexta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:art-3:001", "art-3", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:art-6:001", "art-6", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:art-13:001", "art-13", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:art-14:001", "art-14", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:art-15:001", "art-15", .obligacion, "contribuyente", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:art-17:001", "art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:art-18:001", "art-18", .prohibicion, "contribuyente", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:art-21:001", "art-21", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:art-30:001", "art-30", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:art-32:001", "art-32", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:art-35:001", "art-35", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-34:001", "titulo-iv-zonas-francas--art-34", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-40:001", "titulo-iv-zonas-francas--art-40", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-43:001", "titulo-iv-zonas-francas--art-43", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-45:001", "titulo-iv-zonas-francas--art-45", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-46:001", "titulo-iv-zonas-francas--art-46", .plazo, "general", .anios, (some ⟨.ge, 30, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-48:001", "titulo-iv-zonas-francas--art-48", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-50-2:001", "titulo-iv-zonas-francas--art-50-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-50-3:001", "titulo-iv-zonas-francas--art-50-3", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-50-3:002", "titulo-iv-zonas-francas--art-50-3", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-50-3:003", "titulo-iv-zonas-francas--art-50-3", .tasa, "persona_juridica", .puntosBase, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-50-3:004", "titulo-iv-zonas-francas--art-50-3", .tasa, "general", .puntosBase, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-50-7:001", "titulo-iv-zonas-francas--art-50-7", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-50-9:001", "titulo-iv-zonas-francas--art-50-9", .tasa, "persona_natural", .puntosBase, (some ⟨.ge, 8000, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-50-11:001", "titulo-iv-zonas-francas--art-50-11", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-50-15:001", "titulo-iv-zonas-francas--art-50-15", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-50-16:001", "titulo-iv-zonas-francas--art-50-16", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-50-18:001", "titulo-iv-zonas-francas--art-50-18", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-50-19:001", "titulo-iv-zonas-francas--art-50-19", .tasa, "persona_natural", .puntosBase, none, (some ⟨.le, 2000, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-50-24:001", "titulo-iv-zonas-francas--art-50-24", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-50-26:001", "titulo-iv-zonas-francas--art-50-26", .sancion, "trabajador", .sbu, (some ⟨.ge, 1000, 1⟩), (some ⟨.le, 5000, 1⟩), false, true, "al menos"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-50-27:001", "titulo-iv-zonas-francas--art-50-27", .sancion, "trabajador", .sbu, (some ⟨.ge, 5000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:titulo-iv-zonas-francas--art-50-27:002", "titulo-iv-zonas-francas--art-50-27", .sancion, "trabajador", .sbu, none, (some ⟨.le, 20000, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-2:001", "libro-ii-creacion-del-regimen-para-la-at--art-2", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-4:001", "libro-ii-creacion-del-regimen-para-la-at--art-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-6:001", "libro-ii-creacion-del-regimen-para-la-at--art-6", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-8:001", "libro-ii-creacion-del-regimen-para-la-at--art-8", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-10:001", "libro-ii-creacion-del-regimen-para-la-at--art-10", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-12:001", "libro-ii-creacion-del-regimen-para-la-at--art-12", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-13:001", "libro-ii-creacion-del-regimen-para-la-at--art-13", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-15:001", "libro-ii-creacion-del-regimen-para-la-at--art-15", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-16:001", "libro-ii-creacion-del-regimen-para-la-at--art-16", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-17:001", "libro-ii-creacion-del-regimen-para-la-at--art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-22:001", "libro-ii-creacion-del-regimen-para-la-at--art-22", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-24:001", "libro-ii-creacion-del-regimen-para-la-at--art-24", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-29:001", "libro-ii-creacion-del-regimen-para-la-at--art-29", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-30:001", "libro-ii-creacion-del-regimen-para-la-at--art-30", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-32:001", "libro-ii-creacion-del-regimen-para-la-at--art-32", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-34:001", "libro-ii-creacion-del-regimen-para-la-at--art-34", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-35:001", "libro-ii-creacion-del-regimen-para-la-at--art-35", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-36:001", "libro-ii-creacion-del-regimen-para-la-at--art-36", .tasa, "general", .puntosBase, (some ⟨.ge, 300, 1⟩), (some ⟨.le, 1000, 1⟩), false, true, "rango"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-37:001", "libro-ii-creacion-del-regimen-para-la-at--art-37", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-38:001", "libro-ii-creacion-del-regimen-para-la-at--art-38", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-39:001", "libro-ii-creacion-del-regimen-para-la-at--art-39", .plazo, "general", .meses, none, (some ⟨.lt, 3, 1⟩), false, true, "menor"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-40:001", "libro-ii-creacion-del-regimen-para-la-at--art-40", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-41:001", "libro-ii-creacion-del-regimen-para-la-at--art-41", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-42:001", "libro-ii-creacion-del-regimen-para-la-at--art-42", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-44:001", "libro-ii-creacion-del-regimen-para-la-at--art-44", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-45:001", "libro-ii-creacion-del-regimen-para-la-at--art-45", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-47:001", "libro-ii-creacion-del-regimen-para-la-at--art-47", .plazo, "general", .anios, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-47:002", "libro-ii-creacion-del-regimen-para-la-at--art-47", .plazo, "general", .anios, none, (some ⟨.le, 10, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-47:003", "libro-ii-creacion-del-regimen-para-la-at--art-47", .plazo, "general", .anios, none, (some ⟨.le, 40, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-47:004", "libro-ii-creacion-del-regimen-para-la-at--art-47", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-48:001", "libro-ii-creacion-del-regimen-para-la-at--art-48", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-49:001", "libro-ii-creacion-del-regimen-para-la-at--art-49", .tasa, "general", .puntosBase, none, (some ⟨.le, 2000, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-49:002", "libro-ii-creacion-del-regimen-para-la-at--art-49", .plazo, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-50:001", "libro-ii-creacion-del-regimen-para-la-at--art-50", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:libro-ii-creacion-del-regimen-para-la-at--art-53:001", "libro-ii-creacion-del-regimen-para-la-at--art-53", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-general-primera:001", "disposicion-general-primera", .umbral, "juez", .centavosUsd, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-general-segunda:001", "disposicion-general-segunda", .tasa, "juez", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-general-segunda:002", "disposicion-general-segunda", .tasa, "administracion", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-general-cuarta:001", "disposicion-general-cuarta", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-general-novena:001", "disposicion-general-novena", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .tasa, "administracion", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .tasa, "administracion", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .plazo, "general", .diasHabiles, none, (some ⟨.le, 45, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-transitoria-segunda:003", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 150, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .tasa, "administracion", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-transitoria-tercera:002", "disposicion-transitoria-tercera", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 45, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-transitoria-cuarta:002", "disposicion-transitoria-cuarta", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-transitoria-cuarta:003", "disposicion-transitoria-cuarta", .plazo, "general", .meses, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-transitoria-cuarta:004", "disposicion-transitoria-cuarta", .plazo, "general", .diasHabiles, none, (some ⟨.le, 120, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-transitoria-cuarta:005", "disposicion-transitoria-cuarta", .plazo, "general", .diasHabiles, none, (some ⟨.le, 150, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-transitoria-cuarta:006", "disposicion-transitoria-cuarta", .tasa, "general", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-transitoria-cuarta:007", "disposicion-transitoria-cuarta", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "limitado a"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "general", .diasHabiles, none, (some ⟨.le, 120, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-transitoria-decima-primera:001", "disposicion-transitoria-decima-primera", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-transitoria-decima-segunda:001", "disposicion-transitoria-decima-segunda", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-transitoria-decima-tercera:001", "disposicion-transitoria-decima-tercera", .plazo, "institucion_financiera", .meses, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-transitoria-decima-tercera:002", "disposicion-transitoria-decima-tercera", .tasa, "institucion_financiera", .puntosBase, none, (some ⟨.le, 130, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-organica-de-eficiencia-economica-y-generacion-de-empleo:disposicion-transitoria-decima-tercera:003", "disposicion-transitoria-decima-tercera", .plazo, "general", .meses, none, (some ⟨.le, 24, 1⟩), false, false, "hasta"⟩
    ]
  }

def modelo_ley_organica_de_incentivos_a_la_produccion_y_prevencion_del_fraud : ModeloNorma :=
  { slug := "ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 58
    totalUnidadesVigentes := 57
    articulosEjecutables := ["art-4", "art-15", "art-18", "art-21", "art-37", "art-48", "art-50", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-quinta"]
    articulosL4 := ["art-5", "art-7", "art-9", "art-13", "art-14", "art-20", "art-23", "art-24", "art-25", "art-26", "art-29", "art-30", "art-31", "art-32", "art-33", "art-35", "art-36", "art-39", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-49", "art-51", "disposicion-general-primera"]
    articulosEstructurales := ["art-1", "art-2", "art-3", "art-6", "art-8", "art-10", "art-11", "art-12", "art-16", "art-17", "art-19", "art-22", "art-27", "art-28", "art-34", "art-38", "art-40", "disposicion-transitoria-primera", "disposicion-transitoria-cuarta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud:art-4:001", "art-4", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud:art-15:001", "art-15", .obligacion, "contribuyente", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud:art-18:001", "art-18", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud:art-21:001", "art-21", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud:art-37:001", "art-37", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud:art-48:001", "art-48", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud:art-50:001", "art-50", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud:disposicion-transitoria-segunda:003", "disposicion-transitoria-segunda", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .anios, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_organica_de_incentivos_para_asociaciones_publico_privadas_y_la_inversion_extranjera : ModeloNorma :=
  { slug := "ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 47
    totalUnidadesVigentes := 26
    articulosEjecutables := ["art-23", "art-24", "art-25", "disposicion-general-segunda", "disposicion-transitoria-segunda"]
    articulosL4 := ["art-21", "art-22", "art-26", "art-27", "art-28", "art-29", "art-30"]
    articulosEstructurales := ["disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-reformatoria-octava", "disposicion-reformatoria-novena", "disposicion-reformatoria-decima", "disposicion-transitoria-primera", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera:art-23:001", "art-23", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera:art-24:001", "art-24", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera:art-24:002", "art-24", .tasa, "institucion_financiera", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera:art-24:003", "art-24", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera:art-25:001", "art-25", .plazo, "persona_natural", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera:art-25:002", "art-25", .tasa, "persona_natural", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera:art-25:003", "art-25", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera:disposicion-general-segunda:001", "disposicion-general-segunda", .umbral, "persona_natural", .centavosUsd, none, (some ⟨.lt, 500, 1⟩), false, true, "menor"⟩,
      ⟨"ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelo_ley_organica_de_la_contraloria_general_del_estado : ModeloNorma :=
  { slug := "ley-organica-de-la-contraloria-general-del-estado"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 117
    totalUnidadesVigentes := 115
    articulosEjecutables := ["art-14", "art-16", "art-17", "art-19", "art-25", "art-26", "art-28", "art-31", "art-34", "art-46", "art-47", "art-48", "art-49", "art-53", "art-56", "art-57-1", "art-61", "art-63", "art-64", "art-71", "art-73", "art-74", "art-76", "art-76-innum-1", "art-81", "art-82", "art-88", "art-90", "art-93", "art-97", "art-100", "disposicion-transitoria-sexta", "disposicion-final-primera"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-15", "art-18", "art-18-1", "art-20", "art-21", "art-22", "art-23", "art-23-1", "art-23-2", "art-23-3", "art-24", "art-27", "art-29", "art-30", "art-32", "art-32-innum-1", "art-33", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-50", "art-51", "art-52", "art-54", "art-57", "art-58", "art-59", "art-60", "art-62", "art-65", "art-66", "art-66-1", "art-67", "art-68", "art-69", "art-70", "art-72", "art-75", "art-77", "art-78", "art-79", "art-80", "art-83", "art-84", "art-85", "art-86", "art-87", "art-89", "art-91", "art-92", "art-94", "art-95", "art-96", "art-98", "disposicion-general-2006-44--unica"]
    articulosEstructurales := ["art-99", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-final-segunda"]
    reglas := [
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-14:001", "art-14", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-16:001", "art-16", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-17:001", "art-17", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-19:001", "art-19", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-25:001", "art-25", .plazo, "administracion", .anios, none, (some ⟨.le, 5, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-26:001", "art-26", .plazo, "general", .diasHabiles, none, (some ⟨.le, 180, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-26:002", "art-26", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-28:001", "art-28", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-31:001", "art-31", .plazo, "juez", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-31:002", "art-31", .umbral, "administracion", .centavosUsd, none, (some ⟨.le, 4000, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-34:001", "art-34", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-46:001", "art-46", .sancion, "trabajador", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 2000, 1⟩), false, true, "rango"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-47:001", "art-47", .sancion, "administracion", .centavosUsd, (some ⟨.ge, 1000, 1⟩), (some ⟨.le, 50000, 1⟩), false, true, "rango"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-48:001", "art-48", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-48:002", "art-48", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-49:001", "art-49", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-53:001", "art-53", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-53:002", "art-53", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-53:003", "art-53", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-56:001", "art-56", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-56:002", "art-56", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-57-1:001", "art-57-1", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-61:001", "art-61", .plazo, "administracion", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-61:002", "art-61", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-63:001", "art-63", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-63:002", "art-63", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-64:001", "art-64", .plazo, "general", .dias, (some ⟨.gt, 60, 1⟩), none, false, true, "más de"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-71:001", "art-71", .plazo, "administracion", .anios, (some ⟨.eq, 7, 1⟩), (some ⟨.eq, 7, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-71:002", "art-71", .plazo, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-71:003", "art-71", .plazo, "administracion", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-73:001", "art-73", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-74:001", "art-74", .plazo, "general", .anios, (some ⟨.gt, 5, 1⟩), none, false, true, "más de"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-76:001", "art-76", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-76-innum-1:001", "art-76-innum-1", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-81:001", "art-81", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-82:001", "art-82", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-88:001", "art-88", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-88:002", "art-88", .sancion, "administracion", .otra, none, (some ⟨.le, 100, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-88:003", "art-88", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-88:004", "art-88", .plazo, "general", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-90:001", "art-90", .plazo, "general", .dias, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-93:001", "art-93", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-97:001", "art-97", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:art-100:001", "art-100", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-la-contraloria-general-del-estado:disposicion-final-primera:001", "disposicion-final-primera", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_organica_de_redistribucion_de_los_ingresos_para_el_gasto_soci : ModeloNorma :=
  { slug := "ley-organica-de-redistribucion-de-los-ingresos-para-el-gasto-soci"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 11
    totalUnidadesVigentes := 11
    articulosEjecutables := ["art-3", "art-4", "disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    articulosL4 := ["art-2", "art-5", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["art-1", "disposicion-derogatoria-primera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-redistribucion-de-los-ingresos-para-el-gasto-soci:art-3:001", "art-3", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-redistribucion-de-los-ingresos-para-el-gasto-soci:art-4:001", "art-4", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-redistribucion-de-los-ingresos-para-el-gasto-soci:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-redistribucion-de-los-ingresos-para-el-gasto-soci:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, true, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_remision_de_intereses_multas_y_recargos : ModeloNorma :=
  { slug := "ley-organica-de-remision-de-intereses-multas-y-recargos"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 18
    totalUnidadesVigentes := 18
    articulosEjecutables := ["art-2", "art-5", "art-6", "art-9", "disposicion-general-segunda", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"]
    articulosL4 := ["art-1", "art-3", "art-4", "art-7", "art-8", "disposicion-general-primera", "disposicion-general-tercera"]
    articulosEstructurales := ["disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-remision-de-intereses-multas-y-recargos:art-2:001", "art-2", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-remision-de-intereses-multas-y-recargos:art-2:002", "art-2", .plazo, "general", .diasHabiles, none, (some ⟨.le, 60, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-remision-de-intereses-multas-y-recargos:art-2:003", "art-2", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-remision-de-intereses-multas-y-recargos:art-2:004", "art-2", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-remision-de-intereses-multas-y-recargos:art-2:005", "art-2", .plazo, "juez", .horas, none, (some ⟨.le, 72, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-remision-de-intereses-multas-y-recargos:art-2:006", "art-2", .plazo, "administracion", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-remision-de-intereses-multas-y-recargos:art-5:001", "art-5", .umbral, "institucion_financiera", .centavosUsd, none, (some ⟨.le, 1500000, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-remision-de-intereses-multas-y-recargos:art-6:001", "art-6", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-remision-de-intereses-multas-y-recargos:art-6:002", "art-6", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 60, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-remision-de-intereses-multas-y-recargos:art-6:003", "art-6", .plazo, "general", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-remision-de-intereses-multas-y-recargos:art-6:004", "art-6", .plazo, "general", .meses, none, (some ⟨.le, 15, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-remision-de-intereses-multas-y-recargos:art-6:005", "art-6", .plazo, "general", .meses, none, (some ⟨.le, 15, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-remision-de-intereses-multas-y-recargos:art-6:006", "art-6", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-remision-de-intereses-multas-y-recargos:art-6:007", "art-6", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-remision-de-intereses-multas-y-recargos:art-9:001", "art-9", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-remision-de-intereses-multas-y-recargos:disposicion-general-segunda:001", "disposicion-general-segunda", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-remision-de-intereses-multas-y-recargos:disposicion-general-segunda:002", "disposicion-general-segunda", .umbral, "administracion", .centavosUsd, (some ⟨.gt, 10000000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-de-remision-de-intereses-multas-y-recargos:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .umbral, "institucion_financiera", .centavosUsd, (some ⟨.eq, 1500000, 1⟩), (some ⟨.eq, 1500000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-remision-de-intereses-multas-y-recargos:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-remision-de-intereses-multas-y-recargos:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-remision-de-intereses-multas-y-recargos:disposicion-transitoria-tercera:002", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 150, 1⟩), false, false, "dentro de"⟩
    ]
  }

def modelo_ley_organica_de_simplificacion_y_progresividad_tributaria : ModeloNorma :=
  { slug := "ley-organica-de-simplificacion-y-progresividad-tributaria"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 88
    totalUnidadesVigentes := 88
    articulosEjecutables := ["art-1", "art-3", "art-4", "art-5", "art-7", "art-9", "art-11", "art-13", "art-15", "art-19", "art-20", "art-28", "art-29", "art-31", "art-33", "art-38", "art-41", "art-44", "art-46", "art-48", "art-49", "art-51", "art-54", "art-56", "art-57", "art-60", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-decima", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-sexta"]
    articulosL4 := ["art-2", "art-6", "art-8", "art-10", "art-12", "art-16", "art-17", "art-18", "art-21", "art-26", "art-32", "art-34", "art-40", "art-42", "art-43", "art-45", "art-47", "art-50", "art-52", "art-53", "art-58", "art-59", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena"]
    articulosEstructurales := ["art-14", "art-22", "art-23", "art-24", "art-25", "art-27", "art-30", "art-35", "art-36", "art-37", "art-39", "art-55", "art-61", "disposicion-transitoria-octava", "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-1:001", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-1:002", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-1:003", "art-1", .plazo, "general", .meses, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-1:004", "art-1", .plazo, "general", .diasHabiles, none, (some ⟨.le, 60, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-1:005", "art-1", .plazo, "general", .diasHabiles, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-3:001", "art-3", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-4:001", "art-4", .umbral, "general", .centavosUsd, none, (some ⟨.le, 10000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-4:002", "art-4", .plazo, "general", .dias, (some ⟨.ge, 90, 1⟩), none, false, false, "igual o mayor"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-4:003", "art-4", .plazo, "general", .dias, (some ⟨.ge, 180, 1⟩), none, false, false, "igual o mayor"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-4:004", "art-4", .umbral, "general", .centavosUsd, none, (some ⟨.le, 40000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-4:005", "art-4", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-4:006", "art-4", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-4:007", "art-4", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-4:008", "art-4", .plazo, "general", .anios, none, (some ⟨.le, 10, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-4:009", "art-4", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-5:001", "art-5", .tasa, "administracion", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-7:001", "art-7", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-9:001", "art-9", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-11:001", "art-11", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-13:001", "art-13", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-15:001", "art-15", .prohibicion, "contribuyente", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-19:001", "art-19", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-20:001", "art-20", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-28:001", "art-28", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-29:001", "art-29", .obligacion, "contribuyente", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-31:001", "art-31", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-33:001", "art-33", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-38:001", "art-38", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-41:001", "art-41", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-44:001", "art-44", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-46:001", "art-46", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-48:001", "art-48", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-49:001", "art-49", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-51:001", "art-51", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-54:001", "art-54", .tasa, "general", .puntosBase, none, (some ⟨.le, 300, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-56:001", "art-56", .umbral, "juez", .centavosUsd, (some ⟨.ge, 100000000, 1⟩), none, false, false, "igual o mayor"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-56:002", "art-56", .tasa, "general", .puntosBase, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-56:003", "art-56", .tasa, "general", .puntosBase, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-56:004", "art-56", .tasa, "general", .puntosBase, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-56:005", "art-56", .tasa, "juez", .puntosBase, none, (some ⟨.le, 2500, 1⟩), false, false, "no superior"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-57:001", "art-57", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-57:002", "art-57", .sancion, "general", .centavosUsd, (some ⟨.eq, 150000, 1⟩), (some ⟨.eq, 150000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-57:003", "art-57", .sancion, "general", .puntosBase, none, (some ⟨.le, 10000, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:art-60:001", "art-60", .tasa, "persona_juridica", .porMil, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:disposicion-general-tercera:001", "disposicion-general-tercera", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:disposicion-general-cuarta:001", "disposicion-general-cuarta", .plazo, "general", .dias, none, (some ⟨.le, 270, 1⟩), false, true, "limitado a"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:disposicion-general-decima:001", "disposicion-general-decima", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "contribuyente", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:disposicion-transitoria-primera:002", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 45, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:disposicion-transitoria-primera:003", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 11000, 1⟩), (some ⟨.eq, 11000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .anios, (some ⟨.ge, 6, 1⟩), none, false, true, "o más"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .tasa, "juez", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:disposicion-transitoria-sexta:002", "disposicion-transitoria-sexta", .umbral, "juez", .centavosUsd, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:disposicion-transitoria-sexta:003", "disposicion-transitoria-sexta", .umbral, "juez", .centavosUsd, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:disposicion-transitoria-sexta:004", "disposicion-transitoria-sexta", .umbral, "juez", .centavosUsd, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "administracion", .dias, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .dias, (some ⟨.eq, 45, 1⟩), (some ⟨.eq, 45, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "general", .diasHabiles, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:disposicion-transitoria-decima:002", "disposicion-transitoria-decima", .plazo, "general", .meses, (some ⟨.ge, 24, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:disposicion-transitoria-decima-primera:001", "disposicion-transitoria-decima-primera", .plazo, "institucion_financiera", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:disposicion-transitoria-decima-primera:002", "disposicion-transitoria-decima-primera", .tasa, "institucion_financiera", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-simplificacion-y-progresividad-tributaria:disposicion-transitoria-decima-sexta:001", "disposicion-transitoria-decima-sexta", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, true, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_solidaridad_por_el_terremoto_de_16_de_abril_de_2 : ModeloNorma :=
  { slug := "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 57
    totalUnidadesVigentes := 56
    articulosEjecutables := ["art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-12", "art-13", "art-15", "art-16", "art-18", "art-19-2", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-decimo-quinta", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-duodecima", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-10", "art-11", "art-14", "art-17", "art-19", "art-19-1", "art-19-3", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena", "disposicion-general-decima", "disposicion-general-decimo-primera", "disposicion-general-decimo-segunda", "disposicion-general-decimo-tercera", "disposicion-general-decimo-cuarta"]
    articulosEstructurales := ["disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-undecima", "disposicion-transitoria-decima-quinta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-3:001", "art-3", .plazo, "general", .meses, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-3:002", "art-3", .umbral, "general", .centavosUsd, (some ⟨.ge, 100000, 1⟩), none, false, false, "igual o mayor"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-3:003", "art-3", .plazo, "general", .dias, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-3:004", "art-3", .tasa, "general", .puntosBase, (some ⟨.eq, 333, 1⟩), (some ⟨.eq, 333, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-3:005", "art-3", .tasa, "general", .puntosBase, (some ⟨.eq, 333, 1⟩), (some ⟨.eq, 333, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-3:006", "art-3", .tasa, "general", .puntosBase, (some ⟨.eq, 333, 1⟩), (some ⟨.eq, 333, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-3:007", "art-3", .tasa, "general", .puntosBase, (some ⟨.eq, 333, 1⟩), (some ⟨.eq, 333, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-3:008", "art-3", .tasa, "general", .puntosBase, (some ⟨.eq, 333, 1⟩), (some ⟨.eq, 333, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-3:009", "art-3", .tasa, "general", .puntosBase, (some ⟨.eq, 333, 1⟩), (some ⟨.eq, 333, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-3:010", "art-3", .tasa, "general", .puntosBase, (some ⟨.eq, 333, 1⟩), (some ⟨.eq, 333, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-3:011", "art-3", .tasa, "general", .puntosBase, (some ⟨.eq, 333, 1⟩), (some ⟨.eq, 333, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-3:012", "art-3", .plazo, "juez", .dias, (some ⟨.gt, 180, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-3:013", "art-3", .plazo, "juez", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "durante los últimos"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-4:001", "art-4", .tasa, "general", .puntosBase, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-4:002", "art-4", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-5:001", "art-5", .tasa, "general", .puntosBase, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-5:002", "art-5", .tasa, "general", .puntosBase, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-5:003", "art-5", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-6:001", "art-6", .tasa, "juez", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-6:002", "art-6", .umbral, "trabajador", .centavosUsd, (some ⟨.gt, 1200000, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-6:003", "art-6", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-7:001", "art-7", .sancion, "contribuyente", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-8:001", "art-8", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-9:001", "art-9", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-9:002", "art-9", .plazo, "general", .anios, none, (some ⟨.le, 15, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-9:003", "art-9", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-12:001", "art-12", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-12:002", "art-12", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-13:001", "art-13", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-13:002", "art-13", .plazo, "general", .anios, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-15:001", "art-15", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-16:001", "art-16", .tasa, "empleador", .puntosBase, (some ⟨.ge, 7500, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-18:001", "art-18", .plazo, "empleador", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-18:002", "art-18", .plazo, "general", .meses, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-18:003", "art-18", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:art-19-2:001", "art-19-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-general-cuarta:001", "disposicion-general-cuarta", .tasa, "juez", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-general-cuarta:002", "disposicion-general-cuarta", .plazo, "juez", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-general-quinta:001", "disposicion-general-quinta", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-general-decimo-quinta:001", "disposicion-general-decimo-quinta", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 1400, 1⟩), (some ⟨.eq, 1400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-transitoria-primera:002", "disposicion-transitoria-primera", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-transitoria-primera:003", "disposicion-transitoria-primera", .tasa, "administracion", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-transitoria-primera:004", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 1400, 1⟩), (some ⟨.eq, 1400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .tasa, "general", .puntosBase, none, (some ⟨.le, 200, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-transitoria-segunda:003", "disposicion-transitoria-segunda", .plazo, "juez", .meses, (some ⟨.ge, 12, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "institucion_financiera", .meses, none, (some ⟨.le, 12, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "institucion_financiera", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-transitoria-duodecima:001", "disposicion-transitoria-duodecima", .tasa, "juez", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-transitoria-decima-tercera:001", "disposicion-transitoria-decima-tercera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-transitoria-decima-tercera:002", "disposicion-transitoria-decima-tercera", .sancion, "general", .fraccionBasica, none, (some ⟨.le, 100, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-transitoria-decima-tercera:003", "disposicion-transitoria-decima-tercera", .sancion, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-transitoria-decima-cuarta:001", "disposicion-transitoria-decima-cuarta", .tasa, "general", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2:disposicion-transitoria-decima-cuarta:002", "disposicion-transitoria-decima-cuarta", .tasa, "general", .puntosBase, (some ⟨.eq, 1400, 1⟩), (some ⟨.eq, 1400, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_para_el_ahorro_y_la_monetizacion_de_recursos_economi : ModeloNorma :=
  { slug := "ley-organica-para-el-ahorro-y-la-monetizacion-de-recursos-economi"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 17
    totalUnidadesVigentes := 17
    articulosEjecutables := ["disposicion-general-segunda", "disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-2", "art-3", "disposicion-general-primera"]
    articulosEstructurales := ["disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-reformatoria-octava", "disposicion-transitoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-el-ahorro-y-la-monetizacion-de-recursos-economi:disposicion-general-segunda:001", "disposicion-general-segunda", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-ahorro-y-la-monetizacion-de-recursos-economi:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .diasHabiles, (some ⟨.eq, 45, 1⟩), (some ⟨.eq, 45, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-ahorro-y-la-monetizacion-de-recursos-economi:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .tasa, "administracion", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-ahorro-y-la-monetizacion-de-recursos-economi:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-ahorro-y-la-monetizacion-de-recursos-economi:disposicion-transitoria-segunda:003", "disposicion-transitoria-segunda", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-ahorro-y-la-monetizacion-de-recursos-economi:disposicion-transitoria-segunda:004", "disposicion-transitoria-segunda", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-ahorro-y-la-monetizacion-de-recursos-economi:disposicion-transitoria-segunda:005", "disposicion-transitoria-segunda", .tasa, "administracion", .puntosBase, (some ⟨.gt, 10000, 1⟩), none, false, false, "exceder"⟩
    ]
  }

def modelo_ley_organica_para_el_alivio_financiero_y_el_fortalecimiento_economico_de_las_generaciones_en_el_ecuador : ModeloNorma :=
  { slug := "ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 39
    totalUnidadesVigentes := 39
    articulosEjecutables := ["art-3", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesima-segunda", "disposicion-transitoria-vigesima-tercera"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-5", "art-6", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["disposicion-transitoria-septima", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-septima", "disposicion-transitoria-decima-octava", "disposicion-transitoria-vigesima-primera", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:art-3:001", "art-3", .plazo, "general", .dias, (some ⟨.ge, 10, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:art-3:002", "art-3", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:art-3:003", "art-3", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-primera:002", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-primera:003", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-primera:004", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-primera:005", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-primera:006", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-primera:007", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 3500, 1⟩), (some ⟨.eq, 3500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-primera:008", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-primera:009", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 4500, 1⟩), (some ⟨.eq, 4500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-primera:010", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-primera:011", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-primera:012", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-primera:013", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-primera:014", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-primera:015", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .umbral, "trabajador", .sbu, none, (some ⟨.le, 100, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-tercera:002", "disposicion-transitoria-tercera", .plazo, "administracion", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "empleador", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-sexta:002", "disposicion-transitoria-sexta", .plazo, "empleador", .diasHabiles, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .tasa, "administracion", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .tasa, "administracion", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-novena:002", "disposicion-transitoria-novena", .tasa, "administracion", .puntosBase, (some ⟨.ge, 3000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-decima:002", "disposicion-transitoria-decima", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-decima:003", "disposicion-transitoria-decima", .plazo, "general", .meses, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-decima:004", "disposicion-transitoria-decima", .plazo, "general", .diasHabiles, none, (some ⟨.le, 180, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-decima:005", "disposicion-transitoria-decima", .plazo, "institucion_financiera", .diasHabiles, none, (some ⟨.le, 150, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-decima:006", "disposicion-transitoria-decima", .tasa, "institucion_financiera", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-decima:007", "disposicion-transitoria-decima", .tasa, "institucion_financiera", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-decima-primera:001", "disposicion-transitoria-decima-primera", .tasa, "administracion", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-decima-primera:002", "disposicion-transitoria-decima-primera", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-decima-primera:003", "disposicion-transitoria-decima-primera", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-decima-segunda:001", "disposicion-transitoria-decima-segunda", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-decima-cuarta:001", "disposicion-transitoria-decima-cuarta", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-decima-quinta:001", "disposicion-transitoria-decima-quinta", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-decima-novena:001", "disposicion-transitoria-decima-novena", .tasa, "administracion", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-decima-novena:002", "disposicion-transitoria-decima-novena", .plazo, "general", .dias, (some ⟨.eq, 240, 1⟩), (some ⟨.eq, 240, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-decima-novena:003", "disposicion-transitoria-decima-novena", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-decima-novena:004", "disposicion-transitoria-decima-novena", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-decima-novena:005", "disposicion-transitoria-decima-novena", .tasa, "general", .puntosBase, (some ⟨.gt, 10000, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-decima-novena:006", "disposicion-transitoria-decima-novena", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-vigesima:001", "disposicion-transitoria-vigesima", .plazo, "general", .dias, (some ⟨.gt, 180, 1⟩), none, false, true, "más de"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-vigesima-segunda:001", "disposicion-transitoria-vigesima-segunda", .umbral, "general", .centavosUsd, (some ⟨.eq, 1000000, 1⟩), (some ⟨.eq, 1000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-vigesima-segunda:002", "disposicion-transitoria-vigesima-segunda", .umbral, "general", .centavosUsd, (some ⟨.gt, 1000000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-vigesima-segunda:003", "disposicion-transitoria-vigesima-segunda", .umbral, "general", .centavosUsd, none, (some ⟨.le, 5000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-vigesima-segunda:004", "disposicion-transitoria-vigesima-segunda", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-vigesima-segunda:005", "disposicion-transitoria-vigesima-segunda", .umbral, "general", .centavosUsd, none, (some ⟨.le, 1000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador:disposicion-transitoria-vigesima-tercera:001", "disposicion-transitoria-vigesima-tercera", .plazo, "general", .diasHabiles, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, true, "exacto"⟩
    ]
  }

def modelosShard03 : List ModeloNorma := [
  modelo_ley_de_regulacion_del_costo_maximo_efectivo_del_credito,
  modelo_ley_del_banco_del_instituto_ecuatoriano_de_seguridad_social,
  modelo_ley_del_registro_unico_de_contribuyentes,
  modelo_ley_especial_el_estado_ecuatoriano_asume_deudas_internas_y_extern,
  modelo_ley_especial_en_favor_de_los_damnificados_por_el_fenomeno_del_nin,
  modelo_ley_especial_que_asigna_recursos_adicionales_al_fondo_de_desarrol,
  modelo_ley_especial_que_reincorpora_al_personal_de_la_ex_policia_militar,
  modelo_ley_no_69_17,
  modelo_ley_organica_de_educacion_financiera,
  modelo_ley_organica_de_eficiencia_economica_y_generacion_de_empleo,
  modelo_ley_organica_de_incentivos_a_la_produccion_y_prevencion_del_fraud,
  modelo_ley_organica_de_incentivos_para_asociaciones_publico_privadas_y_la_inversion_extranjera,
  modelo_ley_organica_de_la_contraloria_general_del_estado,
  modelo_ley_organica_de_redistribucion_de_los_ingresos_para_el_gasto_soci,
  modelo_ley_organica_de_remision_de_intereses_multas_y_recargos,
  modelo_ley_organica_de_simplificacion_y_progresividad_tributaria,
  modelo_ley_organica_de_solidaridad_por_el_terremoto_de_16_de_abril_de_2,
  modelo_ley_organica_para_el_ahorro_y_la_monetizacion_de_recursos_economi,
  modelo_ley_organica_para_el_alivio_financiero_y_el_fortalecimiento_economico_de_las_generaciones_en_el_ecuador
]

noncomputable def shard03FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_de_regulacion_del_costo_maximo_efectivo_del_credito LeyesEc.Corpus.«ley-de-regulacion-del-costo-maximo-efectivo-del-credito» &&
  modeloFielAlCorpus modelo_ley_del_banco_del_instituto_ecuatoriano_de_seguridad_social LeyesEc.Corpus.«ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social» &&
  modeloFielAlCorpus modelo_ley_del_registro_unico_de_contribuyentes LeyesEc.Corpus.«ley-del-registro-unico-de-contribuyentes» &&
  modeloFielAlCorpus modelo_ley_especial_el_estado_ecuatoriano_asume_deudas_internas_y_extern LeyesEc.Corpus.«ley-especial-el-estado-ecuatoriano-asume-deudas-internas-y-extern» &&
  modeloFielAlCorpus modelo_ley_especial_en_favor_de_los_damnificados_por_el_fenomeno_del_nin LeyesEc.Corpus.«ley-especial-en-favor-de-los-damnificados-por-el-fenomeno-del-nin» &&
  modeloFielAlCorpus modelo_ley_especial_que_asigna_recursos_adicionales_al_fondo_de_desarrol LeyesEc.Corpus.«ley-especial-que-asigna-recursos-adicionales-al-fondo-de-desarrol» &&
  modeloFielAlCorpus modelo_ley_especial_que_reincorpora_al_personal_de_la_ex_policia_militar LeyesEc.Corpus.«ley-especial-que-reincorpora-al-personal-de-la-ex-policia-militar» &&
  modeloFielAlCorpus modelo_ley_no_69_17 LeyesEc.Corpus.«ley-no-69-17» &&
  modeloFielAlCorpus modelo_ley_organica_de_educacion_financiera LeyesEc.Corpus.«ley-organica-de-educacion-financiera» &&
  modeloFielAlCorpus modelo_ley_organica_de_eficiencia_economica_y_generacion_de_empleo LeyesEc.Corpus.«ley-organica-de-eficiencia-economica-y-generacion-de-empleo» &&
  modeloFielAlCorpus modelo_ley_organica_de_incentivos_a_la_produccion_y_prevencion_del_fraud LeyesEc.Corpus.«ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud» &&
  modeloFielAlCorpus modelo_ley_organica_de_incentivos_para_asociaciones_publico_privadas_y_la_inversion_extranjera LeyesEc.Corpus.«ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera» &&
  modeloFielAlCorpus modelo_ley_organica_de_la_contraloria_general_del_estado LeyesEc.Corpus.«ley-organica-de-la-contraloria-general-del-estado» &&
  modeloFielAlCorpus modelo_ley_organica_de_redistribucion_de_los_ingresos_para_el_gasto_soci LeyesEc.Corpus.«ley-organica-de-redistribucion-de-los-ingresos-para-el-gasto-soci» &&
  modeloFielAlCorpus modelo_ley_organica_de_remision_de_intereses_multas_y_recargos LeyesEc.Corpus.«ley-organica-de-remision-de-intereses-multas-y-recargos» &&
  modeloFielAlCorpus modelo_ley_organica_de_simplificacion_y_progresividad_tributaria LeyesEc.Corpus.«ley-organica-de-simplificacion-y-progresividad-tributaria» &&
  modeloFielAlCorpus modelo_ley_organica_de_solidaridad_por_el_terremoto_de_16_de_abril_de_2 LeyesEc.Corpus.«ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2» &&
  modeloFielAlCorpus modelo_ley_organica_para_el_ahorro_y_la_monetizacion_de_recursos_economi LeyesEc.Corpus.«ley-organica-para-el-ahorro-y-la-monetizacion-de-recursos-economi» &&
  modeloFielAlCorpus modelo_ley_organica_para_el_alivio_financiero_y_el_fortalecimiento_economico_de_las_generaciones_en_el_ecuador LeyesEc.Corpus.«ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador»

theorem shard03_fiel_al_corpus :
    shard03FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A1.Normas03
