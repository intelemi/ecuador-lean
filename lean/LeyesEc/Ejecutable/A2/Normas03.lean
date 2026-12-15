-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C13
import LeyesEc.Corpus.C14
import LeyesEc.Corpus.C18

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A2.Normas03

open LeyesEc.Ejecutable

def modelo_ley_de_seguridad_social_de_la_policia_nacional : ModeloNorma :=
  { slug := "ley-de-seguridad-social-de-la-policia-nacional"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 167
    totalUnidadesVigentes := 135
    articulosEjecutables := ["art-5", "art-6", "art-7", "art-22", "art-24", "art-25", "art-28", "art-29", "art-38", "art-39", "art-40", "art-41", "art-43", "art-43-innum-2", "art-49", "art-54", "art-61", "art-65", "art-66", "art-67", "art-69", "art-87", "art-88", "art-89", "art-90", "art-91", "art-92", "art-107", "art-111", "art-113", "art-116", "art-117", "art-128-innum-1", "art-128-2-innum-1", "art-128-2-innum-2", "disposicion-transitoria-primera", "disposicion-transitoria-tercera", "disposicion-transitoria-quinta", "disposicion-transitoria-octava", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-vigesima-segunda", "disposicion-transitoria-vigesima-cuarta", "disposicion-transitoria-reformatoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-18", "art-19", "art-20", "art-21", "art-23", "art-26", "art-27", "art-30", "art-31", "art-32", "art-34", "art-43-innum-1", "art-44", "art-45", "art-46", "art-51", "art-52", "art-55", "art-56", "art-68", "art-70", "art-71", "art-72", "art-84", "art-85", "art-86", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100", "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-108", "art-109", "art-110", "art-112", "art-115", "art-117-1", "art-118", "art-119", "art-120", "art-121", "art-122", "art-123", "art-124", "art-126", "art-127", "art-128", "art-128-2", "art-128-2-innum-3", "art-128-2-innum-4", "disposicion-transitoria-reformatoria-segunda"]
    articulosEstructurales := ["art-50-innum-1", "disposicion-transitoria-segunda", "disposicion-transitoria-cuarta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-septima", "disposicion-transitoria-decima-octava", "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesima-primera", "disposicion-transitoria-vigesima-tercera", "disposicion-transitoria-vigesima-quinta", "disposicion-transitoria-vigesima-sexta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-7:001", "art-7", .plazo, "persona_natural", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-7:002", "art-7", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-22:001", "art-22", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-24:001", "art-24", .plazo, "militar_policial", .anios, (some ⟨.ge, 25, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-24:002", "art-24", .plazo, "militar_policial", .anios, (some ⟨.ge, 20, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-25:001", "art-25", .plazo, "general", .anios, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-25:002", "art-25", .tasa, "general", .puntosBase, (some ⟨.eq, 7000, 1⟩), (some ⟨.eq, 7000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-25:003", "art-25", .tasa, "general", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-25:004", "art-25", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-25:005", "art-25", .tasa, "general", .puntosBase, (some ⟨.eq, 25, 1⟩), (some ⟨.eq, 25, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-28:001", "art-28", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-29:001", "art-29", .plazo, "general", .anios, none, (some ⟨.lt, 20, 1⟩), false, false, "no cumplido"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-29:002", "art-29", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-29:003", "art-29", .tasa, "general", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-29:004", "art-29", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-29:005", "art-29", .tasa, "general", .puntosBase, (some ⟨.eq, 167, 10⟩), (some ⟨.eq, 167, 10⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-38:001", "art-38", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-39:001", "art-39", .plazo, "general", .anios, (some ⟨.gt, 5, 1⟩), (some ⟨.lt, 20, 1⟩), false, true, "más de"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-40:001", "art-40", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-40:002", "art-40", .tasa, "general", .puntosBase, none, (some ⟨.le, 10000, 1⟩), false, false, "no superior"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-41:001", "art-41", .tasa, "beneficiario", .puntosBase, none, (some ⟨.le, 5000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-41:002", "art-41", .tasa, "beneficiario", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-43:001", "art-43", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-43-innum-2:001", "art-43-innum-2", .umbral, "trabajador", .sbu, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-43-innum-2:002", "art-43-innum-2", .umbral, "trabajador", .sbu, none, (some ⟨.le, 15000, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-43-innum-2:003", "art-43-innum-2", .plazo, "administracion", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-49:001", "art-49", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-54:001", "art-54", .umbral, "general", .centavosUsd, (some ⟨.eq, 5000000, 1⟩), (some ⟨.eq, 5000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-54:002", "art-54", .umbral, "general", .centavosUsd, (some ⟨.eq, 1000000, 1⟩), (some ⟨.eq, 1000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-61:001", "art-61", .plazo, "empleador", .meses, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-65:001", "art-65", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-66:001", "art-66", .plazo, "general", .meses, none, (some ⟨.le, 24, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-66:002", "art-66", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-67:001", "art-67", .plazo, "general", .meses, none, (some ⟨.le, 36, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-67:002", "art-67", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-69:001", "art-69", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-69:002", "art-69", .plazo, "general", .anios, none, (some ⟨.le, 20, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-69:003", "art-69", .tasa, "general", .puntosBase, none, (some ⟨.le, 8500, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-87:001", "art-87", .tasa, "general", .puntosBase, (some ⟨.eq, 1250, 1⟩), (some ⟨.eq, 1250, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-87:002", "art-87", .tasa, "general", .puntosBase, (some ⟨.eq, 25, 1⟩), (some ⟨.eq, 25, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-87:003", "art-87", .tasa, "general", .puntosBase, (some ⟨.eq, 250, 1⟩), (some ⟨.eq, 250, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-87:004", "art-87", .tasa, "general", .puntosBase, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-87:005", "art-87", .tasa, "general", .puntosBase, (some ⟨.eq, 25, 1⟩), (some ⟨.eq, 25, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-87:006", "art-87", .tasa, "general", .puntosBase, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-87:007", "art-87", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-88:001", "art-88", .tasa, "general", .puntosBase, (some ⟨.eq, 25, 1⟩), (some ⟨.eq, 25, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-88:002", "art-88", .tasa, "general", .puntosBase, (some ⟨.eq, 250, 1⟩), (some ⟨.eq, 250, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-89:001", "art-89", .tasa, "general", .puntosBase, (some ⟨.eq, 1050, 1⟩), (some ⟨.eq, 1050, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-89:002", "art-89", .tasa, "general", .puntosBase, (some ⟨.eq, 25, 1⟩), (some ⟨.eq, 25, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-89:003", "art-89", .tasa, "general", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-89:004", "art-89", .tasa, "general", .puntosBase, (some ⟨.eq, 75, 1⟩), (some ⟨.eq, 75, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-89:005", "art-89", .tasa, "general", .puntosBase, (some ⟨.eq, 25, 1⟩), (some ⟨.eq, 25, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-89:006", "art-89", .tasa, "general", .puntosBase, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-89:007", "art-89", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-90:001", "art-90", .tasa, "administracion", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-91:001", "art-91", .tasa, "general", .puntosBase, (some ⟨.eq, 1250, 1⟩), (some ⟨.eq, 1250, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-91:002", "art-91", .tasa, "administracion", .puntosBase, (some ⟨.eq, 1050, 1⟩), (some ⟨.eq, 1050, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-91:003", "art-91", .tasa, "administracion", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-92:001", "art-92", .tasa, "general", .puntosBase, none, (some ⟨.le, 100, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-107:001", "art-107", .plazo, "general", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-111:001", "art-111", .plazo, "militar_policial", .horas, none, (some ⟨.le, 72, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-113:001", "art-113", .plazo, "general", .diasHabiles, none, (some ⟨.le, 8, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-116:001", "art-116", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-116:002", "art-116", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-117:001", "art-117", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-128-innum-1:001", "art-128-innum-1", .tasa, "administracion", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-128-2-innum-1:001", "art-128-2-innum-1", .prohibicion, "trabajador", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:art-128-2-innum-2:001", "art-128-2-innum-2", .prohibicion, "trabajador", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:disposicion-transitoria-primera:002", "disposicion-transitoria-primera", .plazo, "militar_policial", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .umbral, "administracion", .otra, (some ⟨.eq, 20000000000, 1⟩), (some ⟨.eq, 20000000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:disposicion-transitoria-decima-cuarta:001", "disposicion-transitoria-decima-cuarta", .plazo, "militar_policial", .anios, (some ⟨.ge, 20, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:disposicion-transitoria-vigesima-segunda:001", "disposicion-transitoria-vigesima-segunda", .tasa, "general", .puntosBase, (some ⟨.eq, 2310, 1⟩), (some ⟨.eq, 2310, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:disposicion-transitoria-vigesima-segunda:002", "disposicion-transitoria-vigesima-segunda", .tasa, "empleador", .puntosBase, (some ⟨.eq, 2600, 1⟩), (some ⟨.eq, 2600, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:disposicion-transitoria-vigesima-cuarta:001", "disposicion-transitoria-vigesima-cuarta", .plazo, "militar_policial", .meses, none, (some ⟨.le, 12, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-seguridad-social-de-la-policia-nacional:disposicion-transitoria-reformatoria-primera:001", "disposicion-transitoria-reformatoria-primera", .plazo, "militar_policial", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_seguridad_social_de_las_fuerzas_armadas : ModeloNorma :=
  { slug := "ley-de-seguridad-social-de-las-fuerzas-armadas"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 145
    totalUnidadesVigentes := 109
    articulosEjecutables := ["art-6", "art-8", "art-14", "art-20", "art-21", "art-22", "art-26", "art-27", "art-37", "art-38", "art-39", "art-40", "art-41", "art-43", "art-46", "art-50", "art-60", "art-63", "art-68", "art-85", "art-87", "art-93", "art-95", "art-96", "art-97", "art-99", "art-100", "art-113-innum-1", "art-113-2-innum-1", "art-113-2-innum-2", "disposicion-transitoria-tercera", "disposicion-transitoria-decima", "disposicion-transitoria-undecima", "disposicion-transitoria-duodecima", "disposicion-transitoria-decima-quinta", "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesima-segunda"]
    articulosL4 := ["art-1", "art-4", "art-5", "art-9", "art-10", "art-11", "art-12", "art-13", "art-15", "art-19", "art-23", "art-24", "art-25", "art-28", "art-29", "art-30", "art-32", "art-34", "art-44", "art-51", "art-52", "art-53", "art-58", "art-61", "art-62", "art-64", "art-66", "art-67", "art-70", "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-84", "art-86", "art-88", "art-89", "art-90", "art-91", "art-92", "art-98", "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-110", "art-111", "art-112", "art-113-2", "art-113-2-innum-3", "art-113-2-innum-4", "art-114"]
    articulosEstructurales := ["art-65", "disposicion-transitoria-cuarta", "disposicion-transitoria-sexta", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-septima", "disposicion-transitoria-decima-octava", "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima-primera", "disposicion-transitoria-vigesima-tercera", "disposicion-transitoria-vigesima-cuarta", "art-115"]
    reglas := [
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-8:001", "art-8", .plazo, "persona_natural", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-8:002", "art-8", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-14:001", "art-14", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-20:001", "art-20", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-21:001", "art-21", .plazo, "militar_policial", .anios, (some ⟨.ge, 25, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-21:002", "art-21", .plazo, "militar_policial", .anios, (some ⟨.ge, 20, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-22:001", "art-22", .tasa, "general", .puntosBase, (some ⟨.eq, 7000, 1⟩), (some ⟨.eq, 7000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-22:002", "art-22", .plazo, "general", .anios, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-22:003", "art-22", .tasa, "general", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-22:004", "art-22", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-22:005", "art-22", .tasa, "general", .puntosBase, (some ⟨.eq, 25, 1⟩), (some ⟨.eq, 25, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-26:001", "art-26", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-27:001", "art-27", .plazo, "general", .anios, none, (some ⟨.lt, 20, 1⟩), false, false, "no cumplido"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-27:002", "art-27", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-27:003", "art-27", .tasa, "general", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-27:004", "art-27", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-27:005", "art-27", .tasa, "general", .puntosBase, (some ⟨.eq, 83, 5⟩), (some ⟨.eq, 83, 5⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-37:001", "art-37", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-38:001", "art-38", .plazo, "general", .anios, (some ⟨.gt, 5, 1⟩), (some ⟨.lt, 20, 1⟩), false, true, "más de"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-39:001", "art-39", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-40:001", "art-40", .tasa, "general", .puntosBase, none, (some ⟨.le, 10000, 1⟩), false, false, "no superior"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-41:001", "art-41", .tasa, "beneficiario", .puntosBase, none, (some ⟨.le, 7500, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-41:002", "art-41", .tasa, "beneficiario", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-43:001", "art-43", .plazo, "militar_policial", .anios, (some ⟨.ge, 2, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-46:001", "art-46", .plazo, "militar_policial", .anios, (some ⟨.ge, 2, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-50:001", "art-50", .umbral, "general", .anios, none, (some ⟨.lt, 18, 1⟩), false, false, "menor"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-60:001", "art-60", .umbral, "general", .centavosUsd, (some ⟨.eq, 5000000, 1⟩), (some ⟨.eq, 5000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-60:002", "art-60", .umbral, "general", .centavosUsd, (some ⟨.eq, 1000000, 1⟩), (some ⟨.eq, 1000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-63:001", "art-63", .tasa, "militar_policial", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-68:001", "art-68", .plazo, "empleador", .meses, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-85:001", "art-85", .plazo, "general", .meses, none, (some ⟨.le, 24, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-85:002", "art-85", .plazo, "general", .meses, none, (some ⟨.le, 36, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-85:003", "art-85", .plazo, "militar_policial", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-87:001", "art-87", .plazo, "general", .anios, none, (some ⟨.le, 20, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-87:002", "art-87", .tasa, "general", .puntosBase, none, (some ⟨.le, 8500, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-93:001", "art-93", .tasa, "general", .puntosBase, (some ⟨.eq, 1050, 1⟩), (some ⟨.eq, 1050, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-93:002", "art-93", .tasa, "general", .puntosBase, (some ⟨.eq, 25, 1⟩), (some ⟨.eq, 25, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-93:003", "art-93", .tasa, "general", .puntosBase, (some ⟨.eq, 850, 1⟩), (some ⟨.eq, 850, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-93:004", "art-93", .tasa, "general", .puntosBase, (some ⟨.eq, 450, 1⟩), (some ⟨.eq, 450, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-93:005", "art-93", .tasa, "general", .puntosBase, (some ⟨.eq, 75, 1⟩), (some ⟨.eq, 75, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-93:006", "art-93", .tasa, "general", .puntosBase, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-93:007", "art-93", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-95:001", "art-95", .tasa, "general", .puntosBase, (some ⟨.eq, 1050, 1⟩), (some ⟨.eq, 1050, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-95:002", "art-95", .tasa, "general", .puntosBase, (some ⟨.eq, 25, 1⟩), (some ⟨.eq, 25, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-95:003", "art-95", .tasa, "general", .puntosBase, (some ⟨.eq, 850, 1⟩), (some ⟨.eq, 850, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-95:004", "art-95", .tasa, "general", .puntosBase, (some ⟨.eq, 350, 1⟩), (some ⟨.eq, 350, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-95:005", "art-95", .tasa, "general", .puntosBase, (some ⟨.eq, 75, 1⟩), (some ⟨.eq, 75, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-95:006", "art-95", .tasa, "general", .puntosBase, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-95:007", "art-95", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-96:001", "art-96", .tasa, "administracion", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-97:001", "art-97", .tasa, "militar_policial", .puntosBase, (some ⟨.eq, 1050, 1⟩), (some ⟨.eq, 1050, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-97:002", "art-97", .tasa, "administracion", .puntosBase, (some ⟨.eq, 1050, 1⟩), (some ⟨.eq, 1050, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-97:003", "art-97", .tasa, "general", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-97:004", "art-97", .tasa, "general", .puntosBase, (some ⟨.eq, 1300, 1⟩), (some ⟨.eq, 1300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-97:005", "art-97", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-97:006", "art-97", .umbral, "general", .otra, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-97:007", "art-97", .umbral, "general", .otra, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-97:008", "art-97", .umbral, "general", .otra, none, (some ⟨.le, 500, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-97:009", "art-97", .tasa, "militar_policial", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-97:010", "art-97", .tasa, "administracion", .puntosBase, none, (some ⟨.le, 6000, 1⟩), false, false, "hasta que cumpla"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-99:001", "art-99", .tasa, "militar_policial", .puntosBase, none, (some ⟨.le, 100, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-100:001", "art-100", .tasa, "militar_policial", .puntosBase, none, (some ⟨.le, 1000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-100:002", "art-100", .tasa, "general", .puntosBase, (some ⟨.eq, 9000, 1⟩), (some ⟨.eq, 9000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-113-innum-1:001", "art-113-innum-1", .tasa, "administracion", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-113-2-innum-1:001", "art-113-2-innum-1", .prohibicion, "trabajador", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:art-113-2-innum-2:001", "art-113-2-innum-2", .prohibicion, "trabajador", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "administracion", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:disposicion-transitoria-tercera:002", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 150, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "militar_policial", .anios, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:disposicion-transitoria-undecima:001", "disposicion-transitoria-undecima", .plazo, "administracion", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:disposicion-transitoria-duodecima:001", "disposicion-transitoria-duodecima", .plazo, "militar_policial", .anios, (some ⟨.ge, 20, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:disposicion-transitoria-decima-quinta:001", "disposicion-transitoria-decima-quinta", .plazo, "militar_policial", .anios, (some ⟨.gt, 2, 1⟩), (some ⟨.lt, 20, 1⟩), false, false, "más de"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:disposicion-transitoria-decima-quinta:002", "disposicion-transitoria-decima-quinta", .plazo, "militar_policial", .anios, (some ⟨.gt, 2, 1⟩), (some ⟨.lt, 20, 1⟩), false, false, "más de"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:disposicion-transitoria-vigesima:001", "disposicion-transitoria-vigesima", .tasa, "militar_policial", .puntosBase, (some ⟨.eq, 2300, 1⟩), (some ⟨.eq, 2300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:disposicion-transitoria-vigesima:002", "disposicion-transitoria-vigesima", .tasa, "empleador", .puntosBase, (some ⟨.eq, 2600, 1⟩), (some ⟨.eq, 2600, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social-de-las-fuerzas-armadas:disposicion-transitoria-vigesima-segunda:001", "disposicion-transitoria-vigesima-segunda", .plazo, "militar_policial", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelo_ley_del_futbolista_profesional : ModeloNorma :=
  { slug := "ley-del-futbolista-profesional"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 46
    totalUnidadesVigentes := 46
    articulosEjecutables := ["art-3", "art-5", "art-6", "art-7", "art-12", "art-13", "art-14", "art-17", "art-18", "art-19", "art-22", "art-23", "art-24", "art-25", "art-28", "art-30", "art-32", "art-33", "art-34", "art-36", "art-37", "disposicion-transitoria-primera", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-8", "art-9", "art-10", "art-11", "art-15", "art-16", "art-20", "art-21", "art-26", "art-27", "art-29", "art-31", "art-35", "art-38", "art-39", "art-40"]
    articulosEstructurales := ["disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-del-futbolista-profesional:art-3:001", "art-3", .plazo, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-del-futbolista-profesional:art-5:001", "art-5", .plazo, "general", .meses, (some ⟨.ge, 1, 1⟩), none, false, true, "como mínimo tras"⟩,
      ⟨"ley-del-futbolista-profesional:art-6:001", "art-6", .umbral, "general", .anios, none, (some ⟨.lt, 18, 1⟩), false, false, "menor"⟩,
      ⟨"ley-del-futbolista-profesional:art-7:001", "art-7", .plazo, "persona_natural", .dias, none, (some ⟨.le, 15, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-del-futbolista-profesional:art-12:001", "art-12", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-del-futbolista-profesional:art-13:001", "art-13", .tasa, "general", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-del-futbolista-profesional:art-13:002", "art-13", .tasa, "general", .puntosBase, (some ⟨.ge, 1500, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-del-futbolista-profesional:art-14:001", "art-14", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-del-futbolista-profesional:art-17:001", "art-17", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-del-futbolista-profesional:art-18:001", "art-18", .plazo, "general", .dias, none, (some ⟨.le, 10, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-del-futbolista-profesional:art-19:001", "art-19", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-futbolista-profesional:art-22:001", "art-22", .plazo, "persona_natural", .meses, (some ⟨.ge, 2, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-del-futbolista-profesional:art-22:002", "art-22", .plazo, "persona_natural", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-del-futbolista-profesional:art-23:001", "art-23", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-del-futbolista-profesional:art-24:001", "art-24", .plazo, "general", .meses, none, (some ⟨.lt, 6, 1⟩), false, false, "inferior"⟩,
      ⟨"ley-del-futbolista-profesional:art-24:002", "art-24", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-futbolista-profesional:art-25:001", "art-25", .obligacion, "beneficiario", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-futbolista-profesional:art-28:001", "art-28", .plazo, "general", .dias, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-futbolista-profesional:art-30:001", "art-30", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-futbolista-profesional:art-32:001", "art-32", .plazo, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "como mínimo tras"⟩,
      ⟨"ley-del-futbolista-profesional:art-33:001", "art-33", .plazo, "general", .anios, (some ⟨.gt, 2, 1⟩), none, false, true, "más de"⟩,
      ⟨"ley-del-futbolista-profesional:art-34:001", "art-34", .plazo, "administracion", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-futbolista-profesional:art-36:001", "art-36", .plazo, "persona_natural", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-del-futbolista-profesional:art-37:001", "art-37", .plazo, "juez", .dias, none, (some ⟨.le, 15, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-del-futbolista-profesional:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-del-futbolista-profesional:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-del-futbolista-profesional:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "persona_natural", .anios, none, (some ⟨.le, 1, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-del-futbolista-profesional:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "persona_natural", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_del_servicio_de_cesantia_de_la_policia_nacional : ModeloNorma :=
  { slug := "ley-del-servicio-de-cesantia-de-la-policia-nacional"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 62
    totalUnidadesVigentes := 62
    articulosEjecutables := ["art-9", "art-12", "art-15", "art-20", "art-21", "art-35", "art-36", "art-39", "art-46", "art-48", "art-50", "art-51", "art-55", "disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-10", "art-11", "art-13", "art-14", "art-16", "art-17", "art-19", "art-22", "art-23", "art-24", "art-25", "art-26", "art-28", "art-29", "art-31", "art-32", "art-33", "art-34", "art-37", "art-38", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-47", "art-49", "art-52", "art-53", "art-54", "art-56", "art-57", "art-58", "art-59", "art-60"]
    articulosEstructurales := ["art-18", "art-27", "art-30", "disposicion-transitoria-primera"]
    reglas := [
      ⟨"ley-del-servicio-de-cesantia-de-la-policia-nacional:art-9:001", "art-9", .tasa, "general", .puntosBase, (some ⟨.ge, 7500, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-del-servicio-de-cesantia-de-la-policia-nacional:art-12:001", "art-12", .plazo, "general", .dias, (some ⟨.ge, 8, 1⟩), none, false, true, "de anticipación"⟩,
      ⟨"ley-del-servicio-de-cesantia-de-la-policia-nacional:art-15:001", "art-15", .tasa, "general", .puntosBase, (some ⟨.ge, 7500, 1⟩), none, false, true, "como mínimo tras"⟩,
      ⟨"ley-del-servicio-de-cesantia-de-la-policia-nacional:art-20:001", "art-20", .plazo, "militar_policial", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-del-servicio-de-cesantia-de-la-policia-nacional:art-21:001", "art-21", .plazo, "militar_policial", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-servicio-de-cesantia-de-la-policia-nacional:art-35:001", "art-35", .tasa, "militar_policial", .puntosBase, (some ⟨.ge, 1500, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-del-servicio-de-cesantia-de-la-policia-nacional:art-35:002", "art-35", .tasa, "general", .puntosBase, (some ⟨.eq, 7000, 1⟩), (some ⟨.eq, 7000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-servicio-de-cesantia-de-la-policia-nacional:art-36:001", "art-36", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-servicio-de-cesantia-de-la-policia-nacional:art-39:001", "art-39", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-del-servicio-de-cesantia-de-la-policia-nacional:art-46:001", "art-46", .plazo, "militar_policial", .anios, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-servicio-de-cesantia-de-la-policia-nacional:art-48:001", "art-48", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-servicio-de-cesantia-de-la-policia-nacional:art-48:002", "art-48", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-servicio-de-cesantia-de-la-policia-nacional:art-48:003", "art-48", .tasa, "general", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-servicio-de-cesantia-de-la-policia-nacional:art-48:004", "art-48", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-servicio-de-cesantia-de-la-policia-nacional:art-50:001", "art-50", .tasa, "militar_policial", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-servicio-de-cesantia-de-la-policia-nacional:art-51:001", "art-51", .tasa, "militar_policial", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-servicio-de-cesantia-de-la-policia-nacional:art-51:002", "art-51", .tasa, "militar_policial", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-servicio-de-cesantia-de-la-policia-nacional:art-55:001", "art-55", .tasa, "militar_policial", .puntosBase, none, (some ⟨.le, 3000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-del-servicio-de-cesantia-de-la-policia-nacional:art-55:002", "art-55", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-servicio-de-cesantia-de-la-policia-nacional:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "militar_policial", .anios, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_no_105_remuneracion_de_los_maestros_a_efectos_del_pago_de_de : ModeloNorma :=
  { slug := "ley-no-105-remuneracion-de-los-maestros-a-efectos-del-pago-de-de"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 5
    totalUnidadesVigentes := 5
    articulosEjecutables := ["disposicion-transitoria-unica"]
    articulosL4 := ["art-1"]
    articulosEstructurales := ["art-2", "art-3", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-no-105-remuneracion-de-los-maestros-a-efectos-del-pago-de-de:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .tasa, "administracion", .puntosBase, (some ⟨.gt, 1000, 1⟩), none, false, true, "mayor"⟩
    ]
  }

def modelo_ley_organica_de_apoyo_humanitario_para_combatir_la_crisis_sanitar : ModeloNorma :=
  { slug := "ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 72
    totalUnidadesVigentes := 66
    articulosEjecutables := ["art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-10", "art-11", "art-12", "art-13", "art-20", "art-21", "art-23", "art-28", "art-30", "art-31", "art-33", "art-34", "disposicion-general-segunda", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-transitoria-primera", "disposicion-transitoria-tercera", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-octava", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-octava", "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesima-tercera"]
    articulosL4 := ["art-1", "art-2", "art-9", "art-14", "art-15", "art-22", "art-24", "art-26", "art-27", "art-29", "art-32", "art-35", "disposicion-general-primera", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-interpretativa-unica"]
    articulosEstructurales := ["disposicion-derogatoria-unica", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-transitoria-segunda", "disposicion-transitoria-cuarta", "disposicion-transitoria-septima", "disposicion-transitoria-decima", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-septima", "disposicion-transitoria-vigesima-primera", "disposicion-transitoria-vigesima-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-3:001", "art-3", .tasa, "general", .puntosBase, none, (some ⟨.le, 2500, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-3:002", "art-3", .plazo, "administracion", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-3:003", "art-3", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-3:004", "art-3", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-3:005", "art-3", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-3:006", "art-3", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-3:007", "art-3", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-4:001", "art-4", .plazo, "administracion", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-4:002", "art-4", .tasa, "general", .puntosBase, (some ⟨.ge, 2000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-4:003", "art-4", .tasa, "general", .puntosBase, (some ⟨.ge, 3000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-5:001", "art-5", .plazo, "administracion", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-5:002", "art-5", .plazo, "administracion", .meses, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-5:003", "art-5", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-6:001", "art-6", .tasa, "administracion", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-7:001", "art-7", .plazo, "administracion", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-8:001", "art-8", .plazo, "administracion", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-10:001", "art-10", .umbral, "general", .centavosUsd, (some ⟨.gt, 2500000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-10:002", "art-10", .plazo, "general", .meses, (some ⟨.ge, 48, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-10:003", "art-10", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "rótulo mínimo"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-10:004", "art-10", .umbral, "general", .centavosUsd, (some ⟨.gt, 1000000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-10:005", "art-10", .plazo, "general", .meses, (some ⟨.ge, 12, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-10:006", "art-10", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-10:007", "art-10", .plazo, "administracion", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-11:001", "art-11", .plazo, "general", .dias, none, (some ⟨.le, 10, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-12:001", "art-12", .plazo, "administracion", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-12:002", "art-12", .plazo, "administracion", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-12:003", "art-12", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-13:001", "art-13", .plazo, "administracion", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-20:001", "art-20", .tasa, "empleador", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-20:002", "art-20", .tasa, "trabajador", .puntosBase, (some ⟨.ge, 5500, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-20:003", "art-20", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-21:001", "art-21", .plazo, "empleador", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-23:001", "art-23", .plazo, "general", .dias, (some ⟨.ge, 10, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-23:002", "art-23", .plazo, "general", .dias, none, (some ⟨.le, 45, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-28:001", "art-28", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-28:002", "art-28", .tasa, "general", .puntosBase, (some ⟨.ge, 5100, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-30:001", "art-30", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-30:002", "art-30", .plazo, "general", .dias, (some ⟨.ge, 5, 1⟩), none, false, false, "no antes de"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-31:001", "art-31", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-33:001", "art-33", .tasa, "general", .puntosBase, (some ⟨.ge, 6000, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-34:001", "art-34", .plazo, "juez", .meses, (some ⟨.gt, 6, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:art-34:002", "art-34", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "durante los últimos"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:disposicion-general-segunda:001", "disposicion-general-segunda", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:disposicion-general-sexta:001", "disposicion-general-sexta", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:disposicion-general-sexta:002", "disposicion-general-sexta", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:disposicion-general-septima:001", "disposicion-general-septima", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "administracion", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:disposicion-transitoria-tercera:002", "disposicion-transitoria-tercera", .plazo, "administracion", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:disposicion-transitoria-octava:002", "disposicion-transitoria-octava", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:disposicion-transitoria-decima-primera:001", "disposicion-transitoria-decima-primera", .plazo, "administracion", .dias, none, (some ⟨.le, 15, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:disposicion-transitoria-decima-segunda:001", "disposicion-transitoria-decima-segunda", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:disposicion-transitoria-decima-segunda:002", "disposicion-transitoria-decima-segunda", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:disposicion-transitoria-decima-cuarta:001", "disposicion-transitoria-decima-cuarta", .plazo, "administracion", .anios, none, (some ⟨.le, 3, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:disposicion-transitoria-decima-quinta:001", "disposicion-transitoria-decima-quinta", .plazo, "administracion", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:disposicion-transitoria-decima-sexta:001", "disposicion-transitoria-decima-sexta", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 10, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:disposicion-transitoria-decima-octava:001", "disposicion-transitoria-decima-octava", .plazo, "general", .meses, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:disposicion-transitoria-decima-novena:001", "disposicion-transitoria-decima-novena", .plazo, "general", .meses, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:disposicion-transitoria-vigesima:001", "disposicion-transitoria-vigesima", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar:disposicion-transitoria-vigesima-tercera:001", "disposicion-transitoria-vigesima-tercera", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_carrera_sanitaria : ModeloNorma :=
  { slug := "ley-organica-de-carrera-sanitaria"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 63
    totalUnidadesVigentes := 63
    articulosEjecutables := ["art-9", "art-10", "art-12", "art-13", "art-17", "art-18", "art-25", "art-30", "art-32", "art-33", "art-44", "disposicion-general-cuarta", "disposicion-general-octava", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-final-unica"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-11", "art-14", "art-15", "art-16", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-26", "art-27", "art-28", "art-29", "art-31", "art-34", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-45", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-novena", "disposicion-general-decima"]
    articulosEstructurales := ["art-35", "disposicion-transitoria-tercera", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda"]
    reglas := [
      ⟨"ley-organica-de-carrera-sanitaria:art-9:001", "art-9", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-carrera-sanitaria:art-10:001", "art-10", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-carrera-sanitaria:art-12:001", "art-12", .plazo, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-carrera-sanitaria:art-13:001", "art-13", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-carrera-sanitaria:art-17:001", "art-17", .plazo, "general", .horas, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-carrera-sanitaria:art-17:002", "art-17", .plazo, "general", .horas, (some ⟨.eq, 40, 1⟩), (some ⟨.eq, 40, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-carrera-sanitaria:art-18:001", "art-18", .plazo, "general", .horas, none, (some ⟨.le, 120, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-de-carrera-sanitaria:art-25:001", "art-25", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-carrera-sanitaria:art-30:001", "art-30", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-carrera-sanitaria:art-32:001", "art-32", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-carrera-sanitaria:art-32:002", "art-32", .plazo, "general", .anios, none, (some ⟨.le, 4, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-carrera-sanitaria:art-32:003", "art-32", .plazo, "general", .anios, none, (some ⟨.le, 4, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-de-carrera-sanitaria:art-33:001", "art-33", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-carrera-sanitaria:art-44:001", "art-44", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-carrera-sanitaria:disposicion-general-cuarta:001", "disposicion-general-cuarta", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-carrera-sanitaria:disposicion-general-octava:001", "disposicion-general-octava", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-carrera-sanitaria:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-carrera-sanitaria:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-carrera-sanitaria:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-carrera-sanitaria:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-carrera-sanitaria:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-carrera-sanitaria:disposicion-final-unica:001", "disposicion-final-unica", .plazo, "general", .dias, (some ⟨.eq, 365, 1⟩), (some ⟨.eq, 365, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_del_derecho_al_cuidado_humano : ModeloNorma :=
  { slug := "ley-organica-del-derecho-al-cuidado-humano"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 68
    totalUnidadesVigentes := 68
    articulosEjecutables := ["art-13", "art-14", "art-17", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-40", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-15", "art-16", "art-18", "art-19", "art-20", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena", "disposicion-general-decima"]
    articulosEstructurales := ["disposicion-reformatoria-servicio-publico-primera", "disposicion-reformatoria-servicio-publico-segunda", "disposicion-reformatoria-servicio-publico-tercera", "disposicion-reformatoria-servicio-publico-cuarta", "disposicion-reformatoria-servicio-publico-quinta", "disposicion-reformatoria-codigo-del-trabajo-primera", "disposicion-reformatoria-codigo-del-trabajo-segunda", "disposicion-reformatoria-codigo-del-trabajo-tercera", "disposicion-reformatoria-codigo-del-trabajo-cuarta", "disposicion-reformatoria-economia-violeta-primera", "disposicion-reformatoria-economia-violeta-segunda", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-del-derecho-al-cuidado-humano:art-13:001", "art-13", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:art-14:001", "art-14", .plazo, "general", .meses, none, (some ⟨.le, 15, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:art-17:001", "art-17", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:art-17:002", "art-17", .plazo, "general", .meses, (some ⟨.ge, 6, 1⟩), none, false, false, "desde"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:art-17:003", "art-17", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:art-21:001", "art-21", .plazo, "trabajador", .meses, none, (some ⟨.le, 15, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:art-22:001", "art-22", .plazo, "trabajador", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:art-23:001", "art-23", .plazo, "general", .horas, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:art-23:002", "art-23", .plazo, "general", .meses, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:art-24:001", "art-24", .plazo, "beneficiario", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:art-25:001", "art-25", .plazo, "general", .meses, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:art-25:002", "art-25", .plazo, "general", .otra, (some ⟨.gt, 12, 1⟩), none, false, false, "después de"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:art-25:003", "art-25", .umbral, "general", .meses, (some ⟨.ge, 18, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:art-26:001", "art-26", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:art-27:001", "art-27", .umbral, "trabajador", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:art-28:001", "art-28", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:art-40:001", "art-40", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:disposicion-general-cuarta:001", "disposicion-general-cuarta", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:disposicion-general-quinta:001", "disposicion-general-quinta", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:disposicion-general-sexta:001", "disposicion-general-sexta", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "administracion", .meses, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:disposicion-transitoria-primera:002", "disposicion-transitoria-primera", .plazo, "general", .meses, none, (some ⟨.le, 24, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "persona_natural", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-derecho-al-cuidado-humano:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelosShard03 : List ModeloNorma := [
  modelo_ley_de_seguridad_social_de_la_policia_nacional,
  modelo_ley_de_seguridad_social_de_las_fuerzas_armadas,
  modelo_ley_del_futbolista_profesional,
  modelo_ley_del_servicio_de_cesantia_de_la_policia_nacional,
  modelo_ley_no_105_remuneracion_de_los_maestros_a_efectos_del_pago_de_de,
  modelo_ley_organica_de_apoyo_humanitario_para_combatir_la_crisis_sanitar,
  modelo_ley_organica_de_carrera_sanitaria,
  modelo_ley_organica_del_derecho_al_cuidado_humano
]

noncomputable def shard03FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_de_seguridad_social_de_la_policia_nacional LeyesEc.Corpus.«ley-de-seguridad-social-de-la-policia-nacional» &&
  modeloFielAlCorpus modelo_ley_de_seguridad_social_de_las_fuerzas_armadas LeyesEc.Corpus.«ley-de-seguridad-social-de-las-fuerzas-armadas» &&
  modeloFielAlCorpus modelo_ley_del_futbolista_profesional LeyesEc.Corpus.«ley-del-futbolista-profesional» &&
  modeloFielAlCorpus modelo_ley_del_servicio_de_cesantia_de_la_policia_nacional LeyesEc.Corpus.«ley-del-servicio-de-cesantia-de-la-policia-nacional» &&
  modeloFielAlCorpus modelo_ley_no_105_remuneracion_de_los_maestros_a_efectos_del_pago_de_de LeyesEc.Corpus.«ley-no-105-remuneracion-de-los-maestros-a-efectos-del-pago-de-de» &&
  modeloFielAlCorpus modelo_ley_organica_de_apoyo_humanitario_para_combatir_la_crisis_sanitar LeyesEc.Corpus.«ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar» &&
  modeloFielAlCorpus modelo_ley_organica_de_carrera_sanitaria LeyesEc.Corpus.«ley-organica-de-carrera-sanitaria» &&
  modeloFielAlCorpus modelo_ley_organica_del_derecho_al_cuidado_humano LeyesEc.Corpus.«ley-organica-del-derecho-al-cuidado-humano»

theorem shard03_fiel_al_corpus :
    shard03FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A2.Normas03
