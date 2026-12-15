-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C18
import LeyesEc.Corpus.C19
import LeyesEc.Corpus.C20

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A6.Normas05

open LeyesEc.Ejecutable

def modelo_ley_organica_del_regimen_de_la_soberania_alimentaria : ModeloNorma :=
  { slug := "ley-organica-del-regimen-de-la-soberania-alimentaria"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 49
    totalUnidadesVigentes := 48
    articulosEjecutables := ["art-3", "art-6", "art-9", "art-16", "art-19-1", "art-26", "art-28", "art-31-2", "art-33", "disposicion-transitoria-primera", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-5", "art-7", "art-8", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-27", "art-29", "art-30", "art-31", "art-31-1", "art-31-3", "art-31-4", "art-32", "art-34", "art-35", "disposicion-general-primera"]
    articulosEstructurales := ["disposicion-general-segunda", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-del-regimen-de-la-soberania-alimentaria:art-3:001", "art-3", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-regimen-de-la-soberania-alimentaria:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-regimen-de-la-soberania-alimentaria:art-9:001", "art-9", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-regimen-de-la-soberania-alimentaria:art-16:001", "art-16", .plazo, "administracion", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-regimen-de-la-soberania-alimentaria:art-19-1:001", "art-19-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-regimen-de-la-soberania-alimentaria:art-26:001", "art-26", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-regimen-de-la-soberania-alimentaria:art-28:001", "art-28", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-regimen-de-la-soberania-alimentaria:art-31-2:001", "art-31-2", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-regimen-de-la-soberania-alimentaria:art-33:001", "art-33", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-regimen-de-la-soberania-alimentaria:art-33:002", "art-33", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-regimen-de-la-soberania-alimentaria:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "persona_juridica", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-organica-del-regimen-de-la-soberania-alimentaria:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 365, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-organica-del-regimen-de-la-soberania-alimentaria:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "no mayor de"⟩
    ]
  }

