-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C16
import LeyesEc.Corpus.C17

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A5.Normas05

open LeyesEc.Ejecutable

def modelo_ley_organica_de_los_consejos_nacionales_para_la_igualdad : ModeloNorma :=
  { slug := "ley-organica-de-los-consejos-nacionales-para-la-igualdad"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 39
    totalUnidadesVigentes := 39
    articulosEjecutables := ["art-7", "art-11", "art-12", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-8", "art-9", "art-10", "art-13"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-decima", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-reformatoria-octava", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera", "disposicion-derogatoria-cuarta", "disposicion-derogatoria-quinta", "disposicion-derogatoria-sexta", "disposicion-final-primera", "disposicion-final-segunda"]
    reglas := [
      ⟨"ley-organica-de-los-consejos-nacionales-para-la-igualdad:art-7:001", "art-7", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-los-consejos-nacionales-para-la-igualdad:art-11:001", "art-11", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-los-consejos-nacionales-para-la-igualdad:art-12:001", "art-12", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-los-consejos-nacionales-para-la-igualdad:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "persona_juridica", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-los-consejos-nacionales-para-la-igualdad:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "persona_natural", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-los-consejos-nacionales-para-la-igualdad:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_movilidad_humana : ModeloNorma :=
  { slug := "ley-organica-de-movilidad-humana"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 230
    totalUnidadesVigentes := 215
    articulosEjecutables := ["art-2", "art-3", "art-15", "art-22", "art-25", "art-29", "art-34", "art-36", "art-36-a", "art-37-a", "art-38", "art-41", "art-49", "art-53", "art-56", "art-56-a", "art-58", "art-60", "art-62", "art-63", "art-65", "art-66", "art-68", "art-71", "art-72", "art-73", "art-73-a", "art-76", "art-77-a", "art-77-b", "art-77-c", "art-80", "art-81", "art-92", "art-94-a", "art-99", "art-100", "art-101", "art-102", "art-103", "art-105", "art-106", "art-107", "art-109", "art-111", "art-112", "art-113", "art-114", "art-123", "art-124", "art-126", "art-127", "art-129", "art-129-a", "art-130", "art-131", "art-135", "art-136-a", "art-137", "art-138", "art-138-a", "art-138-b", "art-140", "art-141", "art-141-a", "art-141-b", "art-142", "art-143-a", "art-144-a", "art-145", "art-145-a", "art-147", "art-153", "art-155", "art-158", "art-166", "art-168", "art-170", "art-171", "disposicion-general-tercera", "disposicion-general-quinta", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-sexta", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta"]
    articulosL4 := ["art-1", "art-1-a", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-16", "art-17", "art-18", "art-19", "art-20", "art-20-a", "art-21", "art-21-a", "art-21-b", "art-24", "art-26", "art-27", "art-27-a", "art-27-b", "art-28", "art-30", "art-31", "art-32", "art-33", "art-33-a", "art-35", "art-35-a", "art-37", "art-39", "art-39-a", "art-40", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-50", "art-51", "art-52-b", "art-54", "art-55", "art-57", "art-59", "art-65-a", "art-67", "art-69", "art-70", "art-71-a", "art-74", "art-75", "art-77", "art-79", "art-81-a", "art-82", "art-90", "art-91", "art-91-a", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-104", "art-105-a", "art-105-b", "art-110", "art-112-a", "art-115", "art-116", "art-125", "art-128", "art-132", "art-133", "art-134", "art-136", "art-136-b", "art-136-c", "art-139", "art-146", "art-149", "art-150", "art-151", "art-152", "art-154", "art-156", "art-157", "art-159", "art-160", "art-161", "art-162", "art-163", "art-164", "art-165", "art-166-a", "art-167", "art-169", "art-170-a", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-cuarta", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-septima-2"]
    articulosEstructurales := ["art-23", "art-52-a", "art-148", "disposicion-reformatoria-unica", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-septima", "disposicion-transitoria-decima", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-movilidad-humana:art-2:001", "art-2", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-3:001", "art-3", .plazo, "persona_natural", .dias, (some ⟨.eq, 365, 1⟩), (some ⟨.eq, 365, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-15:001", "art-15", .umbral, "administracion", .sbu, none, (some ⟨.le, 100, 1⟩), false, false, "igual o menor"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-15:002", "art-15", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-22:001", "art-22", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-25:001", "art-25", .plazo, "general", .anios, (some ⟨.gt, 2, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-29:001", "art-29", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-34:001", "art-34", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-36:001", "art-36", .umbral, "trabajador", .sbu, none, (some ⟨.le, 16000, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-36:002", "art-36", .umbral, "trabajador", .sbu, none, (some ⟨.le, 8000, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-36:003", "art-36", .umbral, "trabajador", .sbu, none, (some ⟨.le, 2500, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-36:004", "art-36", .plazo, "trabajador", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-36:005", "art-36", .plazo, "trabajador", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-36:006", "art-36", .umbral, "trabajador", .sbu, none, (some ⟨.le, 1000, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-36:007", "art-36", .plazo, "general", .anios, (some ⟨.ge, 4, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-36:008", "art-36", .plazo, "general", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-36-a:001", "art-36-a", .umbral, "trabajador", .sbu, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-37-a:001", "art-37-a", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-38:001", "art-38", .plazo, "persona_natural", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-41:001", "art-41", .plazo, "administracion", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-41:002", "art-41", .plazo, "general", .meses, none, (some ⟨.le, 60, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-49:001", "art-49", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-53:001", "art-53", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-56:001", "art-56", .plazo, "persona_natural", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-56:002", "art-56", .plazo, "persona_natural", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-56:003", "art-56", .plazo, "persona_natural", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-56:004", "art-56", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-56:005", "art-56", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-56-a:001", "art-56-a", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "no exceder"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-58:001", "art-58", .plazo, "administracion", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-60:001", "art-60", .plazo, "persona_natural", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-60:002", "art-60", .plazo, "general", .meses, (some ⟨.ge, 6, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-60:003", "art-60", .plazo, "juez", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-62:001", "art-62", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-63:001", "art-63", .plazo, "general", .meses, (some ⟨.ge, 21, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-65:001", "art-65", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-65:002", "art-65", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-65:003", "art-65", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-65:004", "art-65", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-66:001", "art-66", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-68:001", "art-68", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-71:001", "art-71", .plazo, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-71:002", "art-71", .plazo, "administracion", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-72:001", "art-72", .umbral, "general", .anios, (some ⟨.gt, 18, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-72:002", "art-72", .umbral, "general", .anios, none, (some ⟨.lt, 18, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-72:003", "art-72", .umbral, "general", .anios, (some ⟨.gt, 65, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-73:001", "art-73", .plazo, "persona_natural", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-73:002", "art-73", .plazo, "persona_natural", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-73:003", "art-73", .plazo, "persona_natural", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-73:004", "art-73", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-73-a:001", "art-73-a", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-76:001", "art-76", .plazo, "persona_natural", .anios, (some ⟨.gt, 3, 1⟩), none, false, true, "más de"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-77-a:001", "art-77-a", .plazo, "persona_natural", .dias, none, (some ⟨.le, 45, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-77-b:001", "art-77-b", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-77-c:001", "art-77-c", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-80:001", "art-80", .umbral, "persona_natural", .anios, (some ⟨.ge, 18, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-81:001", "art-81", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-92:001", "art-92", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-94-a:001", "art-94-a", .obligacion, "beneficiario", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-99:001", "art-99", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-100:001", "art-100", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-101:001", "art-101", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-101:002", "art-101", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-102:001", "art-102", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-102:002", "art-102", .plazo, "general", .diasHabiles, none, (some ⟨.le, 8, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-103:001", "art-103", .plazo, "administracion", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-105:001", "art-105", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-106:001", "art-106", .sancion, "persona_natural", .anios, (some ⟨.gt, 5, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-107:001", "art-107", .plazo, "persona_natural", .meses, (some ⟨.gt, 1, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-109:001", "art-109", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "limitado a"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-109:002", "art-109", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-111:001", "art-111", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-112:001", "art-112", .plazo, "general", .dias, none, (some ⟨.le, 100, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-113:001", "art-113", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-114:001", "art-114", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-123:001", "art-123", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-124:001", "art-124", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-126:001", "art-126", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-127:001", "art-127", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-129:001", "art-129", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-129-a:001", "art-129-a", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-130:001", "art-130", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-131:001", "art-131", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-135:001", "art-135", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-136-a:001", "art-136-a", .plazo, "general", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-137:001", "art-137", .sancion, "general", .sbu, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-137:002", "art-137", .sancion, "general", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-137:003", "art-137", .plazo, "general", .dias, (some ⟨.gt, 30, 1⟩), none, false, false, "después de"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-138:001", "art-138", .plazo, "general", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-138:002", "art-138", .plazo, "general", .horas, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-138:003", "art-138", .umbral, "general", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-138:004", "art-138", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-138:005", "art-138", .plazo, "general", .meses, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-138-a:001", "art-138-a", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-138-b:001", "art-138-b", .plazo, "administracion", .meses, none, (some ⟨.le, 4, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-140:001", "art-140", .plazo, "persona_natural", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-141:001", "art-141", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-141:002", "art-141", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-141:003", "art-141", .plazo, "general", .anios, (some ⟨.eq, 40, 1⟩), (some ⟨.eq, 40, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-141-a:001", "art-141-a", .plazo, "general", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-141-b:001", "art-141-b", .plazo, "persona_natural", .anios, (some ⟨.eq, 40, 1⟩), (some ⟨.eq, 40, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-142:001", "art-142", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-142:002", "art-142", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-143-a:001", "art-143-a", .plazo, "persona_natural", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-144-a:001", "art-144-a", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-145:001", "art-145", .umbral, "general", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-145-a:001", "art-145-a", .plazo, "administracion", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-147:001", "art-147", .sancion, "persona_natural", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-153:001", "art-153", .plazo, "general", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-155:001", "art-155", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-155:002", "art-155", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-158:001", "art-158", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-166:001", "art-166", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-168:001", "art-168", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:001", "art-170", .sancion, "trabajador", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:002", "art-170", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:003", "art-170", .sancion, "trabajador", .sbu, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:004", "art-170", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:005", "art-170", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:006", "art-170", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:007", "art-170", .sancion, "general", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:008", "art-170", .sancion, "trabajador", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:009", "art-170", .plazo, "trabajador", .dias, (some ⟨.gt, 180, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:010", "art-170", .sancion, "trabajador", .sbu, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:011", "art-170", .sancion, "general", .sbu, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:012", "art-170", .sancion, "general", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:013", "art-170", .sancion, "general", .sbu, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:014", "art-170", .umbral, "general", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:015", "art-170", .sancion, "persona_natural", .sbu, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:016", "art-170", .sancion, "general", .sbu, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:017", "art-170", .sancion, "persona_natural", .sbu, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:018", "art-170", .sancion, "general", .sbu, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:019", "art-170", .sancion, "general", .sbu, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:020", "art-170", .sancion, "general", .sbu, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:021", "art-170", .sancion, "general", .sbu, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-170:022", "art-170", .sancion, "general", .sbu, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:art-171:001", "art-171", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-movilidad-humana:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-movilidad-humana:disposicion-general-quinta:001", "disposicion-general-quinta", .plazo, "persona_natural", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-organica-de-movilidad-humana:disposicion-general-quinta:002", "disposicion-general-quinta", .plazo, "persona_natural", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-movilidad-humana:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-movilidad-humana:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:disposicion-transitoria-decima-primera:001", "disposicion-transitoria-decima-primera", .plazo, "trabajador", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-movilidad-humana:disposicion-transitoria-decima-segunda:001", "disposicion-transitoria-decima-segunda", .plazo, "general", .meses, none, (some ⟨.le, 60, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-movilidad-humana:disposicion-transitoria-decima-tercera:001", "disposicion-transitoria-decima-tercera", .plazo, "administracion", .meses, none, (some ⟨.le, 36, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-movilidad-humana:disposicion-transitoria-decima-cuarta:001", "disposicion-transitoria-decima-cuarta", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "no mayor de"⟩
    ]
  }

def modelo_ley_organica_de_ordenamiento_territorial_uso_y_gestion_de_suelo : ModeloNorma :=
  { slug := "ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 160
    totalUnidadesVigentes := 155
    articulosEjecutables := ["art-7", "art-9", "art-19", "art-26-1", "art-26-2", "art-29", "art-30", "art-32", "art-34", "art-36-2", "art-37", "art-39", "art-39-4", "art-52", "art-53", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-68", "art-69", "art-72-1", "art-76", "art-79", "art-80", "art-82", "art-83", "art-84-1", "art-84-2", "art-93", "art-97", "art-100", "art-102", "art-103", "art-104", "art-106", "art-109", "art-110", "art-113", "art-114", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decimo-primera", "disposicion-transitoria-decimo-tercera", "disposicion-reformatoria-septima"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-5", "art-6", "art-8", "art-9-1", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-31", "art-33", "art-35", "art-36", "art-36-1", "art-38", "art-39-1", "art-39-2", "art-39-3", "art-39-5", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-67", "art-70", "art-71", "art-72", "art-73", "art-75", "art-77", "art-78", "art-81", "art-84", "art-85", "art-91", "art-92", "art-94", "art-95", "art-95-1", "art-96-1", "art-99", "art-100-1", "art-100-2", "art-100-3", "art-101", "art-105", "art-107", "art-108", "art-111", "art-112", "art-115", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta"]
    articulosEstructurales := ["art-4", "art-74", "art-90", "art-96", "art-98", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-decima", "disposicion-transitoria-decimo-segunda", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-sexta", "disposicion-reformatoria-octava", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-7:001", "art-7", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-9:001", "art-9", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-19:001", "art-19", .prohibicion, "general", .otra, none, none, false, false, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-26-1:001", "art-26-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-26-2:001", "art-26-2", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-29:001", "art-29", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-30:001", "art-30", .plazo, "general", .anios, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-32:001", "art-32", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-34:001", "art-34", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-36-2:001", "art-36-2", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-37:001", "art-37", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-39:001", "art-39", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-39-4:001", "art-39-4", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-52:001", "art-52", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-53:001", "art-53", .tasa, "general", .puntosBase, (some ⟨.eq, 5100, 1⟩), (some ⟨.eq, 5100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-61:001", "art-61", .plazo, "general", .anios, none, (some ⟨.le, 20, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-62:001", "art-62", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-62:002", "art-62", .plazo, "juez", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-63:001", "art-63", .plazo, "administracion", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-64:001", "art-64", .plazo, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-65:001", "art-65", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-66:001", "art-66", .plazo, "administracion", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "no superior"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-68:001", "art-68", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-69:001", "art-69", .plazo, "general", .anios, none, (some ⟨.le, 99, 1⟩), false, false, "limitado a"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-72-1:001", "art-72-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-76:001", "art-76", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-76:002", "art-76", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-79:001", "art-79", .plazo, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-79:002", "art-79", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-80:001", "art-80", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-82:001", "art-82", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-83:001", "art-83", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-84-1:001", "art-84-1", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-84-2:001", "art-84-2", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-93:001", "art-93", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-97:001", "art-97", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-97:002", "art-97", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-100:001", "art-100", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-102:001", "art-102", .plazo, "administracion", .meses, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-103:001", "art-103", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-104:001", "art-104", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-106:001", "art-106", .plazo, "general", .diasHabiles, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-109:001", "art-109", .sancion, "trabajador", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-109:002", "art-109", .sancion, "trabajador", .sbu, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-109:003", "art-109", .sancion, "trabajador", .sbu, (some ⟨.ge, 2000, 1⟩), (some ⟨.le, 5000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-109:004", "art-109", .sancion, "trabajador", .sbu, (some ⟨.ge, 5000, 1⟩), (some ⟨.le, 10000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-109:005", "art-109", .sancion, "administracion", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-109:006", "art-109", .plazo, "administracion", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-110:001", "art-110", .plazo, "administracion", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-113:001", "art-113", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-114:001", "art-114", .sancion, "trabajador", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-114:002", "art-114", .sancion, "trabajador", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-114:003", "art-114", .sancion, "trabajador", .sbu, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:art-114:004", "art-114", .sancion, "trabajador", .sbu, (some ⟨.ge, 5000, 1⟩), (some ⟨.le, 10000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:disposicion-transitoria-octava:002", "disposicion-transitoria-octava", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:disposicion-transitoria-decimo-primera:001", "disposicion-transitoria-decimo-primera", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:disposicion-transitoria-decimo-primera:002", "disposicion-transitoria-decimo-primera", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:disposicion-transitoria-decimo-tercera:001", "disposicion-transitoria-decimo-tercera", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo:disposicion-reformatoria-septima:001", "disposicion-reformatoria-septima", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_participacion_ciudadana : ModeloNorma :=
  { slug := "ley-organica-de-participacion-ciudadana"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 114
    totalUnidadesVigentes := 114
    articulosEjecutables := ["art-7", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-17", "art-20", "art-21", "art-24", "art-25-innum-1", "art-26", "art-27", "art-28", "art-30", "art-33", "art-36-innum-1", "art-36-innum-2", "art-36-innum-4", "art-36-innum-5", "art-40", "art-41", "art-43", "art-49", "art-52", "art-53", "art-57", "art-61", "art-63", "art-65", "art-66", "art-69", "art-71", "art-74", "art-74-1", "art-75", "art-77", "art-82", "art-83", "art-86", "art-90", "art-92", "art-93", "art-97", "art-100"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-8", "art-15", "art-16", "art-18", "art-19", "art-22", "art-23", "art-25", "art-26-innum-1", "art-29", "art-31", "art-32", "art-34", "art-35", "art-36", "art-36-innum-3", "art-37", "art-38", "art-39", "art-42", "art-44", "art-45", "art-46", "art-47", "art-48", "art-50", "art-51", "art-54", "art-55", "art-56", "art-58", "art-59", "art-60", "art-62", "art-64", "art-67", "art-68", "art-70", "art-72", "art-73", "art-76", "art-78", "art-79", "art-80", "art-81", "art-84", "art-85", "art-87", "art-88", "art-89", "art-91", "art-95", "art-96", "art-98", "art-99", "art-101", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"]
    articulosEstructurales := ["art-94", "disposicion-transitoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-participacion-ciudadana:art-7:001", "art-7", .tasa, "general", .puntosBase, (some ⟨.ge, 25, 1⟩), none, false, true, "no inferior"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-9:001", "art-9", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-9:002", "art-9", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-9:003", "art-9", .plazo, "juez", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-10:001", "art-10", .plazo, "cne", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-11:001", "art-11", .obligacion, "cne", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-12:001", "art-12", .plazo, "general", .dias, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-13:001", "art-13", .tasa, "administracion", .puntosBase, (some ⟨.ge, 800, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-14:001", "art-14", .tasa, "general", .puntosBase, (some ⟨.ge, 100, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-17:001", "art-17", .plazo, "cne", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-17:002", "art-17", .tasa, "cne", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-17:003", "art-17", .plazo, "cne", .dias, (some ⟨.eq, 7, 1⟩), (some ⟨.eq, 7, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-17:004", "art-17", .plazo, "cne", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-20:001", "art-20", .tasa, "general", .puntosBase, (some ⟨.ge, 7500, 1⟩), none, false, false, "mayoria"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-21:001", "art-21", .tasa, "general", .puntosBase, (some ⟨.ge, 500, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-21:002", "art-21", .tasa, "general", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-21:003", "art-21", .tasa, "general", .puntosBase, (some ⟨.ge, 500, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-24:001", "art-24", .tasa, "general", .puntosBase, (some ⟨.eq, 20000, 3⟩), (some ⟨.eq, 20000, 3⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-24:002", "art-24", .tasa, "general", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-24:003", "art-24", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "mayoria"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-25-innum-1:001", "art-25-innum-1", .plazo, "general", .diasHabiles, (some ⟨.eq, 7, 1⟩), (some ⟨.eq, 7, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-25-innum-1:002", "art-25-innum-1", .plazo, "cne", .diasHabiles, (some ⟨.eq, 7, 1⟩), (some ⟨.eq, 7, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-26:001", "art-26", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-26:002", "art-26", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-26:003", "art-26", .tasa, "general", .puntosBase, (some ⟨.eq, 1750, 1⟩), (some ⟨.eq, 1750, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-26:004", "art-26", .tasa, "general", .puntosBase, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-26:005", "art-26", .tasa, "general", .puntosBase, (some ⟨.eq, 1250, 1⟩), (some ⟨.eq, 1250, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-26:006", "art-26", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-27:001", "art-27", .plazo, "cne", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-27:002", "art-27", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-27:003", "art-27", .plazo, "general", .dias, (some ⟨.eq, 150, 1⟩), (some ⟨.eq, 150, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-27:004", "art-27", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-27:005", "art-27", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-27:006", "art-27", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-27:007", "art-27", .plazo, "cne", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-27:008", "art-27", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-27:009", "art-27", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-28:001", "art-28", .obligacion, "cne", .otra, none, none, false, false, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-30:001", "art-30", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-33:001", "art-33", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-36-innum-1:001", "art-36-innum-1", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-36-innum-2:001", "art-36-innum-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-36-innum-4:001", "art-36-innum-4", .plazo, "general", .anios, (some ⟨.gt, 1, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-36-innum-5:001", "art-36-innum-5", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-40:001", "art-40", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-41:001", "art-41", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-43:001", "art-43", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-49:001", "art-49", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-52:001", "art-52", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-53:001", "art-53", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-57:001", "art-57", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-61:001", "art-61", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-63:001", "art-63", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-65:001", "art-65", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-66:001", "art-66", .tasa, "general", .puntosBase, (some ⟨.ge, 3000, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-69:001", "art-69", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-71:001", "art-71", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-74:001", "art-74", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-74-1:001", "art-74-1", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-75:001", "art-75", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-75:002", "art-75", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-77:001", "art-77", .plazo, "administracion", .horas, (some ⟨.ge, 72, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-77:002", "art-77", .plazo, "general", .dias, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-82:001", "art-82", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-83:001", "art-83", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-86:001", "art-86", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-90:001", "art-90", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-92:001", "art-92", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-93:001", "art-93", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-97:001", "art-97", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-participacion-ciudadana:art-100:001", "art-100", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_organica_de_promocion_prevencion_y_atencion_psicosocial_para_ninas_ninos_y_adolescentes : ModeloNorma :=
  { slug := "ley-organica-de-promocion-prevencion-y-atencion-psicosocial-para-ninas-ninos-y-adolescentes"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 17
    totalUnidadesVigentes := 17
    articulosEjecutables := ["art-2", "art-9", "disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-10", "art-11", "art-12", "art-13", "art-14"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-promocion-prevencion-y-atencion-psicosocial-para-ninas-ninos-y-adolescentes:art-2:001", "art-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-promocion-prevencion-y-atencion-psicosocial-para-ninas-ninos-y-adolescentes:art-9:001", "art-9", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-promocion-prevencion-y-atencion-psicosocial-para-ninas-ninos-y-adolescentes:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "administracion", .meses, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-promocion-prevencion-y-atencion-psicosocial-para-ninas-ninos-y-adolescentes:disposicion-transitoria-primera:002", "disposicion-transitoria-primera", .plazo, "administracion", .meses, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-promocion-prevencion-y-atencion-psicosocial-para-ninas-ninos-y-adolescentes:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .meses, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_proteccion_de_datos_personales : ModeloNorma :=
  { slug := "ley-organica-de-proteccion-de-datos-personales"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 99
    totalUnidadesVigentes := 99
    articulosEjecutables := ["art-2", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-19", "art-20", "art-21", "art-24", "art-26", "art-28", "art-29", "art-30", "art-31", "art-34", "art-35", "art-36", "art-37", "art-38", "art-40", "art-41", "art-42", "art-43", "art-46", "art-47", "art-50", "art-51", "art-53", "art-57", "art-58", "art-59", "art-62", "art-64", "art-71", "art-72", "art-77", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-cuarta"]
    articulosL4 := ["art-1", "art-3", "art-5", "art-6", "art-7", "art-8", "art-9", "art-18", "art-22", "art-23", "art-25", "art-27", "art-32", "art-33", "art-39", "art-44", "art-45", "art-48", "art-49", "art-52", "art-54", "art-55", "art-56", "art-60", "art-61", "art-63", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70", "art-74", "art-75", "art-76", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena"]
    articulosEstructurales := ["art-4", "art-73", "disposicion-transitoria-tercera", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera", "disposicion-derogatoria-cuarta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-2:001", "art-2", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-10:001", "art-10", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-11:001", "art-11", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-12:001", "art-12", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-13:001", "art-13", .plazo, "general", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-14:001", "art-14", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-15:001", "art-15", .plazo, "general", .dias, (some ⟨.ge, 15, 1⟩), none, false, true, "cumplido"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-16:001", "art-16", .plazo, "general", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-17:001", "art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-19:001", "art-19", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-20:001", "art-20", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-21:001", "art-21", .plazo, "general", .anios, (some ⟨.ge, 15, 1⟩), none, false, false, "desde"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-24:001", "art-24", .umbral, "general", .anios, (some ⟨.gt, 12, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-24:002", "art-24", .umbral, "general", .anios, none, (some ⟨.lt, 15, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-24:003", "art-24", .umbral, "general", .anios, (some ⟨.gt, 15, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-24:004", "art-24", .umbral, "general", .anios, none, (some ⟨.lt, 18, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-26:001", "art-26", .prohibicion, "general", .otra, none, none, false, false, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-28:001", "art-28", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-29:001", "art-29", .plazo, "general", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-30:001", "art-30", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-31:001", "art-31", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-34:001", "art-34", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-35:001", "art-35", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-36:001", "art-36", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-37:001", "art-37", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-38:001", "art-38", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-40:001", "art-40", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-41:001", "art-41", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-42:001", "art-42", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-43:001", "art-43", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-43:002", "art-43", .plazo, "general", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-43:003", "art-43", .plazo, "general", .diasHabiles, none, (some ⟨.le, 2, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-46:001", "art-46", .plazo, "general", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-47:001", "art-47", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-50:001", "art-50", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-51:001", "art-51", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-53:001", "art-53", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-57:001", "art-57", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-58:001", "art-58", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-59:001", "art-59", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-62:001", "art-62", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-64:001", "art-64", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-71:001", "art-71", .sancion, "trabajador", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 1000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-71:002", "art-71", .sancion, "general", .puntosBase, (some ⟨.ge, 10, 1⟩), (some ⟨.le, 70, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-72:001", "art-72", .sancion, "trabajador", .sbu, (some ⟨.ge, 1000, 1⟩), (some ⟨.le, 2000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-72:002", "art-72", .sancion, "general", .puntosBase, (some ⟨.ge, 70, 1⟩), (some ⟨.le, 100, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-77:001", "art-77", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:art-77:002", "art-77", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-proteccion-de-datos-personales:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "no mayor de"⟩
    ]
  }

def modelo_ley_organica_de_regimen_especial_de_la_provincia_de_galapagos : ModeloNorma :=
  { slug := "ley-organica-de-regimen-especial-de-la-provincia-de-galapagos"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 144
    totalUnidadesVigentes := 144
    articulosEjecutables := ["art-3", "art-5", "art-6", "art-20", "art-24", "art-25", "art-27", "art-28", "art-29", "art-30", "art-32", "art-34", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-48", "art-49", "art-51", "art-53", "art-57", "art-58", "art-65", "art-67", "art-68", "art-69", "art-70", "art-71", "art-72", "art-73", "art-74", "art-76", "art-77", "art-80", "art-83", "art-84", "art-87", "art-88", "art-91", "art-92", "art-93", "art-95", "art-96", "art-97", "art-98", "art-105", "art-106", "art-107", "art-110", "disposicion-general-tercera", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-decima", "disposicion-general-decima-segunda", "disposicion-general-decima-tercera", "disposicion-general-decima-sexta", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-7", "art-8", "art-9", "art-10", "art-11", "art-13", "art-15", "art-16", "art-17", "art-18", "art-19", "art-21", "art-22", "art-23", "art-26", "art-31", "art-33", "art-35", "art-47", "art-50", "art-52", "art-54", "art-55", "art-56", "art-59", "art-60", "art-61", "art-63", "art-64", "art-66", "art-75", "art-78", "art-79", "art-81", "art-82", "art-85", "art-86", "art-89", "art-90", "art-94", "art-99", "art-100", "art-101", "art-102", "art-103", "art-108", "art-109", "art-111", "art-112", "art-113", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-octava", "disposicion-general-novena", "disposicion-general-decima-primera", "disposicion-general-decima-cuarta", "disposicion-general-decima-quinta"]
    articulosEstructurales := ["art-12", "art-14", "art-62", "art-104", "disposicion-reformatoria-primera", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-primera", "disposicion-final-segunda", "disposicion-final-tercera", "disposicion-final-cuarta"]
    reglas := [
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-3:001", "art-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-20:001", "art-20", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-24:001", "art-24", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-25:001", "art-25", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-27:001", "art-27", .sancion, "general", .sbu, none, (some ⟨.le, 1000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-28:001", "art-28", .obligacion, "contribuyente", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-29:001", "art-29", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-29:002", "art-29", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-30:001", "art-30", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-32:001", "art-32", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-34:001", "art-34", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-36:001", "art-36", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-37:001", "art-37", .umbral, "general", .anios, (some ⟨.gt, 12, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-38:001", "art-38", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-39:001", "art-39", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-40:001", "art-40", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-40:002", "art-40", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-41:001", "art-41", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-41:002", "art-41", .umbral, "general", .anios, none, (some ⟨.lt, 18, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-41:003", "art-41", .plazo, "general", .dias, (some ⟨.gt, 90, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-41:004", "art-41", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-41:005", "art-41", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-41:006", "art-41", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-41:007", "art-41", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-42:001", "art-42", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-42:002", "art-42", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-42:003", "art-42", .plazo, "general", .dias, none, (some ⟨.lt, 90, 1⟩), false, false, "inferior"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-43:001", "art-43", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-44:001", "art-44", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-45:001", "art-45", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-46:001", "art-46", .plazo, "general", .meses, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-46:002", "art-46", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-48:001", "art-48", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-49:001", "art-49", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-51:001", "art-51", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-53:001", "art-53", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-57:001", "art-57", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-58:001", "art-58", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-65:001", "art-65", .tasa, "persona_juridica", .puntosBase, (some ⟨.ge, 2500, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-67:001", "art-67", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-68:001", "art-68", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-69:001", "art-69", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-70:001", "art-70", .plazo, "general", .anios, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-71:001", "art-71", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-71:002", "art-71", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-72:001", "art-72", .prohibicion, "administracion", .otra, none, none, false, false, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-73:001", "art-73", .plazo, "general", .dias, none, (some ⟨.le, 20, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-73:002", "art-73", .plazo, "general", .dias, (some ⟨.gt, 3, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-74:001", "art-74", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-76:001", "art-76", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-77:001", "art-77", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-80:001", "art-80", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-83:001", "art-83", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-84:001", "art-84", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-87:001", "art-87", .plazo, "general", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-88:001", "art-88", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-91:001", "art-91", .sancion, "general", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-92:001", "art-92", .sancion, "general", .sbu, (some ⟨.ge, 600, 1⟩), (some ⟨.le, 1500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-92:002", "art-92", .plazo, "general", .dias, (some ⟨.ge, 1, 1⟩), (some ⟨.le, 180, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-93:001", "art-93", .sancion, "general", .sbu, (some ⟨.ge, 1600, 1⟩), (some ⟨.le, 3000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-93:002", "art-93", .plazo, "general", .dias, (some ⟨.ge, 181, 1⟩), (some ⟨.le, 365, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-95:001", "art-95", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-95:002", "art-95", .plazo, "general", .meses, (some ⟨.gt, 6, 1⟩), none, false, false, "después de"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-96:001", "art-96", .sancion, "general", .sbu, (some ⟨.ge, 1600, 1⟩), (some ⟨.le, 3000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-97:001", "art-97", .sancion, "persona_juridica", .sbu, (some ⟨.ge, 1600, 1⟩), (some ⟨.le, 3000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-97:002", "art-97", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-98:001", "art-98", .sancion, "general", .otra, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-105:001", "art-105", .sancion, "general", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-106:001", "art-106", .sancion, "general", .sbu, (some ⟨.ge, 600, 1⟩), (some ⟨.le, 1500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-106:002", "art-106", .plazo, "general", .dias, (some ⟨.ge, 1, 1⟩), (some ⟨.le, 180, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-107:001", "art-107", .sancion, "general", .sbu, (some ⟨.ge, 1600, 1⟩), (some ⟨.le, 3000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-107:002", "art-107", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-107:003", "art-107", .plazo, "general", .dias, (some ⟨.eq, 365, 1⟩), (some ⟨.eq, 365, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-110:001", "art-110", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-110:002", "art-110", .plazo, "administracion", .diasHabiles, (some ⟨.ge, 4, 1⟩), (some ⟨.le, 8, 1⟩), false, false, "no menor"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-110:003", "art-110", .plazo, "general", .diasHabiles, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-110:004", "art-110", .plazo, "general", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-110:005", "art-110", .plazo, "general", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-110:006", "art-110", .plazo, "general", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-110:007", "art-110", .plazo, "general", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:disposicion-general-tercera:001", "disposicion-general-tercera", .tasa, "administracion", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:disposicion-general-tercera:002", "disposicion-general-tercera", .sancion, "general", .sbu, (some ⟨.ge, 1600, 1⟩), (some ⟨.le, 3000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:disposicion-general-sexta:001", "disposicion-general-sexta", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:disposicion-general-septima:001", "disposicion-general-septima", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:disposicion-general-decima:001", "disposicion-general-decima", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:disposicion-general-decima-segunda:001", "disposicion-general-decima-segunda", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:disposicion-general-decima-tercera:001", "disposicion-general-decima-tercera", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:disposicion-general-decima-sexta:001", "disposicion-general-decima-sexta", .tasa, "juez", .puntosBase, none, (some ⟨.le, 500, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .anios, (some ⟨.eq, 9, 1⟩), (some ⟨.eq, 9, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:disposicion-transitoria-cuarta:002", "disposicion-transitoria-cuarta", .plazo, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, (some ⟨.eq, 240, 1⟩), (some ⟨.eq, 240, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelosShard05 : List ModeloNorma := [
  modelo_ley_organica_de_los_consejos_nacionales_para_la_igualdad,
  modelo_ley_organica_de_movilidad_humana,
  modelo_ley_organica_de_ordenamiento_territorial_uso_y_gestion_de_suelo,
  modelo_ley_organica_de_participacion_ciudadana,
  modelo_ley_organica_de_promocion_prevencion_y_atencion_psicosocial_para_ninas_ninos_y_adolescentes,
  modelo_ley_organica_de_proteccion_de_datos_personales,
  modelo_ley_organica_de_regimen_especial_de_la_provincia_de_galapagos
]

noncomputable def shard05FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_organica_de_los_consejos_nacionales_para_la_igualdad LeyesEc.Corpus.«ley-organica-de-los-consejos-nacionales-para-la-igualdad» &&
  modeloFielAlCorpus modelo_ley_organica_de_movilidad_humana LeyesEc.Corpus.«ley-organica-de-movilidad-humana» &&
  modeloFielAlCorpus modelo_ley_organica_de_ordenamiento_territorial_uso_y_gestion_de_suelo LeyesEc.Corpus.«ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo» &&
  modeloFielAlCorpus modelo_ley_organica_de_participacion_ciudadana LeyesEc.Corpus.«ley-organica-de-participacion-ciudadana» &&
  modeloFielAlCorpus modelo_ley_organica_de_promocion_prevencion_y_atencion_psicosocial_para_ninas_ninos_y_adolescentes LeyesEc.Corpus.«ley-organica-de-promocion-prevencion-y-atencion-psicosocial-para-ninas-ninos-y-adolescentes» &&
  modeloFielAlCorpus modelo_ley_organica_de_proteccion_de_datos_personales LeyesEc.Corpus.«ley-organica-de-proteccion-de-datos-personales» &&
  modeloFielAlCorpus modelo_ley_organica_de_regimen_especial_de_la_provincia_de_galapagos LeyesEc.Corpus.«ley-organica-de-regimen-especial-de-la-provincia-de-galapagos»

theorem shard05_fiel_al_corpus :
    shard05FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A5.Normas05
