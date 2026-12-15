-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C16

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A5.Normas04

open LeyesEc.Ejecutable

def modelo_ley_organica_de_juventudes : ModeloNorma :=
  { slug := "ley-organica-de-juventudes"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 48
    totalUnidadesVigentes := 48
    articulosEjecutables := ["art-1", "art-4", "art-5", "art-16", "art-22", "art-24", "art-26", "art-28", "art-32", "disposicion-transitoria-unica"]
    articulosL4 := ["art-2", "art-3", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-17", "art-18", "art-19", "art-20", "art-21", "art-23", "art-25", "art-27", "art-29", "art-30", "art-31", "art-33", "art-34", "art-35", "art-36", "art-37", "disposicion-general-unica"]
    articulosEstructurales := ["disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-juventudes:art-1:001", "art-1", .umbral, "general", .anios, (some ⟨.ge, 18, 1⟩), (some ⟨.le, 29, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-juventudes:art-4:001", "art-4", .umbral, "general", .anios, (some ⟨.ge, 18, 1⟩), (some ⟨.le, 29, 1⟩), false, false, "desde"⟩,
      ⟨"ley-organica-de-juventudes:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-juventudes:art-16:001", "art-16", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-juventudes:art-22:001", "art-22", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-juventudes:art-24:001", "art-24", .tasa, "trabajador", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-juventudes:art-26:001", "art-26", .plazo, "empleador", .horas, none, (some ⟨.le, 3, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-juventudes:art-28:001", "art-28", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-juventudes:art-32:001", "art-32", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-juventudes:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_organica_de_la_defensoria_del_pueblo : ModeloNorma :=
  { slug := "ley-organica-de-la-defensoria-del-pueblo"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 64
    totalUnidadesVigentes := 64
    articulosEjecutables := ["art-6", "art-8", "art-13", "art-15", "art-16", "art-17", "art-18", "art-26", "art-30", "art-31", "art-33", "disposicion-general-tercera", "disposicion-general-quinta", "disposicion-general-novena", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-quinta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-7", "art-10", "art-11", "art-12", "art-14", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-27", "art-28", "art-29", "art-32", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-cuarta", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-decima", "disposicion-general-decima-primera"]
    articulosEstructurales := ["art-9", "disposicion-transitoria-cuarta", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-reformatoria-octava", "disposicion-reformatoria-novena", "disposicion-reformatoria-decima", "disposicion-reformatoria-decima-primera", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-la-defensoria-del-pueblo:art-6:001", "art-6", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-defensoria-del-pueblo:art-8:001", "art-8", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-defensoria-del-pueblo:art-13:001", "art-13", .plazo, "beneficiario", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "durante los últimos"⟩,
      ⟨"ley-organica-de-la-defensoria-del-pueblo:art-15:001", "art-15", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-defensoria-del-pueblo:art-15:002", "art-15", .plazo, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-defensoria-del-pueblo:art-16:001", "art-16", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-defensoria-del-pueblo:art-17:001", "art-17", .plazo, "general", .anios, (some ⟨.ge, 7, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-la-defensoria-del-pueblo:art-18:001", "art-18", .plazo, "general", .anios, (some ⟨.ge, 7, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-la-defensoria-del-pueblo:art-26:001", "art-26", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-defensoria-del-pueblo:art-30:001", "art-30", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-defensoria-del-pueblo:art-31:001", "art-31", .plazo, "general", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-defensoria-del-pueblo:art-33:001", "art-33", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-defensoria-del-pueblo:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-defensoria-del-pueblo:disposicion-general-quinta:001", "disposicion-general-quinta", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-defensoria-del-pueblo:disposicion-general-novena:001", "disposicion-general-novena", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-defensoria-del-pueblo:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-defensoria-del-pueblo:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-la-defensoria-del-pueblo:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-la-defensoria-del-pueblo:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_la_funcion_de_transparencia_y_control_social : ModeloNorma :=
  { slug := "ley-organica-de-la-funcion-de-transparencia-y-control-social"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 29
    totalUnidadesVigentes := 29
    articulosEjecutables := ["art-3", "art-7", "art-8", "art-9", "art-13", "art-15", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-5", "art-6", "art-10", "art-11", "art-12", "art-14", "art-16", "art-17", "art-18", "art-19", "art-20", "disposicion-general-segunda"]
    articulosEstructurales := ["disposicion-general-primera", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-sexta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-la-funcion-de-transparencia-y-control-social:art-3:001", "art-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-funcion-de-transparencia-y-control-social:art-7:001", "art-7", .plazo, "general", .meses, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-de-transparencia-y-control-social:art-8:001", "art-8", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-de-transparencia-y-control-social:art-9:001", "art-9", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-de-transparencia-y-control-social:art-13:001", "art-13", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-de-transparencia-y-control-social:art-13:002", "art-13", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-de-transparencia-y-control-social:art-15:001", "art-15", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-la-funcion-de-transparencia-y-control-social:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-de-transparencia-y-control-social:disposicion-transitoria-tercera:002", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-de-transparencia-y-control-social:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-de-transparencia-y-control-social:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_la_funcion_legislativa : ModeloNorma :=
  { slug := "ley-organica-de-la-funcion-legislativa"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 251
    totalUnidadesVigentes := 250
    articulosEjecutables := ["art-4", "art-5", "art-8", "art-9", "art-10", "art-12", "art-15", "art-16", "art-19", "art-20", "art-20-1", "art-22", "art-23", "art-24", "art-26", "art-27", "art-28", "art-30", "art-31", "art-31-1", "art-32", "art-35", "art-36", "art-37", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-50", "art-51", "art-54", "art-55", "art-56", "art-58", "art-59", "art-60", "art-61", "art-62", "art-64", "art-65", "art-66", "art-67", "art-71", "art-72", "art-73", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80", "art-81", "art-81-1", "art-82", "art-83", "art-84", "art-85", "art-87", "art-88", "art-89", "art-90", "art-91", "art-92", "art-93", "art-94", "art-95", "art-95-1", "art-95-2", "art-95-3", "art-95-4", "art-95-5", "art-95-6", "art-96", "art-98", "art-100", "art-102", "art-103", "art-105", "art-108", "art-109", "art-109-5", "art-109-9", "art-109-10", "art-109-11", "art-109-12", "art-109-13", "art-109-14", "art-109-15", "art-110", "art-111", "art-112", "art-113", "art-114", "art-116", "art-117", "art-119", "art-120", "art-121", "art-124", "art-125", "art-126", "art-127", "art-129", "art-130", "art-138", "art-139", "art-142", "art-144", "art-149", "art-150", "art-157", "art-159", "art-160", "art-162", "art-163", "art-164", "art-166", "art-169", "art-170", "art-171", "art-173", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-septima", "disposicion-transitoria-decima", "disposicion-transitoria-ley-2020-primera", "disposicion-transitoria-ley-2020-tercera", "disposicion-transitoria-ley-2020-septima"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-6", "art-7", "art-11", "art-13", "art-14", "art-17", "art-18", "art-21", "art-25", "art-29", "art-30-1", "art-31-2", "art-31-3", "art-31-4", "art-33", "art-34", "art-38", "art-39", "art-40", "art-48", "art-49", "art-52", "art-53", "art-57", "art-58-1", "art-58-2", "art-68", "art-69", "art-70", "art-74", "art-80-1", "art-86", "art-101", "art-104", "art-106", "art-107", "art-109-1", "art-109-2", "art-109-3", "art-109-4", "art-109-6", "art-109-7", "art-109-8", "art-109-17", "art-109-18", "art-115", "art-118", "art-122", "art-123", "art-123-1", "art-127-1", "art-128", "art-131", "art-132", "art-133", "art-134", "art-135", "art-136", "art-137", "art-138-1", "art-140", "art-141", "art-143", "art-145", "art-146", "art-147", "art-148", "art-148-1", "art-151", "art-152", "art-153", "art-154", "art-155", "art-156", "art-157-1", "art-158", "art-161", "art-161-1", "art-165", "art-167", "art-168", "art-172", "disposicion-especial-primera", "disposicion-especial-segunda", "disposicion-especial-tercera", "disposicion-especial-cuarta", "disposicion-especial-quinta", "disposicion-general-ley-2020-primera", "disposicion-general-ley-2020-segunda", "disposicion-general-ley-2020-tercera", "disposicion-general-ley-2020-cuarta"]
    articulosEstructurales := ["art-97", "art-99", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera", "disposicion-derogatoria-cuarta", "disposicion-derogatoria-quinta", "disposicion-derogatoria-sexta", "disposicion-derogatoria-septima", "disposicion-derogatoria-octava", "disposicion-derogatoria-novena", "disposicion-final-unica", "disposicion-transitoria-ley-2009-unica", "disposicion-transitoria-ley-2020-segunda", "disposicion-transitoria-ley-2020-cuarta", "disposicion-transitoria-ley-2020-quinta", "disposicion-transitoria-ley-2020-sexta", "disposicion-transitoria-ley-2020-octava", "disposicion-final-ley-2020-unica"]
    reglas := [
      ⟨"ley-organica-de-la-funcion-legislativa:art-4:001", "art-4", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-5:001", "art-5", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "fracción de votos"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-5:002", "art-5", .plazo, "general", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-5:003", "art-5", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "mayoria"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-8:001", "art-8", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "fracción de votos"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-8:002", "art-8", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "fracción de votos"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-8:003", "art-8", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "fracción de votos"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-9:001", "art-9", .tasa, "general", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-9:002", "art-9", .tasa, "general", .puntosBase, (some ⟨.ge, 500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-10:001", "art-10", .plazo, "general", .horas, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-10:002", "art-10", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-12:001", "art-12", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-12:002", "art-12", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-12:003", "art-12", .plazo, "general", .dias, none, (some ⟨.le, 8, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-12:004", "art-12", .plazo, "general", .horas, none, (some ⟨.le, 72, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-15:001", "art-15", .plazo, "administracion", .horas, (some ⟨.ge, 24, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-15:002", "art-15", .plazo, "administracion", .horas, (some ⟨.ge, 3, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-15:003", "art-15", .plazo, "administracion", .horas, (some ⟨.ge, 2, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-16:001", "art-16", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-19:001", "art-19", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-20:001", "art-20", .plazo, "general", .horas, (some ⟨.ge, 48, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-20:002", "art-20", .plazo, "administracion", .horas, (some ⟨.ge, 24, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-20:003", "art-20", .plazo, "administracion", .horas, (some ⟨.ge, 3, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-20-1:001", "art-20-1", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-20-1:002", "art-20-1", .plazo, "general", .dias, (some ⟨.gt, 90, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-20-1:003", "art-20-1", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-20-1:004", "art-20-1", .plazo, "general", .dias, none, (some ⟨.le, 8, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-20-1:005", "art-20-1", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-22:001", "art-22", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-23:001", "art-23", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-23:002", "art-23", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-23:003", "art-23", .plazo, "general", .dias, none, (some ⟨.le, 4, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-23:004", "art-23", .plazo, "general", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-23:005", "art-23", .plazo, "general", .dias, none, (some ⟨.le, 8, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-24:001", "art-24", .plazo, "general", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-26:001", "art-26", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-27:001", "art-27", .plazo, "general", .dias, none, (some ⟨.le, 8, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-28:001", "art-28", .plazo, "general", .horas, (some ⟨.ge, 24, 1⟩), none, false, true, "de anticipación"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-30:001", "art-30", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-31:001", "art-31", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-31:002", "art-31", .plazo, "general", .dias, (some ⟨.ge, 30, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-31-1:001", "art-31-1", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-31-1:002", "art-31-1", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-32:001", "art-32", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-35:001", "art-35", .plazo, "administracion", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-35:002", "art-35", .plazo, "administracion", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-36:001", "art-36", .plazo, "administracion", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-36:002", "art-36", .plazo, "administracion", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-36:003", "art-36", .plazo, "general", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-36:004", "art-36", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-36:005", "art-36", .plazo, "beneficiario", .anios, none, (some ⟨.le, 10, 1⟩), false, false, "durante los últimos"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-37:001", "art-37", .plazo, "general", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-41:001", "art-41", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-42:001", "art-42", .plazo, "general", .meses, none, (some ⟨.le, 1, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-42:002", "art-42", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-43:001", "art-43", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-43:002", "art-43", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-44:001", "art-44", .plazo, "general", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-44:002", "art-44", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-45:001", "art-45", .plazo, "administracion", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-46:001", "art-46", .plazo, "general", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-47:001", "art-47", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-47:002", "art-47", .plazo, "general", .dias, (some ⟨.ge, 8, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-50:001", "art-50", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-50:002", "art-50", .plazo, "cne", .dias, none, (some ⟨.le, 7, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-50:003", "art-50", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-51:001", "art-51", .plazo, "general", .horas, (some ⟨.ge, 24, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-51:002", "art-51", .plazo, "general", .horas, (some ⟨.ge, 24, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-51:003", "art-51", .plazo, "general", .horas, (some ⟨.eq, 72, 1⟩), (some ⟨.eq, 72, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-51:004", "art-51", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-51:005", "art-51", .plazo, "cne", .dias, none, (some ⟨.le, 7, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-51:006", "art-51", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-54:001", "art-54", .tasa, "general", .puntosBase, (some ⟨.ge, 500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-54:002", "art-54", .tasa, "general", .puntosBase, (some ⟨.ge, 25, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-55:001", "art-55", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-56:001", "art-56", .plazo, "administracion", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-56:002", "art-56", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-56:003", "art-56", .plazo, "administracion", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-58:001", "art-58", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-58:002", "art-58", .plazo, "general", .dias, (some ⟨.ge, 15, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-58:003", "art-58", .plazo, "general", .dias, (some ⟨.ge, 20, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-58:004", "art-58", .plazo, "general", .dias, (some ⟨.ge, 20, 1⟩), (some ⟨.le, 90, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-59:001", "art-59", .plazo, "general", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-59:002", "art-59", .plazo, "general", .dias, (some ⟨.ge, 5, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-59:003", "art-59", .plazo, "general", .dias, (some ⟨.ge, 5, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-60:001", "art-60", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-60:002", "art-60", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-61:001", "art-61", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-61:002", "art-61", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-61:003", "art-61", .plazo, "general", .dias, none, (some ⟨.le, 8, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-61:004", "art-61", .plazo, "general", .dias, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-61:005", "art-61", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "limitado a"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-62:001", "art-62", .plazo, "general", .dias, (some ⟨.ge, 4, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-62:002", "art-62", .plazo, "general", .horas, (some ⟨.eq, 48, 1⟩), (some ⟨.eq, 48, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-62:003", "art-62", .plazo, "general", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-62:004", "art-62", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-64:001", "art-64", .plazo, "general", .anios, (some ⟨.gt, 1, 1⟩), none, false, false, "después de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-64:002", "art-64", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-64:003", "art-64", .plazo, "juez", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-65:001", "art-65", .plazo, "juez", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-65:002", "art-65", .plazo, "general", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-65:003", "art-65", .plazo, "general", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-65:004", "art-65", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-66:001", "art-66", .tasa, "general", .puntosBase, (some ⟨.ge, 25, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-66:002", "art-66", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-66:003", "art-66", .tasa, "general", .puntosBase, (some ⟨.ge, 100, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-66:004", "art-66", .plazo, "cne", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-66:005", "art-66", .tasa, "cne", .puntosBase, (some ⟨.eq, 800, 1⟩), (some ⟨.eq, 800, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-67:001", "art-67", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-67:002", "art-67", .plazo, "general", .dias, none, (some ⟨.le, 45, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-67:003", "art-67", .plazo, "general", .dias, (some ⟨.eq, 45, 1⟩), (some ⟨.eq, 45, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-71:001", "art-71", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-72:001", "art-72", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-73:001", "art-73", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-73:002", "art-73", .plazo, "general", .dias, (some ⟨.ge, 15, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-73:003", "art-73", .plazo, "general", .dias, (some ⟨.ge, 30, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-73:004", "art-73", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-73:005", "art-73", .plazo, "general", .dias, (some ⟨.ge, 90, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-73:006", "art-73", .plazo, "general", .dias, none, (some ⟨.le, 45, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-75:001", "art-75", .plazo, "administracion", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-75:002", "art-75", .plazo, "administracion", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-76:001", "art-76", .plazo, "general", .dias, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-76:002", "art-76", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-77:001", "art-77", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-77:002", "art-77", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-77:003", "art-77", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-77:004", "art-77", .plazo, "general", .dias, (some ⟨.ge, 20, 1⟩), none, false, false, "no antes de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-78:001", "art-78", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-78:002", "art-78", .plazo, "administracion", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-79:001", "art-79", .tasa, "general", .puntosBase, (some ⟨.ge, 2500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-80:001", "art-80", .plazo, "administracion", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-80:002", "art-80", .plazo, "general", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-80:003", "art-80", .plazo, "administracion", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-80:004", "art-80", .plazo, "administracion", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-80:005", "art-80", .plazo, "general", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-80:006", "art-80", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-81:001", "art-81", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-81:002", "art-81", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-81:003", "art-81", .plazo, "general", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-81:004", "art-81", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-81-1:001", "art-81-1", .plazo, "general", .horas, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-81-1:002", "art-81-1", .plazo, "general", .horas, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-82:001", "art-82", .plazo, "general", .dias, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-82:002", "art-82", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-82:003", "art-82", .plazo, "general", .dias, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-82:004", "art-82", .plazo, "general", .dias, none, (some ⟨.le, 2, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-83:001", "art-83", .plazo, "general", .dias, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-83:002", "art-83", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-83:003", "art-83", .plazo, "general", .horas, (some ⟨.ge, 72, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-84:001", "art-84", .plazo, "general", .horas, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-84:002", "art-84", .plazo, "general", .horas, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-84:003", "art-84", .plazo, "general", .horas, none, (some ⟨.le, 1, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-85:001", "art-85", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-85:002", "art-85", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-87:001", "art-87", .tasa, "general", .puntosBase, (some ⟨.ge, 10000, 3⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-88:001", "art-88", .plazo, "administracion", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-88:002", "art-88", .plazo, "administracion", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-89:001", "art-89", .plazo, "juez", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-90:001", "art-90", .plazo, "juez", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-90:002", "art-90", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-91:001", "art-91", .plazo, "general", .dias, none, (some ⟨.le, 10, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-92:001", "art-92", .plazo, "general", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-92:002", "art-92", .plazo, "general", .horas, (some ⟨.ge, 48, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-92:003", "art-92", .plazo, "general", .dias, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-93:001", "art-93", .plazo, "general", .horas, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-93:002", "art-93", .plazo, "general", .horas, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-93:003", "art-93", .plazo, "general", .horas, none, (some ⟨.le, 1, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-94:001", "art-94", .plazo, "general", .dias, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-95:001", "art-95", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-95-1:001", "art-95-1", .tasa, "general", .puntosBase, (some ⟨.ge, 10000, 3⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-95-1:002", "art-95-1", .plazo, "administracion", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-95-2:001", "art-95-2", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-95-2:002", "art-95-2", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-95-3:001", "art-95-3", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-95-3:002", "art-95-3", .plazo, "general", .dias, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-95-3:003", "art-95-3", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-95-4:001", "art-95-4", .plazo, "general", .horas, (some ⟨.ge, 48, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-95-4:002", "art-95-4", .plazo, "general", .dias, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-95-5:001", "art-95-5", .plazo, "general", .horas, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-95-5:002", "art-95-5", .plazo, "general", .horas, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-95-5:003", "art-95-5", .plazo, "general", .horas, none, (some ⟨.le, 1, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-95-6:001", "art-95-6", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, true, "fracción de votos"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-96:001", "art-96", .plazo, "administracion", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-96:002", "art-96", .plazo, "administracion", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-96:003", "art-96", .plazo, "general", .dias, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-96:004", "art-96", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-96:005", "art-96", .plazo, "general", .dias, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-96:006", "art-96", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-96:007", "art-96", .plazo, "general", .dias, none, (some ⟨.le, 2, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-96:008", "art-96", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-98:001", "art-98", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-100:001", "art-100", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-102:001", "art-102", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-102:002", "art-102", .plazo, "juez", .dias, (some ⟨.ge, 60, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-103:001", "art-103", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-103:002", "art-103", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-103:003", "art-103", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-103:004", "art-103", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-105:001", "art-105", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-108:001", "art-108", .plazo, "juez", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-108:002", "art-108", .plazo, "general", .dias, none, (some ⟨.le, 20, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-109:001", "art-109", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-109-5:001", "art-109-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-109-9:001", "art-109-9", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-109-10:001", "art-109-10", .plazo, "general", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-109-11:001", "art-109-11", .plazo, "general", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-109-12:001", "art-109-12", .plazo, "general", .dias, none, (some ⟨.le, 2, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-109-12:002", "art-109-12", .plazo, "general", .dias, none, (some ⟨.le, 7, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-109-13:001", "art-109-13", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-109-14:001", "art-109-14", .plazo, "general", .dias, (some ⟨.ge, 3, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-109-14:002", "art-109-14", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-109-15:001", "art-109-15", .plazo, "general", .diasHabiles, none, (some ⟨.le, 7, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-110:001", "art-110", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-110:002", "art-110", .plazo, "administracion", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-111:001", "art-111", .plazo, "juez", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-112:001", "art-112", .plazo, "general", .horas, (some ⟨.ge, 24, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-112:002", "art-112", .plazo, "general", .horas, (some ⟨.ge, 12, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-113:001", "art-113", .plazo, "general", .horas, (some ⟨.ge, 40, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-114:001", "art-114", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-114:002", "art-114", .plazo, "administracion", .dias, (some ⟨.gt, 30, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-114:003", "art-114", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-114:004", "art-114", .plazo, "administracion", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-114:005", "art-114", .plazo, "general", .dias, (some ⟨.gt, 30, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-116:001", "art-116", .tasa, "general", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-116:002", "art-116", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-117:001", "art-117", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-119:001", "art-119", .plazo, "administracion", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-120:001", "art-120", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-121:001", "art-121", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-124:001", "art-124", .plazo, "administracion", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-125:001", "art-125", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-126:001", "art-126", .plazo, "general", .horas, (some ⟨.ge, 24, 1⟩), none, false, false, "como mínimo tras"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-127:001", "art-127", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, true, "mayoria"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-129:001", "art-129", .plazo, "general", .horas, (some ⟨.ge, 48, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-129:002", "art-129", .plazo, "general", .horas, (some ⟨.ge, 24, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-129:003", "art-129", .tasa, "general", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-129:004", "art-129", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-129:005", "art-129", .plazo, "administracion", .horas, (some ⟨.ge, 24, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-129:006", "art-129", .plazo, "administracion", .horas, (some ⟨.ge, 3, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-129:007", "art-129", .plazo, "administracion", .horas, (some ⟨.ge, 2, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-130:001", "art-130", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-138:001", "art-138", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-139:001", "art-139", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-142:001", "art-142", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-144:001", "art-144", .plazo, "administracion", .horas, none, (some ⟨.le, 48, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-149:001", "art-149", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-150:001", "art-150", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-157:001", "art-157", .plazo, "administracion", .dias, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-159:001", "art-159", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-160:001", "art-160", .umbral, "general", .otra, (some ⟨.gt, 60, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-160:002", "art-160", .tasa, "general", .puntosBase, (some ⟨.ge, 2500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-162:001", "art-162", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-163:001", "art-163", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-164:001", "art-164", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-166:001", "art-166", .tasa, "general", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-166:002", "art-166", .plazo, "administracion", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-166:003", "art-166", .plazo, "administracion", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-166:004", "art-166", .plazo, "administracion", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-166:005", "art-166", .plazo, "administracion", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-166:006", "art-166", .plazo, "general", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-166:007", "art-166", .plazo, "general", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-166:008", "art-166", .plazo, "general", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-166:009", "art-166", .plazo, "general", .dias, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-166:010", "art-166", .plazo, "general", .horas, none, (some ⟨.le, 72, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-166:011", "art-166", .plazo, "general", .dias, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-166:012", "art-166", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-166:013", "art-166", .plazo, "general", .horas, none, (some ⟨.le, 1, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-169:001", "art-169", .plazo, "general", .dias, (some ⟨.ge, 1, 1⟩), (some ⟨.le, 8, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-170:001", "art-170", .plazo, "general", .meses, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-170:002", "art-170", .plazo, "general", .dias, (some ⟨.ge, 9, 1⟩), (some ⟨.le, 30, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-171:001", "art-171", .plazo, "general", .dias, (some ⟨.gt, 15, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-171:002", "art-171", .plazo, "general", .dias, (some ⟨.ge, 31, 1⟩), (some ⟨.le, 90, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-173:001", "art-173", .plazo, "administracion", .dias, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-173:002", "art-173", .plazo, "administracion", .dias, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-173:003", "art-173", .plazo, "administracion", .dias, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:art-173:004", "art-173", .plazo, "general", .dias, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .meses, none, (some ⟨.le, 2, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "general", .anios, (some ⟨.ge, 25, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:disposicion-transitoria-decima:002", "disposicion-transitoria-decima", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:disposicion-transitoria-decima:003", "disposicion-transitoria-decima", .tasa, "general", .puntosBase, (some ⟨.eq, 7000, 1⟩), (some ⟨.eq, 7000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:disposicion-transitoria-decima:004", "disposicion-transitoria-decima", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:disposicion-transitoria-decima:005", "disposicion-transitoria-decima", .plazo, "general", .anios, (some ⟨.eq, 25, 1⟩), (some ⟨.eq, 25, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:disposicion-transitoria-ley-2020-primera:001", "disposicion-transitoria-ley-2020-primera", .plazo, "administracion", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:disposicion-transitoria-ley-2020-tercera:001", "disposicion-transitoria-ley-2020-tercera", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:disposicion-transitoria-ley-2020-tercera:002", "disposicion-transitoria-ley-2020-tercera", .plazo, "administracion", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-funcion-legislativa:disposicion-transitoria-ley-2020-septima:001", "disposicion-transitoria-ley-2020-septima", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_la_primera_infancia : ModeloNorma :=
  { slug := "ley-organica-de-la-primera-infancia"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 35
    totalUnidadesVigentes := 35
    articulosEjecutables := ["art-2", "art-6", "art-8", "art-9", "art-14", "art-15", "art-16", "art-18", "art-19", "art-20", "art-21", "art-24", "art-27", "art-28", "disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-3", "art-4", "art-5", "art-7", "art-10", "art-11", "art-12", "art-13", "art-17", "art-22", "art-23", "art-25", "art-26", "art-29", "art-30", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-la-primera-infancia:art-2:001", "art-2", .umbral, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-primera-infancia:art-6:001", "art-6", .plazo, "beneficiario", .dias, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-primera-infancia:art-6:002", "art-6", .umbral, "beneficiario", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-primera-infancia:art-6:003", "art-6", .umbral, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-primera-infancia:art-6:004", "art-6", .umbral, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-primera-infancia:art-8:001", "art-8", .obligacion, "beneficiario", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-primera-infancia:art-9:001", "art-9", .plazo, "administracion", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-primera-infancia:art-9:002", "art-9", .umbral, "administracion", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-la-primera-infancia:art-14:001", "art-14", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-primera-infancia:art-15:001", "art-15", .plazo, "general", .dias, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-primera-infancia:art-16:001", "art-16", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-primera-infancia:art-18:001", "art-18", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-primera-infancia:art-19:001", "art-19", .umbral, "general", .anios, (some ⟨.ge, 1, 1⟩), (some ⟨.le, 3, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-la-primera-infancia:art-19:002", "art-19", .plazo, "general", .anios, none, (some ⟨.lt, 1, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-de-la-primera-infancia:art-19:003", "art-19", .umbral, "general", .anios, (some ⟨.ge, 0, 1⟩), (some ⟨.le, 3, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-la-primera-infancia:art-19:004", "art-19", .umbral, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-primera-infancia:art-20:001", "art-20", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-primera-infancia:art-21:001", "art-21", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-primera-infancia:art-24:001", "art-24", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-la-primera-infancia:art-27:001", "art-27", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-la-primera-infancia:art-28:001", "art-28", .plazo, "administracion", .dias, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-primera-infancia:art-28:002", "art-28", .plazo, "beneficiario", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-la-primera-infancia:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-la-primera-infancia:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "no mayor de"⟩
    ]
  }

def modelo_ley_organica_de_las_personas_adultas_mayores : ModeloNorma :=
  { slug := "ley-organica-de-las-personas-adultas-mayores"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 111
    totalUnidadesVigentes := 109
    articulosEjecutables := ["art-4", "art-5", "art-6", "art-13", "art-14", "art-21", "art-27", "art-29", "art-31", "art-34", "art-38", "art-42", "art-46", "art-56", "art-66", "art-71", "art-79", "art-85", "art-87", "art-89", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-7", "art-8", "art-10", "art-11", "art-12", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-22", "art-23", "art-24", "art-25", "art-26", "art-28", "art-30", "art-32", "art-33", "art-35", "art-36", "art-37", "art-39", "art-40", "art-41", "art-43", "art-44", "art-45", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53", "art-54", "art-55", "art-57", "art-58", "art-59", "art-60", "art-61", "art-62", "art-63", "art-64", "art-65", "art-67", "art-68", "art-69", "art-70", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-80", "art-81", "art-82", "art-86", "art-88", "art-90", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta"]
    articulosEstructurales := ["art-9", "art-83", "art-84", "disposicion-transitoria-cuarta", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera", "disposicion-derogatoria-cuarta", "disposicion-derogatoria-quinta", "disposicion-derogatoria-sexta", "disposicion-derogatoria-septima", "disposicion-derogatoria-octava", "disposicion-derogatoria-decima-primera", "disposicion-derogatoria-decima-segunda", "disposicion-final-primera"]
    reglas := [
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-4:001", "art-4", .prohibicion, "general", .otra, none, none, false, false, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-5:001", "art-5", .umbral, "general", .anios, (some ⟨.ge, 65, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-13:001", "art-13", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-13:002", "art-13", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-13:003", "art-13", .tasa, "beneficiario", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-13:004", "art-13", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-13:005", "art-13", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-14:001", "art-14", .umbral, "general", .anios, (some ⟨.ge, 65, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-14:002", "art-14", .umbral, "general", .sbu, none, (some ⟨.le, 500, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-14:003", "art-14", .umbral, "general", .sbu, none, (some ⟨.le, 50000, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-21:001", "art-21", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-27:001", "art-27", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-29:001", "art-29", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-31:001", "art-31", .plazo, "juez", .dias, none, (some ⟨.le, 5, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-34:001", "art-34", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-38:001", "art-38", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-42:001", "art-42", .prohibicion, "general", .otra, none, none, false, false, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-46:001", "art-46", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-56:001", "art-56", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-66:001", "art-66", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-71:001", "art-71", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-79:001", "art-79", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-85:001", "art-85", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-87:001", "art-87", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:art-89:001", "art-89", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-adultas-mayores:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_las_personas_con_discapacidad : ModeloNorma :=
  { slug := "ley-organica-de-las-personas-con-discapacidad"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 158
    totalUnidadesVigentes := 156
    articulosEjecutables := ["art-6", "art-13", "art-21", "art-22", "art-23", "art-39", "art-41", "art-52", "art-53", "art-54", "art-56", "art-57", "art-58", "art-60", "art-63", "art-64", "art-67", "art-69", "art-82", "art-83", "art-86", "art-87", "art-88", "art-89", "art-90", "art-92", "art-93", "art-94", "art-95", "art-97", "art-98", "art-103", "art-107", "art-108", "art-113", "art-126", "art-127", "art-128", "art-130", "art-133", "art-134", "art-136", "art-137", "art-138", "art-140", "art-141", "disposicion-general-septima", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-40", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-55", "art-59", "art-61", "art-62", "art-65", "art-66", "art-68", "art-70", "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80", "art-81", "art-84", "art-85", "art-91", "art-96", "art-99", "art-100", "art-101", "art-102", "art-104", "art-105", "art-106", "art-109", "art-112", "art-114", "art-115", "art-116", "art-117", "art-118", "art-119", "art-120", "art-121", "art-122", "art-123", "art-124", "art-125", "art-129", "art-131", "art-132", "art-135", "art-139", "art-142", "art-143", "art-144", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-octava"]
    articulosEstructurales := ["disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-13:001", "art-13", .plazo, "general", .meses, (some ⟨.eq, 18, 1⟩), (some ⟨.eq, 18, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-21:001", "art-21", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-22:001", "art-22", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-23:001", "art-23", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-39:001", "art-39", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-41:001", "art-41", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-52:001", "art-52", .tasa, "empleador", .puntosBase, (some ⟨.ge, 400, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-52:002", "art-52", .plazo, "empleador", .horas, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-53:001", "art-53", .tasa, "empleador", .puntosBase, none, (some ⟨.le, 2500, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-54:001", "art-54", .tasa, "empleador", .puntosBase, (some ⟨.eq, 15000, 1⟩), (some ⟨.eq, 15000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-54:002", "art-54", .tasa, "empleador", .puntosBase, (some ⟨.ge, 400, 1⟩), none, false, false, "rótulo mínimo"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-54:003", "art-54", .tasa, "trabajador", .puntosBase, (some ⟨.ge, 8000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-56:001", "art-56", .plazo, "trabajador", .meses, (some ⟨.eq, 18, 1⟩), (some ⟨.eq, 18, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-56:002", "art-56", .plazo, "general", .anios, (some ⟨.gt, 1, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-57:001", "art-57", .plazo, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-57:002", "art-57", .plazo, "administracion", .horas, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-57:003", "art-57", .plazo, "administracion", .horas, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-58:001", "art-58", .plazo, "administracion", .horas, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-58:002", "art-58", .plazo, "administracion", .horas, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-60:001", "art-60", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-63:001", "art-63", .tasa, "institucion_financiera", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-64:001", "art-64", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-67:001", "art-67", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-69:001", "art-69", .tasa, "general", .puntosBase, (some ⟨.ge, 400, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-82:001", "art-82", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-82:002", "art-82", .umbral, "trabajador", .sbu, none, (some ⟨.le, 200, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-82:003", "art-82", .sancion, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-83:001", "art-83", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-83:002", "art-83", .umbral, "trabajador", .sbu, none, (some ⟨.le, 50000, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-86:001", "art-86", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-87:001", "art-87", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-87:002", "art-87", .tasa, "general", .puntosBase, (some ⟨.ge, 2500, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-88:001", "art-88", .umbral, "trabajador", .sbu, none, (some ⟨.le, 6000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-88:002", "art-88", .umbral, "trabajador", .sbu, none, (some ⟨.le, 12000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-88:003", "art-88", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-88:004", "art-88", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-88:005", "art-88", .plazo, "beneficiario", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-89:001", "art-89", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-89:002", "art-89", .plazo, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-89:003", "art-89", .plazo, "beneficiario", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-89:004", "art-89", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-89:005", "art-89", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-90:001", "art-90", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-90:002", "art-90", .plazo, "beneficiario", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-90:003", "art-90", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-90:004", "art-90", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-92:001", "art-92", .plazo, "general", .anios, (some ⟨.ge, 4, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-92:002", "art-92", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-92:003", "art-92", .plazo, "administracion", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-93:001", "art-93", .umbral, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "hasta que cumpla"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-93:002", "art-93", .plazo, "beneficiario", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-93:003", "art-93", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-93:004", "art-93", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "hasta que cumpla"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-94:001", "art-94", .obligacion, "beneficiario", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-95:001", "art-95", .plazo, "general", .anios, none, (some ⟨.lt, 5, 1⟩), false, false, "antes de"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-95:002", "art-95", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-97:001", "art-97", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-97:002", "art-97", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-97:003", "art-97", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-97:004", "art-97", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-97:005", "art-97", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-98:001", "art-98", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-103:001", "art-103", .tasa, "persona_natural", .puntosBase, (some ⟨.eq, 6875, 1⟩), (some ⟨.eq, 6875, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-103:002", "art-103", .plazo, "persona_natural", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-103:003", "art-103", .umbral, "empleador", .sbu, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-103:004", "art-103", .umbral, "empleador", .sbu, none, (some ⟨.le, 15000, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-107:001", "art-107", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-108:001", "art-108", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-113:001", "art-113", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-126:001", "art-126", .sancion, "trabajador", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-126:002", "art-126", .plazo, "trabajador", .dias, none, (some ⟨.le, 8, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-126:003", "art-126", .plazo, "general", .dias, (some ⟨.gt, 10, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-127:001", "art-127", .sancion, "trabajador", .sbu, (some ⟨.ge, 600, 1⟩), (some ⟨.le, 1000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-127:002", "art-127", .plazo, "trabajador", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-128:001", "art-128", .sancion, "trabajador", .sbu, (some ⟨.ge, 1100, 1⟩), (some ⟨.le, 1500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-128:002", "art-128", .plazo, "trabajador", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-130:001", "art-130", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-133:001", "art-133", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-134:001", "art-134", .plazo, "general", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-134:002", "art-134", .plazo, "general", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "no mayor"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-134:003", "art-134", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-136:001", "art-136", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-136:002", "art-136", .plazo, "general", .horas, (some ⟨.gt, 18, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-137:001", "art-137", .plazo, "general", .diasHabiles, none, (some ⟨.le, 2, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-137:002", "art-137", .plazo, "general", .horas, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-137:003", "art-137", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-137:004", "art-137", .sancion, "trabajador", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 1500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-137:005", "art-137", .plazo, "trabajador", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-138:001", "art-138", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-138:002", "art-138", .plazo, "general", .horas, (some ⟨.eq, 48, 1⟩), (some ⟨.eq, 48, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-140:001", "art-140", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-141:001", "art-141", .sancion, "trabajador", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:art-141:002", "art-141", .sancion, "general", .centavosUsd, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:disposicion-general-septima:001", "disposicion-general-septima", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-las-personas-con-discapacidad:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelosShard04 : List ModeloNorma := [
  modelo_ley_organica_de_juventudes,
  modelo_ley_organica_de_la_defensoria_del_pueblo,
  modelo_ley_organica_de_la_funcion_de_transparencia_y_control_social,
  modelo_ley_organica_de_la_funcion_legislativa,
  modelo_ley_organica_de_la_primera_infancia,
  modelo_ley_organica_de_las_personas_adultas_mayores,
  modelo_ley_organica_de_las_personas_con_discapacidad
]

noncomputable def shard04FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_organica_de_juventudes LeyesEc.Corpus.«ley-organica-de-juventudes» &&
  modeloFielAlCorpus modelo_ley_organica_de_la_defensoria_del_pueblo LeyesEc.Corpus.«ley-organica-de-la-defensoria-del-pueblo» &&
  modeloFielAlCorpus modelo_ley_organica_de_la_funcion_de_transparencia_y_control_social LeyesEc.Corpus.«ley-organica-de-la-funcion-de-transparencia-y-control-social» &&
  modeloFielAlCorpus modelo_ley_organica_de_la_funcion_legislativa LeyesEc.Corpus.«ley-organica-de-la-funcion-legislativa» &&
  modeloFielAlCorpus modelo_ley_organica_de_la_primera_infancia LeyesEc.Corpus.«ley-organica-de-la-primera-infancia» &&
  modeloFielAlCorpus modelo_ley_organica_de_las_personas_adultas_mayores LeyesEc.Corpus.«ley-organica-de-las-personas-adultas-mayores» &&
  modeloFielAlCorpus modelo_ley_organica_de_las_personas_con_discapacidad LeyesEc.Corpus.«ley-organica-de-las-personas-con-discapacidad»

theorem shard04_fiel_al_corpus :
    shard04FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A5.Normas04
