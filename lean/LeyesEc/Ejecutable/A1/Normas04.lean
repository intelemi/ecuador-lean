-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C19
import LeyesEc.Corpus.C20
import LeyesEc.Corpus.C21

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A1.Normas04

open LeyesEc.Ejecutable

def modelo_ley_organica_para_el_cierre_de_la_crisis_bancaria_de_1999 : ModeloNorma :=
  { slug := "ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 54
    totalUnidadesVigentes := 54
    articulosEjecutables := ["art-1", "art-2", "art-2-1", "art-4", "art-4-1", "art-7", "art-9", "art-10", "art-11", "art-13", "art-14", "art-15", "art-16", "art-18", "art-19", "art-21", "art-22", "art-24", "art-25", "art-28-2", "art-28-3", "art-29", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-quinta", "disposicion-general-septima", "disposicion-general-decima", "disposicion-general-duodecima"]
    articulosL4 := ["art-3", "art-5", "art-6", "art-8", "art-12", "art-17", "art-20", "art-23", "art-26", "art-27", "art-28", "art-28-1", "art-29-1", "disposicion-general-primera", "disposicion-general-cuarta", "disposicion-general-sexta", "disposicion-general-octava", "disposicion-general-novena", "disposicion-general-undecima", "disposicion-general-innum-1"]
    articulosEstructurales := ["disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-transitoria-unica", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-1:001", "art-1", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 120, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-1:002", "art-1", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 150, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-2:001", "art-2", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-2-1:001", "art-2-1", .plazo, "institucion_financiera", .meses, none, (some ⟨.le, 2, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-2-1:002", "art-2-1", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-4:001", "art-4", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-4:002", "art-4", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-4:003", "art-4", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-4-1:001", "art-4-1", .plazo, "institucion_financiera", .anios, none, (some ⟨.le, 1, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-7:001", "art-7", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-9:001", "art-9", .umbral, "institucion_financiera", .centavosUsd, none, (some ⟨.le, 7500000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-9:002", "art-9", .plazo, "general", .dias, (some ⟨.eq, 365, 1⟩), (some ⟨.eq, 365, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-9:003", "art-9", .umbral, "general", .centavosUsd, none, (some ⟨.le, 7500000, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-10:001", "art-10", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-11:001", "art-11", .umbral, "general", .centavosUsd, (some ⟨.gt, 7500000, 1⟩), none, false, true, "exceder"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-13:001", "art-13", .plazo, "beneficiario", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-14:001", "art-14", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-14:002", "art-14", .plazo, "administracion", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-14:003", "art-14", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-14:004", "art-14", .plazo, "administracion", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-14:005", "art-14", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-14:006", "art-14", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-14:007", "art-14", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-14:008", "art-14", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-14:009", "art-14", .tasa, "institucion_financiera", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-15:001", "art-15", .umbral, "general", .centavosUsd, none, (some ⟨.le, 10000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-15:002", "art-15", .umbral, "general", .centavosUsd, (some ⟨.gt, 10000000, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-15:003", "art-15", .umbral, "general", .centavosUsd, none, (some ⟨.le, 200000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-15:004", "art-15", .tasa, "general", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-15:005", "art-15", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-15:006", "art-15", .umbral, "general", .centavosUsd, (some ⟨.gt, 200000000, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-15:007", "art-15", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-15:008", "art-15", .tasa, "general", .puntosBase, (some ⟨.ge, 3500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-15:009", "art-15", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-15:010", "art-15", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, false, "no mayor"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-15:011", "art-15", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-15:012", "art-15", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-15:013", "art-15", .plazo, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-15:014", "art-15", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-16:001", "art-16", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-18:001", "art-18", .tasa, "institucion_financiera", .puntosBase, none, (some ⟨.le, 2000, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-18:002", "art-18", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 365, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-19:001", "art-19", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-21:001", "art-21", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-22:001", "art-22", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-24:001", "art-24", .umbral, "general", .centavosUsd, none, (some ⟨.le, 500000, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-25:001", "art-25", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-28-2:001", "art-28-2", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-28-3:001", "art-28-3", .plazo, "general", .anios, none, (some ⟨.le, 6, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-28-3:002", "art-28-3", .tasa, "general", .puntosBase, none, (some ⟨.le, 500, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:art-29:001", "art-29", .obligacion, "institucion_financiera", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:disposicion-general-segunda:001", "disposicion-general-segunda", .tasa, "general", .puntosBase, (some ⟨.ge, 600, 1⟩), none, false, true, "o más"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:disposicion-general-tercera:001", "disposicion-general-tercera", .tasa, "general", .puntosBase, (some ⟨.ge, 600, 1⟩), none, false, true, "o más"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:disposicion-general-quinta:001", "disposicion-general-quinta", .sancion, "trabajador", .sbu, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:disposicion-general-septima:001", "disposicion-general-septima", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:disposicion-general-decima:001", "disposicion-general-decima", .obligacion, "institucion_financiera", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:disposicion-general-duodecima:001", "disposicion-general-duodecima", .tasa, "institucion_financiera", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999:disposicion-general-duodecima:002", "disposicion-general-duodecima", .tasa, "administracion", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_para_el_desarrollo_economico_y_sostenibilidad_fiscal : ModeloNorma :=
  { slug := "ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 233
    totalUnidadesVigentes := 207
    articulosEjecutables := ["art-5", "art-6", "art-9", "art-10", "art-12", "art-13", "art-18", "art-20", "art-21", "art-23", "art-24", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-39", "art-40", "art-44", "art-46", "art-55", "art-58", "art-66", "art-71", "art-78", "art-79", "art-94", "art-100", "art-111", "art-151", "art-156", "art-172", "art-175", "art-176", "art-182", "art-186", "art-189", "art-196", "art-200", "disposicion-general-septima", "disposicion-transitoria-segunda", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-decimo-segunda", "disposicion-transitoria-decimo-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-7", "art-8", "art-11", "art-14", "art-15", "art-16", "art-17", "art-19", "art-22", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-47", "art-48", "art-49", "art-50", "art-51", "art-57", "art-59", "art-62", "art-64", "art-65", "art-69", "art-70", "art-72", "art-74", "art-80", "art-81", "art-83", "art-86", "art-87", "art-95", "art-102", "art-103", "art-104", "art-105", "art-107", "art-108", "art-110", "art-117", "art-118", "art-119", "art-120", "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-129", "art-146", "art-149", "art-150", "art-153", "art-160", "art-165", "art-166", "art-168", "art-171", "art-173", "art-181", "art-183", "art-185", "art-187", "art-188", "art-190", "art-191", "art-192", "art-194", "art-195", "art-199", "art-201", "art-202", "art-205", "art-206", "art-207", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-octava", "disposicion-interpretativa-primera"]
    articulosEstructurales := ["art-41", "art-42", "art-43", "art-45", "art-52", "art-53", "art-54", "art-56", "art-60", "art-61", "art-63", "art-67", "art-68", "art-73", "art-75", "art-76", "art-77", "art-82", "art-84", "art-85", "art-88", "art-89", "art-90", "art-91", "art-92", "art-93", "art-96", "art-97", "art-98", "art-99", "art-101", "art-106", "art-109", "art-130", "art-147", "art-148", "art-152", "art-154", "art-155", "art-157", "art-158", "art-159", "art-161", "art-162", "art-163", "art-164", "art-167", "art-169", "art-170", "art-174", "art-177", "art-178", "art-179", "art-180", "art-184", "art-193", "art-197", "art-198", "art-203", "art-204", "disposicion-transitoria-tercera", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decimo-tercera", "disposicion-derogatoria-primera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-5:001", "art-5", .umbral, "juez", .centavosUsd, (some ⟨.ge, 100000000, 1⟩), none, false, false, "igual o mayor"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-5:002", "art-5", .umbral, "juez", .centavosUsd, (some ⟨.ge, 200000000, 1⟩), none, false, false, "igual o mayor"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-6:001", "art-6", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-9:001", "art-9", .umbral, "juez", .centavosUsd, (some ⟨.ge, 500000000, 1⟩), none, false, true, "igual o mayor"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-10:001", "art-10", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-12:001", "art-12", .tasa, "administracion", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-13:001", "art-13", .sancion, "juez", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-18:001", "art-18", .obligacion, "contribuyente", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-20:001", "art-20", .tasa, "persona_juridica", .puntosBase, (some ⟨.gt, 1000, 1⟩), none, false, true, "mayor"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-21:001", "art-21", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-23:001", "art-23", .obligacion, "contribuyente", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-24:001", "art-24", .plazo, "contribuyente", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-24:002", "art-24", .tasa, "contribuyente", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-26:001", "art-26", .plazo, "contribuyente", .anios, none, (some ⟨.le, 2, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-27:001", "art-27", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-28:001", "art-28", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-29:001", "art-29", .prohibicion, "contribuyente", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-30:001", "art-30", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-31:001", "art-31", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-39:001", "art-39", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-40:001", "art-40", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-44:001", "art-44", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-46:001", "art-46", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-55:001", "art-55", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-58:001", "art-58", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-66:001", "art-66", .obligacion, "contribuyente", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-71:001", "art-71", .obligacion, "contribuyente", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-78:001", "art-78", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-79:001", "art-79", .prohibicion, "contribuyente", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-94:001", "art-94", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-100:001", "art-100", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-111:001", "art-111", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-151:001", "art-151", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-156:001", "art-156", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-172:001", "art-172", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-175:001", "art-175", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-176:001", "art-176", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-182:001", "art-182", .prohibicion, "persona_juridica", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-186:001", "art-186", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-189:001", "art-189", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-196:001", "art-196", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:art-200:001", "art-200", .obligacion, "institucion_financiera", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:disposicion-general-septima:001", "disposicion-general-septima", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 60, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .tasa, "general", .puntosBase, none, (some ⟨.le, 10000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:disposicion-transitoria-quinta:002", "disposicion-transitoria-quinta", .plazo, "general", .anios, none, (some ⟨.le, 10, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "administracion", .meses, none, (some ⟨.le, 48, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "contribuyente", .meses, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:disposicion-transitoria-septima:002", "disposicion-transitoria-septima", .tasa, "contribuyente", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:disposicion-transitoria-septima:003", "disposicion-transitoria-septima", .plazo, "contribuyente", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:disposicion-transitoria-septima:004", "disposicion-transitoria-septima", .tasa, "contribuyente", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:disposicion-transitoria-septima:005", "disposicion-transitoria-septima", .plazo, "contribuyente", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:disposicion-transitoria-septima:006", "disposicion-transitoria-septima", .plazo, "contribuyente", .dias, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:disposicion-transitoria-septima:007", "disposicion-transitoria-septima", .plazo, "contribuyente", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:disposicion-transitoria-septima:008", "disposicion-transitoria-septima", .tasa, "contribuyente", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:disposicion-transitoria-septima:009", "disposicion-transitoria-septima", .tasa, "general", .puntosBase, (some ⟨.ge, 2500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:disposicion-transitoria-decimo-segunda:001", "disposicion-transitoria-decimo-segunda", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal:disposicion-transitoria-decimo-cuarta:001", "disposicion-transitoria-decimo-cuarta", .plazo, "general", .diasHabiles, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, true, "exacto"⟩
    ]
  }

def modelo_ley_organica_para_el_desarrollo_regulacion_y_control_de_los_servicios_financieros_tecnologicos_ley_fintech : ModeloNorma :=
  { slug := "ley-organica-para-el-desarrollo-regulacion-y-control-de-los-servicios-financieros-tecnologicos-ley-fintech"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 24
    totalUnidadesVigentes := 24
    articulosEjecutables := ["art-6", "art-7", "art-12", "art-14", "art-16", "art-19", "disposicion-general-primera", "disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-8", "art-13", "art-15", "disposicion-general-segunda"]
    articulosEstructurales := ["art-9", "art-10", "art-11", "art-17", "art-18", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-el-desarrollo-regulacion-y-control-de-los-servicios-financieros-tecnologicos-ley-fintech:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-regulacion-y-control-de-los-servicios-financieros-tecnologicos-ley-fintech:art-7:001", "art-7", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-regulacion-y-control-de-los-servicios-financieros-tecnologicos-ley-fintech:art-12:001", "art-12", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-regulacion-y-control-de-los-servicios-financieros-tecnologicos-ley-fintech:art-14:001", "art-14", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-regulacion-y-control-de-los-servicios-financieros-tecnologicos-ley-fintech:art-16:001", "art-16", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-regulacion-y-control-de-los-servicios-financieros-tecnologicos-ley-fintech:art-19:001", "art-19", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-regulacion-y-control-de-los-servicios-financieros-tecnologicos-ley-fintech:disposicion-general-primera:001", "disposicion-general-primera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-regulacion-y-control-de-los-servicios-financieros-tecnologicos-ley-fintech:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-regulacion-y-control-de-los-servicios-financieros-tecnologicos-ley-fintech:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .anios, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, true, "exacto"⟩
    ]
  }

def modelo_ley_organica_para_el_equilibrio_de_las_finanzas_publicas : ModeloNorma :=
  { slug := "ley-organica-para-el-equilibrio-de-las-finanzas-publicas"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 23
    totalUnidadesVigentes := 22
    articulosEjecutables := ["art-1", "art-2", "art-4", "art-8", "disposicion-general-unica", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-decima", "disposicion-transitoria-duodecima", "disposicion-transitoria-decima-tercera"]
    articulosL4 := []
    articulosEstructurales := ["art-3", "art-6", "art-7", "disposicion-transitoria-primera", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-undecima", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:art-1:001", "art-1", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:art-2:001", "art-2", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:art-4:001", "art-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:art-8:001", "art-8", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:disposicion-general-unica:001", "disposicion-general-unica", .obligacion, "contribuyente", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .tasa, "contribuyente", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .tasa, "administracion", .puntosBase, none, (some ⟨.le, 500, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:disposicion-transitoria-segunda:003", "disposicion-transitoria-segunda", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "administracion", .dias, (some ⟨.ge, 30, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .tasa, "general", .puntosBase, (some ⟨.eq, 9900, 1⟩), (some ⟨.eq, 9900, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:disposicion-transitoria-cuarta:002", "disposicion-transitoria-cuarta", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:disposicion-transitoria-cuarta:003", "disposicion-transitoria-cuarta", .plazo, "juez", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:disposicion-transitoria-quinta:002", "disposicion-transitoria-quinta", .plazo, "general", .diasHabiles, none, (some ⟨.le, 60, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:disposicion-transitoria-quinta:003", "disposicion-transitoria-quinta", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "administracion", .meses, none, (some ⟨.le, 4, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "administracion", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .tasa, "administracion", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:disposicion-transitoria-decima:002", "disposicion-transitoria-decima", .tasa, "administracion", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:disposicion-transitoria-duodecima:001", "disposicion-transitoria-duodecima", .umbral, "administracion", .centavosUsd, none, (some ⟨.le, 3000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:disposicion-transitoria-duodecima:002", "disposicion-transitoria-duodecima", .tasa, "administracion", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:disposicion-transitoria-duodecima:003", "disposicion-transitoria-duodecima", .tasa, "administracion", .puntosBase, (some ⟨.ge, 14000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-el-equilibrio-de-las-finanzas-publicas:disposicion-transitoria-decima-tercera:001", "disposicion-transitoria-decima-tercera", .plazo, "general", .meses, none, (some ⟨.le, 12, 1⟩), false, true, "hasta"⟩
    ]
  }

def modelo_ley_organica_para_el_fomento_productivo_atraccion_de_inversiones : ModeloNorma :=
  { slug := "ley-organica-para-el-fomento-productivo-atraccion-de-inversiones"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 105
    totalUnidadesVigentes := 94
    articulosEjecutables := ["art-1", "art-2", "art-3", "art-5", "art-6", "art-7", "art-9", "art-10", "art-11", "art-14", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-25", "art-36", "art-37", "art-39", "art-43", "art-44", "art-52", "art-55", "art-60", "disposicion-general-octava", "disposicion-general-novena", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-cuarta", "disposicion-transitoria-septima", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-septima", "disposicion-transitoria-decima-octava", "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima-segunda", "disposicion-transitoria-vigesima-cuarta", "disposicion-transitoria-vigesima-quinta"]
    articulosL4 := ["art-4", "art-8", "art-12", "art-13", "art-15", "art-16", "art-24", "art-41", "art-46", "art-48", "art-49", "art-51", "art-54", "art-56", "art-57", "art-61", "art-62", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-decima", "disposicion-general-decima-primera", "disposicion-general-decima-segunda", "disposicion-general-decima-tercera"]
    articulosEstructurales := ["art-35", "art-38", "art-40", "art-42", "art-45", "art-47", "art-50", "art-53", "art-58", "art-59", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-octava", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-sexta", "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesima-primera", "disposicion-transitoria-vigesima-tercera", "disposicion-transitoria-vigesima-sexta", "disposicion-transitoria-vigesima-septima", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-1:001", "art-1", .tasa, "administracion", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-2:001", "art-2", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-2:002", "art-2", .sancion, "administracion", .centavosUsd, (some ⟨.gt, 500000000, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-2:003", "art-2", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-2:004", "art-2", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-2:005", "art-2", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-2:006", "art-2", .tasa, "contribuyente", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-3:001", "art-3", .tasa, "contribuyente", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-3:002", "art-3", .tasa, "general", .puntosBase, (some ⟨.gt, 10000, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-5:001", "art-5", .plazo, "administracion", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-5:002", "art-5", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-6:001", "art-6", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-6:002", "art-6", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-7:001", "art-7", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-9:001", "art-9", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-10:001", "art-10", .tasa, "administracion", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-11:001", "art-11", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-11:002", "art-11", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-11:003", "art-11", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-11:004", "art-11", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-14:001", "art-14", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-14:002", "art-14", .tasa, "general", .puntosBase, none, (some ⟨.le, 9900, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-14:003", "art-14", .plazo, "general", .dias, none, (some ⟨.le, 150, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-14:004", "art-14", .tasa, "general", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-14:005", "art-14", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-14:006", "art-14", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-14:007", "art-14", .tasa, "general", .puntosBase, (some ⟨.eq, 9900, 1⟩), (some ⟨.eq, 9900, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-14:008", "art-14", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-14:009", "art-14", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-17:001", "art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-18:001", "art-18", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-18:002", "art-18", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-18:003", "art-18", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-18:004", "art-18", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-19:001", "art-19", .tasa, "administracion", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-19:002", "art-19", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-19:003", "art-19", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-20:001", "art-20", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-21:001", "art-21", .tasa, "administracion", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-21:002", "art-21", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-22:001", "art-22", .tasa, "administracion", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-22:002", "art-22", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-22:003", "art-22", .plazo, "administracion", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-23:001", "art-23", .tasa, "administracion", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-23:002", "art-23", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-25:001", "art-25", .sancion, "trabajador", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-25:002", "art-25", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-25:003", "art-25", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-36:001", "art-36", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-37:001", "art-37", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-39:001", "art-39", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-43:001", "art-43", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-44:001", "art-44", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-52:001", "art-52", .plazo, "administracion", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-55:001", "art-55", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:art-60:001", "art-60", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-general-octava:001", "disposicion-general-octava", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-general-novena:001", "disposicion-general-novena", .plazo, "general", .dias, (some ⟨.ge, 30, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, (some ⟨.eq, 45, 1⟩), (some ⟨.eq, 45, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 360, 1⟩), (some ⟨.eq, 360, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-novena:002", "disposicion-transitoria-novena", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-novena:003", "disposicion-transitoria-novena", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-novena:004", "disposicion-transitoria-novena", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-novena:005", "disposicion-transitoria-novena", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 45, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-decima-segunda:001", "disposicion-transitoria-decima-segunda", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-decima-tercera:001", "disposicion-transitoria-decima-tercera", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-decima-cuarta:001", "disposicion-transitoria-decima-cuarta", .plazo, "general", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-decima-quinta:001", "disposicion-transitoria-decima-quinta", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-decima-septima:001", "disposicion-transitoria-decima-septima", .tasa, "general", .puntosBase, none, (some ⟨.le, 4000, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-decima-septima:002", "disposicion-transitoria-decima-septima", .tasa, "juez", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-decima-octava:001", "disposicion-transitoria-decima-octava", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-decima-novena:001", "disposicion-transitoria-decima-novena", .plazo, "general", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-decima-novena:002", "disposicion-transitoria-decima-novena", .plazo, "general", .meses, (some ⟨.ge, 24, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-vigesima-segunda:001", "disposicion-transitoria-vigesima-segunda", .tasa, "institucion_financiera", .puntosBase, (some ⟨.ge, 100, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-vigesima-segunda:002", "disposicion-transitoria-vigesima-segunda", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 365, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-vigesima-segunda:003", "disposicion-transitoria-vigesima-segunda", .plazo, "general", .dias, (some ⟨.eq, 365, 1⟩), (some ⟨.eq, 365, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-vigesima-segunda:004", "disposicion-transitoria-vigesima-segunda", .plazo, "general", .anios, none, (some ⟨.le, 10, 1⟩), false, false, "no mayor"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-vigesima-segunda:005", "disposicion-transitoria-vigesima-segunda", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-vigesima-segunda:006", "disposicion-transitoria-vigesima-segunda", .umbral, "institucion_financiera", .centavosUsd, none, (some ⟨.le, 5000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-vigesima-segunda:007", "disposicion-transitoria-vigesima-segunda", .umbral, "institucion_financiera", .centavosUsd, none, (some ⟨.le, 5000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-vigesima-segunda:008", "disposicion-transitoria-vigesima-segunda", .tasa, "institucion_financiera", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-vigesima-segunda:009", "disposicion-transitoria-vigesima-segunda", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-vigesima-segunda:010", "disposicion-transitoria-vigesima-segunda", .plazo, "institucion_financiera", .diasHabiles, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-vigesima-segunda:011", "disposicion-transitoria-vigesima-segunda", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-vigesima-cuarta:001", "disposicion-transitoria-vigesima-cuarta", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-transitoria-vigesima-quinta:001", "disposicion-transitoria-vigesima-quinta", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, true, "exacto"⟩
    ]
  }

def modelo_ley_organica_para_enfrentar_el_conflicto_armado_interno_la_crisi : ModeloNorma :=
  { slug := "ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 22
    totalUnidadesVigentes := 22
    articulosEjecutables := ["art-2", "art-5", "art-7", "art-9", "art-13", "art-15", "disposicion-transitoria-unica", "disposicion-general-unica"]
    articulosL4 := ["art-1", "art-3", "art-4", "art-6", "art-8", "art-10", "art-11", "art-12", "art-14", "art-16"]
    articulosEstructurales := ["disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi:art-2:001", "art-2", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi:art-2:002", "art-2", .plazo, "juez", .horas, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi:art-5:001", "art-5", .tasa, "general", .puntosBase, (some ⟨.eq, 325, 1⟩), (some ⟨.eq, 325, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi:art-7:001", "art-7", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi:art-9:001", "art-9", .sancion, "administracion", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi:art-13:001", "art-13", .umbral, "general", .centavosUsd, none, (some ⟨.lt, 500000000, 1⟩), false, false, "inferior"⟩,
      ⟨"ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi:art-13:002", "art-13", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi:art-13:003", "art-13", .umbral, "general", .centavosUsd, (some ⟨.gt, 500000000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi:art-13:004", "art-13", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi:art-13:005", "art-13", .umbral, "general", .centavosUsd, (some ⟨.gt, 1000000000, 1⟩), (some ⟨.le, 5000000000, 1⟩), false, false, "superior"⟩,
      ⟨"ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi:art-13:006", "art-13", .tasa, "general", .puntosBase, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi:art-13:007", "art-13", .umbral, "general", .centavosUsd, (some ⟨.gt, 5000000000, 1⟩), (some ⟨.le, 10000000000, 1⟩), false, false, "superior"⟩,
      ⟨"ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi:art-13:008", "art-13", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi:art-13:009", "art-13", .umbral, "general", .centavosUsd, (some ⟨.gt, 10000000000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi:art-13:010", "art-13", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi:art-15:001", "art-15", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi:disposicion-general-unica:001", "disposicion-general-unica", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, true, "exacto"⟩
    ]
  }

def modelo_ley_organica_para_la_reactivacion_de_la_economia_fortalecimiento : ModeloNorma :=
  { slug := "ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 47
    totalUnidadesVigentes := 46
    articulosEjecutables := ["art-1", "art-4", "art-6", "art-7", "art-8", "art-9", "art-11", "art-13", "art-15", "disposicion-general-primera", "disposicion-general-cuarta", "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena", "disposicion-general-decima", "disposicion-general-decima-primera", "disposicion-general-decima-segunda", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-sexta"]
    articulosL4 := ["art-5", "art-12", "art-14", "art-16", "art-17", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-quinta", "disposicion-general-sexta"]
    articulosEstructurales := ["art-2", "art-3", "art-10", "disposicion-transitoria-tercera", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:art-1:001", "art-1", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:art-4:001", "art-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:art-6:001", "art-6", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:art-7:001", "art-7", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:art-8:001", "art-8", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:art-9:001", "art-9", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:art-11:001", "art-11", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:art-13:001", "art-13", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:art-15:001", "art-15", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-general-primera:001", "disposicion-general-primera", .sancion, "trabajador", .sbu, (some ⟨.eq, 25000, 1⟩), (some ⟨.eq, 25000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-general-cuarta:001", "disposicion-general-cuarta", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-general-septima:001", "disposicion-general-septima", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-general-octava:001", "disposicion-general-octava", .umbral, "trabajador", .sbu, none, (some ⟨.lt, 26, 1⟩), false, true, "menor"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-general-novena:001", "disposicion-general-novena", .umbral, "general", .centavosUsd, none, (some ⟨.lt, 2000000, 1⟩), false, true, "inferior"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-general-decima:001", "disposicion-general-decima", .tasa, "juez", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-general-decima-primera:001", "disposicion-general-decima-primera", .tasa, "administracion", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-general-decima-segunda:001", "disposicion-general-decima-segunda", .plazo, "general", .dias, (some ⟨.eq, 45, 1⟩), (some ⟨.eq, 45, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-primera:002", "disposicion-transitoria-primera", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .umbral, "institucion_financiera", .centavosUsd, none, (some ⟨.le, 2000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-cuarta:002", "disposicion-transitoria-cuarta", .tasa, "institucion_financiera", .puntosBase, (some ⟨.ge, 500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-cuarta:003", "disposicion-transitoria-cuarta", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-cuarta:004", "disposicion-transitoria-cuarta", .plazo, "general", .anios, none, (some ⟨.le, 10, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-cuarta:005", "disposicion-transitoria-cuarta", .tasa, "general", .puntosBase, none, (some ⟨.le, 500, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-cuarta:006", "disposicion-transitoria-cuarta", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "administracion", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .tasa, "general", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .umbral, "trabajador", .sbu, none, (some ⟨.le, 10000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-octava:002", "disposicion-transitoria-octava", .plazo, "trabajador", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-octava:003", "disposicion-transitoria-octava", .plazo, "trabajador", .anios, none, (some ⟨.le, 4, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-octava:004", "disposicion-transitoria-octava", .tasa, "contribuyente", .puntosBase, none, (some ⟨.le, 1000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .umbral, "general", .sbu, none, (some ⟨.le, 200, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .umbral, "trabajador", .sbu, none, (some ⟨.le, 50, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-decima:002", "disposicion-transitoria-decima", .plazo, "trabajador", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-decima-primera:001", "disposicion-transitoria-decima-primera", .plazo, "administracion", .meses, none, (some ⟨.le, 3, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-decima-segunda:001", "disposicion-transitoria-decima-segunda", .plazo, "general", .dias, (some ⟨.eq, 45, 1⟩), (some ⟨.eq, 45, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-decima-tercera:001", "disposicion-transitoria-decima-tercera", .plazo, "administracion", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-decima-cuarta:001", "disposicion-transitoria-decima-cuarta", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-decima-cuarta:002", "disposicion-transitoria-decima-cuarta", .plazo, "general", .anios, none, (some ⟨.le, 6, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-decima-quinta:001", "disposicion-transitoria-decima-quinta", .plazo, "juez", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-decima-sexta:001", "disposicion-transitoria-decima-sexta", .plazo, "administracion", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-decima-sexta:002", "disposicion-transitoria-decima-sexta", .umbral, "administracion", .sbu, none, (some ⟨.le, 10000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-transitoria-decima-sexta:003", "disposicion-transitoria-decima-sexta", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩
    ]
  }

def modelo_ley_organica_para_la_reactivacion_economica_de_las_provincias_de : ModeloNorma :=
  { slug := "ley-organica-para-la-reactivacion-economica-de-las-provincias-de"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 18
    totalUnidadesVigentes := 18
    articulosEjecutables := ["art-4", "art-7", "disposicion-general-primera", "disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-5", "art-6", "art-8", "art-9", "art-10", "art-11", "art-12", "disposicion-general-segunda"]
    articulosEstructurales := ["disposicion-transitoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-la-reactivacion-economica-de-las-provincias-de:art-4:001", "art-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-reactivacion-economica-de-las-provincias-de:art-7:001", "art-7", .plazo, "general", .meses, none, (some ⟨.le, 2, 1⟩), false, true, "periodicidad"⟩,
      ⟨"ley-organica-para-la-reactivacion-economica-de-las-provincias-de:disposicion-general-primera:001", "disposicion-general-primera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-reactivacion-economica-de-las-provincias-de:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-economica-de-las-provincias-de:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, true, "exacto"⟩
    ]
  }

def modelo_ley_organica_para_la_reestructuracion_de_las_deudas_de_la_banca_p : ModeloNorma :=
  { slug := "ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 37
    totalUnidadesVigentes := 37
    articulosEjecutables := ["art-1", "art-2", "art-4", "art-5", "art-6", "art-7", "art-9", "art-10", "art-11", "art-12", "art-14", "art-15", "art-16", "art-18", "art-19", "disposicion-general-sexta", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta"]
    articulosL4 := ["art-3", "art-8", "art-13", "art-17", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta"]
    articulosEstructurales := ["disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-1:001", "art-1", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-1:002", "art-1", .plazo, "institucion_financiera", .anios, none, (some ⟨.le, 15, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-1:003", "art-1", .umbral, "general", .centavosUsd, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-1:004", "art-1", .umbral, "general", .centavosUsd, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-1:005", "art-1", .umbral, "administracion", .centavosUsd, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-1:006", "art-1", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-2:001", "art-2", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-4:001", "art-4", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-4:002", "art-4", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-4:003", "art-4", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-5:001", "art-5", .plazo, "general", .anios, none, (some ⟨.le, 12, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-5:002", "art-5", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-5:003", "art-5", .plazo, "general", .anios, none, (some ⟨.le, 12, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-6:001", "art-6", .plazo, "general", .meses, (some ⟨.gt, 6, 1⟩), none, false, true, "exceder"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-7:001", "art-7", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-9:001", "art-9", .umbral, "institucion_financiera", .centavosUsd, none, (some ⟨.le, 15000000, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-10:001", "art-10", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-11:001", "art-11", .umbral, "general", .centavosUsd, none, (some ⟨.le, 2500000, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-12:001", "art-12", .tasa, "institucion_financiera", .puntosBase, (some ⟨.gt, 20000, 1⟩), none, false, true, "exceder"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-14:001", "art-14", .tasa, "institucion_financiera", .puntosBase, (some ⟨.ge, 500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-14:002", "art-14", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-15:001", "art-15", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-15:002", "art-15", .plazo, "general", .anios, none, (some ⟨.le, 12, 1⟩), false, false, "no superior"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-15:003", "art-15", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-15:004", "art-15", .tasa, "institucion_financiera", .puntosBase, (some ⟨.gt, 20000, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-16:001", "art-16", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-18:001", "art-18", .umbral, "institucion_financiera", .centavosUsd, none, (some ⟨.le, 4000000, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:art-19:001", "art-19", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 210, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:disposicion-general-sexta:001", "disposicion-general-sexta", .tasa, "institucion_financiera", .puntosBase, (some ⟨.gt, 10000, 1⟩), none, false, true, "más de"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .tasa, "administracion", .porMil, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:disposicion-transitoria-quinta:002", "disposicion-transitoria-quinta", .plazo, "general", .meses, none, (some ⟨.le, 60, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:disposicion-transitoria-quinta:003", "disposicion-transitoria-quinta", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p:disposicion-transitoria-quinta:004", "disposicion-transitoria-quinta", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 120, 1⟩), false, false, "hasta"⟩
    ]
  }

def modelo_ley_organica_para_la_regulacion_de_los_creditos_para_vivienda_y_vehiculos : ModeloNorma :=
  { slug := "ley-organica-para-la-regulacion-de-los-creditos-para-vivienda-y-vehiculos"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 15
    totalUnidadesVigentes := 15
    articulosEjecutables := ["art-3"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-5", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta"]
    articulosEstructurales := ["disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-la-regulacion-de-los-creditos-para-vivienda-y-vehiculos:art-3:001", "art-3", .umbral, "trabajador", .sbu, none, (some ⟨.le, 50000, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-para-la-regulacion-de-los-creditos-para-vivienda-y-vehiculos:art-3:002", "art-3", .umbral, "trabajador", .sbu, none, (some ⟨.le, 10000, 1⟩), false, false, "no exceda"⟩
    ]
  }

def modelo_ley_organica_que_regula_a_las_companias_que_financien_servicios_d : ModeloNorma :=
  { slug := "ley-organica-que-regula-a-las-companias-que-financien-servicios-d"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 81
    totalUnidadesVigentes := 81
    articulosEjecutables := ["art-8", "art-9", "art-11", "art-12", "art-15", "art-19", "art-20", "art-21", "art-23", "art-24", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-38", "art-39", "art-41", "art-42", "art-51", "art-52", "art-53", "art-58", "art-59", "disposicion-general-quinta", "disposicion-general-octava", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-final-unica"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-13", "art-14", "art-16", "art-17", "art-18", "art-22", "art-25", "art-26", "art-36", "art-37", "art-40", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-54", "art-55", "art-56", "art-57", "art-60", "art-61", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-sexta", "disposicion-general-septima"]
    articulosEstructurales := ["art-10", "disposicion-transitoria-sexta", "disposicion-transitoria-novena", "disposicion-reformatoria-unica", "disposicion-derogatoria-unica"]
    reglas := [
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-8:001", "art-8", .umbral, "general", .centavosUsd, (some ⟨.eq, 100000000, 1⟩), (some ⟨.eq, 100000000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-9:001", "art-9", .plazo, "general", .anios, (some ⟨.ge, 50, 1⟩), none, false, true, "no menor"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-11:001", "art-11", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-12:001", "art-12", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-15:001", "art-15", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-19:001", "art-19", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-20:001", "art-20", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-21:001", "art-21", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-23:001", "art-23", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-24:001", "art-24", .plazo, "persona_juridica", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "no exceder"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-27:001", "art-27", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-28:001", "art-28", .plazo, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, true, "no menor"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-29:001", "art-29", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-30:001", "art-30", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-31:001", "art-31", .plazo, "persona_juridica", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-31:002", "art-31", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-31:003", "art-31", .plazo, "persona_juridica", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-31:004", "art-31", .tasa, "persona_juridica", .puntosBase, (some ⟨.ge, 8500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-31:005", "art-31", .plazo, "persona_juridica", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-32:001", "art-32", .plazo, "persona_juridica", .meses, none, (some ⟨.le, 3, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-33:001", "art-33", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-33:002", "art-33", .plazo, "general", .dias, (some ⟨.gt, 60, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-34:001", "art-34", .umbral, "trabajador", .sbu, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-34:002", "art-34", .plazo, "trabajador", .meses, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-35:001", "art-35", .plazo, "persona_natural", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-38:001", "art-38", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-39:001", "art-39", .plazo, "persona_natural", .diasHabiles, none, (some ⟨.le, 7, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-39:002", "art-39", .plazo, "general", .diasHabiles, none, (some ⟨.le, 8, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-41:001", "art-41", .plazo, "general", .diasHabiles, none, (some ⟨.le, 120, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-41:002", "art-41", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-41:003", "art-41", .plazo, "general", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-41:004", "art-41", .plazo, "general", .diasHabiles, none, (some ⟨.le, 45, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-41:005", "art-41", .plazo, "general", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-42:001", "art-42", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-42:002", "art-42", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-51:001", "art-51", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-51:002", "art-51", .sancion, "trabajador", .sbu, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-52:001", "art-52", .sancion, "trabajador", .sbu, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-53:001", "art-53", .sancion, "trabajador", .sbu, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-58:001", "art-58", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-58:002", "art-58", .plazo, "persona_juridica", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-58:003", "art-58", .plazo, "general", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-58:004", "art-58", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-58:005", "art-58", .plazo, "general", .diasHabiles, none, (some ⟨.le, 8, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-58:006", "art-58", .plazo, "general", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-58:007", "art-58", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-58:008", "art-58", .plazo, "general", .diasHabiles, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-59:001", "art-59", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:art-59:002", "art-59", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:disposicion-general-quinta:001", "disposicion-general-quinta", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:disposicion-general-octava:001", "disposicion-general-octava", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:disposicion-transitoria-quinta:002", "disposicion-transitoria-quinta", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "administracion", .dias, none, (some ⟨.le, 120, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-que-regula-a-las-companias-que-financien-servicios-d:disposicion-final-unica:001", "disposicion-final-unica", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, true, "exacto"⟩
    ]
  }

def modelo_ley_para_la_reforma_de_las_finanzas_publicas : ModeloNorma :=
  { slug := "ley-para-la-reforma-de-las-finanzas-publicas"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 85
    totalUnidadesVigentes := 71
    articulosEjecutables := ["art-4", "art-5", "art-8", "art-9", "art-23", "art-25", "art-30", "art-36", "art-37", "art-39", "art-40", "art-45", "art-46", "art-48", "art-52", "art-57", "art-58", "disposicion-general-quinta", "disposicion-general-septima", "disposicion-transitoria-primera", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-decimo-tercera"]
    articulosL4 := ["art-3", "art-6", "art-7", "art-10", "art-11", "art-12", "art-14", "art-15", "art-18", "art-22", "art-31", "art-38", "art-41", "art-42", "art-43", "art-44", "art-47", "art-49", "art-55", "disposicion-general-tercera", "disposicion-general-cuarta"]
    articulosEstructurales := ["art-1", "art-2", "art-13", "art-16", "art-17", "art-19", "art-20", "art-21", "art-24", "art-26", "art-28", "art-29", "art-32", "art-33", "art-34", "art-35", "art-50", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-septima", "disposicion-transitoria-decima", "disposicion-transitoria-decimo-primera", "disposicion-transitoria-decimo-segunda", "disposicion-final-segunda", "disposicion-final-cuarta", "disposicion-final-quinta"]
    reglas := [
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-4:001", "art-4", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-5:001", "art-5", .sancion, "administracion", .otra, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-8:001", "art-8", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-9:001", "art-9", .plazo, "contribuyente", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-9:002", "art-9", .plazo, "general", .dias, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-23:001", "art-23", .obligacion, "institucion_financiera", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-25:001", "art-25", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-30:001", "art-30", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-36:001", "art-36", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-37:001", "art-37", .obligacion, "contribuyente", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-39:001", "art-39", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-39:002", "art-39", .tasa, "general", .puntosBase, (some ⟨.eq, 400, 1⟩), (some ⟨.eq, 400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-39:003", "art-39", .umbral, "general", .otra, (some ⟨.gt, 200000000, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-39:004", "art-39", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-39:005", "art-39", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-40:001", "art-40", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-40:002", "art-40", .plazo, "general", .meses, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-45:001", "art-45", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-45:002", "art-45", .tasa, "general", .porMil, (some ⟨.ge, 10, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-46:001", "art-46", .sancion, "general", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-48:001", "art-48", .tasa, "administracion", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-52:001", "art-52", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-57:001", "art-57", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-57:002", "art-57", .plazo, "administracion", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-57:003", "art-57", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-57:004", "art-57", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:art-58:001", "art-58", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:disposicion-general-quinta:001", "disposicion-general-quinta", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:disposicion-general-quinta:002", "disposicion-general-quinta", .tasa, "juez", .puntosBase, (some ⟨.eq, 80, 1⟩), (some ⟨.eq, 80, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:disposicion-general-quinta:003", "disposicion-general-quinta", .tasa, "administracion", .puntosBase, (some ⟨.eq, 80, 1⟩), (some ⟨.eq, 80, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:disposicion-general-quinta:004", "disposicion-general-quinta", .umbral, "general", .otra, none, (some ⟨.le, 3000000, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:disposicion-general-quinta:005", "disposicion-general-quinta", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:disposicion-general-septima:001", "disposicion-general-septima", .plazo, "juez", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:disposicion-general-septima:002", "disposicion-general-septima", .plazo, "contribuyente", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:disposicion-general-septima:003", "disposicion-general-septima", .plazo, "administracion", .dias, (some ⟨.eq, 7, 1⟩), (some ⟨.eq, 7, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:disposicion-general-septima:004", "disposicion-general-septima", .plazo, "administracion", .dias, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:disposicion-general-septima:005", "disposicion-general-septima", .plazo, "general", .dias, (some ⟨.eq, 7, 1⟩), (some ⟨.eq, 7, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:disposicion-general-septima:006", "disposicion-general-septima", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:disposicion-general-septima:007", "disposicion-general-septima", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:disposicion-general-septima:008", "disposicion-general-septima", .plazo, "general", .dias, none, (some ⟨.le, 2, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:disposicion-general-septima:009", "disposicion-general-septima", .plazo, "juez", .diasHabiles, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:disposicion-general-septima:010", "disposicion-general-septima", .plazo, "contribuyente", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .tasa, "general", .puntosBase, none, (some ⟨.le, 2500, 1⟩), false, true, "no exceder"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .tasa, "institucion_financiera", .puntosBase, (some ⟨.eq, 9000, 1⟩), (some ⟨.eq, 9000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-para-la-reforma-de-las-finanzas-publicas:disposicion-transitoria-decimo-tercera:001", "disposicion-transitoria-decimo-tercera", .tasa, "general", .puntosBase, none, (some ⟨.le, 3000, 1⟩), false, true, "hasta"⟩
    ]
  }

def modelosShard04 : List ModeloNorma := [
  modelo_ley_organica_para_el_cierre_de_la_crisis_bancaria_de_1999,
  modelo_ley_organica_para_el_desarrollo_economico_y_sostenibilidad_fiscal,
  modelo_ley_organica_para_el_desarrollo_regulacion_y_control_de_los_servicios_financieros_tecnologicos_ley_fintech,
  modelo_ley_organica_para_el_equilibrio_de_las_finanzas_publicas,
  modelo_ley_organica_para_el_fomento_productivo_atraccion_de_inversiones,
  modelo_ley_organica_para_enfrentar_el_conflicto_armado_interno_la_crisi,
  modelo_ley_organica_para_la_reactivacion_de_la_economia_fortalecimiento,
  modelo_ley_organica_para_la_reactivacion_economica_de_las_provincias_de,
  modelo_ley_organica_para_la_reestructuracion_de_las_deudas_de_la_banca_p,
  modelo_ley_organica_para_la_regulacion_de_los_creditos_para_vivienda_y_vehiculos,
  modelo_ley_organica_que_regula_a_las_companias_que_financien_servicios_d,
  modelo_ley_para_la_reforma_de_las_finanzas_publicas
]

noncomputable def shard04FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_organica_para_el_cierre_de_la_crisis_bancaria_de_1999 LeyesEc.Corpus.«ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999» &&
  modeloFielAlCorpus modelo_ley_organica_para_el_desarrollo_economico_y_sostenibilidad_fiscal LeyesEc.Corpus.«ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal» &&
  modeloFielAlCorpus modelo_ley_organica_para_el_desarrollo_regulacion_y_control_de_los_servicios_financieros_tecnologicos_ley_fintech LeyesEc.Corpus.«ley-organica-para-el-desarrollo-regulacion-y-control-de-los-servicios-financieros-tecnologicos-ley-fintech» &&
  modeloFielAlCorpus modelo_ley_organica_para_el_equilibrio_de_las_finanzas_publicas LeyesEc.Corpus.«ley-organica-para-el-equilibrio-de-las-finanzas-publicas» &&
  modeloFielAlCorpus modelo_ley_organica_para_el_fomento_productivo_atraccion_de_inversiones LeyesEc.Corpus.«ley-organica-para-el-fomento-productivo-atraccion-de-inversiones» &&
  modeloFielAlCorpus modelo_ley_organica_para_enfrentar_el_conflicto_armado_interno_la_crisi LeyesEc.Corpus.«ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi» &&
  modeloFielAlCorpus modelo_ley_organica_para_la_reactivacion_de_la_economia_fortalecimiento LeyesEc.Corpus.«ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento» &&
  modeloFielAlCorpus modelo_ley_organica_para_la_reactivacion_economica_de_las_provincias_de LeyesEc.Corpus.«ley-organica-para-la-reactivacion-economica-de-las-provincias-de» &&
  modeloFielAlCorpus modelo_ley_organica_para_la_reestructuracion_de_las_deudas_de_la_banca_p LeyesEc.Corpus.«ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p» &&
  modeloFielAlCorpus modelo_ley_organica_para_la_regulacion_de_los_creditos_para_vivienda_y_vehiculos LeyesEc.Corpus.«ley-organica-para-la-regulacion-de-los-creditos-para-vivienda-y-vehiculos» &&
  modeloFielAlCorpus modelo_ley_organica_que_regula_a_las_companias_que_financien_servicios_d LeyesEc.Corpus.«ley-organica-que-regula-a-las-companias-que-financien-servicios-d» &&
  modeloFielAlCorpus modelo_ley_para_la_reforma_de_las_finanzas_publicas LeyesEc.Corpus.«ley-para-la-reforma-de-las-finanzas-publicas»

theorem shard04_fiel_al_corpus :
    shard04FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A1.Normas04
