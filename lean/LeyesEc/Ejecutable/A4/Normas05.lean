-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C18
import LeyesEc.Corpus.C19
import LeyesEc.Corpus.C20
import LeyesEc.Corpus.C21

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A4.Normas05

open LeyesEc.Ejecutable

def modelo_ley_organica_de_vigilancia_y_seguridad_privada : ModeloNorma :=
  { slug := "ley-organica-de-vigilancia-y-seguridad-privada"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 125
    totalUnidadesVigentes := 125
    articulosEjecutables := ["art-3", "art-4", "art-10", "art-11", "art-15", "art-22", "art-23", "art-32", "art-34", "art-36", "art-38", "art-41", "art-42", "art-44", "art-48", "art-49", "art-52", "art-53", "art-54", "art-58", "art-60", "art-63", "art-64", "art-64-1", "art-70", "art-74", "art-75", "art-76", "art-78", "art-79", "art-82", "art-84", "art-85", "art-86", "disposicion-general-cuarta", "disposicion-general-octava", "disposicion-general-decimo-cuarta", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decimo-primera", "disposicion-transitoria-decimo-segunda", "disposicion-transitoria-decimo-tercera", "disposicion-transitoria-decimo-cuarta", "disposicion-transitoria-decimo-quinta", "disposicion-transitoria-decimo-sexta", "disposicion-transitoria-decimo-septima", "disposicion-transitoria-decimo-octava"]
    articulosL4 := ["art-1", "art-2", "art-5", "art-6", "art-7", "art-9", "art-12", "art-13", "art-14", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-33", "art-35", "art-37", "art-39", "art-40", "art-43", "art-45", "art-46", "art-50", "art-51", "art-55", "art-56", "art-57", "art-59", "art-61", "art-62", "art-65", "art-66", "art-67", "art-68", "art-69", "art-71", "art-72", "art-73", "art-77", "art-80", "art-81", "art-83", "art-87", "art-88", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-decima", "disposicion-general-decimo-primera", "disposicion-general-decimo-segunda", "disposicion-general-decimo-tercera"]
    articulosEstructurales := ["art-8", "art-47", "disposicion-general-novena", "disposicion-reformatoria-unica", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-3:001", "art-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-4:001", "art-4", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-10:001", "art-10", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-11:001", "art-11", .plazo, "administracion", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-15:001", "art-15", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-22:001", "art-22", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-23:001", "art-23", .prohibicion, "militar_policial", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-32:001", "art-32", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-34:001", "art-34", .umbral, "trabajador", .sbu, (some ⟨.ge, 7500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-36:001", "art-36", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-38:001", "art-38", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-41:001", "art-41", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-42:001", "art-42", .plazo, "persona_juridica", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-44:001", "art-44", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-48:001", "art-48", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-49:001", "art-49", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-52:001", "art-52", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-52:002", "art-52", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-53:001", "art-53", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-54:001", "art-54", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-58:001", "art-58", .tasa, "general", .puntosBase, (some ⟨.eq, 8000, 1⟩), (some ⟨.eq, 8000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-60:001", "art-60", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-63:001", "art-63", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-64:001", "art-64", .prohibicion, "militar_policial", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-64-1:001", "art-64-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-70:001", "art-70", .umbral, "trabajador", .sbu, (some ⟨.ge, 4500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-74:001", "art-74", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-75:001", "art-75", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-76:001", "art-76", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-78:001", "art-78", .prohibicion, "trabajador", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-79:001", "art-79", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-82:001", "art-82", .plazo, "trabajador", .dias, (some ⟨.eq, 365, 1⟩), (some ⟨.eq, 365, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-82:002", "art-82", .sancion, "trabajador", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-82:003", "art-82", .plazo, "trabajador", .dias, (some ⟨.eq, 365, 1⟩), (some ⟨.eq, 365, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-82:004", "art-82", .sancion, "trabajador", .sbu, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-84:001", "art-84", .plazo, "trabajador", .dias, (some ⟨.eq, 365, 1⟩), (some ⟨.eq, 365, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-84:002", "art-84", .sancion, "trabajador", .sbu, (some ⟨.eq, 600, 1⟩), (some ⟨.eq, 600, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-84:003", "art-84", .plazo, "general", .dias, (some ⟨.eq, 365, 1⟩), (some ⟨.eq, 365, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-84:004", "art-84", .plazo, "general", .dias, (some ⟨.ge, 15, 1⟩), (some ⟨.le, 30, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-84:005", "art-84", .plazo, "general", .dias, (some ⟨.eq, 365, 1⟩), (some ⟨.eq, 365, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-84:006", "art-84", .plazo, "general", .dias, (some ⟨.ge, 15, 1⟩), (some ⟨.le, 30, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-84:007", "art-84", .plazo, "persona_natural", .dias, (some ⟨.eq, 365, 1⟩), (some ⟨.eq, 365, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-84:008", "art-84", .sancion, "general", .puntosBase, (some ⟨.eq, 10000, 3⟩), (some ⟨.eq, 10000, 3⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-85:001", "art-85", .plazo, "general", .horas, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-85:002", "art-85", .plazo, "trabajador", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-86:001", "art-86", .sancion, "trabajador", .sbu, (some ⟨.ge, 1500, 1⟩), (some ⟨.le, 2000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-86:002", "art-86", .sancion, "trabajador", .sbu, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:art-86:003", "art-86", .plazo, "trabajador", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-general-cuarta:001", "disposicion-general-cuarta", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-general-octava:001", "disposicion-general-octava", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-general-decimo-cuarta:001", "disposicion-general-decimo-cuarta", .plazo, "persona_natural", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "durante los últimos"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-general-decimo-cuarta:002", "disposicion-general-decimo-cuarta", .plazo, "persona_juridica", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "persona_natural", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "persona_natural", .dias, (some ⟨.eq, 365, 1⟩), (some ⟨.eq, 365, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "persona_natural", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "persona_natural", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "persona_natural", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "administracion", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "persona_natural", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-transitoria-decimo-primera:001", "disposicion-transitoria-decimo-primera", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-transitoria-decimo-primera:002", "disposicion-transitoria-decimo-primera", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-transitoria-decimo-segunda:001", "disposicion-transitoria-decimo-segunda", .plazo, "militar_policial", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-transitoria-decimo-tercera:001", "disposicion-transitoria-decimo-tercera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-transitoria-decimo-cuarta:001", "disposicion-transitoria-decimo-cuarta", .plazo, "trabajador", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-transitoria-decimo-quinta:001", "disposicion-transitoria-decimo-quinta", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-transitoria-decimo-sexta:001", "disposicion-transitoria-decimo-sexta", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-transitoria-decimo-sexta:002", "disposicion-transitoria-decimo-sexta", .plazo, "trabajador", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-transitoria-decimo-septima:001", "disposicion-transitoria-decimo-septima", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vigilancia-y-seguridad-privada:disposicion-transitoria-decimo-octava:001", "disposicion-transitoria-decimo-octava", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_para_control_del_espacio_aereo_nacional : ModeloNorma :=
  { slug := "ley-organica-para-control-del-espacio-aereo-nacional"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 44
    totalUnidadesVigentes := 44
    articulosEjecutables := ["art-11", "art-25", "art-26", "disposicion-general-tercera", "disposicion-transitoria-primera", "disposicion-transitoria-tercera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-20", "art-21", "art-22", "art-23", "art-24", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-cuarta"]
    articulosEstructurales := ["art-18", "art-19", "disposicion-transitoria-segunda", "disposicion-reformatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-control-del-espacio-aereo-nacional:art-11:001", "art-11", .plazo, "general", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-control-del-espacio-aereo-nacional:art-25:001", "art-25", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-control-del-espacio-aereo-nacional:art-26:001", "art-26", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-control-del-espacio-aereo-nacional:disposicion-general-tercera:001", "disposicion-general-tercera", .plazo, "militar_policial", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-control-del-espacio-aereo-nacional:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-control-del-espacio-aereo-nacional:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "persona_natural", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_para_el_fortalecimiento_de_la_ciberseguridad : ModeloNorma :=
  { slug := "ley-organica-para-el-fortalecimiento-de-la-ciberseguridad"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 26
    totalUnidadesVigentes := 26
    articulosEjecutables := ["art-7", "art-8", "art-9", "art-12", "art-14", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-octava"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-11", "disposicion-general-segunda", "disposicion-general-tercera"]
    articulosEstructurales := ["art-3", "art-5", "art-6", "art-10", "art-13", "disposicion-general-primera", "disposicion-transitoria-tercera", "disposicion-transitoria-septima", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-el-fortalecimiento-de-la-ciberseguridad:art-7:001", "art-7", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-la-ciberseguridad:art-8:001", "art-8", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-la-ciberseguridad:art-9:001", "art-9", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-la-ciberseguridad:art-12:001", "art-12", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-la-ciberseguridad:art-14:001", "art-14", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-la-ciberseguridad:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-la-ciberseguridad:disposicion-transitoria-primera:002", "disposicion-transitoria-primera", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-la-ciberseguridad:disposicion-transitoria-primera:003", "disposicion-transitoria-primera", .plazo, "general", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-la-ciberseguridad:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .meses, (some ⟨.ge, 24, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-la-ciberseguridad:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-la-ciberseguridad:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .meses, none, (some ⟨.le, 24, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-la-ciberseguridad:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-el-fortalecimiento-de-la-ciberseguridad:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "general", .meses, none, (some ⟨.le, 24, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelo_ley_organica_para_la_gestion_del_riesgo_de_desastres : ModeloNorma :=
  { slug := "ley-organica-para-la-gestion-del-riesgo-de-desastres"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 112
    totalUnidadesVigentes := 111
    articulosEjecutables := ["art-4", "art-9", "art-10", "art-11", "art-12", "art-13", "art-15", "art-16", "art-19", "art-20", "art-26", "art-28", "art-41", "art-43", "art-45", "art-48", "art-50", "art-51", "art-61", "art-66", "art-72", "art-74", "art-80", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-undecima"]
    articulosL4 := ["art-2", "art-3", "art-6", "art-7", "art-8", "art-14", "art-17", "art-18", "art-21", "art-22", "art-23", "art-24", "art-25", "art-27", "art-29", "art-30", "art-31", "art-32", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-42", "art-44", "art-46", "art-47", "art-49", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-62", "art-63", "art-64", "art-65", "art-67", "art-68", "art-69", "art-70", "art-71", "art-73", "art-75", "art-77", "art-78", "art-79", "art-82", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-octava"]
    articulosEstructurales := ["art-1", "art-5", "art-33", "art-76", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-reformatoria-octava", "disposicion-reformatoria-novena", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-4:001", "art-4", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-9:001", "art-9", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-10:001", "art-10", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-11:001", "art-11", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-12:001", "art-12", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-13:001", "art-13", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-15:001", "art-15", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-16:001", "art-16", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-19:001", "art-19", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-20:001", "art-20", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-26:001", "art-26", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "periodicidad"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-28:001", "art-28", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-41:001", "art-41", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-43:001", "art-43", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-45:001", "art-45", .plazo, "general", .anios, (some ⟨.ge, 15, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-48:001", "art-48", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-50:001", "art-50", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-51:001", "art-51", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-61:001", "art-61", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-66:001", "art-66", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-72:001", "art-72", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-74:001", "art-74", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-80:001", "art-80", .sancion, "trabajador", .sbu, (some ⟨.ge, 10, 1⟩), (some ⟨.le, 50, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-80:002", "art-80", .sancion, "trabajador", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 1000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-80:003", "art-80", .plazo, "general", .dias, (some ⟨.ge, 15, 1⟩), (some ⟨.le, 30, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-80:004", "art-80", .sancion, "general", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-80:005", "art-80", .sancion, "trabajador", .sbu, (some ⟨.ge, 1000, 1⟩), (some ⟨.le, 5000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:art-80:006", "art-80", .plazo, "trabajador", .dias, (some ⟨.ge, 30, 1⟩), (some ⟨.le, 60, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, (some ⟨.eq, 270, 1⟩), (some ⟨.eq, 270, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, none, (some ⟨.le, 240, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:disposicion-transitoria-octava:002", "disposicion-transitoria-octava", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-la-gestion-del-riesgo-de-desastres:disposicion-transitoria-undecima:001", "disposicion-transitoria-undecima", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, true, "hasta"⟩
    ]
  }

def modelo_ley_organica_para_la_optimizacion_y_eficiencia_de_tramites_admini : ModeloNorma :=
  { slug := "ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 66
    totalUnidadesVigentes := 66
    articulosEjecutables := ["art-3", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-21", "art-22", "art-23", "art-25", "art-26", "art-27", "art-32", "art-33", "art-34", "art-35", "art-36", "disposicion-general-primera", "disposicion-general-tercera", "disposicion-general-quinta", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera"]
    articulosL4 := ["art-1", "art-2", "art-5", "art-20", "art-24", "art-28", "art-29", "art-30", "disposicion-general-segunda", "disposicion-general-cuarta"]
    articulosEstructurales := ["art-4", "art-31", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-reformatoria-octava", "disposicion-reformatoria-novena", "disposicion-reformatoria-decima", "disposicion-reformatoria-decima-primera", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-3:001", "art-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-7:001", "art-7", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-8:001", "art-8", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-9:001", "art-9", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-10:001", "art-10", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-11:001", "art-11", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-12:001", "art-12", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-13:001", "art-13", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-14:001", "art-14", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-15:001", "art-15", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-16:001", "art-16", .plazo, "persona_natural", .otra, (some ⟨.ge, 1, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-17:001", "art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-18:001", "art-18", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-19:001", "art-19", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-21:001", "art-21", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-22:001", "art-22", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-23:001", "art-23", .tasa, "general", .puntosBase, none, (some ⟨.lt, 5000, 1⟩), false, false, "inferior"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-25:001", "art-25", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-26:001", "art-26", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-27:001", "art-27", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-32:001", "art-32", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-33:001", "art-33", .plazo, "persona_natural", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "periodicidad"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-34:001", "art-34", .tasa, "general", .puntosBase, (some ⟨.ge, 3000, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-34:002", "art-34", .plazo, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-35:001", "art-35", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-35:002", "art-35", .plazo, "general", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-35:003", "art-35", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-36:001", "art-36", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:art-36:002", "art-36", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:disposicion-general-primera:001", "disposicion-general-primera", .obligacion, "contribuyente", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:disposicion-general-tercera:001", "disposicion-general-tercera", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:disposicion-general-quinta:001", "disposicion-general-quinta", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .meses, none, (some ⟨.le, 1, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:disposicion-transitoria-tercera:002", "disposicion-transitoria-tercera", .plazo, "general", .meses, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:disposicion-transitoria-cuarta:002", "disposicion-transitoria-cuarta", .plazo, "general", .meses, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "administracion", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "juez", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "administracion", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini:disposicion-transitoria-decima-primera:001", "disposicion-transitoria-decima-primera", .plazo, "general", .diasHabiles, (some ⟨.eq, 45, 1⟩), (some ⟨.eq, 45, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_que_regula_el_apoyo_complementario_y_subsidiario_de_las_fuerzas_armadas_a_la_policia_nacional : ModeloNorma :=
  { slug := "ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 29
    totalUnidadesVigentes := 29
    articulosEjecutables := ["art-5", "art-7", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-6", "art-8", "art-17", "art-18", "art-19", "art-20", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional:art-5:001", "art-5", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional:art-7:001", "art-7", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional:art-9:001", "art-9", .plazo, "militar_policial", .diasHabiles, none, (some ⟨.le, 180, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional:art-9:002", "art-9", .plazo, "militar_policial", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional:art-10:001", "art-10", .plazo, "general", .horas, none, (some ⟨.le, 48, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional:art-11:001", "art-11", .plazo, "general", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional:art-12:001", "art-12", .plazo, "administracion", .horas, none, (some ⟨.le, 24, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional:art-13:001", "art-13", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional:art-14:001", "art-14", .plazo, "administracion", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional:art-15:001", "art-15", .plazo, "juez", .horas, none, (some ⟨.le, 24, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional:art-16:001", "art-16", .plazo, "militar_policial", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional:art-16:002", "art-16", .plazo, "general", .dias, (some ⟨.ge, 10, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "persona_natural", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "juez", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_organica_que_regula_el_uso_legitimo_de_la_fuerza : ModeloNorma :=
  { slug := "ley-organica-que-regula-el-uso-legitimo-de-la-fuerza"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 125
    totalUnidadesVigentes := 125
    articulosEjecutables := ["art-6", "art-8", "art-10", "art-18", "art-19", "art-23", "art-24", "art-25", "art-27", "art-30", "art-35", "art-37", "art-42", "art-44", "art-48", "art-51", "art-52", "art-53", "art-54", "art-57", "art-58", "art-60", "art-61", "art-63", "art-67", "art-68", "disposicion-general-tercera", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-duodecima", "disposicion-transitoria-decimo-tercera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-7", "art-9", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-20", "art-21", "art-22", "art-28", "art-29", "art-31", "art-32", "art-33", "art-34", "art-36", "art-38", "art-39", "art-40", "art-41", "art-43", "art-45", "art-46", "art-47", "art-49", "art-50", "art-55", "art-56", "art-59", "art-62", "art-64", "art-65", "art-66", "art-69", "art-70", "art-71", "art-72", "art-73", "art-74", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-cuarta", "disposicion-general-quinta"]
    articulosEstructurales := ["art-5", "art-26", "disposicion-transitoria-undecima", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-reformatoria-octava", "disposicion-reformatoria-novena", "disposicion-reformatoria-decima", "disposicion-reformatoria-undecima", "disposicion-reformatoria-duodecima", "disposicion-reformatoria-decima-tercera", "disposicion-reformatoria-decima-cuarta", "disposicion-reformatoria-decima-quinta", "disposicion-reformatoria-decima-sexta", "disposicion-reformatoria-decima-septima", "disposicion-reformatoria-decima-octava", "disposicion-reformatoria-decima-novena", "disposicion-reformatoria-vigesima", "disposicion-reformatoria-vigesima-primera", "disposicion-reformatoria-vigesima-segunda", "disposicion-reformatoria-vigesima-tercera", "disposicion-reformatoria-vigesima-cuarta", "disposicion-reformatoria-vigesima-quinta", "disposicion-reformatoria-vigesima-sexta", "disposicion-reformatoria-vigesima-septima", "disposicion-reformatoria-vigesima-octava", "disposicion-reformatoria-vigesima-novena", "disposicion-reformatoria-trigesima", "disposicion-reformatoria-trigesima-primera", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-8:001", "art-8", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-10:001", "art-10", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-18:001", "art-18", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-19:001", "art-19", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-23:001", "art-23", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-24:001", "art-24", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-25:001", "art-25", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-27:001", "art-27", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-30:001", "art-30", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-35:001", "art-35", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-37:001", "art-37", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-42:001", "art-42", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-44:001", "art-44", .prohibicion, "militar_policial", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-48:001", "art-48", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-51:001", "art-51", .plazo, "general", .horas, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-52:001", "art-52", .prohibicion, "persona_juridica", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-53:001", "art-53", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-54:001", "art-54", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-57:001", "art-57", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-58:001", "art-58", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-60:001", "art-60", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-61:001", "art-61", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-63:001", "art-63", .plazo, "general", .horas, (some ⟨.ge, 80, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-67:001", "art-67", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:art-68:001", "art-68", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "juez", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "militar_policial", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "administracion", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:disposicion-transitoria-duodecima:001", "disposicion-transitoria-duodecima", .plazo, "juez", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-que-regula-el-uso-legitimo-de-la-fuerza:disposicion-transitoria-decimo-tercera:001", "disposicion-transitoria-decimo-tercera", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_para_el_fortalecimiento_de_las_fuerzas_armadas_y_policia_nacional : ModeloNorma :=
  { slug := "ley-para-el-fortalecimiento-de-las-fuerzas-armadas-y-policia-nacional"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 11
    totalUnidadesVigentes := 11
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["disposicion-reformatoria-unica", "disposicion-transitoria-unica", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_para_la_presentacion_y_control_de_las_declaraciones_patrimoniales_juradas : ModeloNorma :=
  { slug := "ley-para-la-presentacion-y-control-de-las-declaraciones-patrimoniales-juradas"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 22
    totalUnidadesVigentes := 22
    articulosEjecutables := ["art-3", "art-5", "art-6", "art-7", "art-9", "art-10", "art-11", "art-12", "art-15"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-8", "art-10-1", "art-13", "art-14", "art-16", "art-17", "art-18", "art-19"]
    articulosEstructurales := ["disposicion-general-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-para-la-presentacion-y-control-de-las-declaraciones-patrimoniales-juradas:art-3:001", "art-3", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-presentacion-y-control-de-las-declaraciones-patrimoniales-juradas:art-5:001", "art-5", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-presentacion-y-control-de-las-declaraciones-patrimoniales-juradas:art-6:001", "art-6", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-presentacion-y-control-de-las-declaraciones-patrimoniales-juradas:art-7:001", "art-7", .plazo, "administracion", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-presentacion-y-control-de-las-declaraciones-patrimoniales-juradas:art-9:001", "art-9", .plazo, "administracion", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-presentacion-y-control-de-las-declaraciones-patrimoniales-juradas:art-10:001", "art-10", .tasa, "general", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-presentacion-y-control-de-las-declaraciones-patrimoniales-juradas:art-10:002", "art-10", .tasa, "general", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-presentacion-y-control-de-las-declaraciones-patrimoniales-juradas:art-11:001", "art-11", .umbral, "general", .sbu, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-presentacion-y-control-de-las-declaraciones-patrimoniales-juradas:art-11:002", "art-11", .umbral, "general", .sbu, (some ⟨.gt, 300, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-para-la-presentacion-y-control-de-las-declaraciones-patrimoniales-juradas:art-12:001", "art-12", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-presentacion-y-control-de-las-declaraciones-patrimoniales-juradas:art-15:001", "art-15", .plazo, "administracion", .dias, none, (some ⟨.le, 45, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-para-la-presentacion-y-control-de-las-declaraciones-patrimoniales-juradas:art-15:002", "art-15", .plazo, "general", .dias, (some ⟨.eq, 45, 1⟩), (some ⟨.eq, 45, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelosShard05 : List ModeloNorma := [
  modelo_ley_organica_de_vigilancia_y_seguridad_privada,
  modelo_ley_organica_para_control_del_espacio_aereo_nacional,
  modelo_ley_organica_para_el_fortalecimiento_de_la_ciberseguridad,
  modelo_ley_organica_para_la_gestion_del_riesgo_de_desastres,
  modelo_ley_organica_para_la_optimizacion_y_eficiencia_de_tramites_admini,
  modelo_ley_organica_que_regula_el_apoyo_complementario_y_subsidiario_de_las_fuerzas_armadas_a_la_policia_nacional,
  modelo_ley_organica_que_regula_el_uso_legitimo_de_la_fuerza,
  modelo_ley_para_el_fortalecimiento_de_las_fuerzas_armadas_y_policia_nacional,
  modelo_ley_para_la_presentacion_y_control_de_las_declaraciones_patrimoniales_juradas
]

noncomputable def shard05FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_organica_de_vigilancia_y_seguridad_privada LeyesEc.Corpus.«ley-organica-de-vigilancia-y-seguridad-privada» &&
  modeloFielAlCorpus modelo_ley_organica_para_control_del_espacio_aereo_nacional LeyesEc.Corpus.«ley-organica-para-control-del-espacio-aereo-nacional» &&
  modeloFielAlCorpus modelo_ley_organica_para_el_fortalecimiento_de_la_ciberseguridad LeyesEc.Corpus.«ley-organica-para-el-fortalecimiento-de-la-ciberseguridad» &&
  modeloFielAlCorpus modelo_ley_organica_para_la_gestion_del_riesgo_de_desastres LeyesEc.Corpus.«ley-organica-para-la-gestion-del-riesgo-de-desastres» &&
  modeloFielAlCorpus modelo_ley_organica_para_la_optimizacion_y_eficiencia_de_tramites_admini LeyesEc.Corpus.«ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini» &&
  modeloFielAlCorpus modelo_ley_organica_que_regula_el_apoyo_complementario_y_subsidiario_de_las_fuerzas_armadas_a_la_policia_nacional LeyesEc.Corpus.«ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional» &&
  modeloFielAlCorpus modelo_ley_organica_que_regula_el_uso_legitimo_de_la_fuerza LeyesEc.Corpus.«ley-organica-que-regula-el-uso-legitimo-de-la-fuerza» &&
  modeloFielAlCorpus modelo_ley_para_el_fortalecimiento_de_las_fuerzas_armadas_y_policia_nacional LeyesEc.Corpus.«ley-para-el-fortalecimiento-de-las-fuerzas-armadas-y-policia-nacional» &&
  modeloFielAlCorpus modelo_ley_para_la_presentacion_y_control_de_las_declaraciones_patrimoniales_juradas LeyesEc.Corpus.«ley-para-la-presentacion-y-control-de-las-declaraciones-patrimoniales-juradas»

theorem shard05_fiel_al_corpus :
    shard05FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A4.Normas05
