-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C19
import LeyesEc.Corpus.C20
import LeyesEc.Corpus.C21

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A5.Normas07

open LeyesEc.Ejecutable

def modelo_ley_organica_integral_para_prevenir_y_erradicar_la_violencia_contra_las_mujeres : ModeloNorma :=
  { slug := "ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 99
    totalUnidadesVigentes := 99
    articulosEjecutables := ["art-8", "art-9", "art-15", "art-18", "art-26", "art-34", "art-39", "art-41", "art-42", "art-43", "art-44", "art-47", "art-53", "art-55", "art-56", "art-57", "art-63", "disposicion-general-primera", "disposicion-general-tercera", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-decima"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-10", "art-11", "art-12", "art-13", "art-14", "art-16", "art-17", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-27", "art-28", "art-29", "art-31", "art-32", "art-33", "art-35", "art-37", "art-38", "art-39-1", "art-40", "art-45", "art-46", "art-48", "art-49", "art-50", "art-51", "art-52", "art-54", "art-58", "art-59", "art-60", "art-61", "art-62", "art-64", "art-65", "art-66", "disposicion-general-segunda", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-octava"]
    articulosEstructurales := ["art-30", "art-36", "disposicion-transitoria-sexta", "disposicion-transitoria-novena", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-reformatoria-octava", "disposicion-reformatoria-novena", "disposicion-reformatoria-decima", "disposicion-reformatoria-decima-primera", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:art-8:001", "art-8", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:art-9:001", "art-9", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:art-15:001", "art-15", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:art-18:001", "art-18", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:art-26:001", "art-26", .plazo, "general", .horas, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:art-34:001", "art-34", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:art-39:001", "art-39", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:art-41:001", "art-41", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:art-42:001", "art-42", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:art-43:001", "art-43", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:art-44:001", "art-44", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:art-47:001", "art-47", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:art-53:001", "art-53", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:art-55:001", "art-55", .plazo, "general", .horas, none, (some ⟨.le, 24, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:art-56:001", "art-56", .plazo, "general", .dias, none, (some ⟨.le, 3, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:art-57:001", "art-57", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:art-63:001", "art-63", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:disposicion-general-primera:001", "disposicion-general-primera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .meses, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .meses, none, (some ⟨.le, 12, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "administracion", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "administracion", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "no mayor de"⟩
    ]
  }

def modelo_ley_organica_para_la_accion_voluntaria : ModeloNorma :=
  { slug := "ley-organica-para-la-accion-voluntaria"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 37
    totalUnidadesVigentes := 37
    articulosEjecutables := ["art-2", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-15", "art-17", "art-19", "art-20", "art-28", "disposicion-transitoria-unica"]
    articulosL4 := ["art-1", "art-3", "art-14", "art-16", "art-18", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-septima"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-la-accion-voluntaria:art-2:001", "art-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-accion-voluntaria:art-4:001", "art-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-accion-voluntaria:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-accion-voluntaria:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-accion-voluntaria:art-7:001", "art-7", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-accion-voluntaria:art-8:001", "art-8", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-accion-voluntaria:art-9:001", "art-9", .plazo, "general", .anios, (some ⟨.ge, 16, 1⟩), none, false, false, "desde"⟩,
      ⟨"ley-organica-para-la-accion-voluntaria:art-9:002", "art-9", .umbral, "general", .anios, none, (some ⟨.lt, 16, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-la-accion-voluntaria:art-10:001", "art-10", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-accion-voluntaria:art-11:001", "art-11", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-accion-voluntaria:art-12:001", "art-12", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-accion-voluntaria:art-13:001", "art-13", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-accion-voluntaria:art-15:001", "art-15", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-accion-voluntaria:art-17:001", "art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-accion-voluntaria:art-19:001", "art-19", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-accion-voluntaria:art-20:001", "art-20", .plazo, "empleador", .diasHabiles, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-accion-voluntaria:art-20:002", "art-20", .plazo, "empleador", .horas, (some ⟨.ge, 48, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"ley-organica-para-la-accion-voluntaria:art-20:003", "art-20", .plazo, "empleador", .horas, (some ⟨.ge, 24, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-para-la-accion-voluntaria:art-28:001", "art-28", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-accion-voluntaria:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "general", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_para_la_aplicacion_de_la_consulta_popular_efectuada : ModeloNorma :=
  { slug := "ley-organica-para-la-aplicacion-de-la-consulta-popular-efectuada"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 24
    totalUnidadesVigentes := 24
    articulosEjecutables := ["art-4", "art-6", "art-8", "art-9", "art-10", "disposicion-transitoria-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-5", "art-7", "disposicion-general-unica"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-la-aplicacion-de-la-consulta-popular-efectuada:art-4:001", "art-4", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-aplicacion-de-la-consulta-popular-efectuada:art-6:001", "art-6", .plazo, "administracion", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-aplicacion-de-la-consulta-popular-efectuada:art-8:001", "art-8", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-aplicacion-de-la-consulta-popular-efectuada:art-9:001", "art-9", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-aplicacion-de-la-consulta-popular-efectuada:art-9:002", "art-9", .plazo, "general", .diasHabiles, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-aplicacion-de-la-consulta-popular-efectuada:art-9:003", "art-9", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-aplicacion-de-la-consulta-popular-efectuada:art-9:004", "art-9", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-aplicacion-de-la-consulta-popular-efectuada:art-9:005", "art-9", .plazo, "juez", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-aplicacion-de-la-consulta-popular-efectuada:art-9:006", "art-9", .plazo, "juez", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-aplicacion-de-la-consulta-popular-efectuada:art-10:001", "art-10", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-aplicacion-de-la-consulta-popular-efectuada:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_para_la_planificacion_y_desarrollo_integral_de_la_circunscripcion_territorial_especial_amazonica : ModeloNorma :=
  { slug := "ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 120
    totalUnidadesVigentes := 120
    articulosEjecutables := ["art-3", "art-4", "art-7", "art-10", "art-12", "art-16", "art-17", "art-18", "art-19", "art-20", "art-23", "art-26", "art-27", "art-33-3", "art-34", "art-35", "art-37", "art-41-1", "art-41-2", "art-41-3", "art-43", "art-45", "art-46", "art-48", "art-49", "art-50", "art-53", "art-57", "art-57-2", "art-59", "art-60", "art-60-1", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "disposicion-general-primera", "disposicion-general-tercera", "disposicion-general-quinta", "disposicion-general-octava", "disposicion-general-decima", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-septima", "disposicion-transitoria-decima-octava", "disposicion-transitoria-decima-novena"]
    articulosL4 := ["art-1", "art-2", "art-5", "art-6", "art-8", "art-9", "art-11", "art-13", "art-14", "art-21", "art-22", "art-24", "art-25", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-33-1", "art-33-2", "art-38", "art-39", "art-40", "art-41", "art-42", "art-44", "art-47", "art-51", "art-52", "art-54", "art-55", "art-56", "art-57-1", "art-57-3", "art-58", "art-65-1", "disposicion-general-cuarta", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-novena", "disposicion-general-novena-innum-1"]
    articulosEstructurales := ["art-15", "art-36", "disposicion-general-segunda", "disposicion-transitoria-vigesima", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-reformatoria-octava", "disposicion-derogatoria-primera", "disposicion-final-primera"]
    reglas := [
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-3:001", "art-3", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-4:001", "art-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-7:001", "art-7", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-10:001", "art-10", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-12:001", "art-12", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-16:001", "art-16", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-16:002", "art-16", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-17:001", "art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-18:001", "art-18", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-19:001", "art-19", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-20:001", "art-20", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-23:001", "art-23", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-26:001", "art-26", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-27:001", "art-27", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-33-3:001", "art-33-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-34:001", "art-34", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-35:001", "art-35", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-37:001", "art-37", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:001", "art-41-1", .tasa, "general", .puntosBase, (some ⟨.ge, 8000, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:002", "art-41-1", .tasa, "general", .puntosBase, (some ⟨.eq, 8000, 1⟩), (some ⟨.eq, 8000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:003", "art-41-1", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:004", "art-41-1", .tasa, "empleador", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:005", "art-41-1", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:006", "art-41-1", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:007", "art-41-1", .umbral, "general", .centavosUsd, (some ⟨.ge, 0, 1⟩), (some ⟨.le, 20000000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:008", "art-41-1", .sancion, "general", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:009", "art-41-1", .umbral, "general", .centavosUsd, (some ⟨.ge, 20000100, 1⟩), (some ⟨.le, 40000000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:010", "art-41-1", .sancion, "general", .sbu, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:011", "art-41-1", .umbral, "general", .centavosUsd, (some ⟨.ge, 40000100, 1⟩), none, false, false, "en adelante"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:012", "art-41-1", .sancion, "general", .sbu, (some ⟨.eq, 600, 1⟩), (some ⟨.eq, 600, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:013", "art-41-1", .umbral, "general", .centavosUsd, (some ⟨.ge, 0, 1⟩), (some ⟨.le, 20000000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:014", "art-41-1", .sancion, "general", .sbu, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:015", "art-41-1", .umbral, "general", .centavosUsd, (some ⟨.ge, 20000100, 1⟩), (some ⟨.le, 40000000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:016", "art-41-1", .sancion, "general", .sbu, (some ⟨.eq, 400, 1⟩), (some ⟨.eq, 400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:017", "art-41-1", .umbral, "general", .centavosUsd, (some ⟨.ge, 40000100, 1⟩), (some ⟨.le, 60000000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:018", "art-41-1", .sancion, "general", .sbu, (some ⟨.eq, 800, 1⟩), (some ⟨.eq, 800, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:019", "art-41-1", .umbral, "general", .centavosUsd, (some ⟨.ge, 60000100, 1⟩), (some ⟨.le, 80000000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:020", "art-41-1", .sancion, "general", .sbu, (some ⟨.eq, 1600, 1⟩), (some ⟨.eq, 1600, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:021", "art-41-1", .umbral, "general", .centavosUsd, (some ⟨.ge, 80000100, 1⟩), (some ⟨.le, 100000000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:022", "art-41-1", .sancion, "general", .sbu, (some ⟨.eq, 3200, 1⟩), (some ⟨.eq, 3200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:023", "art-41-1", .umbral, "general", .centavosUsd, (some ⟨.ge, 100000100, 1⟩), (some ⟨.le, 1000000000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:024", "art-41-1", .umbral, "general", .sbu, (some ⟨.eq, 6400, 1⟩), (some ⟨.eq, 6400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:025", "art-41-1", .umbral, "general", .centavosUsd, (some ⟨.ge, 1000000100, 1⟩), (some ⟨.le, 10000000000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:026", "art-41-1", .umbral, "general", .sbu, (some ⟨.eq, 12800, 1⟩), (some ⟨.eq, 12800, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:027", "art-41-1", .umbral, "general", .centavosUsd, (some ⟨.ge, 10000000100, 1⟩), none, false, false, "en adelante"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-1:028", "art-41-1", .umbral, "general", .sbu, (some ⟨.eq, 25600, 1⟩), (some ⟨.eq, 25600, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-2:001", "art-41-2", .tasa, "trabajador", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:001", "art-41-3", .tasa, "general", .puntosBase, (some ⟨.ge, 8000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:002", "art-41-3", .umbral, "general", .centavosUsd, (some ⟨.ge, 0, 1⟩), (some ⟨.le, 20000000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:003", "art-41-3", .sancion, "general", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:004", "art-41-3", .umbral, "general", .centavosUsd, (some ⟨.ge, 20000100, 1⟩), (some ⟨.le, 40000000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:005", "art-41-3", .sancion, "general", .sbu, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:006", "art-41-3", .umbral, "general", .centavosUsd, (some ⟨.ge, 40000100, 1⟩), none, false, false, "en adelante"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:007", "art-41-3", .umbral, "general", .centavosUsd, (some ⟨.eq, 600, 1⟩), (some ⟨.eq, 600, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:008", "art-41-3", .umbral, "general", .centavosUsd, (some ⟨.ge, 0, 1⟩), (some ⟨.le, 20000000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:009", "art-41-3", .sancion, "general", .sbu, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:010", "art-41-3", .umbral, "general", .centavosUsd, (some ⟨.ge, 20000100, 1⟩), (some ⟨.le, 40000000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:011", "art-41-3", .sancion, "general", .sbu, (some ⟨.eq, 400, 1⟩), (some ⟨.eq, 400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:012", "art-41-3", .umbral, "general", .centavosUsd, (some ⟨.ge, 40000100, 1⟩), (some ⟨.le, 60000000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:013", "art-41-3", .sancion, "general", .sbu, (some ⟨.eq, 800, 1⟩), (some ⟨.eq, 800, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:014", "art-41-3", .umbral, "general", .centavosUsd, (some ⟨.ge, 60000100, 1⟩), (some ⟨.le, 80000000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:015", "art-41-3", .sancion, "general", .sbu, (some ⟨.eq, 1600, 1⟩), (some ⟨.eq, 1600, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:016", "art-41-3", .umbral, "general", .centavosUsd, (some ⟨.ge, 80000100, 1⟩), (some ⟨.le, 100000000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:017", "art-41-3", .sancion, "general", .sbu, (some ⟨.eq, 3200, 1⟩), (some ⟨.eq, 3200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:018", "art-41-3", .umbral, "general", .centavosUsd, (some ⟨.ge, 100000100, 1⟩), (some ⟨.le, 1000000000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:019", "art-41-3", .umbral, "general", .sbu, (some ⟨.eq, 6400, 1⟩), (some ⟨.eq, 6400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:020", "art-41-3", .umbral, "general", .centavosUsd, (some ⟨.ge, 1000000100, 1⟩), (some ⟨.le, 10000000000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:021", "art-41-3", .umbral, "general", .sbu, (some ⟨.eq, 12800, 1⟩), (some ⟨.eq, 12800, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:022", "art-41-3", .umbral, "general", .centavosUsd, (some ⟨.ge, 10000000100, 1⟩), none, false, false, "en adelante"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:023", "art-41-3", .umbral, "general", .sbu, (some ⟨.eq, 25600, 1⟩), (some ⟨.eq, 25600, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-43:001", "art-43", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-45:001", "art-45", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-46:001", "art-46", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-48:001", "art-48", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-49:001", "art-49", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-50:001", "art-50", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-53:001", "art-53", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-57:001", "art-57", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-57-2:001", "art-57-2", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-59:001", "art-59", .tasa, "general", .puntosBase, (some ⟨.eq, 400, 1⟩), (some ⟨.eq, 400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-59:002", "art-59", .umbral, "general", .centavosUsd, none, (some ⟨.lt, 200, 1⟩), false, false, "inferior"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-60:001", "art-60", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-60:002", "art-60", .tasa, "general", .puntosBase, (some ⟨.eq, 2600, 1⟩), (some ⟨.eq, 2600, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-60:003", "art-60", .tasa, "general", .puntosBase, (some ⟨.eq, 5500, 1⟩), (some ⟨.eq, 5500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-60:004", "art-60", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-60:005", "art-60", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-60:006", "art-60", .tasa, "general", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-60:007", "art-60", .plazo, "juez", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-60:008", "art-60", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-60:009", "art-60", .plazo, "juez", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-60:010", "art-60", .tasa, "juez", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-60:011", "art-60", .tasa, "general", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-60-1:001", "art-60-1", .tasa, "general", .puntosBase, (some ⟨.ge, 500, 1⟩), none, false, true, "no menor"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-61:001", "art-61", .tasa, "general", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-61:002", "art-61", .tasa, "general", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-62:001", "art-62", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-62:002", "art-62", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-62:003", "art-62", .tasa, "general", .puntosBase, none, (some ⟨.le, 5000, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-62:004", "art-62", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-63:001", "art-63", .tasa, "general", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-63:002", "art-63", .tasa, "general", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-63:003", "art-63", .tasa, "general", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-63:004", "art-63", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-63:005", "art-63", .tasa, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-63:006", "art-63", .tasa, "general", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-63:007", "art-63", .tasa, "general", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-63:008", "art-63", .tasa, "general", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-63:009", "art-63", .tasa, "general", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-64:001", "art-64", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-65:001", "art-65", .tasa, "general", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-65:002", "art-65", .tasa, "general", .puntosBase, (some ⟨.eq, 4500, 1⟩), (some ⟨.eq, 4500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-65:003", "art-65", .tasa, "general", .puntosBase, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-65:004", "art-65", .tasa, "general", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-65:005", "art-65", .tasa, "general", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-65:006", "art-65", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-65:007", "art-65", .tasa, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-65:008", "art-65", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-65:009", "art-65", .tasa, "general", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-65:010", "art-65", .tasa, "general", .puntosBase, (some ⟨.ge, 500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-65:011", "art-65", .tasa, "general", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-65:012", "art-65", .tasa, "general", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-66:001", "art-66", .tasa, "general", .porMil, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-67:001", "art-67", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-68:001", "art-68", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-general-primera:001", "disposicion-general-primera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-general-tercera:001", "disposicion-general-tercera", .plazo, "administracion", .anios, (some ⟨.ge, 6, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-general-quinta:001", "disposicion-general-quinta", .tasa, "general", .puntosBase, (some ⟨.ge, 8000, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-general-octava:001", "disposicion-general-octava", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-general-decima:001", "disposicion-general-decima", .plazo, "administracion", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-tercera:002", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "administracion", .dias, (some ⟨.eq, 45, 1⟩), (some ⟨.eq, 45, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "general", .meses, none, (some ⟨.le, 18, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-decima:002", "disposicion-transitoria-decima", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-decima:003", "disposicion-transitoria-decima", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-decima-primera:001", "disposicion-transitoria-decima-primera", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-decima-segunda:001", "disposicion-transitoria-decima-segunda", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-decima-tercera:001", "disposicion-transitoria-decima-tercera", .plazo, "trabajador", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-decima-cuarta:001", "disposicion-transitoria-decima-cuarta", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-decima-cuarta:002", "disposicion-transitoria-decima-cuarta", .tasa, "administracion", .porMil, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-decima-quinta:001", "disposicion-transitoria-decima-quinta", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-decima-sexta:001", "disposicion-transitoria-decima-sexta", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-decima-septima:001", "disposicion-transitoria-decima-septima", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-decima-octava:001", "disposicion-transitoria-decima-octava", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-decima-novena:001", "disposicion-transitoria-decima-novena", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:disposicion-transitoria-decima-novena:002", "disposicion-transitoria-decima-novena", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "no mayor de"⟩
    ]
  }

def modelo_ley_organica_que_regula_la_interrupcion_voluntaria_del_embarazo_p : ModeloNorma :=
  { slug := "ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 77
    totalUnidadesVigentes := 77
    articulosEjecutables := ["art-5", "art-8", "art-11", "art-13", "art-16", "art-18", "art-19", "art-21", "art-22", "art-24", "art-25", "art-27", "art-29", "art-31", "art-32", "art-33", "art-34", "art-36", "art-39", "art-40", "art-41", "art-44", "art-45", "art-46", "art-48", "art-49", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "disposicion-general-primera", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-6", "art-9", "art-10", "art-12", "art-14", "art-15", "art-17", "art-20", "art-23", "art-26", "art-30", "art-35", "art-37", "art-38", "art-42", "art-43", "art-47", "art-50", "art-51", "art-52", "art-53", "art-54", "disposicion-general-segunda"]
    articulosEstructurales := ["art-7", "art-28", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-reformatoria-octava", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-5:001", "art-5", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-8:001", "art-8", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-11:001", "art-11", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-13:001", "art-13", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-16:001", "art-16", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-18:001", "art-18", .plazo, "general", .otra, none, (some ⟨.le, 12, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-19:001", "art-19", .obligacion, "general", .otra, none, none, false, false, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-21:001", "art-21", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-22:001", "art-22", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-24:001", "art-24", .plazo, "juez", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-25:001", "art-25", .prohibicion, "general", .otra, none, none, false, false, "prohibicion_expresa"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-27:001", "art-27", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-29:001", "art-29", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-31:001", "art-31", .plazo, "general", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-32:001", "art-32", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-33:001", "art-33", .obligacion, "beneficiario", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-34:001", "art-34", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-36:001", "art-36", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-39:001", "art-39", .plazo, "general", .horas, none, (some ⟨.le, 120, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-40:001", "art-40", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-41:001", "art-41", .plazo, "general", .dias, none, (some ⟨.le, 4, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-41:002", "art-41", .plazo, "general", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-44:001", "art-44", .obligacion, "general", .otra, none, none, false, false, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-45:001", "art-45", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-46:001", "art-46", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-48:001", "art-48", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-49:001", "art-49", .plazo, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-55:001", "art-55", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-56:001", "art-56", .sancion, "trabajador", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-57:001", "art-57", .sancion, "trabajador", .sbu, none, (some ⟨.le, 400, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-58:001", "art-58", .sancion, "trabajador", .sbu, none, (some ⟨.le, 1000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-59:001", "art-59", .sancion, "trabajador", .sbu, none, (some ⟨.le, 1000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-60:001", "art-60", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:disposicion-general-primera:001", "disposicion-general-primera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:disposicion-transitoria-quinta:002", "disposicion-transitoria-quinta", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "juez", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_para_la_creacion_del_canton_borbon_en_la_provincia_de_esmeraldas : ModeloNorma :=
  { slug := "ley-para-la-creacion-del-canton-borbon-en-la-provincia-de-esmeraldas"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 21
    totalUnidadesVigentes := 21
    articulosEjecutables := ["disposicion-transitoria-primera", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "disposicion-general-unica"]
    articulosEstructurales := ["disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-transitoria-segunda", "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-para-la-creacion-del-canton-borbon-en-la-provincia-de-esmeraldas:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "cne", .dias, none, (some ⟨.le, 45, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-para-la-creacion-del-canton-borbon-en-la-provincia-de-esmeraldas:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-para-la-creacion-del-canton-borbon-en-la-provincia-de-esmeraldas:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 60, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-para-la-creacion-del-canton-borbon-en-la-provincia-de-esmeraldas:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "administracion", .dias, none, (some ⟨.le, 45, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-para-la-creacion-del-canton-borbon-en-la-provincia-de-esmeraldas:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-para-la-creacion-del-canton-borbon-en-la-provincia-de-esmeraldas:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "administracion", .anios, none, (some ⟨.le, 2, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-para-la-creacion-del-canton-borbon-en-la-provincia-de-esmeraldas:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "general", .diasHabiles, none, (some ⟨.le, 45, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-para-la-creacion-del-canton-borbon-en-la-provincia-de-esmeraldas:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "limitado a"⟩
    ]
  }

def modelo_ley_para_la_creacion_del_canton_sevilla_don_bosco_en_la_provincia : ModeloNorma :=
  { slug := "ley-para-la-creacion-del-canton-sevilla-don-bosco-en-la-provincia"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 17
    totalUnidadesVigentes := 17
    articulosEjecutables := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-sexta", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-para-la-creacion-del-canton-sevilla-don-bosco-en-la-provincia:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "cne", .dias, (some ⟨.eq, 45, 1⟩), (some ⟨.eq, 45, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-creacion-del-canton-sevilla-don-bosco-en-la-provincia:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "cne", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-para-la-creacion-del-canton-sevilla-don-bosco-en-la-provincia:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "trabajador", .dias, none, (some ⟨.le, 45, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-para-la-creacion-del-canton-sevilla-don-bosco-en-la-provincia:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 45, 1⟩), (some ⟨.eq, 45, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-creacion-del-canton-sevilla-don-bosco-en-la-provincia:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "administracion", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_para_la_fijacion_de_limites_territoriales_internos : ModeloNorma :=
  { slug := "ley-para-la-fijacion-de-limites-territoriales-internos"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 44
    totalUnidadesVigentes := 44
    articulosEjecutables := ["art-3", "art-5", "art-15", "art-17", "art-20", "art-22", "art-23", "art-24", "art-26", "disposicion-general-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera"]
    articulosL4 := ["art-1", "art-4", "art-6", "art-7", "art-8", "art-9", "art-10", "art-12", "art-14", "art-18", "art-19", "art-21", "art-25", "art-27", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-cuarta"]
    articulosEstructurales := ["art-2", "art-11", "art-13", "art-16", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-para-la-fijacion-de-limites-territoriales-internos:art-3:001", "art-3", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-fijacion-de-limites-territoriales-internos:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-fijacion-de-limites-territoriales-internos:art-15:001", "art-15", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-para-la-fijacion-de-limites-territoriales-internos:art-17:001", "art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-fijacion-de-limites-territoriales-internos:art-20:001", "art-20", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-para-la-fijacion-de-limites-territoriales-internos:art-22:001", "art-22", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-fijacion-de-limites-territoriales-internos:art-23:001", "art-23", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-fijacion-de-limites-territoriales-internos:art-24:001", "art-24", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-fijacion-de-limites-territoriales-internos:art-26:001", "art-26", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-fijacion-de-limites-territoriales-internos:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-fijacion-de-limites-territoriales-internos:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-para-la-fijacion-de-limites-territoriales-internos:disposicion-transitoria-cuarta:002", "disposicion-transitoria-cuarta", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-para-la-fijacion-de-limites-territoriales-internos:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-para-la-fijacion-de-limites-territoriales-internos:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "persona_natural", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-para-la-fijacion-de-limites-territoriales-internos:disposicion-transitoria-decima-primera:001", "disposicion-transitoria-decima-primera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_para_la_reparacion_de_las_victimas_y_la_judicializacion_de_graves_violaciones_de_derechos_humanos_y_delitos_de_lesa_humanidad : ModeloNorma :=
  { slug := "ley-para-la-reparacion-de-las-victimas-y-la-judicializacion-de-graves-violaciones-de-derechos-humanos-y-delitos-de-lesa-humanidad"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 13
    totalUnidadesVigentes := 13
    articulosEjecutables := ["art-8", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-9", "art-10"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-para-la-reparacion-de-las-victimas-y-la-judicializacion-de-graves-violaciones-de-derechos-humanos-y-delitos-de-lesa-humanidad:art-8:001", "art-8", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-para-la-reparacion-de-las-victimas-y-la-judicializacion-de-graves-violaciones-de-derechos-humanos-y-delitos-de-lesa-humanidad:disposicion-general-primera:001", "disposicion-general-primera", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reparacion-de-las-victimas-y-la-judicializacion-de-graves-violaciones-de-derechos-humanos-y-delitos-de-lesa-humanidad:disposicion-general-segunda:001", "disposicion-general-segunda", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_que_fija_el_limite_territorial_entre_las_provincias_del_guaya : ModeloNorma :=
  { slug := "ley-que-fija-el-limite-territorial-entre-las-provincias-del-guaya"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := ["disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-2"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-reformatoria-unica", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-que-fija-el-limite-territorial-entre-las-provincias-del-guaya:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_que_fija_el_limite_territorial_entre_las_provincias_esmeralda : ModeloNorma :=
  { slug := "ley-que-fija-el-limite-territorial-entre-las-provincias-esmeralda"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := ["disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-2"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-que-fija-el-limite-territorial-entre-las-provincias-esmeralda:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_sobre_el_uso_y_proteccion_del_emblema_de_la_cruz_roja_y_de_la : ModeloNorma :=
  { slug := "ley-sobre-el-uso-y-proteccion-del-emblema-de-la-cruz-roja-y-de-la"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 14
    totalUnidadesVigentes := 14
    articulosEjecutables := ["art-3", "art-4", "art-8", "art-12"]
    articulosL4 := ["art-1", "art-2", "art-5", "art-6", "art-7", "art-9", "art-10", "art-11", "art-13"]
    articulosEstructurales := ["art-14"]
    reglas := [
      ⟨"ley-sobre-el-uso-y-proteccion-del-emblema-de-la-cruz-roja-y-de-la:art-3:001", "art-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-sobre-el-uso-y-proteccion-del-emblema-de-la-cruz-roja-y-de-la:art-4:001", "art-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-sobre-el-uso-y-proteccion-del-emblema-de-la-cruz-roja-y-de-la:art-8:001", "art-8", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-sobre-el-uso-y-proteccion-del-emblema-de-la-cruz-roja-y-de-la:art-12:001", "art-12", .plazo, "general", .diasHabiles, none, (some ⟨.le, 90, 1⟩), false, true, "no mayor de"⟩
    ]
  }

def modelo_ley_sobre_inmunidades_privilegios_y_franquicias_diplomaticas_co : ModeloNorma :=
  { slug := "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 103
    totalUnidadesVigentes := 103
    articulosEjecutables := ["art-16", "art-17", "art-20", "art-22", "art-23", "art-24", "art-25", "art-27", "art-28", "art-29", "art-30", "art-32", "art-34", "art-40", "art-55", "art-56", "art-57", "art-58", "art-59", "art-63", "art-65", "art-68", "art-69", "art-71", "art-72", "art-73", "art-74", "art-75", "art-79", "art-81", "art-87", "art-90", "art-93", "art-94", "art-95", "art-98"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-5", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-18", "art-19", "art-21", "art-26", "art-31", "art-33", "art-35", "art-36", "art-37", "art-38", "art-39", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53", "art-54", "art-60", "art-61", "art-62", "art-64", "art-66", "art-67", "art-76", "art-77", "art-78", "art-80", "art-82", "art-83", "art-84", "art-86", "art-88", "art-89", "art-91", "art-92", "art-96", "art-97", "art-99", "art-100", "art-101", "art-103"]
    articulosEstructurales := ["art-4", "art-6", "art-70", "art-85", "art-102"]
    reglas := [
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-16:001", "art-16", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-17:001", "art-17", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-20:001", "art-20", .umbral, "general", .centavosUsd, (some ⟨.eq, 600000, 1⟩), (some ⟨.eq, 600000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-20:002", "art-20", .umbral, "general", .centavosUsd, (some ⟨.eq, 530000, 1⟩), (some ⟨.eq, 530000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-20:003", "art-20", .umbral, "general", .centavosUsd, (some ⟨.eq, 460000, 1⟩), (some ⟨.eq, 460000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-20:004", "art-20", .umbral, "general", .centavosUsd, (some ⟨.eq, 400000, 1⟩), (some ⟨.eq, 400000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-20:005", "art-20", .umbral, "general", .centavosUsd, (some ⟨.eq, 340000, 1⟩), (some ⟨.eq, 340000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-20:006", "art-20", .umbral, "general", .centavosUsd, (some ⟨.eq, 280000, 1⟩), (some ⟨.eq, 280000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-20:007", "art-20", .umbral, "general", .centavosUsd, (some ⟨.eq, 240000, 1⟩), (some ⟨.eq, 240000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-20:008", "art-20", .umbral, "general", .centavosUsd, (some ⟨.eq, 120000, 1⟩), (some ⟨.eq, 120000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-22:001", "art-22", .umbral, "general", .centavosUsd, (some ⟨.eq, 580000, 1⟩), (some ⟨.eq, 580000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-22:002", "art-22", .umbral, "general", .centavosUsd, (some ⟨.eq, 520000, 1⟩), (some ⟨.eq, 520000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-22:003", "art-22", .umbral, "general", .centavosUsd, (some ⟨.eq, 460000, 1⟩), (some ⟨.eq, 460000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-22:004", "art-22", .umbral, "general", .centavosUsd, (some ⟨.eq, 400000, 1⟩), (some ⟨.eq, 400000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-22:005", "art-22", .umbral, "general", .centavosUsd, (some ⟨.eq, 340000, 1⟩), (some ⟨.eq, 340000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-22:006", "art-22", .umbral, "general", .centavosUsd, (some ⟨.eq, 280000, 1⟩), (some ⟨.eq, 280000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-23:001", "art-23", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-24:001", "art-24", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-24:002", "art-24", .umbral, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-25:001", "art-25", .umbral, "administracion", .anios, none, (some ⟨.lt, 1, 1⟩), false, false, "no cumplido"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-25:002", "art-25", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-27:001", "art-27", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-28:001", "art-28", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-29:001", "art-29", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-30:001", "art-30", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-32:001", "art-32", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-34:001", "art-34", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-40:001", "art-40", .prohibicion, "juez", .otra, none, none, false, false, "prohibicion_expresa"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-55:001", "art-55", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-56:001", "art-56", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-57:001", "art-57", .plazo, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-58:001", "art-58", .umbral, "general", .centavosUsd, (some ⟨.eq, 460000, 1⟩), (some ⟨.eq, 460000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-58:002", "art-58", .umbral, "general", .centavosUsd, (some ⟨.eq, 270000, 1⟩), (some ⟨.eq, 270000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-58:003", "art-58", .umbral, "general", .centavosUsd, (some ⟨.eq, 380000, 1⟩), (some ⟨.eq, 380000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-58:004", "art-58", .umbral, "general", .centavosUsd, (some ⟨.eq, 220000, 1⟩), (some ⟨.eq, 220000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-59:001", "art-59", .umbral, "general", .centavosUsd, (some ⟨.eq, 580000, 1⟩), (some ⟨.eq, 580000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-59:002", "art-59", .umbral, "general", .centavosUsd, (some ⟨.eq, 400000, 1⟩), (some ⟨.eq, 400000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-59:003", "art-59", .umbral, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-59:004", "art-59", .umbral, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-63:001", "art-63", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-65:001", "art-65", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-68:001", "art-68", .plazo, "administracion", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-69:001", "art-69", .plazo, "general", .anios, (some ⟨.gt, 3, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-71:001", "art-71", .plazo, "general", .anios, (some ⟨.gt, 1, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-71:002", "art-71", .plazo, "persona_natural", .anios, (some ⟨.ge, 4, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-71:003", "art-71", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-71:004", "art-71", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-71:005", "art-71", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-71:006", "art-71", .umbral, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-72:001", "art-72", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-72:002", "art-72", .umbral, "general", .centavosUsd, (some ⟨.eq, 340000, 1⟩), (some ⟨.eq, 340000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-72:003", "art-72", .umbral, "general", .centavosUsd, (some ⟨.eq, 250000, 1⟩), (some ⟨.eq, 250000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-73:001", "art-73", .plazo, "beneficiario", .anios, none, (some ⟨.lt, 2, 1⟩), false, false, "menos de"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-74:001", "art-74", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-75:001", "art-75", .plazo, "general", .meses, (some ⟨.ge, 6, 1⟩), none, false, true, "no menor"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-79:001", "art-79", .plazo, "general", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-81:001", "art-81", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-87:001", "art-87", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-90:001", "art-90", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-93:001", "art-93", .umbral, "general", .centavosUsd, (some ⟨.gt, 4000, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-94:001", "art-94", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-95:001", "art-95", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co:art-98:001", "art-98", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelosShard07 : List ModeloNorma := [
  modelo_ley_organica_integral_para_prevenir_y_erradicar_la_violencia_contra_las_mujeres,
  modelo_ley_organica_para_la_accion_voluntaria,
  modelo_ley_organica_para_la_aplicacion_de_la_consulta_popular_efectuada,
  modelo_ley_organica_para_la_planificacion_y_desarrollo_integral_de_la_circunscripcion_territorial_especial_amazonica,
  modelo_ley_organica_que_regula_la_interrupcion_voluntaria_del_embarazo_p,
  modelo_ley_para_la_creacion_del_canton_borbon_en_la_provincia_de_esmeraldas,
  modelo_ley_para_la_creacion_del_canton_sevilla_don_bosco_en_la_provincia,
  modelo_ley_para_la_fijacion_de_limites_territoriales_internos,
  modelo_ley_para_la_reparacion_de_las_victimas_y_la_judicializacion_de_graves_violaciones_de_derechos_humanos_y_delitos_de_lesa_humanidad,
  modelo_ley_que_fija_el_limite_territorial_entre_las_provincias_del_guaya,
  modelo_ley_que_fija_el_limite_territorial_entre_las_provincias_esmeralda,
  modelo_ley_sobre_el_uso_y_proteccion_del_emblema_de_la_cruz_roja_y_de_la,
  modelo_ley_sobre_inmunidades_privilegios_y_franquicias_diplomaticas_co
]

noncomputable def shard07FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_organica_integral_para_prevenir_y_erradicar_la_violencia_contra_las_mujeres LeyesEc.Corpus.«ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres» &&
  modeloFielAlCorpus modelo_ley_organica_para_la_accion_voluntaria LeyesEc.Corpus.«ley-organica-para-la-accion-voluntaria» &&
  modeloFielAlCorpus modelo_ley_organica_para_la_aplicacion_de_la_consulta_popular_efectuada LeyesEc.Corpus.«ley-organica-para-la-aplicacion-de-la-consulta-popular-efectuada» &&
  modeloFielAlCorpus modelo_ley_organica_para_la_planificacion_y_desarrollo_integral_de_la_circunscripcion_territorial_especial_amazonica LeyesEc.Corpus.«ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica» &&
  modeloFielAlCorpus modelo_ley_organica_que_regula_la_interrupcion_voluntaria_del_embarazo_p LeyesEc.Corpus.«ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p» &&
  modeloFielAlCorpus modelo_ley_para_la_creacion_del_canton_borbon_en_la_provincia_de_esmeraldas LeyesEc.Corpus.«ley-para-la-creacion-del-canton-borbon-en-la-provincia-de-esmeraldas» &&
  modeloFielAlCorpus modelo_ley_para_la_creacion_del_canton_sevilla_don_bosco_en_la_provincia LeyesEc.Corpus.«ley-para-la-creacion-del-canton-sevilla-don-bosco-en-la-provincia» &&
  modeloFielAlCorpus modelo_ley_para_la_fijacion_de_limites_territoriales_internos LeyesEc.Corpus.«ley-para-la-fijacion-de-limites-territoriales-internos» &&
  modeloFielAlCorpus modelo_ley_para_la_reparacion_de_las_victimas_y_la_judicializacion_de_graves_violaciones_de_derechos_humanos_y_delitos_de_lesa_humanidad LeyesEc.Corpus.«ley-para-la-reparacion-de-las-victimas-y-la-judicializacion-de-graves-violaciones-de-derechos-humanos-y-delitos-de-lesa-humanidad» &&
  modeloFielAlCorpus modelo_ley_que_fija_el_limite_territorial_entre_las_provincias_del_guaya LeyesEc.Corpus.«ley-que-fija-el-limite-territorial-entre-las-provincias-del-guaya» &&
  modeloFielAlCorpus modelo_ley_que_fija_el_limite_territorial_entre_las_provincias_esmeralda LeyesEc.Corpus.«ley-que-fija-el-limite-territorial-entre-las-provincias-esmeralda» &&
  modeloFielAlCorpus modelo_ley_sobre_el_uso_y_proteccion_del_emblema_de_la_cruz_roja_y_de_la LeyesEc.Corpus.«ley-sobre-el-uso-y-proteccion-del-emblema-de-la-cruz-roja-y-de-la» &&
  modeloFielAlCorpus modelo_ley_sobre_inmunidades_privilegios_y_franquicias_diplomaticas_co LeyesEc.Corpus.«ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co»

theorem shard07_fiel_al_corpus :
    shard07FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A5.Normas07
