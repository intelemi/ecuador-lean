-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C15
import LeyesEc.Corpus.C16
import LeyesEc.Corpus.C17
import LeyesEc.Corpus.C18

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A4.Normas04

open LeyesEc.Ejecutable

def modelo_ley_organica_de_extradicion : ModeloNorma :=
  { slug := "ley-organica-de-extradicion"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 49
    totalUnidadesVigentes := 49
    articulosEjecutables := ["art-5", "art-7", "art-10", "art-11", "art-12", "art-13", "art-17", "art-18", "art-20", "art-23", "art-24", "art-29", "art-30", "art-31", "art-33", "art-35", "art-37", "art-40", "disposicion-general-segunda", "disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-6", "art-8", "art-9", "art-14", "art-15", "art-16", "art-19", "art-21", "art-22", "art-25", "art-26", "art-27", "art-28", "art-32", "art-34", "art-36", "art-38", "art-39", "disposicion-general-primera"]
    articulosEstructurales := ["disposicion-transitoria-segunda", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-extradicion:art-5:001", "art-5", .sancion, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extradicion:art-7:001", "art-7", .sancion, "administracion", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-extradicion:art-7:002", "art-7", .sancion, "persona_natural", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-extradicion:art-10:001", "art-10", .sancion, "juez", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-extradicion:art-11:001", "art-11", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-extradicion:art-12:001", "art-12", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-extradicion:art-13:001", "art-13", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-extradicion:art-17:001", "art-17", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-extradicion:art-18:001", "art-18", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-extradicion:art-20:001", "art-20", .umbral, "general", .anios, none, (some ⟨.lt, 18, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-de-extradicion:art-23:001", "art-23", .plazo, "juez", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-extradicion:art-23:002", "art-23", .plazo, "juez", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extradicion:art-24:001", "art-24", .plazo, "juez", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extradicion:art-29:001", "art-29", .plazo, "juez", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-extradicion:art-29:002", "art-29", .plazo, "general", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-extradicion:art-29:003", "art-29", .plazo, "juez", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-extradicion:art-29:004", "art-29", .plazo, "general", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-extradicion:art-29:005", "art-29", .plazo, "juez", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-extradicion:art-29:006", "art-29", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extradicion:art-29:007", "art-29", .plazo, "juez", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-extradicion:art-30:001", "art-30", .plazo, "juez", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extradicion:art-31:001", "art-31", .plazo, "juez", .dias, none, (some ⟨.le, 5, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-extradicion:art-33:001", "art-33", .plazo, "juez", .dias, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extradicion:art-33:002", "art-33", .plazo, "juez", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extradicion:art-35:001", "art-35", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-extradicion:art-37:001", "art-37", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extradicion:art-37:002", "art-37", .plazo, "administracion", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-extradicion:art-40:001", "art-40", .plazo, "administracion", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-extradicion:disposicion-general-segunda:001", "disposicion-general-segunda", .plazo, "persona_natural", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "limitado a"⟩,
      ⟨"ley-organica-de-extradicion:disposicion-general-segunda:002", "disposicion-general-segunda", .sancion, "persona_natural", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-extradicion:disposicion-general-segunda:003", "disposicion-general-segunda", .sancion, "persona_natural", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-extradicion:disposicion-general-segunda:004", "disposicion-general-segunda", .sancion, "persona_natural", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "no mayor"⟩,
      ⟨"ley-organica-de-extradicion:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "juez", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "no mayor de"⟩
    ]
  }

def modelo_ley_organica_de_gestion_de_la_identidad_y_datos_civiles : ModeloNorma :=
  { slug := "ley-organica-de-gestion-de-la-identidad-y-datos-civiles"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 130
    totalUnidadesVigentes := 127
    articulosEjecutables := ["art-19", "art-20", "art-30", "art-31", "art-32", "art-36", "art-41", "art-43", "art-44", "art-46", "art-47", "art-52", "art-59", "art-60", "art-63", "art-67", "art-68", "art-75-2", "art-75-3", "art-75-4", "art-75-5", "art-79", "art-80", "art-88", "art-89", "art-90", "art-93", "art-95", "art-102", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-33", "art-34", "art-35", "art-38", "art-39", "art-40", "art-42", "art-45", "art-48", "art-49", "art-50", "art-51", "art-53", "art-54", "art-55", "art-56", "art-58", "art-61", "art-62", "art-64", "art-65", "art-66", "art-69", "art-70", "art-71", "art-72", "art-73", "art-74", "art-75", "art-75-1", "art-75-6", "art-75-7", "art-76", "art-77", "art-78", "art-78-1", "art-79-1", "art-79-2", "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-91", "art-92", "art-96", "art-97", "art-98", "art-99", "art-100", "art-101", "art-103", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["art-8", "art-9", "art-57", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-derogatoria-unica", "disposicion-final-primera", "disposicion-final-segunda", "disposicion-final-articulo-final"]
    reglas := [
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-19:001", "art-19", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-19:002", "art-19", .plazo, "general", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-20:001", "art-20", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-30:001", "art-30", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-31:001", "art-31", .plazo, "general", .dias, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-31:002", "art-31", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-31:003", "art-31", .plazo, "general", .dias, (some ⟨.ge, 90, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-31:004", "art-31", .umbral, "general", .anios, (some ⟨.gt, 18, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-32:001", "art-32", .umbral, "general", .anios, (some ⟨.gt, 18, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-36:001", "art-36", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-41:001", "art-41", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-43:001", "art-43", .umbral, "general", .anios, (some ⟨.gt, 18, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-44:001", "art-44", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-46:001", "art-46", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-47:001", "art-47", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-52:001", "art-52", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-59:001", "art-59", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-60:001", "art-60", .umbral, "general", .anios, (some ⟨.ge, 18, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-63:001", "art-63", .plazo, "juez", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-67:001", "art-67", .umbral, "general", .anios, (some ⟨.gt, 18, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-67:002", "art-67", .umbral, "general", .anios, (some ⟨.gt, 18, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-68:001", "art-68", .plazo, "general", .horas, none, (some ⟨.le, 48, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-75-2:001", "art-75-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-75-3:001", "art-75-3", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-75-4:001", "art-75-4", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-75-5:001", "art-75-5", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-79:001", "art-79", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-79:002", "art-79", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-80:001", "art-80", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-88:001", "art-88", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-89:001", "art-89", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-89:002", "art-89", .sancion, "general", .sbu, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-90:001", "art-90", .sancion, "trabajador", .porMil, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-90:002", "art-90", .sancion, "trabajador", .sbu, none, (some ⟨.le, 100, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-93:001", "art-93", .umbral, "general", .anios, (some ⟨.ge, 18, 1⟩), none, false, false, "desde"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-95:001", "art-95", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:art-102:001", "art-102", .sancion, "trabajador", .sbu, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .meses, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .meses, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "juez", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-gestion-de-la-identidad-y-datos-civiles:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_inteligencia : ModeloNorma :=
  { slug := "ley-organica-de-inteligencia"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 69
    totalUnidadesVigentes := 55
    articulosEjecutables := ["art-4", "art-14", "art-16", "art-18", "art-20", "art-31", "art-33", "art-38", "art-49", "disposicion-general-quinta", "disposicion-transitoria-unica"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-15", "art-17", "art-19", "art-21", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-32", "art-34", "art-35", "art-36", "art-37", "art-39", "art-40", "art-44", "art-45", "art-46", "art-53", "art-56", "art-57", "art-58", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta"]
    articulosEstructurales := ["art-54", "disposicion-derogatoria-tercera", "disposicion-derogatoria-cuarta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-inteligencia:art-4:001", "art-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-inteligencia:art-14:001", "art-14", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-inteligencia:art-16:001", "art-16", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-inteligencia:art-18:001", "art-18", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-inteligencia:art-20:001", "art-20", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-inteligencia:art-31:001", "art-31", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-inteligencia:art-33:001", "art-33", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-inteligencia:art-38:001", "art-38", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-inteligencia:art-49:001", "art-49", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-inteligencia:disposicion-general-quinta:001", "disposicion-general-quinta", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-inteligencia:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "general", .diasHabiles, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_la_defensa_nacional : ModeloNorma :=
  { slug := "ley-organica-de-la-defensa-nacional"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 80
    totalUnidadesVigentes := 79
    articulosEjecutables := ["art-16", "art-19", "art-31", "art-51", "art-61", "art-62", "disposicion-general-octava", "disposicion-transitoria-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-13-innum-1", "art-14", "art-15", "art-17", "art-18", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-63", "art-64", "art-65", "art-66", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-novena"]
    articulosEstructurales := ["disposicion-general-primera", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"]
    reglas := [
      ⟨"ley-organica-de-la-defensa-nacional:art-16:001", "art-16", .plazo, "general", .dias, none, (some ⟨.le, 45, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-defensa-nacional:art-19:001", "art-19", .plazo, "militar_policial", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-defensa-nacional:art-31:001", "art-31", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-defensa-nacional:art-51:001", "art-51", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-defensa-nacional:art-61:001", "art-61", .umbral, "militar_policial", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-la-defensa-nacional:art-62:001", "art-62", .umbral, "militar_policial", .anios, (some ⟨.ge, 18, 1⟩), (some ⟨.le, 55, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-la-defensa-nacional:disposicion-general-octava:001", "disposicion-general-octava", .prohibicion, "militar_policial", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-la-defensa-nacional:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "administracion", .dias, none, (some ⟨.le, 120, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_organica_de_la_defensoria_publica : ModeloNorma :=
  { slug := "ley-organica-de-la-defensoria-publica"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 38
    totalUnidadesVigentes := 38
    articulosEjecutables := ["art-5", "art-6", "art-14", "art-26", "art-27", "art-28", "disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-7", "art-8", "art-10", "art-11", "art-12", "art-13", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["art-9", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-transitoria-primera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-la-defensoria-publica:art-5:001", "art-5", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-la-defensoria-publica:art-6:001", "art-6", .umbral, "general", .sbu, none, (some ⟨.le, 200, 1⟩), false, false, "igual o menor"⟩,
      ⟨"ley-organica-de-la-defensoria-publica:art-14:001", "art-14", .umbral, "general", .sbu, none, (some ⟨.le, 100, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-de-la-defensoria-publica:art-26:001", "art-26", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-defensoria-publica:art-27:001", "art-27", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-la-defensoria-publica:art-27:002", "art-27", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-defensoria-publica:art-28:001", "art-28", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-defensoria-publica:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .diasHabiles, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelo_ley_organica_de_la_procuraduria_general_del_estado : ModeloNorma :=
  { slug := "ley-organica-de-la-procuraduria-general-del-estado"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 25
    totalUnidadesVigentes := 23
    articulosEjecutables := ["art-5", "art-6", "art-9", "art-10", "art-12", "disposicion-general-segunda"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-7", "art-8", "art-11", "art-14", "art-15", "disposicion-general-primera", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-septima"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-final-primera", "disposicion-final-segunda"]
    reglas := [
      ⟨"ley-organica-de-la-procuraduria-general-del-estado:art-5:001", "art-5", .umbral, "general", .centavosUsd, (some ⟨.gt, 2000000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-de-la-procuraduria-general-del-estado:art-5:002", "art-5", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-procuraduria-general-del-estado:art-6:001", "art-6", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-procuraduria-general-del-estado:art-9:001", "art-9", .plazo, "general", .diasHabiles, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-procuraduria-general-del-estado:art-9:002", "art-9", .plazo, "general", .diasHabiles, (some ⟨.gt, 20, 1⟩), none, false, false, "después de"⟩,
      ⟨"ley-organica-de-la-procuraduria-general-del-estado:art-10:001", "art-10", .plazo, "general", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-procuraduria-general-del-estado:art-12:001", "art-12", .umbral, "administracion", .centavosUsd, (some ⟨.gt, 2000000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-de-la-procuraduria-general-del-estado:disposicion-general-segunda:001", "disposicion-general-segunda", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_organica_de_personal_y_disciplina_de_las_fuerzas_armadas : ModeloNorma :=
  { slug := "ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 293
    totalUnidadesVigentes := 293
    articulosEjecutables := ["art-16", "art-17", "art-20", "art-21", "art-22", "art-29", "art-30", "art-32", "art-33", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-45", "art-47", "art-52", "art-59", "art-61", "art-62", "art-63", "art-67", "art-77", "art-78", "art-79", "art-80", "art-81", "art-85", "art-86", "art-87", "art-91", "art-102", "art-104", "art-106", "art-107", "art-110", "art-111", "art-113", "art-114", "art-115", "art-117", "art-119", "art-120", "art-129", "art-130", "art-134", "art-135", "art-136", "art-156", "art-157", "art-158", "art-160", "art-162", "art-164", "art-165", "art-170", "art-170-1", "art-173", "art-180", "art-181", "art-182", "art-184", "art-185", "art-188", "art-189", "art-194", "art-195", "art-196", "art-198", "art-199", "art-202", "art-203", "art-205", "art-211", "art-212", "art-213", "art-214", "art-215", "art-216", "art-219", "art-222", "art-223", "art-225", "art-236", "art-237", "art-238", "art-239", "art-246", "art-249", "art-250", "art-251", "art-252", "art-253", "art-254", "art-255", "art-257", "art-258", "art-259", "art-260", "art-262", "art-264", "disposicion-general-quinta", "disposicion-general-undecima", "disposicion-general-duodecima", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-cuarta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-18", "art-19", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-31", "art-34", "art-43", "art-44", "art-46", "art-48", "art-49", "art-50", "art-51", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-60", "art-64", "art-65", "art-66", "art-68", "art-69", "art-70", "art-71", "art-72", "art-73", "art-76", "art-82", "art-83", "art-84", "art-88", "art-89", "art-90", "art-92", "art-93", "art-94", "art-96", "art-97", "art-98", "art-99", "art-101", "art-105", "art-108", "art-109", "art-112", "art-116", "art-118", "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-131", "art-132", "art-133", "art-137", "art-138", "art-139", "art-140", "art-141", "art-142", "art-143", "art-144", "art-145", "art-146", "art-147", "art-148", "art-149", "art-150", "art-151", "art-152", "art-153", "art-154", "art-155", "art-159", "art-161", "art-163", "art-166", "art-167", "art-168", "art-169", "art-171", "art-172", "art-174", "art-175", "art-176", "art-177", "art-178", "art-179", "art-183", "art-186", "art-187", "art-190", "art-191", "art-192", "art-193", "art-197", "art-200", "art-201", "art-204", "art-206", "art-207", "art-208", "art-209", "art-210", "art-217", "art-218", "art-220", "art-221", "art-224", "art-226", "art-227", "art-228", "art-229", "art-230", "art-231", "art-232", "art-233", "art-234", "art-235", "art-240", "art-241", "art-242", "art-243", "art-244", "art-245", "art-247", "art-248", "art-256", "art-261", "art-263", "art-265", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena", "disposicion-general-decima", "disposicion-general-decimo-tercera", "disposicion-general-decimo-cuarta"]
    articulosEstructurales := ["art-74", "art-75", "art-95", "art-100", "art-103", "disposicion-transitoria-tercera", "disposicion-transitoria-quinta", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-16:001", "art-16", .umbral, "general", .anios, (some ⟨.gt, 18, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-16:002", "art-16", .umbral, "general", .anios, none, (some ⟨.lt, 22, 1⟩), false, false, "no cumplido"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-16:003", "art-16", .umbral, "general", .anios, none, (some ⟨.lt, 30, 1⟩), false, false, "no cumplido"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-16:004", "art-16", .umbral, "general", .anios, none, (some ⟨.le, 35, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-17:001", "art-17", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-20:001", "art-20", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-21:001", "art-21", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "rótulo máximo"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-22:001", "art-22", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-29:001", "art-29", .plazo, "general", .meses, none, (some ⟨.le, 1, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-30:001", "art-30", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-32:001", "art-32", .plazo, "general", .meses, none, (some ⟨.le, 1, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-33:001", "art-33", .plazo, "militar_policial", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-35:001", "art-35", .plazo, "general", .meses, none, (some ⟨.le, 1, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-36:001", "art-36", .plazo, "militar_policial", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-37:001", "art-37", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-38:001", "art-38", .plazo, "general", .meses, none, (some ⟨.le, 1, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-39:001", "art-39", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-40:001", "art-40", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-41:001", "art-41", .plazo, "general", .meses, none, (some ⟨.le, 1, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-42:001", "art-42", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-45:001", "art-45", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-47:001", "art-47", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-47:002", "art-47", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-52:001", "art-52", .plazo, "militar_policial", .meses, (some ⟨.ge, 12, 1⟩), (some ⟨.le, 24, 1⟩), false, true, "al menos"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-59:001", "art-59", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "limitado a"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-61:001", "art-61", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-62:001", "art-62", .plazo, "militar_policial", .anios, none, (some ⟨.le, 4, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-63:001", "art-63", .plazo, "administracion", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-67:001", "art-67", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-77:001", "art-77", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-78:001", "art-78", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-79:001", "art-79", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-80:001", "art-80", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-81:001", "art-81", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-85:001", "art-85", .tasa, "militar_policial", .puntosBase, (some ⟨.gt, 3000, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-85:002", "art-85", .plazo, "general", .dias, none, (some ⟨.lt, 30, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-86:001", "art-86", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-86:002", "art-86", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-86:003", "art-86", .plazo, "general", .anios, (some ⟨.eq, 28, 1⟩), (some ⟨.eq, 28, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-86:004", "art-86", .plazo, "general", .anios, (some ⟨.eq, 26, 1⟩), (some ⟨.eq, 26, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-87:001", "art-87", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-91:001", "art-91", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-102:001", "art-102", .tasa, "general", .puntosBase, (some ⟨.eq, 7000, 1⟩), (some ⟨.eq, 7000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-104:001", "art-104", .plazo, "general", .meses, none, (some ⟨.lt, 3, 1⟩), false, false, "menos de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-104:002", "art-104", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-104:003", "art-104", .plazo, "militar_policial", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-106:001", "art-106", .plazo, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-107:001", "art-107", .plazo, "militar_policial", .anios, (some ⟨.ge, 5, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-110:001", "art-110", .plazo, "militar_policial", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-111:001", "art-111", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-113:001", "art-113", .plazo, "general", .dias, (some ⟨.gt, 60, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-113:002", "art-113", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-113:003", "art-113", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-113:004", "art-113", .plazo, "militar_policial", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-114:001", "art-114", .plazo, "militar_policial", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-114:002", "art-114", .plazo, "militar_policial", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-115:001", "art-115", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-115:002", "art-115", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-117:001", "art-117", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-119:001", "art-119", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-119:002", "art-119", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-119:003", "art-119", .plazo, "general", .anios, none, (some ⟨.lt, 5, 1⟩), false, false, "menos de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-120:001", "art-120", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-129:001", "art-129", .plazo, "militar_policial", .dias, (some ⟨.ge, 90, 1⟩), none, false, true, "de anticipación"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-130:001", "art-130", .plazo, "general", .dias, (some ⟨.ge, 60, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-134:001", "art-134", .plazo, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-134:002", "art-134", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-135:001", "art-135", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-135:002", "art-135", .plazo, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-135:003", "art-135", .plazo, "general", .anios, (some ⟨.eq, 7, 1⟩), (some ⟨.eq, 7, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-135:004", "art-135", .plazo, "general", .anios, (some ⟨.eq, 7, 1⟩), (some ⟨.eq, 7, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-135:005", "art-135", .plazo, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-135:006", "art-135", .plazo, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-135:007", "art-135", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-135:008", "art-135", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-135:009", "art-135", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-135:010", "art-135", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-135:011", "art-135", .plazo, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-135:012", "art-135", .plazo, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-135:013", "art-135", .plazo, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-135:014", "art-135", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-136:001", "art-136", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-136:002", "art-136", .plazo, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-136:003", "art-136", .plazo, "general", .anios, (some ⟨.eq, 7, 1⟩), (some ⟨.eq, 7, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-136:004", "art-136", .plazo, "general", .anios, (some ⟨.eq, 7, 1⟩), (some ⟨.eq, 7, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-136:005", "art-136", .plazo, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-136:006", "art-136", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-136:007", "art-136", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-136:008", "art-136", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-136:009", "art-136", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-136:010", "art-136", .plazo, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-136:011", "art-136", .plazo, "general", .anios, (some ⟨.eq, 7, 1⟩), (some ⟨.eq, 7, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-136:012", "art-136", .plazo, "general", .anios, (some ⟨.eq, 7, 1⟩), (some ⟨.eq, 7, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-136:013", "art-136", .plazo, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-136:014", "art-136", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-156:001", "art-156", .plazo, "militar_policial", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-156:002", "art-156", .plazo, "militar_policial", .dias, (some ⟨.ge, 30, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-157:001", "art-157", .plazo, "militar_policial", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-157:002", "art-157", .plazo, "militar_policial", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-157:003", "art-157", .plazo, "militar_policial", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-158:001", "art-158", .plazo, "militar_policial", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-160:001", "art-160", .plazo, "militar_policial", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "no mayor"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-162:001", "art-162", .plazo, "militar_policial", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-162:002", "art-162", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-164:001", "art-164", .plazo, "militar_policial", .otra, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-164:002", "art-164", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-164:003", "art-164", .plazo, "militar_policial", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-164:004", "art-164", .plazo, "general", .dias, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-164:005", "art-164", .plazo, "general", .dias, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-164:006", "art-164", .plazo, "general", .dias, (some ⟨.eq, 25, 1⟩), (some ⟨.eq, 25, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-164:007", "art-164", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-164:008", "art-164", .plazo, "militar_policial", .dias, (some ⟨.eq, 25, 1⟩), (some ⟨.eq, 25, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-164:009", "art-164", .plazo, "militar_policial", .dias, none, (some ⟨.le, 8, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-164:010", "art-164", .plazo, "general", .dias, none, (some ⟨.le, 8, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-164:011", "art-164", .plazo, "general", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-164:012", "art-164", .plazo, "general", .dias, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-164:013", "art-164", .plazo, "militar_policial", .horas, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-165:001", "art-165", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-170:001", "art-170", .prohibicion, "militar_policial", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-170-1:001", "art-170-1", .prohibicion, "militar_policial", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-173:001", "art-173", .tasa, "administracion", .puntosBase, (some ⟨.ge, 2500, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-180:001", "art-180", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-181:001", "art-181", .umbral, "administracion", .anios, none, (some ⟨.le, 15, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-182:001", "art-182", .plazo, "general", .horas, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-182:002", "art-182", .plazo, "general", .meses, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-184:001", "art-184", .plazo, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-185:001", "art-185", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-188:001", "art-188", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-189:001", "art-189", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-194:001", "art-194", .umbral, "trabajador", .sbu, none, (some ⟨.le, 15, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-194:002", "art-194", .umbral, "trabajador", .sbu, none, (some ⟨.le, 100, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-195:001", "art-195", .plazo, "general", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-195:002", "art-195", .umbral, "general", .sbu, (some ⟨.gt, 15, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-196:001", "art-196", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-196:002", "art-196", .plazo, "militar_policial", .dias, (some ⟨.gt, 3, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-198:001", "art-198", .plazo, "militar_policial", .dias, (some ⟨.ge, 1, 1⟩), (some ⟨.le, 5, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-199:001", "art-199", .plazo, "militar_policial", .dias, (some ⟨.ge, 3, 1⟩), (some ⟨.le, 5, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-202:001", "art-202", .plazo, "militar_policial", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-202:002", "art-202", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-202:003", "art-202", .plazo, "militar_policial", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-202:004", "art-202", .plazo, "general", .meses, none, (some ⟨.le, 1, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-203:001", "art-203", .plazo, "militar_policial", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-203:002", "art-203", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-203:003", "art-203", .plazo, "militar_policial", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-203:004", "art-203", .plazo, "general", .meses, none, (some ⟨.le, 1, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-205:001", "art-205", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-211:001", "art-211", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-212:001", "art-212", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 4, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-213:001", "art-213", .plazo, "general", .dias, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-213:002", "art-213", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 2, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-213:003", "art-213", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 6, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-213:004", "art-213", .plazo, "general", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-213:005", "art-213", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-214:001", "art-214", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "limitado a"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-215:001", "art-215", .plazo, "juez", .diasHabiles, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-215:002", "art-215", .tasa, "juez", .puntosBase, none, (some ⟨.le, 5000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-215:003", "art-215", .plazo, "juez", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-215:004", "art-215", .plazo, "juez", .meses, none, (some ⟨.le, 1, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-216:001", "art-216", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-219:001", "art-219", .plazo, "militar_policial", .dias, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-222:001", "art-222", .plazo, "general", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-223:001", "art-223", .plazo, "administracion", .meses, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-225:001", "art-225", .plazo, "militar_policial", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-236:001", "art-236", .plazo, "general", .horas, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-236:002", "art-236", .plazo, "general", .horas, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-236:003", "art-236", .plazo, "general", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-237:001", "art-237", .plazo, "general", .horas, (some ⟨.gt, 1, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-238:001", "art-238", .plazo, "general", .dias, (some ⟨.gt, 1, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-239:001", "art-239", .plazo, "general", .dias, (some ⟨.ge, 1, 1⟩), (some ⟨.le, 2, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-239:002", "art-239", .plazo, "general", .dias, (some ⟨.ge, 3, 1⟩), (some ⟨.le, 4, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-246:001", "art-246", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-246:002", "art-246", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-246:003", "art-246", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-249:001", "art-249", .prohibicion, "juez", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-250:001", "art-250", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-251:001", "art-251", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-252:001", "art-252", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-253:001", "art-253", .plazo, "general", .dias, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-253:002", "art-253", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-253:003", "art-253", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 6, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-253:004", "art-253", .plazo, "general", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-253:005", "art-253", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-254:001", "art-254", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-255:001", "art-255", .plazo, "juez", .diasHabiles, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-255:002", "art-255", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-255:003", "art-255", .plazo, "juez", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-255:004", "art-255", .plazo, "juez", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-257:001", "art-257", .plazo, "general", .diasHabiles, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-257:002", "art-257", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-257:003", "art-257", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-258:001", "art-258", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-258:002", "art-258", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-259:001", "art-259", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-259:002", "art-259", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-260:001", "art-260", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-260:002", "art-260", .plazo, "general", .diasHabiles, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-262:001", "art-262", .plazo, "general", .meses, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-262:002", "art-262", .plazo, "general", .meses, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-262:003", "art-262", .plazo, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-262:004", "art-262", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-262:005", "art-262", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-264:001", "art-264", .plazo, "general", .dias, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-264:002", "art-264", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-264:003", "art-264", .plazo, "general", .dias, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-264:004", "art-264", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-264:005", "art-264", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:disposicion-general-quinta:001", "disposicion-general-quinta", .plazo, "militar_policial", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:disposicion-general-undecima:001", "disposicion-general-undecima", .umbral, "trabajador", .sbu, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:disposicion-general-undecima:002", "disposicion-general-undecima", .umbral, "trabajador", .sbu, none, (some ⟨.le, 15000, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:disposicion-general-undecima:003", "disposicion-general-undecima", .plazo, "militar_policial", .anios, (some ⟨.gt, 5, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:disposicion-general-duodecima:001", "disposicion-general-duodecima", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "militar_policial", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "militar_policial", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .umbral, "militar_policial", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "militar_policial", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_prevencion_deteccion_y_combate_del_delito_de_lavado_de_activos_y_de_la_financiacion_de_otros_delitos : ModeloNorma :=
  { slug := "ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 118
    totalUnidadesVigentes := 115
    articulosEjecutables := ["art-13", "art-17-2", "art-17-3", "art-19", "art-23", "art-23-3", "art-29", "art-33", "art-45", "art-48", "art-48-1", "art-52", "art-55-innum-1", "art-56", "art-57", "art-58", "art-59", "art-67", "art-79", "art-80", "art-81", "art-84", "art-85", "art-87", "art-88", "art-92", "art-93", "disposicion-transitoria-primera", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-final-unica"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-14", "art-15", "art-16", "art-17", "art-18", "art-21", "art-22", "art-23-1", "art-23-2", "art-24", "art-25", "art-26", "art-27", "art-28", "art-30", "art-31", "art-32", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-46", "art-47", "art-49", "art-50", "art-51", "art-53", "art-54", "art-55", "art-60", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-68", "art-69", "art-70", "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-82", "art-83", "art-86", "art-89", "art-90", "art-91", "art-94", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"]
    articulosEstructurales := ["art-4", "disposicion-transitoria-segunda", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-derogatoria-unica"]
    reglas := [
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-13:001", "art-13", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 3⟩), (some ⟨.eq, 10000, 3⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-13:002", "art-13", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-17-2:001", "art-17-2", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-17-3:001", "art-17-3", .plazo, "general", .horas, none, (some ⟨.le, 72, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-17-3:002", "art-17-3", .plazo, "general", .dias, none, (some ⟨.le, 8, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-17-3:003", "art-17-3", .plazo, "juez", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-19:001", "art-19", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-19:002", "art-19", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-23:001", "art-23", .plazo, "general", .anios, (some ⟨.gt, 10, 1⟩), none, false, false, "después de"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-23-3:001", "art-23-3", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-29:001", "art-29", .umbral, "general", .centavosUsd, (some ⟨.ge, 1000000, 1⟩), none, false, false, "igual o mayor"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-33:001", "art-33", .umbral, "general", .centavosUsd, (some ⟨.gt, 1000000, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-45:001", "art-45", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-45:002", "art-45", .plazo, "general", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-48:001", "art-48", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-48-1:001", "art-48-1", .plazo, "institucion_financiera", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-48-1:002", "art-48-1", .plazo, "juez", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-52:001", "art-52", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-55-innum-1:001", "art-55-innum-1", .plazo, "juez", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-56:001", "art-56", .plazo, "general", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-57:001", "art-57", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-57:002", "art-57", .plazo, "general", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-58:001", "art-58", .plazo, "general", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-58:002", "art-58", .umbral, "general", .centavosUsd, (some ⟨.ge, 1000000, 1⟩), none, false, false, "igual o mayor"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-58:003", "art-58", .plazo, "general", .meses, none, (some ⟨.le, 1, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-58:004", "art-58", .plazo, "general", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-59:001", "art-59", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-67:001", "art-67", .obligacion, "beneficiario", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-79:001", "art-79", .sancion, "trabajador", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 1000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-80:001", "art-80", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-80:002", "art-80", .sancion, "trabajador", .sbu, (some ⟨.ge, 1100, 1⟩), (some ⟨.le, 2000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-81:001", "art-81", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-81:002", "art-81", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-81:003", "art-81", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-81:004", "art-81", .sancion, "trabajador", .sbu, (some ⟨.ge, 2100, 1⟩), (some ⟨.le, 4000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-84:001", "art-84", .umbral, "general", .centavosUsd, (some ⟨.gt, 1000000, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-85:001", "art-85", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-87:001", "art-87", .sancion, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-88:001", "art-88", .sancion, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-92:001", "art-92", .tasa, "persona_natural", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-93:001", "art-93", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-93:002", "art-93", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:disposicion-final-unica:001", "disposicion-final-unica", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_prevencion_integral_del_fenomeno_socio_economico : ModeloNorma :=
  { slug := "ley-organica-de-prevencion-integral-del-fenomeno-socio-economico"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 83
    totalUnidadesVigentes := 83
    articulosEjecutables := ["art-4", "art-5", "art-7", "art-14", "art-17-1", "art-21", "art-21-2", "art-24", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-39", "art-42", "art-43", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-sexta", "disposicion-transitoria-primera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-septima", "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-septima", "disposicion-final-unica"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-6", "art-8", "art-9", "art-9-1", "art-10", "art-11", "art-12", "art-13", "art-15", "art-16", "art-17", "art-17-2", "art-18", "art-19", "art-20", "art-21-1", "art-21-3", "art-22", "art-23", "art-25", "art-26", "art-27", "art-28", "art-29", "art-37", "art-38", "art-40", "art-41", "disposicion-general-primera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena"]
    articulosEstructurales := ["disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-sexta", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera", "disposicion-derogatoria-cuarta"]
    reglas := [
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-4:001", "art-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-5:001", "art-5", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-7:001", "art-7", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-14:001", "art-14", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-17-1:001", "art-17-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-21:001", "art-21", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, true, "periodicidad"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-21-2:001", "art-21-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-24:001", "art-24", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-30:001", "art-30", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-30:002", "art-30", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-30:003", "art-30", .sancion, "trabajador", .sbu, (some ⟨.ge, 300, 1⟩), (some ⟨.le, 500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-31:001", "art-31", .plazo, "general", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-31:002", "art-31", .sancion, "trabajador", .sbu, (some ⟨.ge, 300, 1⟩), (some ⟨.le, 500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-32:001", "art-32", .sancion, "trabajador", .sbu, (some ⟨.ge, 300, 1⟩), (some ⟨.le, 500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-33:001", "art-33", .sancion, "trabajador", .sbu, (some ⟨.ge, 500, 1⟩), (some ⟨.le, 1000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-34:001", "art-34", .plazo, "general", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-34:002", "art-34", .sancion, "trabajador", .sbu, (some ⟨.ge, 300, 1⟩), (some ⟨.le, 500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-35:001", "art-35", .sancion, "trabajador", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 1000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-36:001", "art-36", .sancion, "trabajador", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 1000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-39:001", "art-39", .plazo, "general", .dias, (some ⟨.ge, 1, 1⟩), (some ⟨.le, 8, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-42:001", "art-42", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-42:002", "art-42", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-42:003", "art-42", .plazo, "general", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-42:004", "art-42", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-42:005", "art-42", .plazo, "general", .diasHabiles, none, (some ⟨.le, 8, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-42:006", "art-42", .plazo, "general", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-42:007", "art-42", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-42:008", "art-42", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-43:001", "art-43", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:art-43:002", "art-43", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:disposicion-general-segunda:001", "disposicion-general-segunda", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:disposicion-general-tercera:001", "disposicion-general-tercera", .tasa, "general", .puntosBase, none, (some ⟨.lt, 100, 1⟩), false, false, "inferior"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:disposicion-general-sexta:001", "disposicion-general-sexta", .plazo, "general", .horas, (some ⟨.eq, 72, 1⟩), (some ⟨.eq, 72, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:disposicion-general-sexta:002", "disposicion-general-sexta", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:disposicion-general-sexta:003", "disposicion-general-sexta", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:disposicion-transitoria-decima-quinta:001", "disposicion-transitoria-decima-quinta", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:disposicion-transitoria-decima-sexta:001", "disposicion-transitoria-decima-sexta", .plazo, "general", .dias, none, (some ⟨.le, 15, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:disposicion-transitoria-decima-septima:001", "disposicion-transitoria-decima-septima", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-integral-del-fenomeno-socio-economico:disposicion-final-unica:001", "disposicion-final-unica", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_prevencion_y_sancion_de_la_violencia_en_el_deport : ModeloNorma :=
  { slug := "ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 38
    totalUnidadesVigentes := 38
    articulosEjecutables := ["art-9", "art-10", "art-12", "art-15", "art-16", "art-26", "art-27", "art-30", "art-31", "art-32", "disposicion-general-segunda", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-11", "art-13", "art-14", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-28", "art-29", "disposicion-general-primera"]
    articulosEstructurales := ["disposicion-reformatoria-primera"]
    reglas := [
      ⟨"ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport:art-9:001", "art-9", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport:art-10:001", "art-10", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport:art-12:001", "art-12", .plazo, "general", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport:art-12:002", "art-12", .plazo, "general", .diasHabiles, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport:art-15:001", "art-15", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport:art-16:001", "art-16", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport:art-26:001", "art-26", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport:art-27:001", "art-27", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport:art-30:001", "art-30", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport:art-31:001", "art-31", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport:art-32:001", "art-32", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport:disposicion-general-segunda:001", "disposicion-general-segunda", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .diasHabiles, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .diasHabiles, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_transporte_terrestre_transito_y_seguridad_vial : ModeloNorma :=
  { slug := "ley-organica-de-transporte-terrestre-transito-y-seguridad-vial"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 525
    totalUnidadesVigentes := 403
    articulosEjecutables := ["art-4-a", "art-5", "art-18", "art-28", "art-30", "art-30-1-c", "art-30-2", "art-30-3", "art-30-3-a", "art-30-4", "art-47", "art-48", "art-49-a-1", "art-49-a-2", "art-49-a-3", "art-56", "art-57", "art-57-1", "art-58", "art-61", "art-62", "art-64-a", "art-64-b", "art-64-d", "art-64-g", "art-64-i", "art-64-j", "art-65", "art-65-a", "art-72", "art-73", "art-75", "art-77-a", "art-77-b", "art-77-c", "art-77-d", "art-78", "art-79", "art-79-a", "art-79-1", "art-80", "art-81", "art-82", "art-83", "art-84-a", "art-85-a", "art-85-b", "art-86", "art-86-a", "art-86-c", "art-86-f", "art-88", "art-90", "art-92", "art-93", "art-94", "art-96", "art-96-a", "art-97", "art-98", "art-98-a", "art-98-c", "art-100", "art-101", "art-101-a", "art-101-1", "art-102", "art-103", "art-104", "art-105", "art-163", "art-165-1", "art-179", "art-179-a", "art-179-b", "art-181", "art-181-1", "art-182", "art-183", "art-186", "art-188-a", "art-191", "art-193", "art-194", "art-196-a", "art-196-b", "art-196-c", "art-199", "art-201", "art-203", "art-204", "art-204-c", "art-207", "art-209", "art-211", "art-214-b", "art-214-c", "art-214-d", "art-214-e", "art-214-f", "art-214-k", "art-214-n", "art-214-z", "art-214-z-1", "art-235-a", "art-240", "disposicion-general-quinta", "disposicion-general-decimasegunda", "disposicion-general-decimaquinta", "disposicion-general-decimaoctava", "disposicion-general-decimanovena", "disposicion-general-vigesima", "disposicion-general-vigesimaprimera", "disposicion-general-vigesimaquinta", "disposicion-general-vigesima-septima", "disposicion-general-trigesima-cuarta", "disposicion-general-cuadragesima", "disposicion-general-cuadragesima-primera", "disposicion-general-cuadragesima-segunda", "disposicion-general-cuadragesima-tercera", "disposicion-general-cuadragesima-quinta", "disposicion-general-cuadragesima-octava", "disposicion-general-quincuagesima-quinta", "disposicion-general-sexagesima-quinta", "disposicion-general-sexagesima-sexta", "disposicion-transitoria-quinta", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-septima", "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesima-sexta", "disposicion-transitoria-vigesima-septima", "disposicion-transitoria-vigesima-octava", "disposicion-transitoria-vigesima-novena", "disposicion-transitoria-trigesima", "disposicion-transitoria-trigesima-primera", "disposicion-transitoria-trigesima-tercera", "disposicion-transitoria-trigesima-cuarta", "disposicion-transitoria-trigesima-sexta", "disposicion-transitoria-trigesima-septima", "disposicion-transitoria-trigesima-octava", "disposicion-transitoria-trigesima-novena", "disposicion-transitoria-cuadragesima", "disposicion-transitoria-cuadragesima-primera", "disposicion-transitoria-cuadragesima-segunda", "disposicion-transitoria-cuadragesima-tercera", "disposicion-transitoria-cuadragesima-cuarta", "disposicion-transitoria-cuadragesima-quinta", "disposicion-transitoria-cuadragesima-sexta", "disposicion-transitoria-cuadragesima-septima", "disposicion-transitoria-cuadragesima-octava", "disposicion-transitoria-cuadragesima-novena", "disposicion-transitoria-quincuagesima", "disposicion-transitoria-quincuagesima-primera", "disposicion-transitoria-quincuagesima-segunda", "disposicion-transitoria-quincuagesima-tercera", "disposicion-transitoria-quincuagesima-cuarta", "disposicion-transitoria-quincuagesima-quinta", "disposicion-transitoria-quincuagesima-septima", "disposicion-transitoria-quincuagesima-octava", "disposicion-transitoria-quincuagesima-novena", "disposicion-transitoria-sexagesima", "disposicion-transitoria-sexagesima-primera", "disposicion-transitoria-sexagesima-segunda", "disposicion-transitoria-sexagesima-tercera", "disposicion-transitoria-sexagesima-cuarta", "disposicion-transitoria-sexagesima-quinta", "disposicion-transitoria-sexagesima-sexta", "disposicion-transitoria-sexagesima-septima", "disposicion-transitoria-sexagesima-octava", "disposicion-transitoria-sexagesima-novena", "disposicion-transitoria-septuagesima", "disposicion-transitoria-septuagesima-segunda", "disposicion-transitoria-septuagesima-cuarta", "disposicion-transitoria-septuagesima-quinta", "disposicion-transitoria-septuagesima-sexta", "disposicion-transitoria-septuagesima-octava", "disposicion-transitoria-septuagesima-novena", "disposicion-transitoria-octogesima", "disposicion-transitoria-octogesima-primera", "disposicion-transitoria-octogesima-tercera", "disposicion-transitoria-octogesima-quinta", "disposicion-final-primera-2", "disposicion-final-segunda-2", "disposicion-final-tercera-2", "disposicion-final-cuarta", "disposicion-final-quinta", "disposicion-final-sexta", "disposicion-final-primera-3", "disposicion-final-unica-2"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-3-a", "art-4", "art-6", "art-7", "art-8", "art-9", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-19", "art-21", "art-23", "art-24", "art-25", "art-27", "art-27-a", "art-30-1", "art-30-1-a", "art-30-1-b", "art-30-5", "art-46", "art-47-a", "art-48-a", "art-49", "art-49-a-4", "art-49-a-5", "art-50", "art-51", "art-52", "art-53", "art-54", "art-55", "art-56-a", "art-58-1", "art-59", "art-60", "art-62-a", "art-64", "art-64-e", "art-64-f", "art-64-h", "art-66", "art-67", "art-68", "art-69", "art-70", "art-71", "art-72-1", "art-73-a", "art-76", "art-77", "art-77-e", "art-77-f", "art-79-2", "art-82-1", "art-83-a", "art-84", "art-85", "art-86-innum-1", "art-86-d", "art-86-e", "art-87", "art-89", "art-91", "art-95", "art-98-b", "art-99", "art-101-b", "art-147", "art-147-a", "art-148", "art-164", "art-165", "art-166", "art-184", "art-185", "art-187", "art-188", "art-189", "art-190", "art-192-1", "art-195", "art-196", "art-197", "art-198", "art-200", "art-202", "art-204-a", "art-204-b", "art-204-d", "art-204-e", "art-205", "art-206", "art-206-a", "art-208", "art-212", "art-213", "art-214", "art-214-a", "art-214-g", "art-214-h", "art-214-i", "art-214-j", "art-214-m", "art-214-o", "art-214-p", "art-214-q", "art-214-r", "art-214-s", "art-214-t", "art-214-u", "art-214-v", "art-214-w", "art-214-x", "art-214-y", "art-214-z-innum-1", "art-234", "art-235", "art-237", "art-240-b", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-novena", "disposicion-general-decimatercera", "disposicion-general-decimaseptima", "disposicion-general-vigesimasegunda", "disposicion-general-vigesimatercera", "disposicion-general-vigesimacuarta", "disposicion-general-vigesima-sexta", "disposicion-general-vigesima-novena", "disposicion-general-trigesima", "disposicion-general-trigesima-primera", "disposicion-general-trigesima-segunda", "disposicion-general-trigesima-sexta", "disposicion-general-trigesima-septima", "disposicion-general-trigesima-octava", "disposicion-general-trigesima-novena", "disposicion-general-cuadragesima-cuarta", "disposicion-general-cuadragesima-sexta", "disposicion-general-cuadragesima-septima", "disposicion-general-cuadragesima-novena", "disposicion-general-quincuagesima", "disposicion-general-quincuagesima-primera", "disposicion-general-quincuagesima-segunda", "disposicion-general-quincuagesima-cuarta", "disposicion-general-quincuagesima-sexta", "disposicion-general-quincuagesima-septima", "disposicion-general-quincuagesima-octava", "disposicion-general-quincuagesima-novena", "disposicion-general-sexagesima", "disposicion-general-sexagesima-primera", "disposicion-general-sexagesima-segunda", "disposicion-general-sexagesima-tercera", "disposicion-general-sexagesima-cuarta", "disposicion-general-sexagesima-septima", "disposicion-general-sexagesima-octava"]
    articulosEstructurales := ["art-20", "art-22", "art-29", "art-49-a", "art-64-c", "art-74", "art-210", "art-214-l", "art-238", "art-239", "art-240-a", "disposicion-general-vigesima-octava", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-octava", "disposicion-transitoria-vigesima-primera", "disposicion-transitoria-vigesima-segunda", "disposicion-transitoria-vigesima-tercera", "disposicion-transitoria-vigesima-cuarta", "disposicion-transitoria-vigesima-quinta", "disposicion-transitoria-trigesima-segunda", "disposicion-transitoria-quincuagesima-sexta", "disposicion-transitoria-septuagesima-primera", "disposicion-transitoria-septuagesima-tercera", "disposicion-transitoria-septuagesima-septima", "disposicion-transitoria-octogesima-segunda", "disposicion-transitoria-octogesima-cuarta", "disposicion-transitoria-unica", "disposicion-transitoria-primera-2", "disposicion-transitoria-segunda-2", "disposicion-transitoria-tercera-2", "disposicion-final-primera", "disposicion-final-segunda", "disposicion-final-tercera", "disposicion-final-unica", "disposicion-final-unica-3"]
    reglas := [
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-4-a:001", "art-4-a", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-5:001", "art-5", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-18:001", "art-18", .prohibicion, "militar_policial", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-28:001", "art-28", .plazo, "general", .anios, (some ⟨.ge, 4, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-28:002", "art-28", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-30:001", "art-30", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-30-1-c:001", "art-30-1-c", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-30-2:001", "art-30-2", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-30-3:001", "art-30-3", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-30-3-a:001", "art-30-3-a", .plazo, "administracion", .dias, (some ⟨.ge, 20, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-30-4:001", "art-30-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-47:001", "art-47", .plazo, "administracion", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-48:001", "art-48", .umbral, "general", .anios, (some ⟨.gt, 65, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-49-a-1:001", "art-49-a-1", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-49-a-1:002", "art-49-a-1", .sancion, "trabajador", .sbu, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-49-a-1:003", "art-49-a-1", .plazo, "trabajador", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-49-a-2:001", "art-49-a-2", .sancion, "trabajador", .sbu, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-49-a-2:002", "art-49-a-2", .plazo, "trabajador", .dias, none, (some ⟨.le, 45, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-49-a-2:003", "art-49-a-2", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-49-a-3:001", "art-49-a-3", .plazo, "trabajador", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-49-a-3:002", "art-49-a-3", .sancion, "trabajador", .sbu, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-49-a-3:003", "art-49-a-3", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-56:001", "art-56", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-57:001", "art-57", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-57-1:001", "art-57-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-58:001", "art-58", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-61:001", "art-61", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-62:001", "art-62", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-64-a:001", "art-64-a", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-64-b:001", "art-64-b", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-64-d:001", "art-64-d", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-64-g:001", "art-64-g", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-64-i:001", "art-64-i", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-64-j:001", "art-64-j", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-65:001", "art-65", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-65-a:001", "art-65-a", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-72:001", "art-72", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-73:001", "art-73", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-75:001", "art-75", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-77-a:001", "art-77-a", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-77-b:001", "art-77-b", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-77-b:002", "art-77-b", .sancion, "trabajador", .sbu, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-77-b:003", "art-77-b", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-77-c:001", "art-77-c", .sancion, "trabajador", .sbu, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-77-c:002", "art-77-c", .plazo, "trabajador", .dias, none, (some ⟨.le, 20, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-77-c:003", "art-77-c", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-77-d:001", "art-77-d", .plazo, "trabajador", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-77-d:002", "art-77-d", .sancion, "trabajador", .sbu, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-77-d:003", "art-77-d", .plazo, "persona_juridica", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-78:001", "art-78", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-79:001", "art-79", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-79-a:001", "art-79-a", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-79-1:001", "art-79-1", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-80:001", "art-80", .sancion, "trabajador", .sbu, (some ⟨.eq, 400, 1⟩), (some ⟨.eq, 400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-80:002", "art-80", .plazo, "administracion", .dias, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-80:003", "art-80", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-81:001", "art-81", .sancion, "trabajador", .sbu, (some ⟨.eq, 600, 1⟩), (some ⟨.eq, 600, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-81:002", "art-81", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-82:001", "art-82", .sancion, "trabajador", .sbu, (some ⟨.eq, 800, 1⟩), (some ⟨.eq, 800, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-82:002", "art-82", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-83:001", "art-83", .plazo, "administracion", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-84-a:001", "art-84-a", .plazo, "administracion", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-85-a:001", "art-85-a", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-85-a:002", "art-85-a", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-85-b:001", "art-85-b", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-86:001", "art-86", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-86-a:001", "art-86-a", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-86-c:001", "art-86-c", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-86-f:001", "art-86-f", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-88:001", "art-88", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-90:001", "art-90", .umbral, "trabajador", .anios, (some ⟨.gt, 16, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-90:002", "art-90", .umbral, "trabajador", .sbu, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-92:001", "art-92", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-93:001", "art-93", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-94:001", "art-94", .umbral, "general", .anios, (some ⟨.gt, 65, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-96:001", "art-96", .umbral, "general", .anios, (some ⟨.ge, 18, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-96:002", "art-96", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-96:003", "art-96", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-96-a:001", "art-96-a", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-97:001", "art-97", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-98:001", "art-98", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-98-a:001", "art-98-a", .plazo, "administracion", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-98-a:002", "art-98-a", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-98-a:003", "art-98-a", .plazo, "general", .dias, (some ⟨.ge, 120, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-98-a:004", "art-98-a", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-98-a:005", "art-98-a", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-98-c:001", "art-98-c", .plazo, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-98-c:002", "art-98-c", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-100:001", "art-100", .plazo, "administracion", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-101:001", "art-101", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-101-a:001", "art-101-a", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-101-1:001", "art-101-1", .plazo, "general", .horas, none, (some ⟨.le, 72, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-102:001", "art-102", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-102:002", "art-102", .plazo, "administracion", .meses, none, (some ⟨.le, 1, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-103:001", "art-103", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-104:001", "art-104", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-105:001", "art-105", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-163:001", "art-163", .plazo, "juez", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-165-1:001", "art-165-1", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-179:001", "art-179", .plazo, "general", .horas, none, (some ⟨.le, 72, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-179-a:001", "art-179-a", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-179-b:001", "art-179-b", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-181:001", "art-181", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-181-1:001", "art-181-1", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-182:001", "art-182", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-183:001", "art-183", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-186:001", "art-186", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-188-a:001", "art-188-a", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-188-a:002", "art-188-a", .tasa, "general", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-188-a:003", "art-188-a", .tasa, "general", .puntosBase, (some ⟨.ge, 4000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-191:001", "art-191", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-193:001", "art-193", .plazo, "general", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-193:002", "art-193", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-194:001", "art-194", .plazo, "administracion", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-194:002", "art-194", .sancion, "general", .sbu, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-194:003", "art-194", .plazo, "general", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-194:004", "art-194", .sancion, "trabajador", .sbu, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-194:005", "art-194", .plazo, "trabajador", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-194:006", "art-194", .umbral, "general", .anios, none, (some ⟨.lt, 18, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-194:007", "art-194", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-194:008", "art-194", .sancion, "trabajador", .sbu, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-194:009", "art-194", .plazo, "trabajador", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-194:010", "art-194", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-196-a:001", "art-196-a", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-196-b:001", "art-196-b", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-196-c:001", "art-196-c", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-199:001", "art-199", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-201:001", "art-201", .umbral, "general", .anios, (some ⟨.gt, 65, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-203:001", "art-203", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-204:001", "art-204", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-204-c:001", "art-204-c", .plazo, "general", .horas, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-207:001", "art-207", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-209:001", "art-209", .plazo, "administracion", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-211:001", "art-211", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-214-b:001", "art-214-b", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-214-c:001", "art-214-c", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-214-d:001", "art-214-d", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-214-e:001", "art-214-e", .tasa, "general", .puntosBase, (some ⟨.ge, 200, 1⟩), none, false, true, "rótulo mínimo"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-214-f:001", "art-214-f", .tasa, "administracion", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-214-k:001", "art-214-k", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-214-n:001", "art-214-n", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-214-z:001", "art-214-z", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-214-z-1:001", "art-214-z-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-235-a:001", "art-235-a", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-235-a:002", "art-235-a", .plazo, "general", .anios, (some ⟨.ge, 4, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-235-a:003", "art-235-a", .plazo, "administracion", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-240:001", "art-240", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-quinta:001", "disposicion-general-quinta", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-quinta:002", "disposicion-general-quinta", .plazo, "general", .anios, (some ⟨.gt, 3, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-decimasegunda:001", "disposicion-general-decimasegunda", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-decimaquinta:001", "disposicion-general-decimaquinta", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-decimaoctava:001", "disposicion-general-decimaoctava", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-decimanovena:001", "disposicion-general-decimanovena", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-vigesima:001", "disposicion-general-vigesima", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-vigesimaprimera:001", "disposicion-general-vigesimaprimera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-vigesimaquinta:001", "disposicion-general-vigesimaquinta", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-vigesima-septima:001", "disposicion-general-vigesima-septima", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-vigesima-septima:002", "disposicion-general-vigesima-septima", .tasa, "administracion", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-trigesima-cuarta:001", "disposicion-general-trigesima-cuarta", .plazo, "general", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-trigesima-cuarta:002", "disposicion-general-trigesima-cuarta", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-cuadragesima:001", "disposicion-general-cuadragesima", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-cuadragesima-primera:001", "disposicion-general-cuadragesima-primera", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-cuadragesima-segunda:001", "disposicion-general-cuadragesima-segunda", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-cuadragesima-tercera:001", "disposicion-general-cuadragesima-tercera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-cuadragesima-quinta:001", "disposicion-general-cuadragesima-quinta", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-cuadragesima-octava:001", "disposicion-general-cuadragesima-octava", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-quincuagesima-quinta:001", "disposicion-general-quincuagesima-quinta", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-sexagesima-quinta:001", "disposicion-general-sexagesima-quinta", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-general-sexagesima-sexta:001", "disposicion-general-sexagesima-sexta", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-decima-primera:001", "disposicion-transitoria-decima-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-decima-quinta:001", "disposicion-transitoria-decima-quinta", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-decima-septima:001", "disposicion-transitoria-decima-septima", .plazo, "general", .meses, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-vigesima:001", "disposicion-transitoria-vigesima", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-vigesima:002", "disposicion-transitoria-vigesima", .plazo, "administracion", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-vigesima-sexta:001", "disposicion-transitoria-vigesima-sexta", .plazo, "general", .anios, none, (some ⟨.le, 4, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-vigesima-septima:001", "disposicion-transitoria-vigesima-septima", .plazo, "administracion", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-vigesima-octava:001", "disposicion-transitoria-vigesima-octava", .plazo, "administracion", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-vigesima-novena:001", "disposicion-transitoria-vigesima-novena", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-trigesima:001", "disposicion-transitoria-trigesima", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-trigesima-primera:001", "disposicion-transitoria-trigesima-primera", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-trigesima-tercera:001", "disposicion-transitoria-trigesima-tercera", .plazo, "general", .diasHabiles, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-trigesima-cuarta:001", "disposicion-transitoria-trigesima-cuarta", .plazo, "administracion", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-trigesima-sexta:001", "disposicion-transitoria-trigesima-sexta", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-trigesima-septima:001", "disposicion-transitoria-trigesima-septima", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 365, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-trigesima-octava:001", "disposicion-transitoria-trigesima-octava", .plazo, "general", .diasHabiles, none, (some ⟨.le, 180, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-trigesima-octava:002", "disposicion-transitoria-trigesima-octava", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-trigesima-novena:001", "disposicion-transitoria-trigesima-novena", .plazo, "general", .diasHabiles, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-cuadragesima:001", "disposicion-transitoria-cuadragesima", .plazo, "general", .diasHabiles, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-cuadragesima-primera:001", "disposicion-transitoria-cuadragesima-primera", .plazo, "persona_natural", .diasHabiles, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-cuadragesima-segunda:001", "disposicion-transitoria-cuadragesima-segunda", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-cuadragesima-tercera:001", "disposicion-transitoria-cuadragesima-tercera", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-cuadragesima-cuarta:001", "disposicion-transitoria-cuadragesima-cuarta", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 240, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-cuadragesima-cuarta:002", "disposicion-transitoria-cuadragesima-cuarta", .plazo, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "desde"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-cuadragesima-quinta:001", "disposicion-transitoria-cuadragesima-quinta", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 240, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-cuadragesima-sexta:001", "disposicion-transitoria-cuadragesima-sexta", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-cuadragesima-septima:001", "disposicion-transitoria-cuadragesima-septima", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 240, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-cuadragesima-octava:001", "disposicion-transitoria-cuadragesima-octava", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 130, 1⟩), false, false, "discrepancia_letras_cifras:130!=180"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-cuadragesima-novena:001", "disposicion-transitoria-cuadragesima-novena", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-quincuagesima:001", "disposicion-transitoria-quincuagesima", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 365, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-quincuagesima-primera:001", "disposicion-transitoria-quincuagesima-primera", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-quincuagesima-segunda:001", "disposicion-transitoria-quincuagesima-segunda", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-quincuagesima-tercera:001", "disposicion-transitoria-quincuagesima-tercera", .plazo, "general", .diasHabiles, none, (some ⟨.le, 365, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-quincuagesima-cuarta:001", "disposicion-transitoria-quincuagesima-cuarta", .plazo, "general", .diasHabiles, none, (some ⟨.le, 60, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-quincuagesima-quinta:001", "disposicion-transitoria-quincuagesima-quinta", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-quincuagesima-septima:001", "disposicion-transitoria-quincuagesima-septima", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-quincuagesima-octava:001", "disposicion-transitoria-quincuagesima-octava", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-quincuagesima-novena:001", "disposicion-transitoria-quincuagesima-novena", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-sexagesima:001", "disposicion-transitoria-sexagesima", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-sexagesima-primera:001", "disposicion-transitoria-sexagesima-primera", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-sexagesima-segunda:001", "disposicion-transitoria-sexagesima-segunda", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-sexagesima-tercera:001", "disposicion-transitoria-sexagesima-tercera", .plazo, "general", .diasHabiles, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-sexagesima-cuarta:001", "disposicion-transitoria-sexagesima-cuarta", .plazo, "general", .diasHabiles, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-sexagesima-quinta:001", "disposicion-transitoria-sexagesima-quinta", .plazo, "militar_policial", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-sexagesima-sexta:001", "disposicion-transitoria-sexagesima-sexta", .plazo, "administracion", .anios, none, (some ⟨.le, 1, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-sexagesima-septima:001", "disposicion-transitoria-sexagesima-septima", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-sexagesima-octava:001", "disposicion-transitoria-sexagesima-octava", .plazo, "administracion", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-sexagesima-novena:001", "disposicion-transitoria-sexagesima-novena", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-septuagesima:001", "disposicion-transitoria-septuagesima", .plazo, "administracion", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-septuagesima-segunda:001", "disposicion-transitoria-septuagesima-segunda", .plazo, "general", .diasHabiles, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-septuagesima-cuarta:001", "disposicion-transitoria-septuagesima-cuarta", .plazo, "administracion", .anios, none, (some ⟨.le, 2, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-septuagesima-quinta:001", "disposicion-transitoria-septuagesima-quinta", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-septuagesima-quinta:002", "disposicion-transitoria-septuagesima-quinta", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-septuagesima-sexta:001", "disposicion-transitoria-septuagesima-sexta", .plazo, "administracion", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-septuagesima-octava:001", "disposicion-transitoria-septuagesima-octava", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-septuagesima-octava:002", "disposicion-transitoria-septuagesima-octava", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-septuagesima-octava:003", "disposicion-transitoria-septuagesima-octava", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-septuagesima-octava:004", "disposicion-transitoria-septuagesima-octava", .plazo, "administracion", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-septuagesima-novena:001", "disposicion-transitoria-septuagesima-novena", .plazo, "persona_natural", .diasHabiles, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-octogesima:001", "disposicion-transitoria-octogesima", .plazo, "administracion", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-octogesima-primera:001", "disposicion-transitoria-octogesima-primera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-octogesima-tercera:001", "disposicion-transitoria-octogesima-tercera", .plazo, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-octogesima-tercera:002", "disposicion-transitoria-octogesima-tercera", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-octogesima-quinta:001", "disposicion-transitoria-octogesima-quinta", .plazo, "persona_natural", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-final-primera-2:001", "disposicion-final-primera-2", .plazo, "administracion", .dias, none, (some ⟨.le, 365, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-final-segunda-2:001", "disposicion-final-segunda-2", .plazo, "administracion", .dias, none, (some ⟨.le, 365, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-final-tercera-2:001", "disposicion-final-tercera-2", .plazo, "administracion", .dias, (some ⟨.eq, 365, 1⟩), (some ⟨.eq, 365, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-final-cuarta:001", "disposicion-final-cuarta", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-final-quinta:001", "disposicion-final-quinta", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-final-sexta:001", "disposicion-final-sexta", .plazo, "administracion", .dias, none, (some ⟨.le, 365, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-final-primera-3:001", "disposicion-final-primera-3", .plazo, "administracion", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-final-unica-2:001", "disposicion-final-unica-2", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelosShard04 : List ModeloNorma := [
  modelo_ley_organica_de_extradicion,
  modelo_ley_organica_de_gestion_de_la_identidad_y_datos_civiles,
  modelo_ley_organica_de_inteligencia,
  modelo_ley_organica_de_la_defensa_nacional,
  modelo_ley_organica_de_la_defensoria_publica,
  modelo_ley_organica_de_la_procuraduria_general_del_estado,
  modelo_ley_organica_de_personal_y_disciplina_de_las_fuerzas_armadas,
  modelo_ley_organica_de_prevencion_deteccion_y_combate_del_delito_de_lavado_de_activos_y_de_la_financiacion_de_otros_delitos,
  modelo_ley_organica_de_prevencion_integral_del_fenomeno_socio_economico,
  modelo_ley_organica_de_prevencion_y_sancion_de_la_violencia_en_el_deport,
  modelo_ley_organica_de_transporte_terrestre_transito_y_seguridad_vial
]

noncomputable def shard04FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_organica_de_extradicion LeyesEc.Corpus.«ley-organica-de-extradicion» &&
  modeloFielAlCorpus modelo_ley_organica_de_gestion_de_la_identidad_y_datos_civiles LeyesEc.Corpus.«ley-organica-de-gestion-de-la-identidad-y-datos-civiles» &&
  modeloFielAlCorpus modelo_ley_organica_de_inteligencia LeyesEc.Corpus.«ley-organica-de-inteligencia» &&
  modeloFielAlCorpus modelo_ley_organica_de_la_defensa_nacional LeyesEc.Corpus.«ley-organica-de-la-defensa-nacional» &&
  modeloFielAlCorpus modelo_ley_organica_de_la_defensoria_publica LeyesEc.Corpus.«ley-organica-de-la-defensoria-publica» &&
  modeloFielAlCorpus modelo_ley_organica_de_la_procuraduria_general_del_estado LeyesEc.Corpus.«ley-organica-de-la-procuraduria-general-del-estado» &&
  modeloFielAlCorpus modelo_ley_organica_de_personal_y_disciplina_de_las_fuerzas_armadas LeyesEc.Corpus.«ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas» &&
  modeloFielAlCorpus modelo_ley_organica_de_prevencion_deteccion_y_combate_del_delito_de_lavado_de_activos_y_de_la_financiacion_de_otros_delitos LeyesEc.Corpus.«ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos» &&
  modeloFielAlCorpus modelo_ley_organica_de_prevencion_integral_del_fenomeno_socio_economico LeyesEc.Corpus.«ley-organica-de-prevencion-integral-del-fenomeno-socio-economico» &&
  modeloFielAlCorpus modelo_ley_organica_de_prevencion_y_sancion_de_la_violencia_en_el_deport LeyesEc.Corpus.«ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport» &&
  modeloFielAlCorpus modelo_ley_organica_de_transporte_terrestre_transito_y_seguridad_vial LeyesEc.Corpus.«ley-organica-de-transporte-terrestre-transito-y-seguridad-vial»

theorem shard04_fiel_al_corpus :
    shard04FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A4.Normas04
