-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C20
import LeyesEc.Corpus.C21

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A6.Normas06

open LeyesEc.Ejecutable

def modelo_ley_organica_para_prevenir_y_erradicar_la_malnutricion_en_el_ecuador : ModeloNorma :=
  { slug := "ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 39
    totalUnidadesVigentes := 39
    articulosEjecutables := ["art-4", "art-5", "art-7", "art-11", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-20", "art-21", "art-24", "art-34", "art-35", "disposicion-general-primera", "disposicion-transitoria-unica"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-6", "art-8", "art-9", "art-10", "art-12", "art-19", "art-22", "art-23", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "disposicion-general-segunda"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-4:001", "art-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-5:001", "art-5", .umbral, "administracion", .anios, none, (some ⟨.lt, 6, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-7:001", "art-7", .umbral, "general", .anios, none, (some ⟨.lt, 6, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-11:001", "art-11", .umbral, "general", .anios, none, (some ⟨.lt, 6, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-11:002", "art-11", .umbral, "general", .anios, none, (some ⟨.lt, 6, 1⟩), false, false, "antes de"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-13:001", "art-13", .umbral, "general", .anios, none, (some ⟨.lt, 6, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-13:002", "art-13", .umbral, "general", .anios, none, (some ⟨.lt, 6, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-14:001", "art-14", .umbral, "general", .anios, none, (some ⟨.lt, 6, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-14:002", "art-14", .umbral, "general", .anios, none, (some ⟨.lt, 6, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-14:003", "art-14", .umbral, "general", .anios, none, (some ⟨.lt, 6, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-14:004", "art-14", .umbral, "general", .anios, none, (some ⟨.lt, 6, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-14:005", "art-14", .umbral, "general", .anios, none, (some ⟨.lt, 6, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-14:006", "art-14", .umbral, "general", .anios, none, (some ⟨.lt, 6, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-14:007", "art-14", .umbral, "general", .anios, none, (some ⟨.lt, 6, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-15:001", "art-15", .plazo, "administracion", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-15:002", "art-15", .umbral, "administracion", .anios, none, (some ⟨.lt, 6, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-15:003", "art-15", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-16:001", "art-16", .umbral, "general", .anios, none, (some ⟨.lt, 6, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-17:001", "art-17", .umbral, "persona_juridica", .anios, none, (some ⟨.lt, 6, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-17:002", "art-17", .umbral, "general", .anios, none, (some ⟨.le, 6, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-17:003", "art-17", .umbral, "general", .anios, none, (some ⟨.lt, 6, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-18:001", "art-18", .umbral, "general", .anios, none, (some ⟨.lt, 6, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-18:002", "art-18", .umbral, "general", .anios, none, (some ⟨.lt, 6, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-20:001", "art-20", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-21:001", "art-21", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-24:001", "art-24", .umbral, "general", .anios, none, (some ⟨.lt, 6, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-34:001", "art-34", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:art-35:001", "art-35", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:disposicion-general-primera:001", "disposicion-general-primera", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "general", .meses, none, (some ⟨.le, 12, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_para_el_fortalecimiento_y_desarrollo_de_la_produccion_comerc : ModeloNorma :=
  { slug := "ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 36
    totalUnidadesVigentes := 36
    articulosEjecutables := ["art-6", "art-8", "art-9", "art-10", "art-12", "art-13", "art-14", "art-18", "art-20", "art-22", "art-23", "art-24", "art-26", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-7", "art-11", "art-15", "art-17", "art-19", "art-21", "art-25"]
    articulosEstructurales := ["art-16", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:art-8:001", "art-8", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:art-9:001", "art-9", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:art-10:001", "art-10", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:art-12:001", "art-12", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:art-13:001", "art-13", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:art-14:001", "art-14", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:art-18:001", "art-18", .sancion, "general", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 300, 1⟩), false, false, "rango"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:art-18:002", "art-18", .sancion, "general", .sbu, (some ⟨.ge, 400, 1⟩), (some ⟨.le, 600, 1⟩), false, false, "rango"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:art-18:003", "art-18", .sancion, "general", .sbu, (some ⟨.ge, 700, 1⟩), (some ⟨.le, 900, 1⟩), false, false, "rango"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:art-20:001", "art-20", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:art-22:001", "art-22", .plazo, "administracion", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:art-23:001", "art-23", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:art-24:001", "art-24", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:art-26:001", "art-26", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .meses, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "administracion", .dias, none, (some ⟨.le, 120, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_para_el_manejo_integrado_del_sistema_poza_honda_y_de_la_cuenc : ModeloNorma :=
  { slug := "ley-para-el-manejo-integrado-del-sistema-poza-honda-y-de-la-cuenc"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["art-4"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-5"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-para-el-manejo-integrado-del-sistema-poza-honda-y-de-la-cuenc:art-4:001", "art-4", .tasa, "general", .puntosBase, none, (some ⟨.le, 1000, 1⟩), false, true, "hasta"⟩
    ]
  }

def modelo_ley_para_estimular_y_controlar_la_produccion_y_comercializacion_d : ModeloNorma :=
  { slug := "ley-para-estimular-y-controlar-la-produccion-y-comercializacion-d"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 14
    totalUnidadesVigentes := 14
    articulosEjecutables := ["art-1", "art-4", "art-5", "art-7", "art-8", "art-9", "art-10", "art-12"]
    articulosL4 := ["art-2", "art-3", "art-6", "art-11", "art-13"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-para-estimular-y-controlar-la-produccion-y-comercializacion-d:art-1:001", "art-1", .plazo, "general", .dias, (some ⟨.eq, 7, 1⟩), (some ⟨.eq, 7, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-estimular-y-controlar-la-produccion-y-comercializacion-d:art-1:002", "art-1", .plazo, "general", .dias, (some ⟨.ge, 30, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-para-estimular-y-controlar-la-produccion-y-comercializacion-d:art-4:001", "art-4", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-estimular-y-controlar-la-produccion-y-comercializacion-d:art-4:002", "art-4", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-estimular-y-controlar-la-produccion-y-comercializacion-d:art-4:003", "art-4", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-estimular-y-controlar-la-produccion-y-comercializacion-d:art-4:004", "art-4", .plazo, "general", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-para-estimular-y-controlar-la-produccion-y-comercializacion-d:art-4:005", "art-4", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-estimular-y-controlar-la-produccion-y-comercializacion-d:art-4:006", "art-4", .plazo, "persona_natural", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-estimular-y-controlar-la-produccion-y-comercializacion-d:art-4:007", "art-4", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-estimular-y-controlar-la-produccion-y-comercializacion-d:art-5:001", "art-5", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-estimular-y-controlar-la-produccion-y-comercializacion-d:art-7:001", "art-7", .tasa, "general", .puntosBase, (some ⟨.eq, 50000, 1⟩), (some ⟨.eq, 50000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-estimular-y-controlar-la-produccion-y-comercializacion-d:art-8:001", "art-8", .sancion, "general", .otra, (some ⟨.eq, 150, 1⟩), (some ⟨.eq, 150, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-estimular-y-controlar-la-produccion-y-comercializacion-d:art-9:001", "art-9", .sancion, "general", .puntosBase, (some ⟨.eq, 30000, 1⟩), (some ⟨.eq, 30000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-estimular-y-controlar-la-produccion-y-comercializacion-d:art-10:001", "art-10", .plazo, "persona_natural", .horas, (some ⟨.ge, 48, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"ley-para-estimular-y-controlar-la-produccion-y-comercializacion-d:art-10:002", "art-10", .plazo, "general", .horas, none, (some ⟨.le, 72, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-para-estimular-y-controlar-la-produccion-y-comercializacion-d:art-10:003", "art-10", .sancion, "general", .otra, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-estimular-y-controlar-la-produccion-y-comercializacion-d:art-12:001", "art-12", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_para_formulacion_fabricacion_importacion_comercializacion : ModeloNorma :=
  { slug := "ley-para-formulacion-fabricacion-importacion-comercializacion"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 35
    totalUnidadesVigentes := 35
    articulosEjecutables := ["art-2", "art-5", "art-6", "art-9", "art-10", "art-11", "art-13", "art-14", "art-15", "art-16", "art-18", "art-19", "art-21", "art-26", "art-31", "art-33"]
    articulosL4 := ["art-1", "art-3", "art-4", "art-7", "art-8", "art-12", "art-17", "art-20", "art-22", "art-23", "art-24", "art-25", "art-27", "art-28", "art-29", "art-30", "art-32", "art-34"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-2:001", "art-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-5:001", "art-5", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-6:001", "art-6", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-9:001", "art-9", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-10:001", "art-10", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-11:001", "art-11", .plazo, "administracion", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-13:001", "art-13", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-14:001", "art-14", .plazo, "general", .dias, none, (some ⟨.le, 8, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-15:001", "art-15", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-16:001", "art-16", .plazo, "persona_natural", .anios, (some ⟨.ge, 3, 1⟩), none, false, true, "no menor"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-18:001", "art-18", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-19:001", "art-19", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-21:001", "art-21", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-26:001", "art-26", .plazo, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, true, "no menor"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-31:001", "art-31", .umbral, "general", .sbu, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-31:002", "art-31", .umbral, "general", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-31:003", "art-31", .umbral, "persona_natural", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-33:001", "art-33", .sancion, "general", .sbu, (some ⟨.ge, 1500, 1⟩), (some ⟨.le, 2000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-33:002", "art-33", .sancion, "general", .sbu, (some ⟨.ge, 1000, 1⟩), (some ⟨.le, 2000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-33:003", "art-33", .sancion, "general", .sbu, (some ⟨.ge, 1000, 1⟩), (some ⟨.le, 2000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-33:004", "art-33", .sancion, "general", .sbu, (some ⟨.ge, 1000, 1⟩), (some ⟨.le, 2000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-33:005", "art-33", .sancion, "general", .sbu, (some ⟨.ge, 1500, 1⟩), (some ⟨.le, 2000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-33:006", "art-33", .sancion, "general", .sbu, (some ⟨.ge, 1500, 1⟩), (some ⟨.le, 2000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-33:007", "art-33", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-para-formulacion-fabricacion-importacion-comercializacion:art-33:008", "art-33", .sancion, "general", .sbu, (some ⟨.ge, 1500, 1⟩), (some ⟨.le, 2000, 1⟩), false, false, "rango"⟩
    ]
  }

def modelo_ley_para_la_concesion_de_la_loteria_del_futbol : ModeloNorma :=
  { slug := "ley-para-la-concesion-de-la-loteria-del-futbol"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 26
    totalUnidadesVigentes := 26
    articulosEjecutables := ["art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-sexta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-18"]
    articulosEstructurales := ["art-19", "disposicion-transitoria-quinta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:art-12:001", "art-12", .tasa, "general", .puntosBase, (some ⟨.ge, 1500, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:art-12:002", "art-12", .tasa, "general", .puntosBase, (some ⟨.ge, 3500, 1⟩), none, false, false, "no menos de"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:art-13:001", "art-13", .plazo, "general", .horas, none, (some ⟨.le, 72, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:art-14:001", "art-14", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:art-14:002", "art-14", .tasa, "persona_natural", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:art-14:003", "art-14", .tasa, "persona_natural", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:art-15:001", "art-15", .plazo, "persona_natural", .dias, none, (some ⟨.le, 8, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:art-16:001", "art-16", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:art-16:002", "art-16", .tasa, "general", .puntosBase, (some ⟨.eq, 5500, 1⟩), (some ⟨.eq, 5500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:art-16:003", "art-16", .tasa, "general", .puntosBase, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:art-16:004", "art-16", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:art-17:001", "art-17", .tasa, "general", .puntosBase, (some ⟨.eq, 5300, 1⟩), (some ⟨.eq, 5300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:art-17:002", "art-17", .tasa, "general", .puntosBase, (some ⟨.eq, 1400, 1⟩), (some ⟨.eq, 1400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:art-17:003", "art-17", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:art-17:004", "art-17", .tasa, "general", .puntosBase, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:art-17:005", "art-17", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:art-17:006", "art-17", .tasa, "general", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:art-17:007", "art-17", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:art-17:008", "art-17", .tasa, "general", .puntosBase, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:art-17:009", "art-17", .tasa, "general", .puntosBase, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "administracion", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:disposicion-transitoria-cuarta:002", "disposicion-transitoria-cuarta", .umbral, "administracion", .otra, none, (some ⟨.le, 400, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:disposicion-transitoria-cuarta:003", "disposicion-transitoria-cuarta", .plazo, "general", .anios, (some ⟨.gt, 2, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-para-la-concesion-de-la-loteria-del-futbol:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .tasa, "general", .puntosBase, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_para_la_constitucion_de_gravamenes_y_derechos_tendientes_a_ob : ModeloNorma :=
  { slug := "ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 19
    totalUnidadesVigentes := 19
    articulosEjecutables := ["art-8", "art-13", "art-14"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-9", "art-10", "art-11", "art-12", "art-15", "art-16", "art-17", "art-18"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob:art-8:001", "art-8", .sancion, "persona_natural", .otra, (some ⟨.ge, 1000, 1⟩), (some ⟨.le, 20000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob:art-13:001", "art-13", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob:art-13:002", "art-13", .plazo, "general", .diasHabiles, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob:art-14:001", "art-14", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelo_ley_para_la_prevencion_y_asistencia_integral_del_vihsida : ModeloNorma :=
  { slug := "ley-para-la-prevencion-y-asistencia-integral-del-vihsida"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 15
    totalUnidadesVigentes := 15
    articulosEjecutables := ["art-3", "art-5", "art-6", "art-8", "art-9", "art-14"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-7", "art-10", "art-11", "art-12", "art-13", "art-13-innum-1"]
    articulosEstructurales := []
    reglas := [
      ⟨"ley-para-la-prevencion-y-asistencia-integral-del-vihsida:art-3:001", "art-3", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-prevencion-y-asistencia-integral-del-vihsida:art-5:001", "art-5", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-prevencion-y-asistencia-integral-del-vihsida:art-6:001", "art-6", .plazo, "administracion", .dias, none, (some ⟨.le, 15, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-para-la-prevencion-y-asistencia-integral-del-vihsida:art-8:001", "art-8", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-prevencion-y-asistencia-integral-del-vihsida:art-9:001", "art-9", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-prevencion-y-asistencia-integral-del-vihsida:art-14:001", "art-14", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_para_prevenir_y_reducir_la_perdida_y_el_desperdicio_de_alimen : ModeloNorma :=
  { slug := "ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 37
    totalUnidadesVigentes := 37
    articulosEjecutables := ["art-12", "art-13", "art-14", "art-17", "art-20", "art-22", "art-24", "art-25", "art-26", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-15", "art-16", "art-18", "art-19", "art-21", "art-23", "art-27", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"]
    articulosEstructurales := ["art-4", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen:art-12:001", "art-12", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen:art-13:001", "art-13", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen:art-14:001", "art-14", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen:art-17:001", "art-17", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen:art-20:001", "art-20", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen:art-22:001", "art-22", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen:art-24:001", "art-24", .sancion, "trabajador", .sbu, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen:art-25:001", "art-25", .sancion, "trabajador", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen:art-26:001", "art-26", .sancion, "trabajador", .sbu, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_que_garantiza_el_abastecimiento_permanente_de_vacunas_e_insum : ModeloNorma :=
  { slug := "ley-que-garantiza-el-abastecimiento-permanente-de-vacunas-e-insum"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 4
    totalUnidadesVigentes := 4
    articulosEjecutables := ["art-2", "disposicion-transitoria-unica"]
    articulosL4 := ["art-1"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-que-garantiza-el-abastecimiento-permanente-de-vacunas-e-insum:art-2:001", "art-2", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-que-garantiza-el-abastecimiento-permanente-de-vacunas-e-insum:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .umbral, "juez", .centavosUsd, (some ⟨.ge, 650000000, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-que-garantiza-el-abastecimiento-permanente-de-vacunas-e-insum:disposicion-transitoria-unica:002", "disposicion-transitoria-unica", .umbral, "juez", .centavosUsd, (some ⟨.eq, 650000000, 1⟩), (some ⟨.eq, 650000000, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelosShard06 : List ModeloNorma := [
  modelo_ley_organica_para_prevenir_y_erradicar_la_malnutricion_en_el_ecuador,
  modelo_ley_para_el_fortalecimiento_y_desarrollo_de_la_produccion_comerc,
  modelo_ley_para_el_manejo_integrado_del_sistema_poza_honda_y_de_la_cuenc,
  modelo_ley_para_estimular_y_controlar_la_produccion_y_comercializacion_d,
  modelo_ley_para_formulacion_fabricacion_importacion_comercializacion,
  modelo_ley_para_la_concesion_de_la_loteria_del_futbol,
  modelo_ley_para_la_constitucion_de_gravamenes_y_derechos_tendientes_a_ob,
  modelo_ley_para_la_prevencion_y_asistencia_integral_del_vihsida,
  modelo_ley_para_prevenir_y_reducir_la_perdida_y_el_desperdicio_de_alimen,
  modelo_ley_que_garantiza_el_abastecimiento_permanente_de_vacunas_e_insum
]

noncomputable def shard06FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_organica_para_prevenir_y_erradicar_la_malnutricion_en_el_ecuador LeyesEc.Corpus.«ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador» &&
  modeloFielAlCorpus modelo_ley_para_el_fortalecimiento_y_desarrollo_de_la_produccion_comerc LeyesEc.Corpus.«ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc» &&
  modeloFielAlCorpus modelo_ley_para_el_manejo_integrado_del_sistema_poza_honda_y_de_la_cuenc LeyesEc.Corpus.«ley-para-el-manejo-integrado-del-sistema-poza-honda-y-de-la-cuenc» &&
  modeloFielAlCorpus modelo_ley_para_estimular_y_controlar_la_produccion_y_comercializacion_d LeyesEc.Corpus.«ley-para-estimular-y-controlar-la-produccion-y-comercializacion-d» &&
  modeloFielAlCorpus modelo_ley_para_formulacion_fabricacion_importacion_comercializacion LeyesEc.Corpus.«ley-para-formulacion-fabricacion-importacion-comercializacion» &&
  modeloFielAlCorpus modelo_ley_para_la_concesion_de_la_loteria_del_futbol LeyesEc.Corpus.«ley-para-la-concesion-de-la-loteria-del-futbol» &&
  modeloFielAlCorpus modelo_ley_para_la_constitucion_de_gravamenes_y_derechos_tendientes_a_ob LeyesEc.Corpus.«ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob» &&
  modeloFielAlCorpus modelo_ley_para_la_prevencion_y_asistencia_integral_del_vihsida LeyesEc.Corpus.«ley-para-la-prevencion-y-asistencia-integral-del-vihsida» &&
  modeloFielAlCorpus modelo_ley_para_prevenir_y_reducir_la_perdida_y_el_desperdicio_de_alimen LeyesEc.Corpus.«ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen» &&
  modeloFielAlCorpus modelo_ley_que_garantiza_el_abastecimiento_permanente_de_vacunas_e_insum LeyesEc.Corpus.«ley-que-garantiza-el-abastecimiento-permanente-de-vacunas-e-insum»

theorem shard06_fiel_al_corpus :
    shard06FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A6.Normas06
