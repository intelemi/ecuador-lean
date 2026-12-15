-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C18
import LeyesEc.Corpus.C19
import LeyesEc.Corpus.C20

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A2.Normas04

open LeyesEc.Ejecutable

def modelo_ley_organica_del_servicio_exterior : ModeloNorma :=
  { slug := "ley-organica-del-servicio-exterior"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 213
    totalUnidadesVigentes := 204
    articulosEjecutables := ["art-43", "art-55", "art-70", "art-95", "art-98", "art-100", "art-101", "art-110", "art-118", "art-121", "art-123", "art-124", "art-130", "art-131", "art-139", "art-140", "art-141", "art-142", "art-143", "art-145", "art-150", "art-154", "art-157", "art-158", "art-160", "art-162", "art-165", "art-172", "art-173", "art-174", "art-175", "art-181", "art-200"]
    articulosL4 := ["art-1", "art-3", "art-4", "art-6", "art-7", "art-8", "art-10", "art-11", "art-12", "art-13", "art-14", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-44", "art-46", "art-47", "art-48", "art-49", "art-50", "art-52", "art-54", "art-57", "art-58", "art-59", "art-60", "art-62", "art-63", "art-65", "art-67", "art-68", "art-69", "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-81", "art-83", "art-86", "art-87", "art-90", "art-91", "art-92", "art-93", "art-94", "art-96", "art-97", "art-99", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-111", "art-112", "art-113", "art-115", "art-116", "art-117", "art-119", "art-120-innum-1", "art-122", "art-125", "art-126", "art-127", "art-128", "art-132", "art-133", "art-134", "art-135", "art-136", "art-137", "art-138", "art-144", "art-146", "art-147", "art-148", "art-149", "art-151", "art-152", "art-153", "art-155", "art-156", "art-159", "art-161", "art-163", "art-164", "art-166", "art-167", "art-168", "art-169", "art-170", "art-171", "art-176", "art-177", "art-178", "art-179", "art-180", "art-182", "art-183", "art-184", "art-185", "art-186", "art-187", "art-188", "art-189", "art-190", "art-191", "art-192", "art-193", "art-194", "art-195", "art-196", "art-197", "art-198", "art-199", "art-201", "art-202", "art-203", "art-204", "art-205", "art-206", "art-206-innum-1", "art-207", "art-208", "disposicion-general-unica"]
    articulosEstructurales := ["art-2", "art-5", "art-9", "art-15", "art-51", "art-53", "art-56", "art-61", "art-64", "art-66", "art-120", "art-209", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-del-servicio-exterior:art-43:001", "art-43", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "mayoria"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-55:001", "art-55", .plazo, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-70:001", "art-70", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-95:001", "art-95", .plazo, "general", .anios, (some ⟨.gt, 10, 1⟩), none, false, false, "después de"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-95:002", "art-95", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-95:003", "art-95", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-98:001", "art-98", .plazo, "general", .anios, (some ⟨.ge, 20, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-98:002", "art-98", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-100:001", "art-100", .plazo, "general", .anios, (some ⟨.gt, 6, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-101:001", "art-101", .umbral, "general", .anios, (some ⟨.eq, 65, 1⟩), (some ⟨.eq, 65, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-101:002", "art-101", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo tras"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-110:001", "art-110", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-118:001", "art-118", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-121:001", "art-121", .plazo, "administracion", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-121:002", "art-121", .plazo, "administracion", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "no menos de"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-123:001", "art-123", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-124:001", "art-124", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-130:001", "art-130", .plazo, "general", .dias, (some ⟨.gt, 8, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-131:001", "art-131", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-139:001", "art-139", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-139:002", "art-139", .umbral, "general", .anios, none, (some ⟨.lt, 21, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-140:001", "art-140", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-140:002", "art-140", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-140:003", "art-140", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-140:004", "art-140", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-140:005", "art-140", .tasa, "administracion", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-141:001", "art-141", .plazo, "general", .meses, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-142:001", "art-142", .tasa, "general", .puntosBase, (some ⟨.eq, 3500, 1⟩), (some ⟨.eq, 3500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-142:002", "art-142", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-143:001", "art-143", .umbral, "general", .meses, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-145:001", "art-145", .plazo, "general", .meses, (some ⟨.gt, 4, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-150:001", "art-150", .plazo, "general", .dias, (some ⟨.gt, 90, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-154:001", "art-154", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-157:001", "art-157", .plazo, "general", .meses, (some ⟨.gt, 11, 1⟩), none, false, false, "después de"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-157:002", "art-157", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-158:001", "art-158", .plazo, "general", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-158:002", "art-158", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-160:001", "art-160", .plazo, "administracion", .dias, none, (some ⟨.le, 8, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-162:001", "art-162", .plazo, "administracion", .dias, none, (some ⟨.le, 8, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-165:001", "art-165", .plazo, "general", .horas, none, (some ⟨.le, 2, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-165:002", "art-165", .plazo, "general", .horas, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-172:001", "art-172", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-173:001", "art-173", .sancion, "general", .puntosBase, none, (some ⟨.le, 1000, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-174:001", "art-174", .plazo, "general", .dias, (some ⟨.ge, 8, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-175:001", "art-175", .plazo, "general", .meses, (some ⟨.ge, 6, 1⟩), none, false, false, "no menos de"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-181:001", "art-181", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-del-servicio-exterior:art-200:001", "art-200", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_organica_del_servicio_publico : ModeloNorma :=
  { slug := "ley-organica-del-servicio-publico"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 215
    totalUnidadesVigentes := 208
    articulosEjecutables := ["art-4-1-innum-1", "art-5", "art-6", "art-9", "art-11", "art-14", "art-15", "art-16", "art-17", "art-18", "art-22", "art-23", "art-24", "art-25", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-38", "art-43", "art-43-innum-1", "art-46", "art-49-innum-1", "art-49-innum-2", "art-49-innum-4", "art-49-innum-5", "art-49-innum-6", "art-49-innum-10", "art-49-innum-11", "art-49-innum-14", "art-49-innum-18", "art-49-innum-20", "art-49-innum-21", "art-49-innum-22", "art-49-innum-24", "art-49-innum-26", "art-49-innum-28", "art-51", "art-56", "art-57", "art-58", "art-64", "art-66", "art-68", "art-72", "art-74", "art-77", "art-78", "art-80", "art-81", "art-90", "art-91", "art-92", "art-97", "art-98", "art-99", "art-105", "art-108", "art-114", "art-118", "art-124", "art-129", "art-130", "art-132", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-decima-tercera", "disposicion-general-decima-sexta", "disposicion-general-decima-novena", "disposicion-general-vigesima", "disposicion-transitoria-segunda", "disposicion-transitoria-cuarta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-duodecima", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-sexta"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-4-1", "art-4-1-innum-2", "art-7", "art-8", "art-10", "art-12", "art-13", "art-19", "art-20", "art-21", "art-24-1", "art-26", "art-34", "art-36", "art-37", "art-39", "art-40", "art-41", "art-42", "art-44", "art-45", "art-47", "art-49", "art-49-innum-3", "art-49-innum-7", "art-49-innum-8", "art-49-innum-9", "art-49-innum-12", "art-49-innum-13", "art-49-innum-15", "art-49-innum-16", "art-49-innum-17", "art-49-innum-19", "art-49-innum-23", "art-49-innum-25", "art-49-innum-29", "art-50", "art-52", "art-53", "art-54", "art-55", "art-59", "art-61", "art-62", "art-63", "art-65", "art-67", "art-69", "art-70", "art-71", "art-73", "art-75", "art-76", "art-79", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-93", "art-94", "art-95", "art-96", "art-100", "art-101", "art-102", "art-103", "art-104", "art-106", "art-107", "art-109", "art-110", "art-111", "art-112", "art-113", "art-115", "art-116", "art-117", "art-119", "art-120", "art-121", "art-122", "art-123", "art-125", "art-126", "art-127", "art-128", "art-131", "art-134", "art-136", "disposicion-general-primera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena", "disposicion-general-decima", "disposicion-general-decima-primera", "disposicion-general-decima-segunda", "disposicion-general-decima-cuarta", "disposicion-general-decima-quinta", "disposicion-general-decima-septima", "disposicion-general-decima-octava", "disposicion-general-vigesima-primera", "disposicion-general-vigesima-segunda"]
    articulosEstructurales := ["art-35", "art-49-innum-27", "disposicion-transitoria-primera", "disposicion-transitoria-tercera", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-final-primera", "disposicion-final-segunda", "disposicion-final-tercera", "disposicion-final-cuarta", "disposicion-derogatoria-unica"]
    reglas := [
      ⟨"ley-organica-del-servicio-publico:art-4-1-innum-1:001", "art-4-1-innum-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico:art-5:001", "art-5", .umbral, "general", .anios, (some ⟨.gt, 18, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-del-servicio-publico:art-5:002", "art-5", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-del-servicio-publico:art-6:001", "art-6", .prohibicion, "persona_juridica", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-servicio-publico:art-9:001", "art-9", .tasa, "institucion_financiera", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-organica-del-servicio-publico:art-9:002", "art-9", .plazo, "administracion", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-11:001", "art-11", .plazo, "administracion", .dias, none, (some ⟨.le, 45, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-del-servicio-publico:art-14:001", "art-14", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico:art-15:001", "art-15", .plazo, "administracion", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-16:001", "art-16", .plazo, "general", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-17:001", "art-17", .plazo, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-17:002", "art-17", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-servicio-publico:art-18:001", "art-18", .plazo, "administracion", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-del-servicio-publico:art-22:001", "art-22", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico:art-23:001", "art-23", .plazo, "militar_policial", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico:art-23:002", "art-23", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-del-servicio-publico:art-23:003", "art-23", .umbral, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico:art-24:001", "art-24", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico:art-25:001", "art-25", .plazo, "general", .horas, (some ⟨.ge, 8, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-del-servicio-publico:art-25:002", "art-25", .plazo, "general", .dias, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-25:003", "art-25", .plazo, "general", .horas, (some ⟨.eq, 40, 1⟩), (some ⟨.eq, 40, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-25:004", "art-25", .plazo, "general", .horas, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico:art-27:001", "art-27", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico:art-27:002", "art-27", .plazo, "general", .otra, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-27:003", "art-27", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-27:004", "art-27", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-27:005", "art-27", .plazo, "general", .dias, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-27:006", "art-27", .plazo, "general", .dias, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-27:007", "art-27", .plazo, "persona_natural", .dias, (some ⟨.eq, 25, 1⟩), (some ⟨.eq, 25, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-27:008", "art-27", .plazo, "beneficiario", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-27:009", "art-27", .plazo, "general", .dias, (some ⟨.eq, 25, 1⟩), (some ⟨.eq, 25, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-27:010", "art-27", .plazo, "administracion", .dias, none, (some ⟨.le, 8, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico:art-27:011", "art-27", .plazo, "general", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico:art-27:012", "art-27", .plazo, "general", .dias, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-28:001", "art-28", .plazo, "general", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico:art-28:002", "art-28", .plazo, "administracion", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico:art-28:003", "art-28", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-del-servicio-publico:art-28:004", "art-28", .plazo, "beneficiario", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico:art-28:005", "art-28", .plazo, "beneficiario", .meses, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-del-servicio-publico:art-28:006", "art-28", .plazo, "general", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-del-servicio-publico:art-29:001", "art-29", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-29:002", "art-29", .plazo, "general", .meses, (some ⟨.gt, 11, 1⟩), none, false, false, "después de"⟩,
      ⟨"ley-organica-del-servicio-publico:art-29:003", "art-29", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico:art-30:001", "art-30", .plazo, "administracion", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico:art-30:002", "art-30", .plazo, "administracion", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-del-servicio-publico:art-30:003", "art-30", .plazo, "administracion", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico:art-30:004", "art-30", .plazo, "administracion", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-del-servicio-publico:art-31:001", "art-31", .plazo, "administracion", .anios, none, (some ⟨.le, 6, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico:art-31:002", "art-31", .plazo, "administracion", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-del-servicio-publico:art-32:001", "art-32", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico:art-33:001", "art-33", .plazo, "general", .horas, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico:art-33:002", "art-33", .plazo, "general", .horas, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-33:003", "art-33", .plazo, "general", .meses, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-33:004", "art-33", .plazo, "administracion", .horas, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-38:001", "art-38", .plazo, "general", .meses, none, (some ⟨.le, 10, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-servicio-publico:art-38:002", "art-38", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-43:001", "art-43", .sancion, "general", .puntosBase, none, (some ⟨.le, 1000, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-del-servicio-publico:art-43-innum-1:001", "art-43-innum-1", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-43-innum-1:002", "art-43-innum-1", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-43-innum-1:003", "art-43-innum-1", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-46:001", "art-46", .plazo, "general", .diasHabiles, none, (some ⟨.le, 60, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-del-servicio-publico:art-49-innum-1:001", "art-49-innum-1", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-servicio-publico:art-49-innum-2:001", "art-49-innum-2", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-servicio-publico:art-49-innum-4:001", "art-49-innum-4", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-servicio-publico:art-49-innum-5:001", "art-49-innum-5", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-del-servicio-publico:art-49-innum-6:001", "art-49-innum-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico:art-49-innum-10:001", "art-49-innum-10", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico:art-49-innum-11:001", "art-49-innum-11", .tasa, "general", .puntosBase, none, (some ⟨.le, 100, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico:art-49-innum-14:001", "art-49-innum-14", .plazo, "general", .horas, (some ⟨.eq, 48, 1⟩), (some ⟨.eq, 48, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-49-innum-14:002", "art-49-innum-14", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-del-servicio-publico:art-49-innum-14:004", "art-49-innum-14", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-49-innum-18:001", "art-49-innum-18", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-servicio-publico:art-49-innum-20:001", "art-49-innum-20", .plazo, "general", .meses, (some ⟨.gt, 3, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-del-servicio-publico:art-49-innum-21:001", "art-49-innum-21", .plazo, "general", .dias, (some ⟨.gt, 20, 1⟩), none, false, true, "después de"⟩,
      ⟨"ley-organica-del-servicio-publico:art-49-innum-22:001", "art-49-innum-22", .plazo, "administracion", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-del-servicio-publico:art-49-innum-24:001", "art-49-innum-24", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico:art-49-innum-26:001", "art-49-innum-26", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-servicio-publico:art-49-innum-28:001", "art-49-innum-28", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-del-servicio-publico:art-49-innum-28:002", "art-49-innum-28", .plazo, "administracion", .horas, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-49-innum-28:003", "art-49-innum-28", .plazo, "general", .horas, (some ⟨.ge, 48, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-del-servicio-publico:art-51:001", "art-51", .plazo, "administracion", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-56:001", "art-56", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-57:001", "art-57", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico:art-58:001", "art-58", .tasa, "general", .puntosBase, none, (some ⟨.le, 2000, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-del-servicio-publico:art-58:002", "art-58", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-64:001", "art-64", .tasa, "general", .puntosBase, none, (some ⟨.le, 400, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico:art-64:002", "art-64", .tasa, "general", .puntosBase, (some ⟨.eq, 400, 1⟩), (some ⟨.eq, 400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-64:003", "art-64", .sancion, "trabajador", .sbu, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-64:004", "art-64", .sancion, "trabajador", .sbu, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-64:005", "art-64", .sancion, "administracion", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-64:006", "art-64", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-66:001", "art-66", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico:art-68:001", "art-68", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico:art-72:001", "art-72", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico:art-74:001", "art-74", .plazo, "administracion", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-organica-del-servicio-publico:art-77:001", "art-77", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico:art-78:001", "art-78", .plazo, "general", .dias, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-78:002", "art-78", .plazo, "general", .dias, none, (some ⟨.le, 8, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-servicio-publico:art-80:001", "art-80", .plazo, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-81:001", "art-81", .umbral, "general", .anios, (some ⟨.ge, 65, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-del-servicio-publico:art-81:002", "art-81", .umbral, "general", .anios, (some ⟨.eq, 70, 1⟩), (some ⟨.eq, 70, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-90:001", "art-90", .plazo, "general", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-91:001", "art-91", .plazo, "general", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-92:001", "art-92", .plazo, "general", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-92:002", "art-92", .plazo, "general", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-97:001", "art-97", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 3⟩), (some ⟨.eq, 2500, 3⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-98:001", "art-98", .umbral, "general", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-98:002", "art-98", .umbral, "persona_natural", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-99:001", "art-99", .umbral, "general", .otra, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-105:001", "art-105", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-servicio-publico:art-108:001", "art-108", .plazo, "general", .meses, none, (some ⟨.le, 1, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-del-servicio-publico:art-114:001", "art-114", .plazo, "general", .horas, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-servicio-publico:art-114:002", "art-114", .plazo, "general", .horas, none, (some ⟨.le, 4, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico:art-114:003", "art-114", .plazo, "general", .horas, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-servicio-publico:art-114:004", "art-114", .plazo, "general", .horas, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-servicio-publico:art-114:005", "art-114", .plazo, "general", .horas, none, (some ⟨.le, 60, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-del-servicio-publico:art-114:006", "art-114", .tasa, "general", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-114:007", "art-114", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-114:008", "art-114", .plazo, "general", .dias, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-114:009", "art-114", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-118:001", "art-118", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-servicio-publico:art-124:001", "art-124", .umbral, "trabajador", .sbu, none, (some ⟨.le, 300, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-del-servicio-publico:art-129:001", "art-129", .umbral, "trabajador", .sbu, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:art-129:002", "art-129", .umbral, "trabajador", .sbu, none, (some ⟨.le, 15000, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-servicio-publico:art-130:001", "art-130", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-servicio-publico:art-132:001", "art-132", .plazo, "juez", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-general-segunda:001", "disposicion-general-segunda", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "empleador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-general-decima-tercera:001", "disposicion-general-decima-tercera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-general-decima-sexta:001", "disposicion-general-decima-sexta", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-general-decima-novena:001", "disposicion-general-decima-novena", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-general-vigesima:001", "disposicion-general-vigesima", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "trabajador", .anios, none, (some ⟨.le, 2, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "administracion", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .anios, (some ⟨.gt, 4, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-transitoria-octava:002", "disposicion-transitoria-octava", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-transitoria-octava:003", "disposicion-transitoria-octava", .tasa, "general", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-transitoria-octava:004", "disposicion-transitoria-octava", .tasa, "general", .puntosBase, (some ⟨.eq, 400, 1⟩), (some ⟨.eq, 400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-transitoria-octava:005", "disposicion-transitoria-octava", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-transitoria-novena:002", "disposicion-transitoria-novena", .plazo, "general", .horas, none, (some ⟨.lt, 8, 1⟩), false, false, "inferior"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-transitoria-novena:003", "disposicion-transitoria-novena", .plazo, "general", .horas, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "administracion", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-transitoria-decima-primera:001", "disposicion-transitoria-decima-primera", .plazo, "administracion", .anios, (some ⟨.ge, 4, 1⟩), none, false, true, "o más"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-transitoria-duodecima:001", "disposicion-transitoria-duodecima", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-transitoria-decima-tercera:001", "disposicion-transitoria-decima-tercera", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-transitoria-decima-cuarta:001", "disposicion-transitoria-decima-cuarta", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-transitoria-decima-cuarta:002", "disposicion-transitoria-decima-cuarta", .plazo, "administracion", .meses, (some ⟨.gt, 12, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-transitoria-decima-quinta:001", "disposicion-transitoria-decima-quinta", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-del-servicio-publico:disposicion-transitoria-decima-sexta:001", "disposicion-transitoria-decima-sexta", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_organica_para_impulsar_la_economia_violeta : ModeloNorma :=
  { slug := "ley-organica-para-impulsar-la-economia-violeta"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 31
    totalUnidadesVigentes := 29
    articulosEjecutables := ["art-5", "art-6", "art-7", "art-9", "art-11", "art-13", "art-17", "art-19", "art-21", "art-22", "art-28", "disposicion-transitoria-unica"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-8", "art-10", "art-12", "art-14", "art-15", "art-16", "art-18", "art-20", "art-26", "art-27", "disposicion-general-unica"]
    articulosEstructurales := ["art-23", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-impulsar-la-economia-violeta:art-5:001", "art-5", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-violeta:art-6:001", "art-6", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-violeta:art-7:001", "art-7", .plazo, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-violeta:art-7:002", "art-7", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-violeta:art-7:003", "art-7", .plazo, "general", .horas, none, (some ⟨.le, 40, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-violeta:art-7:004", "art-7", .plazo, "general", .horas, none, (some ⟨.le, 10, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-violeta:art-9:001", "art-9", .obligacion, "trabajador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-violeta:art-11:001", "art-11", .umbral, "general", .anios, (some ⟨.ge, 16, 1⟩), none, false, false, "desde"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-violeta:art-13:001", "art-13", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-violeta:art-17:001", "art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-violeta:art-19:001", "art-19", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-violeta:art-21:001", "art-21", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-violeta:art-22:001", "art-22", .prohibicion, "empleador", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-violeta:art-28:001", "art-28", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-violeta:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "administracion", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_para_la_igualdad_salarial_entre_mujeres_y_hombres : ModeloNorma :=
  { slug := "ley-organica-para-la-igualdad-salarial-entre-mujeres-y-hombres"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 21
    totalUnidadesVigentes := 21
    articulosEjecutables := ["art-6", "art-7", "art-9", "art-12", "art-13", "disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-8", "art-10", "art-11", "art-14", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"]
    articulosEstructurales := ["art-5", "disposicion-transitoria-primera", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-la-igualdad-salarial-entre-mujeres-y-hombres:art-6:001", "art-6", .obligacion, "empleador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-igualdad-salarial-entre-mujeres-y-hombres:art-7:001", "art-7", .obligacion, "empleador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-igualdad-salarial-entre-mujeres-y-hombres:art-9:001", "art-9", .obligacion, "empleador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-igualdad-salarial-entre-mujeres-y-hombres:art-12:001", "art-12", .plazo, "general", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-la-igualdad-salarial-entre-mujeres-y-hombres:art-13:001", "art-13", .obligacion, "empleador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-igualdad-salarial-entre-mujeres-y-hombres:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "empleador", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_para_la_justicia_laboral_y_reconocimiento_del_trabaj : ModeloNorma :=
  { slug := "ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 76
    totalUnidadesVigentes := 73
    articulosEjecutables := ["art-4", "art-9", "art-19", "art-20", "art-25", "art-35", "art-47", "art-56", "art-59", "art-62", "art-67", "art-68", "disposicion-transitoria-primera", "disposicion-transitoria-cuarta"]
    articulosL4 := ["art-6", "art-7", "art-18", "art-23", "art-24", "art-28", "art-29", "art-32", "art-34", "art-36", "art-37", "art-38", "art-40", "art-41", "art-42", "art-43", "art-44", "art-51", "art-53", "art-54", "art-58", "art-63", "art-64", "disposicion-general-unica"]
    articulosEstructurales := ["art-1", "art-2", "art-3", "art-5", "art-8", "art-10", "art-11", "art-12", "art-13", "art-14", "art-16", "art-17", "art-21", "art-22", "art-26", "art-27", "art-30", "art-31", "art-33", "art-39", "art-45", "art-46", "art-48", "art-50", "art-52", "art-55", "art-57", "art-60", "art-61", "art-65", "art-66", "art-69", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj:art-4:001", "art-4", .obligacion, "empleador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj:art-9:001", "art-9", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj:art-19:001", "art-19", .obligacion, "trabajador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj:art-20:001", "art-20", .obligacion, "empleador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj:art-25:001", "art-25", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj:art-35:001", "art-35", .obligacion, "trabajador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj:art-47:001", "art-47", .prohibicion, "trabajador", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj:art-56:001", "art-56", .obligacion, "empleador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj:art-59:001", "art-59", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj:art-62:001", "art-62", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj:art-67:001", "art-67", .obligacion, "empleador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj:art-68:001", "art-68", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "administracion", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_reformatoria_discriminacion_por_edad_sistema_laboral : ModeloNorma :=
  { slug := "ley-organica-reformatoria-discriminacion-por-edad-sistema-laboral"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 19
    totalUnidadesVigentes := 19
    articulosEjecutables := ["art-1", "art-2", "art-10", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"]
    articulosL4 := ["art-3", "art-4", "art-5", "art-7", "art-8", "art-9", "art-11", "art-12", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["art-6", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-reformatoria-discriminacion-por-edad-sistema-laboral:art-1:001", "art-1", .obligacion, "empleador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-reformatoria-discriminacion-por-edad-sistema-laboral:art-2:001", "art-2", .prohibicion, "trabajador", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-reformatoria-discriminacion-por-edad-sistema-laboral:art-10:001", "art-10", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-reformatoria-discriminacion-por-edad-sistema-laboral:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "trabajador", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-reformatoria-discriminacion-por-edad-sistema-laboral:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-reformatoria-discriminacion-por-edad-sistema-laboral:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-reformatoria-discriminacion-por-edad-sistema-laboral:disposicion-transitoria-tercera:002", "disposicion-transitoria-tercera", .umbral, "general", .anios, (some ⟨.gt, 40, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-reformatoria-discriminacion-por-edad-sistema-laboral:disposicion-transitoria-tercera:003", "disposicion-transitoria-tercera", .plazo, "general", .meses, (some ⟨.ge, 6, 1⟩), none, false, false, "antes del acto"⟩
    ]
  }

def modelo_ley_para_el_pago_mensual_del_fondo_de_reserva_y_regimen_solidario : ModeloNorma :=
  { slug := "ley-para-el-pago-mensual-del-fondo-de-reserva-y-regimen-solidario"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 10
    totalUnidadesVigentes := 10
    articulosEjecutables := ["art-2", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"]
    articulosL4 := ["art-3", "disposicion-general-unica"]
    articulosEstructurales := ["art-1", "art-4", "disposicion-transitoria-cuarta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-para-el-pago-mensual-del-fondo-de-reserva-y-regimen-solidario:art-2:001", "art-2", .obligacion, "beneficiario", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-el-pago-mensual-del-fondo-de-reserva-y-regimen-solidario:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .tasa, "empleador", .puntosBase, (some ⟨.eq, 833, 1⟩), (some ⟨.eq, 833, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-el-pago-mensual-del-fondo-de-reserva-y-regimen-solidario:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "persona_natural", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-el-pago-mensual-del-fondo-de-reserva-y-regimen-solidario:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .tasa, "persona_natural", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-el-pago-mensual-del-fondo-de-reserva-y-regimen-solidario:disposicion-transitoria-segunda:003", "disposicion-transitoria-segunda", .plazo, "persona_natural", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-para-el-pago-mensual-del-fondo-de-reserva-y-regimen-solidario:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "persona_natural", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-para-el-pago-mensual-del-fondo-de-reserva-y-regimen-solidario:disposicion-transitoria-tercera:002", "disposicion-transitoria-tercera", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-para-el-pago-mensual-del-fondo-de-reserva-y-regimen-solidario:disposicion-transitoria-tercera:003", "disposicion-transitoria-tercera", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-para-el-pago-mensual-del-fondo-de-reserva-y-regimen-solidario:disposicion-transitoria-tercera:004", "disposicion-transitoria-tercera", .plazo, "beneficiario", .dias, (some ⟨.gt, 90, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-para-el-pago-mensual-del-fondo-de-reserva-y-regimen-solidario:disposicion-transitoria-tercera:005", "disposicion-transitoria-tercera", .plazo, "beneficiario", .dias, (some ⟨.ge, 60, 1⟩), none, false, false, "al menos"⟩
    ]
  }

def modelosShard04 : List ModeloNorma := [
  modelo_ley_organica_del_servicio_exterior,
  modelo_ley_organica_del_servicio_publico,
  modelo_ley_organica_para_impulsar_la_economia_violeta,
  modelo_ley_organica_para_la_igualdad_salarial_entre_mujeres_y_hombres,
  modelo_ley_organica_para_la_justicia_laboral_y_reconocimiento_del_trabaj,
  modelo_ley_organica_reformatoria_discriminacion_por_edad_sistema_laboral,
  modelo_ley_para_el_pago_mensual_del_fondo_de_reserva_y_regimen_solidario
]

noncomputable def shard04FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_organica_del_servicio_exterior LeyesEc.Corpus.«ley-organica-del-servicio-exterior» &&
  modeloFielAlCorpus modelo_ley_organica_del_servicio_publico LeyesEc.Corpus.«ley-organica-del-servicio-publico» &&
  modeloFielAlCorpus modelo_ley_organica_para_impulsar_la_economia_violeta LeyesEc.Corpus.«ley-organica-para-impulsar-la-economia-violeta» &&
  modeloFielAlCorpus modelo_ley_organica_para_la_igualdad_salarial_entre_mujeres_y_hombres LeyesEc.Corpus.«ley-organica-para-la-igualdad-salarial-entre-mujeres-y-hombres» &&
  modeloFielAlCorpus modelo_ley_organica_para_la_justicia_laboral_y_reconocimiento_del_trabaj LeyesEc.Corpus.«ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj» &&
  modeloFielAlCorpus modelo_ley_organica_reformatoria_discriminacion_por_edad_sistema_laboral LeyesEc.Corpus.«ley-organica-reformatoria-discriminacion-por-edad-sistema-laboral» &&
  modeloFielAlCorpus modelo_ley_para_el_pago_mensual_del_fondo_de_reserva_y_regimen_solidario LeyesEc.Corpus.«ley-para-el-pago-mensual-del-fondo-de-reserva-y-regimen-solidario»

theorem shard04_fiel_al_corpus :
    shard04FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A2.Normas04
