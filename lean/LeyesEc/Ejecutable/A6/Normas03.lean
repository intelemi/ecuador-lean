-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C15
import LeyesEc.Corpus.C16

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A6.Normas03

open LeyesEc.Ejecutable

def modelo_ley_organica_de_donacion_y_trasplante_de_organos_tejidos_y_celulas : ModeloNorma :=
  { slug := "ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 101
    totalUnidadesVigentes := 94
    articulosEjecutables := ["art-7", "art-10", "art-16", "art-23", "art-29", "art-30", "art-31", "art-32", "art-33", "art-36", "art-37", "art-38", "art-51", "art-53", "art-55", "art-58", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80", "art-84", "disposicion-general-tercera", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-5", "art-6", "art-8", "art-9", "art-11", "art-12", "art-13", "art-14", "art-15", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-24", "art-25", "art-26", "art-27", "art-28", "art-34", "art-35", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-52", "art-54", "art-56", "art-57", "art-59", "art-60", "art-61", "art-62", "art-70", "art-71", "art-72", "art-81", "art-82", "art-83", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["art-3", "definiciones", "disposicion-transitoria-cuarta", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera", "disposicion-derogatoria-cuarta", "disposicion-derogatoria-quinta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-7:001", "art-7", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-10:001", "art-10", .plazo, "general", .anios, (some ⟨.ge, 30, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-16:001", "art-16", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-23:001", "art-23", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-29:001", "art-29", .umbral, "general", .anios, (some ⟨.gt, 18, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-30:001", "art-30", .prohibicion, "persona_juridica", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-31:001", "art-31", .umbral, "general", .anios, (some ⟨.gt, 18, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-32:001", "art-32", .umbral, "general", .anios, none, (some ⟨.lt, 18, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-33:001", "art-33", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-36:001", "art-36", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-37:001", "art-37", .plazo, "general", .horas, (some ⟨.ge, 24, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-38:001", "art-38", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-51:001", "art-51", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-53:001", "art-53", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-55:001", "art-55", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-58:001", "art-58", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-73:001", "art-73", .sancion, "trabajador", .sbu, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-73:002", "art-73", .sancion, "trabajador", .sbu, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-73:003", "art-73", .sancion, "trabajador", .sbu, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-74:001", "art-74", .sancion, "trabajador", .sbu, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-75:001", "art-75", .sancion, "trabajador", .sbu, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-76:001", "art-76", .sancion, "trabajador", .sbu, (some ⟨.eq, 20000, 1⟩), (some ⟨.eq, 20000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-77:001", "art-77", .sancion, "trabajador", .sbu, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-77:002", "art-77", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-78:001", "art-78", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-79:001", "art-79", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-79:002", "art-79", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-79:003", "art-79", .sancion, "trabajador", .sbu, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-80:001", "art-80", .sancion, "trabajador", .sbu, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:art-84:001", "art-84", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 360, 1⟩), false, false, "no mayor de"⟩
    ]
  }

def modelo_ley_organica_de_economia_circular_inclusiva : ModeloNorma :=
  { slug := "ley-organica-de-economia-circular-inclusiva"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 63
    totalUnidadesVigentes := 63
    articulosEjecutables := ["art-3", "art-6", "art-7", "art-12", "art-17", "art-20", "art-21", "art-26", "art-27", "art-30", "art-32", "art-34", "art-35", "art-39", "art-41", "art-42", "art-44", "art-46", "art-53", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-8", "art-9", "art-10", "art-11", "art-13", "art-14", "art-15", "art-16", "art-18", "art-19", "art-22", "art-23", "art-24", "art-25", "art-28", "art-29", "art-33", "art-36", "art-37", "art-38", "art-40", "art-43", "art-45", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "disposicion-general-unica"]
    articulosEstructurales := ["art-5", "art-31", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-economia-circular-inclusiva:art-3:001", "art-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:art-7:001", "art-7", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:art-12:001", "art-12", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:art-17:001", "art-17", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:art-20:001", "art-20", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:art-21:001", "art-21", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:art-26:001", "art-26", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:art-27:001", "art-27", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "periodicidad"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:art-30:001", "art-30", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:art-32:001", "art-32", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:art-34:001", "art-34", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:art-35:001", "art-35", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:art-39:001", "art-39", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:art-41:001", "art-41", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:art-42:001", "art-42", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:art-44:001", "art-44", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:art-46:001", "art-46", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:art-53:001", "art-53", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:art-53:002", "art-53", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:disposicion-transitoria-cuarta:002", "disposicion-transitoria-cuarta", .plazo, "general", .meses, (some ⟨.eq, 36, 1⟩), (some ⟨.eq, 36, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .meses, none, (some ⟨.le, 36, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "administracion", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-economia-circular-inclusiva:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .anios, none, (some ⟨.le, 4, 1⟩), false, false, "dentro de"⟩
    ]
  }

def modelo_ley_organica_de_educacion_intercultural : ModeloNorma :=
  { slug := "ley-organica-de-educacion-intercultural"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 378
    totalUnidadesVigentes := 378
    articulosEjecutables := ["art-4", "art-5", "art-13", "art-15", "art-17", "art-18", "art-27", "art-29", "art-35", "art-41", "art-43", "art-45", "art-53", "art-54", "art-55", "art-56", "art-57", "art-60", "art-62", "art-63", "art-64", "art-65", "art-66", "art-70", "art-76", "art-79", "art-83", "art-84", "art-86", "art-88", "art-92", "art-94", "art-100", "art-101", "art-103", "art-106", "art-109", "art-111", "art-112", "art-119", "art-122", "art-123", "art-125", "art-126", "art-127", "art-131", "art-134", "art-135", "art-138", "art-139", "art-140", "art-141", "art-146", "art-150", "art-153", "art-163", "art-165", "art-166", "art-167", "art-168", "art-169", "art-170", "art-171", "art-173", "art-174", "art-175", "art-177", "art-178", "art-179", "art-181", "art-182", "art-183", "art-184", "art-185", "art-187", "art-192", "art-193", "art-195", "art-196", "art-197", "art-198", "art-199", "art-201", "art-203", "art-210", "art-212", "art-213", "art-221", "art-225", "art-227", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena", "disposicion-general-decima", "disposicion-general-decima-tercera", "disposicion-general-decima-sexta", "disposicion-general-decima-septima", "disposicion-general-decima-octava", "disposicion-general-decima-novena", "disposicion-general-vigesima", "disposicion-general-vigesima-octava", "disposicion-general-vigesima-novena", "disposicion-general-trigesima-primera", "disposicion-general-trigesima-segunda", "disposicion-general-trigesima-tercera", "disposicion-transitoria-primera", "disposicion-transitoria-tercera", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-novena", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-septima", "disposicion-transitoria-decima-octava", "disposicion-transitoria-vigesima-primera", "disposicion-transitoria-vigesima-tercera", "disposicion-transitoria-vigesima-cuarta", "disposicion-transitoria-vigesima-sexta", "disposicion-transitoria-vigesima-novena", "disposicion-transitoria-trigesima-primera", "disposicion-transitoria-trigesima-segunda", "disposicion-transitoria-trigesima-cuarta", "disposicion-transitoria-trigesima-quinta", "disposicion-transitoria-trigesima-sexta", "disposicion-transitoria-trigesima-septima", "disposicion-transitoria-cuadragesima", "disposicion-transitoria-cuadragesima-primera", "disposicion-transitoria-cuadragesima-segunda", "disposicion-transitoria-cuadragesima-tercera", "disposicion-transitoria-cuadragesima-cuarta", "disposicion-transitoria-cuadragesima-sexta", "disposicion-transitoria-cuadragesima-novena", "disposicion-transitoria-quincuagesima", "disposicion-transitoria-quincuagesima-segunda", "disposicion-transitoria-quincuagesima-tercera", "disposicion-transitoria-quincuagesima-cuarta", "disposicion-transitoria-quincuagesima-quinta", "disposicion-transitoria-quincuagesima-sexta", "disposicion-transitoria-quincuagesima-septima", "disposicion-transitoria-quincuagesima-octava", "disposicion-transitoria-quincuagesima-novena", "disposicion-transitoria-sexagesima", "disposicion-transitoria-sexagesima-primera", "disposicion-transitoria-sexagesima-segunda", "disposicion-transitoria-sexagesima-tercera", "disposicion-transitoria-sexagesima-cuarta", "disposicion-transitoria-sexagesima-quinta", "disposicion-transitoria-sexagesima-sexta", "disposicion-transitoria-sexagesima-octava", "disposicion-transitoria-sexagesima-novena", "disposicion-transitoria-septuagesima", "disposicion-transitoria-septuagesima-primera", "disposicion-transitoria-septuagesima-segunda", "disposicion-transitoria-septuagesima-cuarta", "disposicion-transitoria-septuagesima-quinta", "disposicion-transitoria-septuagesima-sexta", "disposicion-transitoria-septuagesima-septima", "disposicion-transitoria-septuagesima-octava", "disposicion-transitoria-septuagesima-novena", "disposicion-transitoria-octogesima", "disposicion-transitoria-octogesima-primera", "disposicion-transitoria-octogesima-segunda", "disposicion-transitoria-octogesima-tercera", "disposicion-transitoria-octogesima-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13-1", "art-14", "art-16", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-30", "art-31", "art-33", "art-36", "art-38", "art-39", "art-40", "art-42", "art-44", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-58", "art-59", "art-61", "art-67", "art-68", "art-69", "art-71", "art-72", "art-73", "art-74", "art-75", "art-77", "art-78", "art-80", "art-81", "art-82", "art-85", "art-87", "art-89", "art-90", "art-91", "art-93", "art-95", "art-96", "art-97", "art-98", "art-99", "art-102", "art-104", "art-105", "art-107", "art-108", "art-108-1", "art-110", "art-116", "art-117", "art-118", "art-120", "art-121", "art-124", "art-128", "art-129", "art-130", "art-132", "art-133", "art-136", "art-137", "art-142", "art-143", "art-144", "art-145", "art-147", "art-148", "art-149", "art-151", "art-152", "art-154", "art-155", "art-157", "art-158", "art-159", "art-160", "art-161", "art-162", "art-164", "art-172", "art-176", "art-180", "art-186", "art-188", "art-189", "art-190", "art-191", "art-194", "art-200", "art-202", "art-204", "art-206", "art-207", "art-208", "art-209", "art-211", "art-214", "art-215", "art-216", "art-217", "art-218", "art-219", "art-220", "art-222", "art-223", "art-224", "art-226", "art-228", "art-229", "art-230", "art-231", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-decima-primera", "disposicion-general-decima-segunda", "disposicion-general-decima-cuarta", "disposicion-general-decima-quinta", "disposicion-general-vigesima-primera", "disposicion-general-vigesima-segunda", "disposicion-general-vigesima-tercera", "disposicion-general-vigesima-cuarta", "disposicion-general-vigesima-quinta", "disposicion-general-vigesima-sexta", "disposicion-general-vigesima-septima", "disposicion-general-trigesima", "disposicion-general-trigesima-cuarta"]
    articulosEstructurales := ["art-28", "art-32", "art-34", "art-37", "art-113", "art-114", "art-115", "art-156", "art-205", "disposicion-transitoria-segunda", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-octava", "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesima-segunda", "disposicion-transitoria-vigesima-quinta", "disposicion-transitoria-vigesima-septima", "disposicion-transitoria-vigesima-octava", "disposicion-transitoria-trigesima", "disposicion-transitoria-trigesima-tercera", "disposicion-transitoria-trigesima-octava", "disposicion-transitoria-trigesima-novena", "disposicion-transitoria-cuadragesima-quinta", "disposicion-transitoria-cuadragesima-septima", "disposicion-transitoria-cuadragesima-octava", "disposicion-transitoria-quincuagesima-primera", "disposicion-transitoria-sexagesima-septima", "disposicion-transitoria-septuagesima-tercera", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera", "disposicion-derogatoria-cuarta", "disposicion-derogatoria-quinta", "disposicion-derogatoria-sexta", "disposicion-derogatoria-septima", "disposicion-derogatoria-octava", "disposicion-derogatoria-novena", "disposicion-derogatoria-decima", "disposicion-derogatoria-decima-primera", "disposicion-derogatoria-decima-segunda", "disposicion-derogatoria-decima-tercera", "disposicion-derogatoria-decima-cuarta", "disposicion-derogatoria-decima-quinta", "disposicion-derogatoria-decima-sexta", "disposicion-derogatoria-decima-septima", "disposicion-derogatoria-decima-octava", "disposicion-derogatoria-decima-novena", "disposicion-derogatoria-vigesima", "disposicion-derogatoria-vigesima-primera", "disposicion-derogatoria-vigesima-segunda", "disposicion-derogatoria-vigesima-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-educacion-intercultural:art-4:001", "art-4", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-13:001", "art-13", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-15:001", "art-15", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-17:001", "art-17", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-17:002", "art-17", .plazo, "administracion", .horas, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-18:001", "art-18", .plazo, "general", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-27:001", "art-27", .tasa, "administracion", .puntosBase, (some ⟨.ge, 600, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-27:002", "art-27", .tasa, "general", .puntosBase, none, (some ⟨.le, 1000, 1⟩), false, false, "no mayor"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-29:001", "art-29", .plazo, "general", .horas, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-35:001", "art-35", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-41:001", "art-41", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-43:001", "art-43", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-45:001", "art-45", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-53:001", "art-53", .umbral, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-54:001", "art-54", .umbral, "general", .anios, (some ⟨.ge, 3, 1⟩), (some ⟨.le, 5, 1⟩), false, false, "desde"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-54:002", "art-54", .plazo, "administracion", .anios, (some ⟨.ge, 3, 1⟩), (some ⟨.le, 5, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-54:003", "art-54", .umbral, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-54:004", "art-54", .plazo, "administracion", .anios, (some ⟨.ge, 3, 1⟩), (some ⟨.le, 5, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-55:001", "art-55", .umbral, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-56:001", "art-56", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-57:001", "art-57", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-60:001", "art-60", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-62:001", "art-62", .plazo, "general", .diasHabiles, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-63:001", "art-63", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-64:001", "art-64", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-65:001", "art-65", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-66:001", "art-66", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-70:001", "art-70", .umbral, "general", .anios, (some ⟨.gt, 15, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-70:002", "art-70", .umbral, "general", .anios, none, (some ⟨.le, 18, 1⟩), false, false, "no mayor"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-76:001", "art-76", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-79:001", "art-79", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-83:001", "art-83", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-84:001", "art-84", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-86:001", "art-86", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-88:001", "art-88", .tasa, "militar_policial", .puntosBase, (some ⟨.ge, 500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-88:002", "art-88", .tasa, "general", .puntosBase, (some ⟨.ge, 500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-92:001", "art-92", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-94:001", "art-94", .plazo, "general", .meses, (some ⟨.gt, 3, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-100:001", "art-100", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-101:001", "art-101", .umbral, "empleador", .otra, (some ⟨.gt, 2, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-103:001", "art-103", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-106:001", "art-106", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-109:001", "art-109", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-111:001", "art-111", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-112:001", "art-112", .plazo, "general", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-119:001", "art-119", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-122:001", "art-122", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-123:001", "art-123", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-125:001", "art-125", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-126:001", "art-126", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-127:001", "art-127", .plazo, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-131:001", "art-131", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-134:001", "art-134", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-135:001", "art-135", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-138:001", "art-138", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-139:001", "art-139", .plazo, "general", .anios, none, (some ⟨.le, 4, 1⟩), false, true, "periodicidad"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-140:001", "art-140", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-141:001", "art-141", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-146:001", "art-146", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-150:001", "art-150", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-153:001", "art-153", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-163:001", "art-163", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-165:001", "art-165", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-166:001", "art-166", .umbral, "persona_natural", .anios, (some ⟨.gt, 18, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-167:001", "art-167", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-168:001", "art-168", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-169:001", "art-169", .plazo, "general", .anios, (some ⟨.gt, 2, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-170:001", "art-170", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-170:002", "art-170", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-171:001", "art-171", .plazo, "general", .meses, none, (some ⟨.le, 10, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-171:002", "art-171", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-171:003", "art-171", .umbral, "general", .anios, none, (some ⟨.lt, 12, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-173:001", "art-173", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-174:001", "art-174", .plazo, "institucion_financiera", .anios, none, (some ⟨.le, 6, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-175:001", "art-175", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-177:001", "art-177", .plazo, "general", .anios, (some ⟨.gt, 2, 1⟩), none, false, true, "más de"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-178:001", "art-178", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-179:001", "art-179", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-179:002", "art-179", .plazo, "general", .diasHabiles, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-181:001", "art-181", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-182:001", "art-182", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-182:002", "art-182", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-183:001", "art-183", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-184:001", "art-184", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-184:002", "art-184", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-185:001", "art-185", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-187:001", "art-187", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-187:002", "art-187", .plazo, "general", .anios, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-187:003", "art-187", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-187:004", "art-187", .plazo, "general", .anios, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-187:005", "art-187", .plazo, "general", .anios, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-187:006", "art-187", .plazo, "general", .anios, (some ⟨.eq, 16, 1⟩), (some ⟨.eq, 16, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-187:007", "art-187", .plazo, "general", .anios, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-187:008", "art-187", .plazo, "general", .anios, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-187:009", "art-187", .plazo, "general", .anios, (some ⟨.eq, 16, 1⟩), (some ⟨.eq, 16, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-187:010", "art-187", .plazo, "general", .anios, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-187:011", "art-187", .plazo, "general", .anios, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-187:012", "art-187", .plazo, "general", .anios, (some ⟨.eq, 28, 1⟩), (some ⟨.eq, 28, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-187:013", "art-187", .plazo, "general", .anios, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-187:014", "art-187", .plazo, "general", .anios, (some ⟨.eq, 32, 1⟩), (some ⟨.eq, 32, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-192:001", "art-192", .plazo, "general", .horas, (some ⟨.eq, 40, 1⟩), (some ⟨.eq, 40, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-192:002", "art-192", .plazo, "empleador", .horas, none, (some ⟨.le, 8, 1⟩), false, false, "no superior"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-193:001", "art-193", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-195:001", "art-195", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-196:001", "art-196", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-197:001", "art-197", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-198:001", "art-198", .plazo, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-199:001", "art-199", .plazo, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-201:001", "art-201", .plazo, "general", .anios, (some ⟨.ge, 25, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-203:001", "art-203", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-210:001", "art-210", .sancion, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-210:002", "art-210", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-210:003", "art-210", .plazo, "general", .dias, (some ⟨.ge, 31, 1⟩), (some ⟨.le, 60, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-212:001", "art-212", .obligacion, "general", .otra, none, none, false, false, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-213:001", "art-213", .sancion, "general", .sbu, (some ⟨.ge, 1100, 1⟩), (some ⟨.le, 2000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-213:002", "art-213", .sancion, "general", .sbu, (some ⟨.ge, 2100, 1⟩), (some ⟨.le, 5000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-213:003", "art-213", .sancion, "general", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 5000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-221:001", "art-221", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-225:001", "art-225", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:art-227:001", "art-227", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-primera:001", "disposicion-general-primera", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-segunda:001", "disposicion-general-segunda", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-cuarta:001", "disposicion-general-cuarta", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-septima:001", "disposicion-general-septima", .plazo, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-octava:001", "disposicion-general-octava", .tasa, "persona_natural", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-octava:002", "disposicion-general-octava", .tasa, "general", .puntosBase, (some ⟨.eq, 915, 1⟩), (some ⟨.eq, 915, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-octava:003", "disposicion-general-octava", .tasa, "general", .puntosBase, (some ⟨.eq, 1135, 1⟩), (some ⟨.eq, 1135, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-novena:001", "disposicion-general-novena", .umbral, "trabajador", .sbu, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-novena:002", "disposicion-general-novena", .umbral, "trabajador", .sbu, none, (some ⟨.le, 15000, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-decima:001", "disposicion-general-decima", .plazo, "general", .anios, (some ⟨.gt, 4, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-decima-tercera:001", "disposicion-general-decima-tercera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-decima-sexta:001", "disposicion-general-decima-sexta", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-decima-septima:001", "disposicion-general-decima-septima", .tasa, "juez", .puntosBase, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-decima-septima:002", "disposicion-general-decima-septima", .tasa, "juez", .puntosBase, (some ⟨.eq, 600, 1⟩), (some ⟨.eq, 600, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-decima-octava:001", "disposicion-general-decima-octava", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-decima-novena:001", "disposicion-general-decima-novena", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-vigesima:001", "disposicion-general-vigesima", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-vigesima-octava:001", "disposicion-general-vigesima-octava", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-vigesima-novena:001", "disposicion-general-vigesima-novena", .plazo, "general", .meses, (some ⟨.ge, 6, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-trigesima-primera:001", "disposicion-general-trigesima-primera", .umbral, "general", .otra, (some ⟨.eq, 40, 1⟩), (some ⟨.eq, 40, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-trigesima-segunda:001", "disposicion-general-trigesima-segunda", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-general-trigesima-tercera:001", "disposicion-general-trigesima-tercera", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-sexta:002", "disposicion-transitoria-sexta", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-decima-cuarta:001", "disposicion-transitoria-decima-cuarta", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-decima-sexta:001", "disposicion-transitoria-decima-sexta", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-decima-septima:001", "disposicion-transitoria-decima-septima", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-decima-octava:001", "disposicion-transitoria-decima-octava", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-vigesima-primera:001", "disposicion-transitoria-vigesima-primera", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-vigesima-tercera:001", "disposicion-transitoria-vigesima-tercera", .plazo, "general", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-vigesima-cuarta:001", "disposicion-transitoria-vigesima-cuarta", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-vigesima-sexta:001", "disposicion-transitoria-vigesima-sexta", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-vigesima-novena:001", "disposicion-transitoria-vigesima-novena", .plazo, "administracion", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-trigesima-primera:001", "disposicion-transitoria-trigesima-primera", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-trigesima-segunda:001", "disposicion-transitoria-trigesima-segunda", .plazo, "general", .anios, none, (some ⟨.lt, 4, 1⟩), false, false, "antes de"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-trigesima-cuarta:001", "disposicion-transitoria-trigesima-cuarta", .plazo, "administracion", .anios, (some ⟨.gt, 15, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-trigesima-quinta:001", "disposicion-transitoria-trigesima-quinta", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-trigesima-sexta:001", "disposicion-transitoria-trigesima-sexta", .plazo, "administracion", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-trigesima-septima:001", "disposicion-transitoria-trigesima-septima", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-cuadragesima:001", "disposicion-transitoria-cuadragesima", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-cuadragesima-primera:001", "disposicion-transitoria-cuadragesima-primera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-cuadragesima-segunda:001", "disposicion-transitoria-cuadragesima-segunda", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-cuadragesima-tercera:001", "disposicion-transitoria-cuadragesima-tercera", .plazo, "administracion", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-cuadragesima-tercera:002", "disposicion-transitoria-cuadragesima-tercera", .plazo, "administracion", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-cuadragesima-tercera:003", "disposicion-transitoria-cuadragesima-tercera", .plazo, "administracion", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-cuadragesima-tercera:004", "disposicion-transitoria-cuadragesima-tercera", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-cuadragesima-tercera:005", "disposicion-transitoria-cuadragesima-tercera", .plazo, "administracion", .dias, (some ⟨.gt, 60, 1⟩), none, false, false, "después de"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-cuadragesima-cuarta:001", "disposicion-transitoria-cuadragesima-cuarta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-cuadragesima-sexta:001", "disposicion-transitoria-cuadragesima-sexta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-cuadragesima-novena:001", "disposicion-transitoria-cuadragesima-novena", .plazo, "general", .dias, (some ⟨.eq, 45, 1⟩), (some ⟨.eq, 45, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-quincuagesima:001", "disposicion-transitoria-quincuagesima", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-quincuagesima-segunda:001", "disposicion-transitoria-quincuagesima-segunda", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-quincuagesima-tercera:001", "disposicion-transitoria-quincuagesima-tercera", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-quincuagesima-cuarta:001", "disposicion-transitoria-quincuagesima-cuarta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-quincuagesima-quinta:001", "disposicion-transitoria-quincuagesima-quinta", .plazo, "general", .meses, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-quincuagesima-sexta:001", "disposicion-transitoria-quincuagesima-sexta", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-quincuagesima-septima:001", "disposicion-transitoria-quincuagesima-septima", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-quincuagesima-octava:001", "disposicion-transitoria-quincuagesima-octava", .plazo, "persona_juridica", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-quincuagesima-novena:001", "disposicion-transitoria-quincuagesima-novena", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-sexagesima:001", "disposicion-transitoria-sexagesima", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-sexagesima:002", "disposicion-transitoria-sexagesima", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-sexagesima-primera:001", "disposicion-transitoria-sexagesima-primera", .plazo, "administracion", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-sexagesima-segunda:001", "disposicion-transitoria-sexagesima-segunda", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-sexagesima-tercera:001", "disposicion-transitoria-sexagesima-tercera", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-sexagesima-cuarta:001", "disposicion-transitoria-sexagesima-cuarta", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-sexagesima-quinta:001", "disposicion-transitoria-sexagesima-quinta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-sexagesima-sexta:001", "disposicion-transitoria-sexagesima-sexta", .plazo, "cne", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-sexagesima-octava:001", "disposicion-transitoria-sexagesima-octava", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-sexagesima-novena:001", "disposicion-transitoria-sexagesima-novena", .plazo, "administracion", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-septuagesima:001", "disposicion-transitoria-septuagesima", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-septuagesima-primera:001", "disposicion-transitoria-septuagesima-primera", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-septuagesima-segunda:001", "disposicion-transitoria-septuagesima-segunda", .plazo, "cne", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-septuagesima-cuarta:001", "disposicion-transitoria-septuagesima-cuarta", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-septuagesima-cuarta:002", "disposicion-transitoria-septuagesima-cuarta", .plazo, "general", .anios, (some ⟨.gt, 25, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-septuagesima-quinta:001", "disposicion-transitoria-septuagesima-quinta", .plazo, "administracion", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-septuagesima-quinta:002", "disposicion-transitoria-septuagesima-quinta", .plazo, "administracion", .anios, (some ⟨.gt, 10, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-septuagesima-sexta:001", "disposicion-transitoria-septuagesima-sexta", .plazo, "administracion", .meses, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-septuagesima-sexta:002", "disposicion-transitoria-septuagesima-sexta", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-septuagesima-septima:001", "disposicion-transitoria-septuagesima-septima", .plazo, "general", .anios, (some ⟨.gt, 4, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-septuagesima-octava:001", "disposicion-transitoria-septuagesima-octava", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-septuagesima-novena:001", "disposicion-transitoria-septuagesima-novena", .plazo, "administracion", .dias, (some ⟨.eq, 365, 1⟩), (some ⟨.eq, 365, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-octogesima:001", "disposicion-transitoria-octogesima", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-octogesima-primera:001", "disposicion-transitoria-octogesima-primera", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-octogesima-segunda:001", "disposicion-transitoria-octogesima-segunda", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-octogesima-segunda:002", "disposicion-transitoria-octogesima-segunda", .plazo, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-octogesima-tercera:001", "disposicion-transitoria-octogesima-tercera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-intercultural:disposicion-transitoria-octogesima-cuarta:001", "disposicion-transitoria-octogesima-cuarta", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_educacion_superior : ModeloNorma :=
  { slug := "ley-organica-de-educacion-superior"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 326
    totalUnidadesVigentes := 309
    articulosEjecutables := ["art-7", "art-15", "art-16", "art-19", "art-21", "art-25", "art-30", "art-31", "art-32", "art-36", "art-37", "art-41", "art-47-1", "art-48", "art-49", "art-50", "art-51", "art-54", "art-55", "art-56", "art-58", "art-59", "art-61", "art-62", "art-63", "art-64-1", "art-68", "art-70", "art-73", "art-77", "art-80", "art-81", "art-87", "art-89", "art-95", "art-96-1", "art-102", "art-103", "art-104", "art-105", "art-108", "art-108-2", "art-109", "art-110", "art-112", "art-113", "art-115-7", "art-115-9", "art-115-10", "art-117", "art-118", "art-127", "art-128", "art-133", "art-134", "art-136", "art-138", "art-142", "art-149", "art-150", "art-152", "art-157", "art-158", "art-161", "art-166", "art-167", "art-168", "art-169", "art-171", "art-173", "art-174", "art-175", "art-176", "art-177", "art-186", "art-188", "art-189", "art-190", "art-197", "art-204", "art-206", "art-207", "art-209", "art-210", "disposicion-general-segunda", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-septima", "disposicion-general-novena", "disposicion-general-decima-primera", "disposicion-general-decima-segunda", "disposicion-transitoria-regimen-primera", "disposicion-transitoria-primera", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-septima", "disposicion-transitoria-decima-octava", "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesima-primera", "disposicion-transitoria-vigesima-segunda", "disposicion-transitoria-vigesima-tercera", "disposicion-transitoria-vigesima-cuarta", "disposicion-transitoria-vigesima-quinta", "disposicion-transitoria-vigesima-octava", "disposicion-transitoria-vigesima-octava-2", "disposicion-transitoria-vigesima-novena", "disposicion-transitoria-primera-2", "disposicion-transitoria-segunda-2", "disposicion-transitoria-tercera-2", "disposicion-transitoria-cuarta-2", "disposicion-transitoria-sexta-2", "disposicion-transitoria-septima-2", "disposicion-transitoria-octava-2", "disposicion-transitoria-novena-2", "disposicion-transitoria-decima-2", "disposicion-transitoria-decima-primera-2", "disposicion-transitoria-decima-segunda-2", "disposicion-transitoria-decima-tercera-2", "disposicion-transitoria-decima-cuarta-2"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-6-1", "art-8", "art-9", "art-10", "art-11", "art-12", "art-14", "art-17", "art-18", "art-20", "art-22", "art-23", "art-23-1", "art-24", "art-26", "art-27", "art-28", "art-29", "art-33", "art-34", "art-35", "art-38", "art-39", "art-40", "art-44", "art-45", "art-46", "art-47", "art-47-2", "art-52", "art-53-1", "art-64", "art-65", "art-67", "art-69", "art-71", "art-72", "art-74", "art-75", "art-76", "art-79", "art-82", "art-83", "art-84", "art-85", "art-86", "art-88", "art-90", "art-91", "art-92", "art-93", "art-94", "art-96", "art-97", "art-101", "art-106", "art-107", "art-108-1", "art-111", "art-114", "art-115", "art-115-1", "art-115-2", "art-115-3", "art-115-4", "art-115-5", "art-115-6", "art-115-11", "art-116", "art-119", "art-120", "art-121", "art-122", "art-123", "art-124", "art-124-1", "art-125", "art-126", "art-129", "art-130", "art-131", "art-132", "art-135", "art-137", "art-140", "art-141", "art-143", "art-144", "art-145", "art-146", "art-147", "art-148", "art-150-1", "art-151", "art-153", "art-156", "art-159", "art-160", "art-165", "art-170", "art-172", "art-178", "art-179", "art-182", "art-183", "art-184", "art-185", "art-187", "art-192", "art-193", "art-194", "art-195", "art-196", "art-198", "art-199", "art-200", "art-201", "art-202", "art-203", "art-205", "art-207-1", "art-207-2", "art-208", "art-211", "disposicion-general-primera", "disposicion-general-tercera", "disposicion-general-sexta", "disposicion-general-octava", "disposicion-general-decima", "disposicion-general-decima-segunda-2", "disposicion-general-decima-tercera", "disposicion-general-decima-cuarta", "disposicion-general-decima-quinta", "disposicion-general-decima-sexta", "disposicion-general-decima-septima", "disposicion-general-decima-octava", "disposicion-general-decima-novena", "disposicion-general-vigesima", "disposicion-general-vigesima-primera", "disposicion-general-vigesima-segunda", "disposicion-general-vigesima-tercera", "disposicion-general-primera-2", "disposicion-general-segunda-2", "disposicion-general-tercera-2", "disposicion-general-cuarta-2", "disposicion-general-quinta-2", "disposicion-general-sexta-2", "disposicion-general-septima-2"]
    articulosEstructurales := ["art-13", "art-53", "art-78", "art-115-8", "art-191", "disposicion-transitoria-regimen-segunda", "disposicion-transitoria-regimen-tercera", "disposicion-transitoria-regimen-cuarta", "disposicion-transitoria-regimen-quinta", "disposicion-transitoria-segunda", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-vigesima-sexta", "disposicion-transitoria-vigesima-septima", "disposicion-transitoria-trigesima", "disposicion-transitoria-quinta-2", "disposicion-transitoria-decima-quinta-2", "disposicion-transitoria-decima-sexta-2", "disposicion-transitoria-decima-septima-2", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera", "disposicion-derogatoria-cuarta", "disposicion-derogatoria-quinta", "disposicion-derogatoria-sexta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-educacion-superior:art-7:001", "art-7", .obligacion, "trabajador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-15:001", "art-15", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-16:001", "art-16", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-19:001", "art-19", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-educacion-superior:art-21:001", "art-21", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:art-25:001", "art-25", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-30:001", "art-30", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-31:001", "art-31", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-32:001", "art-32", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-36:001", "art-36", .tasa, "general", .puntosBase, (some ⟨.ge, 600, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-37:001", "art-37", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-41:001", "art-41", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-47-1:001", "art-47-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-48:001", "art-48", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:art-49:001", "art-49", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-49:002", "art-49", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "durante los últimos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-49:003", "art-49", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-50:001", "art-50", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-51:001", "art-51", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-51:002", "art-51", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-51:003", "art-51", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:art-54:001", "art-54", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "durante los últimos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-54:002", "art-54", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-55:001", "art-55", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-56:001", "art-56", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-58:001", "art-58", .tasa, "trabajador", .puntosBase, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-educacion-superior:art-59:001", "art-59", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-61:001", "art-61", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-62:001", "art-62", .tasa, "trabajador", .puntosBase, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-educacion-superior:art-63:001", "art-63", .tasa, "general", .puntosBase, (some ⟨.gt, 5000, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-educacion-superior:art-64-1:001", "art-64-1", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-68:001", "art-68", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-70:001", "art-70", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-educacion-superior:art-73:001", "art-73", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-77:001", "art-77", .tasa, "general", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-77:002", "art-77", .tasa, "general", .puntosBase, (some ⟨.ge, 2500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-80:001", "art-80", .tasa, "general", .puntosBase, (some ⟨.ge, 6000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-80:002", "art-80", .tasa, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:art-81:001", "art-81", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-87:001", "art-87", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-89:001", "art-89", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-95:001", "art-95", .plazo, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-95:002", "art-95", .plazo, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"ley-organica-de-educacion-superior:art-96-1:001", "art-96-1", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-educacion-superior:art-102:001", "art-102", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-103:001", "art-103", .tasa, "general", .puntosBase, (some ⟨.gt, 4000, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-educacion-superior:art-104:001", "art-104", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-105:001", "art-105", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-108:001", "art-108", .plazo, "general", .dias, none, (some ⟨.le, 100, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-superior:art-108:002", "art-108", .plazo, "general", .dias, none, (some ⟨.le, 100, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-superior:art-108-2:001", "art-108-2", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-109:001", "art-109", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-organica-de-educacion-superior:art-109:002", "art-109", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:art-110:001", "art-110", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-educacion-superior:art-112:001", "art-112", .plazo, "general", .dias, none, (some ⟨.le, 100, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-superior:art-113:001", "art-113", .plazo, "general", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:art-115-7:001", "art-115-7", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-115-7:002", "art-115-7", .plazo, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-115-9:001", "art-115-9", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-115-10:001", "art-115-10", .plazo, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-115-10:002", "art-115-10", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-117:001", "art-117", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-118:001", "art-118", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-127:001", "art-127", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-educacion-superior:art-128:001", "art-128", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-133:001", "art-133", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-134:001", "art-134", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-educacion-superior:art-136:001", "art-136", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-138:001", "art-138", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-142:001", "art-142", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-149:001", "art-149", .plazo, "general", .horas, (some ⟨.eq, 40, 1⟩), (some ⟨.eq, 40, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:art-149:002", "art-149", .plazo, "general", .horas, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:art-149:003", "art-149", .plazo, "general", .horas, none, (some ⟨.lt, 20, 1⟩), false, false, "menos de"⟩,
      ⟨"ley-organica-de-educacion-superior:art-150:001", "art-150", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:art-152:001", "art-152", .tasa, "general", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:art-157:001", "art-157", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-158:001", "art-158", .plazo, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:art-158:002", "art-158", .plazo, "general", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-educacion-superior:art-161:001", "art-161", .sancion, "persona_natural", .puntosBase, none, (some ⟨.le, 1000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-educacion-superior:art-161:002", "art-161", .plazo, "persona_natural", .anios, none, (some ⟨.le, 10, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-educacion-superior:art-166:001", "art-166", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-167:001", "art-167", .tasa, "general", .puntosBase, (some ⟨.ge, 8000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-168:001", "art-168", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:art-169:001", "art-169", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:art-169:002", "art-169", .plazo, "general", .dias, none, (some ⟨.le, 45, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-educacion-superior:art-171:001", "art-171", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-173:001", "art-173", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-174:001", "art-174", .plazo, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-175:001", "art-175", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:art-175:002", "art-175", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:art-176:001", "art-176", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:art-177:001", "art-177", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-organica-de-educacion-superior:art-186:001", "art-186", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-188:001", "art-188", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:art-189:001", "art-189", .tasa, "general", .puntosBase, (some ⟨.gt, 5000, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-educacion-superior:art-189:002", "art-189", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:art-190:001", "art-190", .tasa, "general", .puntosBase, (some ⟨.gt, 5000, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-educacion-superior:art-197:001", "art-197", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-educacion-superior:art-204:001", "art-204", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-educacion-superior:art-206:001", "art-206", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-207:001", "art-207", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-educacion-superior:art-209:001", "art-209", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:art-210:001", "art-210", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-general-segunda:001", "disposicion-general-segunda", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-general-cuarta:001", "disposicion-general-cuarta", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-general-quinta:001", "disposicion-general-quinta", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-general-septima:001", "disposicion-general-septima", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-general-novena:001", "disposicion-general-novena", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-general-decima-primera:001", "disposicion-general-decima-primera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-general-decima-segunda:001", "disposicion-general-decima-segunda", .obligacion, "trabajador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-regimen-primera:001", "disposicion-transitoria-regimen-primera", .plazo, "cne", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-regimen-primera:002", "disposicion-transitoria-regimen-primera", .plazo, "general", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-regimen-primera:003", "disposicion-transitoria-regimen-primera", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-primera:002", "disposicion-transitoria-primera", .plazo, "general", .anios, none, (some ⟨.lt, 5, 1⟩), false, false, "menos de"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .meses, none, (some ⟨.le, 18, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .meses, (some ⟨.eq, 18, 1⟩), (some ⟨.eq, 18, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-sexta:002", "disposicion-transitoria-sexta", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-sexta:003", "disposicion-transitoria-sexta", .tasa, "administracion", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-decima-segunda:001", "disposicion-transitoria-decima-segunda", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-decima-cuarta:001", "disposicion-transitoria-decima-cuarta", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-decima-quinta:001", "disposicion-transitoria-decima-quinta", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-decima-quinta:002", "disposicion-transitoria-decima-quinta", .plazo, "administracion", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-decima-sexta:001", "disposicion-transitoria-decima-sexta", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-decima-sexta:002", "disposicion-transitoria-decima-sexta", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-decima-septima:001", "disposicion-transitoria-decima-septima", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-decima-octava:001", "disposicion-transitoria-decima-octava", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-decima-novena:001", "disposicion-transitoria-decima-novena", .tasa, "general", .puntosBase, none, (some ⟨.le, 3000, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-vigesima:001", "disposicion-transitoria-vigesima", .plazo, "general", .dias, (some ⟨.gt, 180, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-vigesima-primera:001", "disposicion-transitoria-vigesima-primera", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-vigesima-segunda:001", "disposicion-transitoria-vigesima-segunda", .plazo, "militar_policial", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-vigesima-segunda:002", "disposicion-transitoria-vigesima-segunda", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-vigesima-tercera:001", "disposicion-transitoria-vigesima-tercera", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-vigesima-cuarta:001", "disposicion-transitoria-vigesima-cuarta", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-vigesima-quinta:001", "disposicion-transitoria-vigesima-quinta", .plazo, "general", .horas, (some ⟨.eq, 40, 1⟩), (some ⟨.eq, 40, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-vigesima-octava:001", "disposicion-transitoria-vigesima-octava", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-vigesima-octava-2:001", "disposicion-transitoria-vigesima-octava-2", .plazo, "administracion", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-vigesima-novena:001", "disposicion-transitoria-vigesima-novena", .plazo, "administracion", .meses, (some ⟨.eq, 9, 1⟩), (some ⟨.eq, 9, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-primera-2:001", "disposicion-transitoria-primera-2", .plazo, "general", .dias, (some ⟨.gt, 180, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-segunda-2:001", "disposicion-transitoria-segunda-2", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-tercera-2:001", "disposicion-transitoria-tercera-2", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-cuarta-2:001", "disposicion-transitoria-cuarta-2", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-sexta-2:001", "disposicion-transitoria-sexta-2", .plazo, "general", .anios, none, (some ⟨.le, 6, 1⟩), false, false, "durante los últimos"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-septima-2:001", "disposicion-transitoria-septima-2", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-septima-2:002", "disposicion-transitoria-septima-2", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-octava-2:001", "disposicion-transitoria-octava-2", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-novena-2:001", "disposicion-transitoria-novena-2", .plazo, "administracion", .meses, (some ⟨.eq, 18, 1⟩), (some ⟨.eq, 18, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-decima-2:001", "disposicion-transitoria-decima-2", .plazo, "general", .diasHabiles, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-decima-primera-2:001", "disposicion-transitoria-decima-primera-2", .plazo, "trabajador", .dias, (some ⟨.gt, 60, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-decima-segunda-2:001", "disposicion-transitoria-decima-segunda-2", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-decima-tercera-2:001", "disposicion-transitoria-decima-tercera-2", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-decima-cuarta-2:001", "disposicion-transitoria-decima-cuarta-2", .plazo, "general", .meses, (some ⟨.eq, 18, 1⟩), (some ⟨.eq, 18, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-decima-cuarta-2:002", "disposicion-transitoria-decima-cuarta-2", .plazo, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-educacion-superior:disposicion-transitoria-decima-cuarta-2:003", "disposicion-transitoria-decima-cuarta-2", .plazo, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "de anticipación"⟩
    ]
  }

def modelo_ley_organica_de_eficiencia_energetica : ModeloNorma :=
  { slug := "ley-organica-de-eficiencia-energetica"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 33
    totalUnidadesVigentes := 33
    articulosEjecutables := ["art-7", "art-9", "art-10", "art-12", "art-14", "art-16", "art-17", "art-21", "art-22", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-5", "art-11", "art-13", "art-14-innum-1", "art-15", "art-18", "art-19", "art-20", "disposicion-general-cuarta"]
    articulosEstructurales := ["art-4", "art-6", "art-8", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-eficiencia-energetica:art-7:001", "art-7", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "mayoria"⟩,
      ⟨"ley-organica-de-eficiencia-energetica:art-9:001", "art-9", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-energetica:art-10:001", "art-10", .plazo, "administracion", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-energetica:art-10:002", "art-10", .plazo, "administracion", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-energetica:art-12:001", "art-12", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-energetica:art-14:001", "art-14", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-energetica:art-16:001", "art-16", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-energetica:art-17:001", "art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-energetica:art-21:001", "art-21", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-eficiencia-energetica:art-22:001", "art-22", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-energetica:disposicion-general-primera:001", "disposicion-general-primera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-eficiencia-energetica:disposicion-general-segunda:001", "disposicion-general-segunda", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-eficiencia-energetica:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-eficiencia-energetica:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "persona_natural", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "no superior"⟩,
      ⟨"ley-organica-de-eficiencia-energetica:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_extincion_de_universidades_y_escuelas_politecnica : ModeloNorma :=
  { slug := "ley-organica-de-extincion-de-universidades-y-escuelas-politecnica"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 33
    totalUnidadesVigentes := 33
    articulosEjecutables := ["art-3", "art-4", "art-7", "art-12", "art-15", "art-16", "art-17", "disposicion-general-tercera", "disposicion-general-septima", "disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-2", "art-5", "art-6", "art-8", "art-9", "art-10", "art-11", "art-13", "art-14", "art-18", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-octava"]
    articulosEstructurales := ["disposicion-transitoria-tercera", "disposicion-reformatoria-unica", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-extincion-de-universidades-y-escuelas-politecnica:art-3:001", "art-3", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extincion-de-universidades-y-escuelas-politecnica:art-4:001", "art-4", .plazo, "administracion", .dias, (some ⟨.eq, 45, 1⟩), (some ⟨.eq, 45, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extincion-de-universidades-y-escuelas-politecnica:art-4:002", "art-4", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-extincion-de-universidades-y-escuelas-politecnica:art-7:001", "art-7", .plazo, "general", .diasHabiles, none, (some ⟨.le, 120, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-extincion-de-universidades-y-escuelas-politecnica:art-12:001", "art-12", .plazo, "trabajador", .diasHabiles, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-extincion-de-universidades-y-escuelas-politecnica:art-15:001", "art-15", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-extincion-de-universidades-y-escuelas-politecnica:art-15:002", "art-15", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-de-extincion-de-universidades-y-escuelas-politecnica:art-16:001", "art-16", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-extincion-de-universidades-y-escuelas-politecnica:art-17:001", "art-17", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-extincion-de-universidades-y-escuelas-politecnica:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-extincion-de-universidades-y-escuelas-politecnica:disposicion-general-septima:001", "disposicion-general-septima", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-extincion-de-universidades-y-escuelas-politecnica:disposicion-general-septima:002", "disposicion-general-septima", .tasa, "administracion", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extincion-de-universidades-y-escuelas-politecnica:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-extincion-de-universidades-y-escuelas-politecnica:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_gobernanza_del_espacio_marino_costero : ModeloNorma :=
  { slug := "ley-organica-de-gobernanza-del-espacio-marino-costero"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 28
    totalUnidadesVigentes := 28
    articulosEjecutables := ["art-6", "art-14", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-final-segunda", "disposicion-final-tercera", "disposicion-final-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-5", "art-7", "art-8", "art-9", "art-11", "art-12", "art-13", "art-15", "art-16", "art-17"]
    articulosEstructurales := ["art-4", "art-10", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-derogatoria-unica", "disposicion-final-primera"]
    reglas := [
      ⟨"ley-organica-de-gobernanza-del-espacio-marino-costero:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-gobernanza-del-espacio-marino-costero:art-14:001", "art-14", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-gobernanza-del-espacio-marino-costero:disposicion-general-primera:001", "disposicion-general-primera", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-gobernanza-del-espacio-marino-costero:disposicion-general-segunda:001", "disposicion-general-segunda", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-gobernanza-del-espacio-marino-costero:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-gobernanza-del-espacio-marino-costero:disposicion-general-cuarta:001", "disposicion-general-cuarta", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-gobernanza-del-espacio-marino-costero:disposicion-final-segunda:001", "disposicion-final-segunda", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-gobernanza-del-espacio-marino-costero:disposicion-final-tercera:001", "disposicion-final-tercera", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-gobernanza-del-espacio-marino-costero:disposicion-final-cuarta:001", "disposicion-final-cuarta", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_organica_de_navegacion_gestion_de_la_seguridad_y_proteccion_maritima_y_fluvial_en_los_espacios_acuaticos : ModeloNorma :=
  { slug := "ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 157
    totalUnidadesVigentes := 157
    articulosEjecutables := ["art-4", "art-19", "art-36", "art-39", "art-42", "art-51", "art-59", "art-62", "art-63", "art-70", "art-72", "art-77", "art-83", "art-85", "art-92", "art-94", "art-97", "art-99", "art-101", "art-103", "art-104", "art-106", "art-109", "art-110", "art-112", "art-113", "art-119", "art-120", "art-129", "art-132", "art-133", "art-137", "art-138", "art-139", "art-141", "art-142", "art-143", "art-144", "disposicion-general-cuarta", "disposicion-transitoria-primera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-16", "art-17", "art-18", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-37", "art-38", "art-40", "art-41", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-60", "art-61", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-71", "art-73", "art-74", "art-75", "art-76", "art-78", "art-79", "art-80", "art-81", "art-82", "art-84", "art-86", "art-87", "art-88", "art-89", "art-90", "art-91", "art-93", "art-95", "art-96", "art-98", "art-100", "art-102", "art-105", "art-107", "art-108", "art-111", "art-114", "art-115", "art-116", "art-117", "art-118", "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-130", "art-131", "art-134", "art-135", "art-136", "art-140", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-quinta", "disposicion-general-sexta"]
    articulosEstructurales := ["art-5", "art-15", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-4:001", "art-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-19:001", "art-19", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-36:001", "art-36", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-39:001", "art-39", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-42:001", "art-42", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-51:001", "art-51", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-59:001", "art-59", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-62:001", "art-62", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-63:001", "art-63", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-70:001", "art-70", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-72:001", "art-72", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-77:001", "art-77", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-83:001", "art-83", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-85:001", "art-85", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-92:001", "art-92", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-94:001", "art-94", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-97:001", "art-97", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-99:001", "art-99", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-101:001", "art-101", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-103:001", "art-103", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-104:001", "art-104", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-106:001", "art-106", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-109:001", "art-109", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-110:001", "art-110", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-112:001", "art-112", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-113:001", "art-113", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-119:001", "art-119", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-120:001", "art-120", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-129:001", "art-129", .sancion, "general", .sbu, (some ⟨.ge, 1000, 1⟩), (some ⟨.le, 10000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-129:002", "art-129", .sancion, "general", .sbu, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-129:003", "art-129", .sancion, "administracion", .sbu, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-129:004", "art-129", .sancion, "general", .sbu, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-129:005", "art-129", .sancion, "general", .sbu, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-129:006", "art-129", .sancion, "general", .sbu, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-132:001", "art-132", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-132:002", "art-132", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-132:003", "art-132", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-133:001", "art-133", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-137:001", "art-137", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-138:001", "art-138", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-139:001", "art-139", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-141:001", "art-141", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-141:002", "art-141", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-142:001", "art-142", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-143:001", "art-143", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:art-144:001", "art-144", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:disposicion-general-cuarta:001", "disposicion-general-cuarta", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelosShard03 : List ModeloNorma := [
  modelo_ley_organica_de_donacion_y_trasplante_de_organos_tejidos_y_celulas,
  modelo_ley_organica_de_economia_circular_inclusiva,
  modelo_ley_organica_de_educacion_intercultural,
  modelo_ley_organica_de_educacion_superior,
  modelo_ley_organica_de_eficiencia_energetica,
  modelo_ley_organica_de_extincion_de_universidades_y_escuelas_politecnica,
  modelo_ley_organica_de_gobernanza_del_espacio_marino_costero,
  modelo_ley_organica_de_navegacion_gestion_de_la_seguridad_y_proteccion_maritima_y_fluvial_en_los_espacios_acuaticos
]

noncomputable def shard03FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_organica_de_donacion_y_trasplante_de_organos_tejidos_y_celulas LeyesEc.Corpus.«ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas» &&
  modeloFielAlCorpus modelo_ley_organica_de_economia_circular_inclusiva LeyesEc.Corpus.«ley-organica-de-economia-circular-inclusiva» &&
  modeloFielAlCorpus modelo_ley_organica_de_educacion_intercultural LeyesEc.Corpus.«ley-organica-de-educacion-intercultural» &&
  modeloFielAlCorpus modelo_ley_organica_de_educacion_superior LeyesEc.Corpus.«ley-organica-de-educacion-superior» &&
  modeloFielAlCorpus modelo_ley_organica_de_eficiencia_energetica LeyesEc.Corpus.«ley-organica-de-eficiencia-energetica» &&
  modeloFielAlCorpus modelo_ley_organica_de_extincion_de_universidades_y_escuelas_politecnica LeyesEc.Corpus.«ley-organica-de-extincion-de-universidades-y-escuelas-politecnica» &&
  modeloFielAlCorpus modelo_ley_organica_de_gobernanza_del_espacio_marino_costero LeyesEc.Corpus.«ley-organica-de-gobernanza-del-espacio-marino-costero» &&
  modeloFielAlCorpus modelo_ley_organica_de_navegacion_gestion_de_la_seguridad_y_proteccion_maritima_y_fluvial_en_los_espacios_acuaticos LeyesEc.Corpus.«ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos»

theorem shard03_fiel_al_corpus :
    shard03FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A6.Normas03