def modelo_ley_organica_del_servicio_publico_de_energia_electrica : ModeloNorma :=
  { slug := "ley-organica-del-servicio-publico-de-energia-electrica"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 128
    totalUnidadesVigentes := 127
    articulosEjecutables := ["art-5", "art-14", "art-15", "art-16", "art-18", "art-20", "art-22", "art-25", "art-25-1", "art-27", "art-27-1", "art-30", "art-31", "art-33", "art-33-innum-1", "art-34", "art-34-innum-1", "art-35", "art-36", "art-38-2", "art-38-3", "art-41", "art-42", "art-43", "art-47", "art-48", "art-49", "art-49-innum-1", "art-49-innum-2", "art-50", "art-51", "art-52", "art-53", "art-55", "art-56", "art-57", "art-60", "art-64", "art-65", "art-66", "art-67", "art-68", "art-72", "art-75", "art-77", "art-79", "art-80", "art-83", "art-84", "art-85", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-transitoria-primera", "disposicion-transitoria-tercera", "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-sexta"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-6", "art-9", "art-10", "art-11", "art-13", "art-24", "art-26", "art-28", "art-29", "art-32", "art-37", "art-38", "art-38-1", "art-39", "art-40", "art-43-innum-1", "art-44", "art-44-innum-1", "art-45", "art-45-2", "art-46", "art-52-1", "art-54", "art-58", "art-59", "art-61", "art-63", "art-69", "art-70", "art-71", "art-73", "art-74", "art-76", "art-78", "art-81", "art-82", "art-86", "art-87", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta"]
    articulosEstructurales := ["art-3", "art-7", "art-8", "art-12", "art-17", "art-19", "art-21", "art-23", "art-62", "disposicion-transitoria-segunda", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-14:001", "art-14", .tasa, "administracion", .puntosBase, none, (some ⟨.le, 100, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-15:001", "art-15", .plazo, "general", .meses, none, (some ⟨.le, 60, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-16:001", "art-16", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-18:001", "art-18", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-20:001", "art-20", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-22:001", "art-22", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-25:001", "art-25", .plazo, "administracion", .anios, (some ⟨.gt, 2, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-25-1:001", "art-25-1", .plazo, "general", .anios, none, (some ⟨.le, 40, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-27:001", "art-27", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-27-1:001", "art-27-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-30:001", "art-30", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-31:001", "art-31", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-33:001", "art-33", .plazo, "administracion", .meses, (some ⟨.ge, 18, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-33-innum-1:001", "art-33-innum-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-34:001", "art-34", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-34-innum-1:002", "art-34-innum-1", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-34-innum-1:003", "art-34-innum-1", .plazo, "general", .dias, (some ⟨.gt, 30, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-35:002", "art-35", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-35:003", "art-35", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-35:004", "art-35", .tasa, "administracion", .puntosBase, none, (some ⟨.lt, 1000, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-35:005", "art-35", .plazo, "general", .dias, (some ⟨.gt, 30, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-36:001", "art-36", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 45, 1⟩), (some ⟨.eq, 45, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-36:002", "art-36", .plazo, "general", .diasHabiles, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-38-2:001", "art-38-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-38-3:001", "art-38-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-41:001", "art-41", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-42:001", "art-42", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-43:001", "art-43", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-47:001", "art-47", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-48:001", "art-48", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-49:001", "art-49", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-49-innum-1:001", "art-49-innum-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-49-innum-2:001", "art-49-innum-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-50:001", "art-50", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-51:001", "art-51", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-52:001", "art-52", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-53:001", "art-53", .plazo, "administracion", .anios, (some ⟨.ge, 10, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-55:001", "art-55", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-56:001", "art-56", .tasa, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-56:002", "art-56", .tasa, "trabajador", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-56:003", "art-56", .tasa, "trabajador", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-56:004", "art-56", .tasa, "administracion", .puntosBase, (some ⟨.eq, 4500, 1⟩), (some ⟨.eq, 4500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-56:005", "art-56", .tasa, "administracion", .puntosBase, (some ⟨.eq, 3500, 1⟩), (some ⟨.eq, 3500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-56:006", "art-56", .tasa, "administracion", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-56:007", "art-56", .tasa, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-56:008", "art-56", .tasa, "general", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-57:001", "art-57", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-60:001", "art-60", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-64:001", "art-64", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-65:001", "art-65", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-66:001", "art-66", .sancion, "trabajador", .sbu, (some ⟨.ge, 200, 1⟩), (some ⟨.le, 4000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-67:001", "art-67", .sancion, "general", .sbu, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-67:002", "art-67", .sancion, "general", .sbu, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-68:001", "art-68", .sancion, "general", .sbu, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-68:002", "art-68", .sancion, "general", .sbu, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-68:003", "art-68", .umbral, "persona_natural", .sbu, none, (some ⟨.le, 200, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-68:004", "art-68", .sancion, "persona_natural", .sbu, none, (some ⟨.le, 400, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-68:005", "art-68", .sancion, "general", .sbu, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-68:006", "art-68", .sancion, "general", .sbu, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-72:001", "art-72", .plazo, "general", .horas, (some ⟨.ge, 24, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-75:001", "art-75", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-77:001", "art-77", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-79:001", "art-79", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-80:001", "art-80", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-83:001", "art-83", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-84:001", "art-84", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:art-85:001", "art-85", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:disposicion-general-primera:001", "disposicion-general-primera", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:disposicion-general-segunda:001", "disposicion-general-segunda", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:disposicion-general-sexta:001", "disposicion-general-sexta", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:disposicion-general-septima:001", "disposicion-general-septima", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:disposicion-transitoria-decima-primera:001", "disposicion-transitoria-decima-primera", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:disposicion-transitoria-decima-segunda:001", "disposicion-transitoria-decima-segunda", .plazo, "administracion", .dias, (some ⟨.eq, 360, 1⟩), (some ⟨.eq, 360, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:disposicion-transitoria-decima-segunda:002", "disposicion-transitoria-decima-segunda", .plazo, "administracion", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:disposicion-transitoria-decima-segunda:003", "disposicion-transitoria-decima-segunda", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:disposicion-transitoria-decima-segunda:004", "disposicion-transitoria-decima-segunda", .umbral, "administracion", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:disposicion-transitoria-decima-quinta:001", "disposicion-transitoria-decima-quinta", .plazo, "administracion", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-servicio-publico-de-energia-electrica:disposicion-transitoria-decima-sexta:001", "disposicion-transitoria-decima-sexta", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_del_sistema_nacional_de_infraestructura_vial_del_tra : ModeloNorma :=
  { slug := "ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 68
    totalUnidadesVigentes := 68
    articulosEjecutables := ["art-5", "art-12", "art-13", "art-17", "art-21", "art-24", "art-28", "art-30", "art-32", "art-38", "art-41", "art-42", "art-43", "art-46", "art-51", "art-52", "art-53", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-transitoria-primera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-9", "art-10", "art-11", "art-16", "art-18", "art-19", "art-20", "art-22", "art-23", "art-25", "art-26", "art-27", "art-29", "art-31", "art-33", "art-34", "art-35", "art-36", "art-37", "art-39", "art-40", "art-44", "art-45", "art-47", "art-48", "art-49", "art-50", "art-54", "art-55", "art-56", "disposicion-general-tercera", "disposicion-general-cuarta"]
    articulosEstructurales := ["art-4", "art-6", "art-7", "art-8", "art-14", "art-15", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-reformatoria-unica", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:art-12:001", "art-12", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:art-13:001", "art-13", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:art-17:001", "art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:art-21:001", "art-21", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:art-24:001", "art-24", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:art-28:001", "art-28", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:art-30:001", "art-30", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:art-32:001", "art-32", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:art-38:001", "art-38", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:art-41:001", "art-41", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:art-42:001", "art-42", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:art-43:001", "art-43", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:art-46:001", "art-46", .prohibicion, "general", .otra, none, none, false, false, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:art-51:001", "art-51", .sancion, "trabajador", .sbu, none, (some ⟨.le, 100, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:art-52:001", "art-52", .sancion, "trabajador", .sbu, (some ⟨.ge, 200, 1⟩), (some ⟨.le, 400, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:art-53:001", "art-53", .sancion, "trabajador", .sbu, (some ⟨.ge, 500, 1⟩), (some ⟨.le, 1000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:disposicion-general-primera:001", "disposicion-general-primera", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:disposicion-general-segunda:001", "disposicion-general-segunda", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_del_sistema_nacional_de_salud : ModeloNorma :=
  { slug := "ley-organica-del-sistema-nacional-de-salud"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 36
    totalUnidadesVigentes := 36
    articulosEjecutables := ["art-10", "art-30", "disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-25", "art-26", "art-27", "art-28", "art-29", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["art-24", "disposicion-transitoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-del-sistema-nacional-de-salud:art-10:001", "art-10", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-salud:art-30:001", "art-30", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-salud:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "administracion", .anios, none, (some ⟨.le, 1, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-salud:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_organica_para_el_desarrollo_de_la_acuicultura_y_pesca : ModeloNorma :=
  { slug := "ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 255
    totalUnidadesVigentes := 255
    articulosEjecutables := ["art-4", "art-7", "art-19", "art-20", "art-21", "art-25", "art-32", "art-34", "art-36", "art-38", "art-51", "art-53", "art-55", "art-57", "art-58", "art-59", "art-61", "art-63", "art-65", "art-67", "art-69", "art-70", "art-71", "art-72", "art-73", "art-75", "art-77", "art-79", "art-80", "art-82", "art-84", "art-86", "art-87", "art-88", "art-93", "art-95", "art-96", "art-97", "art-103", "art-104", "art-107", "art-109", "art-112", "art-113", "art-116", "art-117", "art-120", "art-121", "art-129", "art-133", "art-135", "art-137", "art-139", "art-146", "art-147", "art-150", "art-152", "art-153", "art-154", "art-155", "art-156", "art-158", "art-162", "art-163", "art-165", "art-168", "art-169", "art-170", "art-171", "art-172", "art-173", "art-174", "art-177", "art-178", "art-181", "art-182", "art-183", "art-184", "art-185", "art-186", "art-194", "art-196", "art-202", "art-207", "art-209", "art-215", "art-216", "art-219", "art-221", "art-222", "art-225", "art-227", "art-229", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-septima", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-5", "art-6", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-22", "art-23", "art-24", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-33", "art-35", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-52", "art-54", "art-56", "art-60", "art-62", "art-64", "art-66", "art-68", "art-74", "art-76", "art-78", "art-81", "art-83", "art-85", "art-89", "art-90", "art-91", "art-92", "art-94", "art-98", "art-99", "art-100", "art-101", "art-102", "art-105", "art-106", "art-108", "art-110", "art-111", "art-114", "art-115", "art-118", "art-119", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-130", "art-131", "art-132", "art-134", "art-136", "art-138", "art-140", "art-141", "art-142", "art-143", "art-144", "art-145", "art-148", "art-149", "art-151", "art-157", "art-159", "art-160", "art-161", "art-164", "art-166", "art-167", "art-175", "art-179", "art-180", "art-187", "art-188", "art-190", "art-191", "art-192", "art-193", "art-195", "art-197", "art-198", "art-199", "art-200", "art-201", "art-203", "art-204", "art-205", "art-206", "art-208", "art-210", "art-211", "art-212", "art-213", "art-214", "art-217", "art-218", "art-220", "art-223", "art-224", "art-226", "art-228", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"]
    articulosEstructurales := ["art-37", "art-176", "art-189", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-4:001", "art-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-7:001", "art-7", .plazo, "general", .anios, (some ⟨.eq, 1861, 100⟩), (some ⟨.eq, 1861, 100⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-19:001", "art-19", .plazo, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-20:001", "art-20", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-21:001", "art-21", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-25:001", "art-25", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-32:001", "art-32", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-34:001", "art-34", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-36:001", "art-36", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-38:001", "art-38", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-51:001", "art-51", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-53:001", "art-53", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-55:001", "art-55", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-57:001", "art-57", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-58:001", "art-58", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-59:001", "art-59", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-61:001", "art-61", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-63:001", "art-63", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-65:001", "art-65", .plazo, "general", .anios, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-67:001", "art-67", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-69:001", "art-69", .plazo, "persona_juridica", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-70:001", "art-70", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-71:001", "art-71", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-72:001", "art-72", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-72:002", "art-72", .plazo, "general", .dias, (some ⟨.ge, 90, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-73:001", "art-73", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-75:001", "art-75", .plazo, "general", .anios, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-77:001", "art-77", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-79:001", "art-79", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-80:001", "art-80", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-82:001", "art-82", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-84:001", "art-84", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-86:001", "art-86", .plazo, "general", .anios, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-87:001", "art-87", .plazo, "general", .anios, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-88:001", "art-88", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-93:001", "art-93", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-95:001", "art-95", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-96:001", "art-96", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-97:001", "art-97", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-103:001", "art-103", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-104:001", "art-104", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-107:001", "art-107", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-109:001", "art-109", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-112:001", "art-112", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-113:001", "art-113", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-116:001", "art-116", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-117:001", "art-117", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-120:001", "art-120", .plazo, "administracion", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-121:001", "art-121", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-129:001", "art-129", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-133:001", "art-133", .plazo, "administracion", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-135:001", "art-135", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-137:001", "art-137", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-139:001", "art-139", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-146:001", "art-146", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-147:001", "art-147", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-150:001", "art-150", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-152:001", "art-152", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-153:001", "art-153", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-154:001", "art-154", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-155:001", "art-155", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-156:001", "art-156", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-158:001", "art-158", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-162:001", "art-162", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-163:001", "art-163", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-165:001", "art-165", .prohibicion, "general", .otra, none, none, false, false, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-168:001", "art-168", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-169:001", "art-169", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-170:001", "art-170", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-171:001", "art-171", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-172:001", "art-172", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-173:001", "art-173", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-174:001", "art-174", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-177:001", "art-177", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-178:001", "art-178", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-181:001", "art-181", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-182:001", "art-182", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-183:001", "art-183", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-184:001", "art-184", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-185:001", "art-185", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-186:001", "art-186", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-194:001", "art-194", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-196:001", "art-196", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-202:001", "art-202", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-207:001", "art-207", .sancion, "general", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 10000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-207:002", "art-207", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-207:003", "art-207", .plazo, "general", .dias, none, (some ⟨.le, 365, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-207:004", "art-207", .plazo, "general", .dias, none, (some ⟨.le, 365, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-209:001", "art-209", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-209:002", "art-209", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-215:001", "art-215", .sancion, "general", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 150000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-216:001", "art-216", .sancion, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-216:002", "art-216", .plazo, "general", .meses, (some ⟨.ge, 1, 1⟩), (some ⟨.le, 3, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-216:003", "art-216", .plazo, "general", .meses, (some ⟨.ge, 6, 1⟩), (some ⟨.le, 12, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-219:001", "art-219", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-221:001", "art-221", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-222:001", "art-222", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-225:001", "art-225", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-227:001", "art-227", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-229:001", "art-229", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-229:002", "art-229", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-229:003", "art-229", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:art-229:004", "art-229", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-general-primera:001", "disposicion-general-primera", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-general-segunda:001", "disposicion-general-segunda", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-general-septima:001", "disposicion-general-septima", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .meses, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .meses, none, (some ⟨.le, 18, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-transitoria-quinta:002", "disposicion-transitoria-quinta", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "administracion", .meses, none, (some ⟨.le, 24, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .meses, none, (some ⟨.le, 24, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-transitoria-decima:002", "disposicion-transitoria-decima", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-transitoria-decima-primera:001", "disposicion-transitoria-decima-primera", .plazo, "persona_natural", .meses, none, (some ⟨.le, 12, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-transitoria-decima-segunda:001", "disposicion-transitoria-decima-segunda", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-transitoria-decima-tercera:001", "disposicion-transitoria-decima-tercera", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-transitoria-decima-cuarta:001", "disposicion-transitoria-decima-cuarta", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-transitoria-decima-cuarta:002", "disposicion-transitoria-decima-cuarta", .plazo, "beneficiario", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "hasta"⟩
    ]
  }

def modelo_ley_organica_para_el_fortalecimiento_de_las_actividades_turistica : ModeloNorma :=
  { slug := "ley-organica-para-el-fortalecimiento-de-las-actividades-turistica"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 59
    totalUnidadesVigentes := 59
    articulosEjecutables := ["art-5", "art-6", "art-9", "art-18", "art-20", "art-24", "art-25", "art-26", "art-31", "art-32", "art-34", "art-38", "disposicion-general-primera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-octava", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-cuarta", "disposicion-transitoria-sexta", "disposicion-transitoria-novena"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-7", "art-8", "art-12", "art-13", "art-14", "art-15", "art-16", "art-19", "art-21", "art-22", "art-23", "art-28", "art-30", "art-36", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-sexta", "disposicion-general-septima"]
    articulosEstructurales := ["art-10", "art-11", "art-17", "art-27", "art-29", "art-33", "art-35", "art-37", "disposicion-transitoria-tercera", "disposicion-transitoria-quinta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-interpretativa-primera", "disposicion-derogatoria-primera"]
    reglas := [
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:art-6:001", "art-6", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:art-9:001", "art-9", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:art-18:001", "art-18", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:art-20:001", "art-20", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:art-24:001", "art-24", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:art-25:001", "art-25", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:art-26:001", "art-26", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:art-31:001", "art-31", .obligacion, "institucion_financiera", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:art-32:001", "art-32", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:art-34:001", "art-34", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:art-38:001", "art-38", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:disposicion-general-primera:001", "disposicion-general-primera", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 180, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:disposicion-general-cuarta:001", "disposicion-general-cuarta", .tasa, "juez", .puntosBase, none, (some ⟨.le, 200, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:disposicion-general-quinta:001", "disposicion-general-quinta", .umbral, "general", .centavosUsd, none, (some ⟨.le, 100000000, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:disposicion-general-octava:001", "disposicion-general-octava", .obligacion, "institucion_financiera", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "juez", .meses, none, (some ⟨.le, 24, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:disposicion-transitoria-segunda:003", "disposicion-transitoria-segunda", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .tasa, "juez", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .diasHabiles, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-actividades-turistica:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .dias, none, (some ⟨.le, 45, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_organica_para_el_fortalecimiento_de_las_areas_protegidas : ModeloNorma :=
  { slug := "ley-organica-para-el-fortalecimiento-de-las-areas-protegidas"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 24
    totalUnidadesVigentes := 24
    articulosEjecutables := ["art-3", "art-6", "art-7", "disposicion-general-primera", "disposicion-general-tercera", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-5", "art-8", "disposicion-general-segunda"]
    articulosEstructurales := ["disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-el-fortalecimiento-de-las-areas-protegidas:art-3:001", "art-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-areas-protegidas:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-areas-protegidas:art-7:001", "art-7", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-areas-protegidas:disposicion-general-primera:001", "disposicion-general-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-areas-protegidas:disposicion-general-primera:002", "disposicion-general-primera", .plazo, "general", .meses, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-areas-protegidas:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-areas-protegidas:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-areas-protegidas:disposicion-transitoria-primera:002", "disposicion-transitoria-primera", .plazo, "general", .meses, none, (some ⟨.le, 24, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-areas-protegidas:disposicion-transitoria-primera:003", "disposicion-transitoria-primera", .umbral, "general", .centavosUsd, none, (some ⟨.lt, 200000000, 1⟩), false, false, "inferior"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-areas-protegidas:disposicion-transitoria-primera:004", "disposicion-transitoria-primera", .plazo, "general", .meses, none, (some ⟨.le, 36, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-areas-protegidas:disposicion-transitoria-primera:005", "disposicion-transitoria-primera", .umbral, "general", .centavosUsd, (some ⟨.ge, 200000000, 1⟩), none, false, false, "igual o mayor"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-areas-protegidas:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-areas-protegidas:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .diasHabiles, none, (some ⟨.le, 45, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-areas-protegidas:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .diasHabiles, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-las-areas-protegidas:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, (some ⟨.eq, 45, 1⟩), (some ⟨.eq, 45, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_para_el_fortalecimiento_de_los_sectores_estrategicos_de_mineria_y_energia : ModeloNorma :=
  { slug := "ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 33
    totalUnidadesVigentes := 33
    articulosEjecutables := ["art-4", "art-5", "art-9", "art-10", "art-11", "art-12", "art-14", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-25", "art-26", "art-27"]
    articulosL4 := ["art-1", "art-2", "art-24", "art-28", "disposicion-general-segunda"]
    articulosEstructurales := ["art-3", "art-6", "art-7", "art-8", "art-13", "art-15", "art-23", "disposicion-general-primera", "disposicion-transitoria-unica", "disposicion-final-unica", "disposicion-final-unica-2"]
    reglas := [
      ⟨"ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia:art-4:001", "art-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia:art-9:001", "art-9", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia:art-10:001", "art-10", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia:art-11:001", "art-11", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia:art-12:001", "art-12", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia:art-14:001", "art-14", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia:art-16:001", "art-16", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia:art-17:001", "art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia:art-18:001", "art-18", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia:art-19:001", "art-19", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia:art-20:001", "art-20", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia:art-21:001", "art-21", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia:art-22:001", "art-22", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia:art-25:001", "art-25", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia:art-26:001", "art-26", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia:art-27:001", "art-27", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_organica_para_fomentar_la_produccion_comercializacion_indust : ModeloNorma :=
  { slug := "ley-organica-para-fomentar-la-produccion-comercializacion-indust"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 61
    totalUnidadesVigentes := 61
    articulosEjecutables := ["art-1", "art-5", "art-7", "art-17", "art-18", "art-19", "art-23", "art-24", "art-25", "art-26", "art-27", "art-33", "art-35", "art-36", "art-42", "art-44", "art-45", "art-46", "art-47", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta"]
    articulosL4 := ["art-2", "art-3", "art-4", "art-6", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-20", "art-21", "art-22", "art-28", "art-29", "art-30", "art-31", "art-32", "art-34", "art-37", "art-38", "art-39", "art-40", "art-41", "art-43", "art-48", "art-49", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta"]
    articulosEstructurales := ["disposicion-reformatoria-primera", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-1:001", "art-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-7:001", "art-7", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-17:001", "art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-18:001", "art-18", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-19:001", "art-19", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-23:001", "art-23", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-24:001", "art-24", .tasa, "general", .puntosBase, (some ⟨.eq, 5240, 1⟩), (some ⟨.eq, 5240, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-25:001", "art-25", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-26:001", "art-26", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-27:001", "art-27", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-33:001", "art-33", .umbral, "general", .otra, (some ⟨.eq, 40, 1⟩), (some ⟨.eq, 40, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-35:001", "art-35", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-36:001", "art-36", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-42:001", "art-42", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 3⟩), (some ⟨.eq, 10000, 3⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-44:001", "art-44", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-45:001", "art-45", .sancion, "trabajador", .sbu, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-45:002", "art-45", .sancion, "trabajador", .sbu, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-46:001", "art-46", .sancion, "trabajador", .sbu, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-46:002", "art-46", .sancion, "trabajador", .sbu, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-46:003", "art-46", .sancion, "trabajador", .sbu, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-47:001", "art-47", .sancion, "trabajador", .sbu, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-47:002", "art-47", .sancion, "trabajador", .sbu, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-47:003", "art-47", .sancion, "trabajador", .sbu, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-47:004", "art-47", .sancion, "trabajador", .sbu, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-47:005", "art-47", .sancion, "trabajador", .sbu, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-47:006", "art-47", .sancion, "trabajador", .sbu, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-47:007", "art-47", .sancion, "trabajador", .sbu, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-47:008", "art-47", .sancion, "trabajador", .sbu, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-47:009", "art-47", .sancion, "trabajador", .sbu, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-47:010", "art-47", .sancion, "trabajador", .sbu, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-fomentar-la-produccion-comercializacion-indust:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_para_impulsar_la_iniciativa_privada_en_la_generacion : ModeloNorma :=
  { slug := "ley-organica-para-impulsar-la-iniciativa-privada-en-la-generacion"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 18
    totalUnidadesVigentes := 18
    articulosEjecutables := ["disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-octava", "disposicion-transitoria-primera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta"]
    articulosL4 := ["art-1", "art-2", "art-3", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-septima"]
    articulosEstructurales := ["disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-reformatoria-primera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-impulsar-la-iniciativa-privada-en-la-generacion:disposicion-general-primera:001", "disposicion-general-primera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-impulsar-la-iniciativa-privada-en-la-generacion:disposicion-general-segunda:001", "disposicion-general-segunda", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-impulsar-la-iniciativa-privada-en-la-generacion:disposicion-general-quinta:001", "disposicion-general-quinta", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-impulsar-la-iniciativa-privada-en-la-generacion:disposicion-general-sexta:001", "disposicion-general-sexta", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-impulsar-la-iniciativa-privada-en-la-generacion:disposicion-general-octava:001", "disposicion-general-octava", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-impulsar-la-iniciativa-privada-en-la-generacion:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-impulsar-la-iniciativa-privada-en-la-generacion:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-impulsar-la-iniciativa-privada-en-la-generacion:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "administracion", .meses, none, (some ⟨.le, 3, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_organica_para_la_atencion_integral_del_cancer : ModeloNorma :=
  { slug := "ley-organica-para-la-atencion-integral-del-cancer"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 78
    totalUnidadesVigentes := 78
    articulosEjecutables := ["art-3", "art-5", "art-6", "art-7", "art-11", "art-12", "art-15", "art-16", "art-21", "art-24", "art-26", "art-27", "art-28", "art-31", "art-34", "art-35", "art-39", "art-40", "art-41", "art-42", "art-49", "art-51", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-novena", "disposicion-general-decima-segunda", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"]
    articulosL4 := ["art-1", "art-2", "art-8", "art-9", "art-10", "art-13", "art-14", "art-17", "art-18", "art-19", "art-20", "art-22", "art-23", "art-25", "art-29", "art-30", "art-32", "art-33", "art-36", "art-37", "art-38", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-50", "art-52", "art-53", "art-54", "art-55", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-decima", "disposicion-general-decima-primera"]
    articulosEstructurales := ["art-4", "disposicion-transitoria-tercera", "disposicion-reformatoria-unica", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-3:001", "art-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-5:001", "art-5", .obligacion, "empleador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-6:001", "art-6", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-6:002", "art-6", .plazo, "general", .anios, none, (some ⟨.lt, 18, 1⟩), false, false, "antes de"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-6:003", "art-6", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-7:001", "art-7", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-11:001", "art-11", .plazo, "administracion", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-12:001", "art-12", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "hasta_antes"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-15:001", "art-15", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-16:001", "art-16", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-16:002", "art-16", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-21:001", "art-21", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-24:001", "art-24", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-26:001", "art-26", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-27:001", "art-27", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-28:001", "art-28", .plazo, "general", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-31:001", "art-31", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-34:001", "art-34", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-35:001", "art-35", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-39:001", "art-39", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-40:001", "art-40", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-41:001", "art-41", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-42:001", "art-42", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-49:001", "art-49", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-51:001", "art-51", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:art-51:002", "art-51", .plazo, "general", .meses, (some ⟨.ge, 3, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:disposicion-general-primera:001", "disposicion-general-primera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:disposicion-general-segunda:001", "disposicion-general-segunda", .tasa, "persona_juridica", .puntosBase, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:disposicion-general-cuarta:001", "disposicion-general-cuarta", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:disposicion-general-novena:001", "disposicion-general-novena", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:disposicion-general-decima-segunda:001", "disposicion-general-decima-segunda", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "trabajador", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-atencion-integral-del-cancer:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_organica_para_la_institucionalizacion_del_festival_internacio : ModeloNorma :=
  { slug := "ley-organica-para-la-institucionalizacion-del-festival-internacio"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 12
    totalUnidadesVigentes := 12
    articulosEjecutables := ["art-7", "disposicion-transitoria-unica"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-8", "art-9", "art-10"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-la-institucionalizacion-del-festival-internacio:art-7:001", "art-7", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-institucionalizacion-del-festival-internacio:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_para_la_racionalizacion_reutilizacion_y_reduccion_d : ModeloNorma :=
  { slug := "ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 35
    totalUnidadesVigentes := 35
    articulosEjecutables := ["art-5", "art-6", "art-7", "art-8", "art-9", "art-11", "art-12", "art-14", "art-15", "art-22", "disposicion-general-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-quinta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-10", "art-13", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-cuarta", "disposicion-reformatoria-unica", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d:art-5:001", "art-5", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d:art-6:001", "art-6", .plazo, "general", .meses, none, (some ⟨.le, 24, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d:art-6:002", "art-6", .plazo, "general", .otra, (some ⟨.ge, 8, 1⟩), (some ⟨.le, 12, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d:art-7:001", "art-7", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d:art-8:001", "art-8", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d:art-9:001", "art-9", .plazo, "general", .meses, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d:art-9:002", "art-9", .plazo, "general", .meses, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d:art-9:003", "art-9", .plazo, "general", .meses, (some ⟨.eq, 36, 1⟩), (some ⟨.eq, 36, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d:art-11:001", "art-11", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d:art-12:001", "art-12", .plazo, "general", .meses, (some ⟨.ge, 12, 1⟩), none, false, false, "desde"⟩,
      ⟨"ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d:art-12:002", "art-12", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d:art-14:001", "art-14", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d:art-15:001", "art-15", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d:art-22:001", "art-22", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d:disposicion-general-primera:001", "disposicion-general-primera", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_para_la_reactivacion_economica_vinculacion_sector_productivo_educacion : ModeloNorma :=
  { slug := "ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 38
    totalUnidadesVigentes := 38
    articulosEjecutables := ["art-6", "art-11", "art-16", "disposicion-general-primera", "disposicion-general-tercera", "disposicion-general-sexta", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-5", "art-7", "art-8", "art-9", "art-10", "art-12", "art-13", "art-14", "art-15", "disposicion-general-segunda", "disposicion-general-cuarta", "disposicion-general-quinta"]
    articulosEstructurales := ["art-3", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion:art-11:001", "art-11", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion:art-16:001", "art-16", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion:disposicion-general-primera:001", "disposicion-general-primera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion:disposicion-general-sexta:001", "disposicion-general-sexta", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .meses, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .diasHabiles, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "empleador", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .diasHabiles, none, (some ⟨.le, 60, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .diasHabiles, (some ⟨.gt, 180, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .diasHabiles, (some ⟨.gt, 180, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .meses, (some ⟨.ge, 24, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "general", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion:disposicion-transitoria-decima-primera:001", "disposicion-transitoria-decima-primera", .plazo, "general", .meses, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion:disposicion-transitoria-decima-segunda:001", "disposicion-transitoria-decima-segunda", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_para_la_regulacion_y_control_del_tabaco : ModeloNorma :=
  { slug := "ley-organica-para-la-regulacion-y-control-del-tabaco"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 59
    totalUnidadesVigentes := 59
    articulosEjecutables := ["art-10", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "disposicion-general-cuarta", "disposicion-general-septima", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-septima"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-6", "art-7", "art-8", "art-9", "art-11", "art-12", "art-13", "art-27", "art-28", "art-29", "art-30", "art-38", "art-39", "art-40", "art-41", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-quinta", "disposicion-general-sexta"]
    articulosEstructurales := ["art-3", "art-5", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-10:001", "art-10", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-14:001", "art-14", .umbral, "general", .anios, none, (some ⟨.lt, 18, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-15:001", "art-15", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-16:001", "art-16", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-17:001", "art-17", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-18:001", "art-18", .tasa, "general", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-18:002", "art-18", .tasa, "general", .puntosBase, (some ⟨.eq, 7000, 1⟩), (some ⟨.eq, 7000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-19:001", "art-19", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-20:001", "art-20", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-21:001", "art-21", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-21:002", "art-21", .tasa, "general", .puntosBase, (some ⟨.ge, 3000, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-21:003", "art-21", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-22:001", "art-22", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-23:001", "art-23", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-23:002", "art-23", .tasa, "general", .puntosBase, none, (some ⟨.le, 1000, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-24:001", "art-24", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-25:001", "art-25", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-26:001", "art-26", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-31:001", "art-31", .plazo, "general", .dias, (some ⟨.ge, 1, 1⟩), (some ⟨.le, 8, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-31:002", "art-31", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-32:001", "art-32", .tasa, "trabajador", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-32:002", "art-32", .sancion, "trabajador", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-32:003", "art-32", .sancion, "trabajador", .sbu, (some ⟨.ge, 600, 1⟩), (some ⟨.le, 1000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-32:004", "art-32", .plazo, "general", .dias, (some ⟨.ge, 1, 1⟩), (some ⟨.le, 8, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-32:005", "art-32", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-33:001", "art-33", .sancion, "trabajador", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-33:002", "art-33", .sancion, "trabajador", .sbu, (some ⟨.ge, 600, 1⟩), (some ⟨.le, 1000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-33:003", "art-33", .plazo, "general", .dias, (some ⟨.ge, 1, 1⟩), (some ⟨.le, 8, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-33:004", "art-33", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-34:001", "art-34", .sancion, "trabajador", .sbu, (some ⟨.ge, 1000, 1⟩), (some ⟨.le, 10000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-34:002", "art-34", .sancion, "trabajador", .sbu, (some ⟨.ge, 2000, 1⟩), (some ⟨.le, 20000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-34:003", "art-34", .plazo, "general", .dias, (some ⟨.ge, 1, 1⟩), (some ⟨.le, 8, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-34:004", "art-34", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-35:001", "art-35", .sancion, "trabajador", .sbu, (some ⟨.ge, 10000, 1⟩), (some ⟨.le, 20000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-35:002", "art-35", .sancion, "trabajador", .sbu, (some ⟨.ge, 20000, 1⟩), (some ⟨.le, 40000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-35:003", "art-35", .plazo, "trabajador", .dias, (some ⟨.ge, 1, 1⟩), (some ⟨.le, 8, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-35:004", "art-35", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-36:001", "art-36", .sancion, "trabajador", .sbu, (some ⟨.ge, 5000, 1⟩), (some ⟨.le, 10000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-36:002", "art-36", .sancion, "trabajador", .sbu, (some ⟨.ge, 10000, 1⟩), (some ⟨.le, 20000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-36:003", "art-36", .plazo, "trabajador", .dias, none, (some ⟨.le, 8, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-36:004", "art-36", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-37:001", "art-37", .tasa, "trabajador", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:art-37:002", "art-37", .sancion, "trabajador", .sbu, (some ⟨.eq, 25, 1⟩), (some ⟨.eq, 25, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:disposicion-general-cuarta:001", "disposicion-general-cuarta", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:disposicion-general-septima:001", "disposicion-general-septima", .obligacion, "trabajador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 360, 1⟩), false, false, "discrepancia_letras_cifras:360!=300"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, (some ⟨.eq, 360, 1⟩), (some ⟨.eq, 360, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-regulacion-y-control-del-tabaco:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelo_ley_organica_para_la_transformacion_digital_y_audiovisual : ModeloNorma :=
  { slug := "ley-organica-para-la-transformacion-digital-y-audiovisual"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 129
    totalUnidadesVigentes := 128
    articulosEjecutables := ["art-3", "art-7", "art-7-a", "art-8", "art-9", "art-19", "art-20-b", "art-20-e", "art-20-f", "art-20-g", "art-20-i", "art-20-j", "art-20-k", "art-20-l", "art-20-ll", "art-20-o", "art-20-p", "art-20-s", "art-20-t", "art-20-u", "art-20-x", "art-20-z", "art-21", "art-22", "art-27", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-47", "art-49", "art-51", "art-59", "art-63", "art-67", "art-70", "art-71", "art-74", "art-83", "art-84", "art-87", "art-88", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-6", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-20", "art-20-a", "art-20-c", "art-20-d", "art-20-h", "art-20-m", "art-20-n", "art-20-ñ", "art-20-q", "art-20-r", "art-20-w", "art-20-y", "art-23", "art-24", "art-25", "art-26", "art-28", "art-35", "art-37", "art-38", "art-40", "art-41", "art-42", "art-44", "art-45", "art-46", "art-48", "art-50", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-60", "art-61", "art-62", "art-65", "art-69", "art-73", "art-75", "art-79", "art-80", "art-81", "art-82", "art-85", "art-86"]
    articulosEstructurales := ["art-5", "art-20-v", "art-36", "art-39", "art-64", "art-66", "art-68", "art-72", "art-76", "art-77", "art-78", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-3:001", "art-3", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-7:001", "art-7", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-7-a:001", "art-7-a", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "periodicidad"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-8:001", "art-8", .plazo, "general", .meses, none, (some ⟨.le, 24, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-9:001", "art-9", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-19:001", "art-19", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-20-b:001", "art-20-b", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-20-e:001", "art-20-e", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-20-f:001", "art-20-f", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-20-g:001", "art-20-g", .plazo, "general", .horas, none, (some ⟨.le, 72, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-20-i:001", "art-20-i", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-20-j:001", "art-20-j", .plazo, "general", .dias, (some ⟨.eq, 7, 1⟩), (some ⟨.eq, 7, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-20-k:001", "art-20-k", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-20-l:001", "art-20-l", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-20-ll:001", "art-20-ll", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-20-o:001", "art-20-o", .obligacion, "cne", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-20-p:001", "art-20-p", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-20-s:001", "art-20-s", .sancion, "trabajador", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 1000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-20-s:002", "art-20-s", .sancion, "general", .puntosBase, (some ⟨.ge, 10, 1⟩), (some ⟨.le, 70, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-20-t:001", "art-20-t", .sancion, "trabajador", .sbu, (some ⟨.ge, 1000, 1⟩), (some ⟨.le, 2000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-20-t:002", "art-20-t", .sancion, "general", .puntosBase, (some ⟨.ge, 70, 1⟩), (some ⟨.le, 100, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-20-u:001", "art-20-u", .sancion, "trabajador", .sbu, (some ⟨.ge, 2000, 1⟩), (some ⟨.le, 4000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-20-u:002", "art-20-u", .sancion, "general", .puntosBase, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 150, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-20-x:001", "art-20-x", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-20-z:001", "art-20-z", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-21:001", "art-21", .obligacion, "cne", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-22:001", "art-22", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-27:001", "art-27", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-29:001", "art-29", .tasa, "general", .puntosBase, (some ⟨.eq, 3700, 1⟩), (some ⟨.eq, 3700, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-29:002", "art-29", .plazo, "administracion", .meses, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-29:003", "art-29", .umbral, "administracion", .fraccionBasica, (some ⟨.ge, 100000, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-30:001", "art-30", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-31:001", "art-31", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-32:001", "art-32", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-33:001", "art-33", .tasa, "general", .puntosBase, (some ⟨.ge, 500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-34:001", "art-34", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-47:001", "art-47", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-49:001", "art-49", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-51:001", "art-51", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-59:001", "art-59", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-63:001", "art-63", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-67:001", "art-67", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-70:001", "art-70", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-71:001", "art-71", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-74:001", "art-74", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-83:001", "art-83", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-84:001", "art-84", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-87:001", "art-87", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:art-88:001", "art-88", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:disposicion-general-primera:001", "disposicion-general-primera", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:disposicion-general-segunda:001", "disposicion-general-segunda", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "administracion", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-la-transformacion-digital-y-audiovisual:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .umbral, "general", .fraccionBasica, (some ⟨.ge, 100000, 1⟩), none, false, false, "al menos"⟩
    ]
  }

def modelosShard05 : List ModeloNorma := [
  modelo_ley_organica_del_regimen_de_la_soberania_alimentaria,
  modelo_ley_organica_del_servicio_publico_de_energia_electrica,
  modelo_ley_organica_del_sistema_nacional_de_infraestructura_vial_del_tra,
  modelo_ley_organica_del_sistema_nacional_de_salud,
  modelo_ley_organica_para_el_desarrollo_de_la_acuicultura_y_pesca,
  modelo_ley_organica_para_el_fortalecimiento_de_las_actividades_turistica,
  modelo_ley_organica_para_el_fortalecimiento_de_las_areas_protegidas,
  modelo_ley_organica_para_el_fortalecimiento_de_los_sectores_estrategicos_de_mineria_y_energia,
  modelo_ley_organica_para_fomentar_la_produccion_comercializacion_indust,
  modelo_ley_organica_para_impulsar_la_iniciativa_privada_en_la_generacion,
  modelo_ley_organica_para_la_atencion_integral_del_cancer,
  modelo_ley_organica_para_la_institucionalizacion_del_festival_internacio,
  modelo_ley_organica_para_la_racionalizacion_reutilizacion_y_reduccion_d,
  modelo_ley_organica_para_la_reactivacion_economica_vinculacion_sector_productivo_educacion,
  modelo_ley_organica_para_la_regulacion_y_control_del_tabaco,
  modelo_ley_organica_para_la_transformacion_digital_y_audiovisual
]

noncomputable def shard05FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_organica_del_regimen_de_la_soberania_alimentaria LeyesEc.Corpus.«ley-organica-del-regimen-de-la-soberania-alimentaria» &&
  modeloFielAlCorpus modelo_ley_organica_del_servicio_publico_de_energia_electrica LeyesEc.Corpus.«ley-organica-del-servicio-publico-de-energia-electrica» &&
  modeloFielAlCorpus modelo_ley_organica_del_sistema_nacional_de_infraestructura_vial_del_tra LeyesEc.Corpus.«ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra» &&
  modeloFielAlCorpus modelo_ley_organica_del_sistema_nacional_de_salud LeyesEc.Corpus.«ley-organica-del-sistema-nacional-de-salud» &&
  modeloFielAlCorpus modelo_ley_organica_para_el_desarrollo_de_la_acuicultura_y_pesca LeyesEc.Corpus.«ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca» &&
  modeloFielAlCorpus modelo_ley_organica_para_el_fortalecimiento_de_las_actividades_turistica LeyesEc.Corpus.«ley-organica-para-el-fortalecimiento-de-las-actividades-turistica» &&
  modeloFielAlCorpus modelo_ley_organica_para_el_fortalecimiento_de_las_areas_protegidas LeyesEc.Corpus.«ley-organica-para-el-fortalecimiento-de-las-areas-protegidas» &&
  modeloFielAlCorpus modelo_ley_organica_para_el_fortalecimiento_de_los_sectores_estrategicos_de_mineria_y_energia LeyesEc.Corpus.«ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia» &&
  modeloFielAlCorpus modelo_ley_organica_para_fomentar_la_produccion_comercializacion_indust LeyesEc.Corpus.«ley-organica-para-fomentar-la-produccion-comercializacion-indust» &&
  modeloFielAlCorpus modelo_ley_organica_para_impulsar_la_iniciativa_privada_en_la_generacion LeyesEc.Corpus.«ley-organica-para-impulsar-la-iniciativa-privada-en-la-generacion» &&
  modeloFielAlCorpus modelo_ley_organica_para_la_atencion_integral_del_cancer LeyesEc.Corpus.«ley-organica-para-la-atencion-integral-del-cancer» &&
  modeloFielAlCorpus modelo_ley_organica_para_la_institucionalizacion_del_festival_internacio LeyesEc.Corpus.«ley-organica-para-la-institucionalizacion-del-festival-internacio» &&
  modeloFielAlCorpus modelo_ley_organica_para_la_racionalizacion_reutilizacion_y_reduccion_d LeyesEc.Corpus.«ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d» &&
  modeloFielAlCorpus modelo_ley_organica_para_la_reactivacion_economica_vinculacion_sector_productivo_educacion LeyesEc.Corpus.«ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion» &&
  modeloFielAlCorpus modelo_ley_organica_para_la_regulacion_y_control_del_tabaco LeyesEc.Corpus.«ley-organica-para-la-regulacion-y-control-del-tabaco» &&
  modeloFielAlCorpus modelo_ley_organica_para_la_transformacion_digital_y_audiovisual LeyesEc.Corpus.«ley-organica-para-la-transformacion-digital-y-audiovisual»

theorem shard05_fiel_al_corpus :
    shard05FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A6.Normas05
