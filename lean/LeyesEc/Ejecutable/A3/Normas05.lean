-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C17
import LeyesEc.Corpus.C18
import LeyesEc.Corpus.C19

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A3.Normas05

open LeyesEc.Ejecutable

def modelo_ley_organica_de_regulacion_y_control_del_poder_de_mercado : ModeloNorma :=
  { slug := "ley-organica-de-regulacion-y-control-del-poder-de-mercado"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 131
    totalUnidadesVigentes := 124
    articulosEjecutables := ["art-3", "art-5", "art-16", "art-17", "art-19", "art-20", "art-21", "art-30", "art-38", "art-39", "art-43", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-53", "art-54", "art-55", "art-56", "art-58", "art-59", "art-61", "art-62", "art-63", "art-67", "art-68", "art-69", "art-70", "art-71", "art-75", "art-79", "art-83", "art-84", "art-85", "art-89", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-7", "art-8", "art-11", "art-12", "art-13", "art-15", "art-18", "art-22", "art-23", "art-24", "art-29", "art-31", "art-33", "art-34", "art-36", "art-40", "art-41", "art-42", "art-52", "art-56-1", "art-57", "art-60", "art-64", "art-64-1", "art-65", "art-72", "art-73", "art-74", "art-76", "art-77", "art-78", "art-80", "art-81", "art-82", "art-86", "art-87", "art-88", "art-90", "art-91", "art-92", "art-93", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-quinta", "disposicion-general-sexta"]
    articulosEstructurales := ["art-6", "art-9", "art-14", "art-32", "art-35", "art-37", "art-44", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-reformatoria-octava", "disposicion-reformatoria-novena", "disposicion-reformatoria-decima", "disposicion-reformatoria-decimo-primera", "disposicion-reformatoria-decimo-segunda", "disposicion-reformatoria-decimo-tercera", "disposicion-reformatoria-decimo-cuarta", "disposicion-reformatoria-decimo-quinta", "disposicion-reformatoria-decimo-sexta", "disposicion-reformatoria-decimo-septima", "disposicion-reformatoria-decimo-octava", "disposicion-reformatoria-decimo-novena", "disposicion-reformatoria-vigesima", "disposicion-reformatoria-vigesimo-primera", "disposicion-reformatoria-vigesimo-segunda", "disposicion-reformatoria-vigesimo-tercera", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-3:001", "art-3", .prohibicion, "persona_juridica", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-16:001", "art-16", .tasa, "general", .puntosBase, (some ⟨.ge, 3000, 1⟩), none, false, false, "igual o mayor"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-16:002", "art-16", .plazo, "administracion", .dias, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-17:001", "art-17", .tasa, "general", .puntosBase, (some ⟨.gt, 5000, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-17:002", "art-17", .tasa, "general", .puntosBase, (some ⟨.gt, 5000, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-17:003", "art-17", .tasa, "administracion", .puntosBase, (some ⟨.gt, 5000, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-19:001", "art-19", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "durante los últimos"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-20:001", "art-20", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-21:001", "art-21", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 60, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-21:002", "art-21", .plazo, "general", .diasHabiles, none, (some ⟨.le, 60, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-30:001", "art-30", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-38:001", "art-38", .plazo, "juez", .horas, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-39:001", "art-39", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-43:001", "art-43", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-43:002", "art-43", .plazo, "persona_natural", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-43:003", "art-43", .plazo, "persona_natural", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-45:001", "art-45", .plazo, "general", .dias, (some ⟨.gt, 180, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-46:001", "art-46", .plazo, "administracion", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-47:001", "art-47", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-48:001", "art-48", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-49:001", "art-49", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-50:001", "art-50", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-51:001", "art-51", .plazo, "juez", .horas, none, (some ⟨.le, 24, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-53:001", "art-53", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-54:001", "art-54", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-55:001", "art-55", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-55:002", "art-55", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-55:003", "art-55", .plazo, "general", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-56:001", "art-56", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-58:001", "art-58", .plazo, "general", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-59:003", "art-59", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-61:001", "art-61", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-62:001", "art-62", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-62:002", "art-62", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-63:001", "art-63", .plazo, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-67:001", "art-67", .plazo, "general", .diasHabiles, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-67:002", "art-67", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-68:001", "art-68", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-69:001", "art-69", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-69:002", "art-69", .tasa, "juez", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-69:003", "art-69", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-70:001", "art-70", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-70:002", "art-70", .plazo, "general", .anios, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-71:001", "art-71", .plazo, "juez", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-75:001", "art-75", .plazo, "general", .horas, (some ⟨.eq, 72, 1⟩), (some ⟨.eq, 72, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-79:001", "art-79", .sancion, "persona_juridica", .puntosBase, none, (some ⟨.le, 800, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-79:002", "art-79", .sancion, "persona_juridica", .puntosBase, none, (some ⟨.le, 1000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-79:003", "art-79", .sancion, "persona_juridica", .puntosBase, none, (some ⟨.le, 1200, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-79:004", "art-79", .sancion, "persona_juridica", .sbu, none, (some ⟨.le, 50000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-79:005", "art-79", .sancion, "general", .sbu, (some ⟨.ge, 5000, 1⟩), (some ⟨.le, 200000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-79:006", "art-79", .sancion, "general", .sbu, (some ⟨.eq, 4000000, 1⟩), (some ⟨.eq, 4000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-79:007", "art-79", .sancion, "general", .sbu, (some ⟨.gt, 4000000, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-79:008", "art-79", .tasa, "general", .puntosBase, (some ⟨.eq, 800, 1⟩), (some ⟨.eq, 800, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-79:009", "art-79", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-79:010", "art-79", .tasa, "general", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-79:011", "art-79", .tasa, "administracion", .puntosBase, (some ⟨.eq, 800, 1⟩), (some ⟨.eq, 800, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-79:012", "art-79", .tasa, "administracion", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-79:013", "art-79", .tasa, "administracion", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-79:014", "art-79", .sancion, "administracion", .sbu, none, (some ⟨.le, 50000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-83:001", "art-83", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-84:001", "art-84", .tasa, "persona_juridica", .puntosBase, (some ⟨.ge, 3000, 1⟩), (some ⟨.le, 5000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-84:002", "art-84", .tasa, "persona_juridica", .puntosBase, (some ⟨.ge, 2000, 1⟩), (some ⟨.le, 3000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-84:003", "art-84", .tasa, "general", .puntosBase, none, (some ⟨.le, 2000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-85:001", "art-85", .sancion, "administracion", .sbu, none, (some ⟨.le, 20000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-89:001", "art-89", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 120, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-89:002", "art-89", .plazo, "general", .diasHabiles, none, (some ⟨.le, 45, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-regulacion-y-control-del-poder-de-mercado:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .diasHabiles, none, (some ⟨.le, 60, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_organica_de_vivienda_de_interes_social : ModeloNorma :=
  { slug := "ley-organica-de-vivienda-de-interes-social"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 84
    totalUnidadesVigentes := 84
    articulosEjecutables := ["art-5", "art-9", "art-16", "art-19", "art-20", "art-21", "art-24", "art-31", "art-32", "art-36", "art-37", "art-45", "art-46", "art-52", "art-57", "art-60", "art-62", "disposicion-general-tercera", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-final-unica"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-6", "art-7", "art-8", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-17", "art-18", "art-22", "art-23", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-33", "art-34", "art-35", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-47", "art-48", "art-49", "art-50", "art-51", "art-53", "art-54", "art-55", "art-56", "art-58", "art-59", "art-61", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-reformatoria-octava", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera", "disposicion-derogatoria-cuarta"]
    reglas := [
      ⟨"ley-organica-de-vivienda-de-interes-social:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:art-9:001", "art-9", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:art-16:001", "art-16", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:art-19:001", "art-19", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:art-20:001", "art-20", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:art-21:001", "art-21", .tasa, "general", .puntosBase, none, (some ⟨.le, 1000, 1⟩), false, true, "no más de"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:art-24:001", "art-24", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:art-31:001", "art-31", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:art-32:001", "art-32", .tasa, "administracion", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:art-36:001", "art-36", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:art-37:001", "art-37", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:art-45:001", "art-45", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:art-46:001", "art-46", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:art-52:001", "art-52", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:art-52:002", "art-52", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:art-52:003", "art-52", .plazo, "general", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:art-52:004", "art-52", .plazo, "general", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:art-52:005", "art-52", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:art-57:001", "art-57", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:art-60:001", "art-60", .sancion, "administracion", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:art-60:002", "art-60", .sancion, "general", .puntosBase, (some ⟨.eq, 9000, 1⟩), (some ⟨.eq, 9000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:art-62:001", "art-62", .plazo, "administracion", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "contribuyente", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-vivienda-de-interes-social:disposicion-final-unica:001", "disposicion-final-unica", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_del_sistema_nacional_de_contratacion_publica : ModeloNorma :=
  { slug := "ley-organica-del-sistema-nacional-de-contratacion-publica"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 139
    totalUnidadesVigentes := 139
    articulosEjecutables := ["art-1", "art-2", "art-7", "art-13", "art-14", "art-15", "art-18", "art-19", "art-20", "art-21", "art-23", "art-26", "art-28", "art-31", "art-32", "art-33", "art-34", "art-35", "art-35-1", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-46", "art-47", "art-48", "art-50", "art-54", "art-55", "art-56", "art-57", "art-59", "art-60", "art-61", "art-62", "art-63", "art-64", "art-69", "art-72", "art-75", "art-80", "art-81", "art-82", "art-84", "art-85", "art-86", "art-87", "art-91", "art-93", "art-97", "art-101", "art-102", "art-103", "art-104", "art-106", "art-107", "art-108", "art-109", "art-110", "art-111", "art-113", "art-114", "art-115", "art-118", "art-120", "art-121", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-octava", "disposicion-general-decima", "disposicion-general-novena-contribucion-mejoras", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"]
    articulosL4 := ["art-3", "art-4", "art-6", "art-8", "art-10", "art-12", "art-16", "art-22", "art-24", "art-25", "art-27", "art-29", "art-30", "art-44", "art-45", "art-49", "art-51", "art-52", "art-53", "art-58", "art-65", "art-66", "art-67", "art-68", "art-70", "art-71", "art-73", "art-74", "art-77", "art-78", "art-79", "art-83", "art-88", "art-89", "art-90", "art-92", "art-94", "art-95", "art-96", "art-98", "art-99", "art-100", "art-105", "art-112", "art-116", "art-117", "art-119", "disposicion-general-primera", "disposicion-general-cuarta", "disposicion-general-septima", "disposicion-general-novena", "disposicion-general-decima-primera", "disposicion-general-decima-segunda"]
    articulosEstructurales := ["art-5", "art-9", "art-11", "art-17", "art-43", "art-76", "disposicion-transitoria-primera"]
    reglas := [
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-1:001", "art-1", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-1:002", "art-1", .tasa, "general", .puntosBase, (some ⟨.gt, 5000, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-1:003", "art-1", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-1:004", "art-1", .tasa, "general", .puntosBase, (some ⟨.gt, 5000, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-1:005", "art-1", .umbral, "juez", .centavosUsd, none, (some ⟨.le, 2000000, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-2:001", "art-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-7:001", "art-7", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-13:001", "art-13", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-14:001", "art-14", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-15:001", "art-15", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-18:001", "art-18", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-19:001", "art-19", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-20:001", "art-20", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-20:002", "art-20", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-21:001", "art-21", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-23:001", "art-23", .plazo, "general", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-23:002", "art-23", .tasa, "general", .puntosBase, (some ⟨.gt, 1500, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-26:001", "art-26", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-28:001", "art-28", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-31:001", "art-31", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-32:001", "art-32", .plazo, "general", .horas, (some ⟨.ge, 24, 1⟩), none, false, true, "antes del acto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-33:001", "art-33", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-34:001", "art-34", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-35:001", "art-35", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-35-1:001", "art-35-1", .tasa, "general", .puntosBase, (some ⟨.ge, 8000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-36:001", "art-36", .umbral, "administracion", .anios, none, (some ⟨.lt, 18, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-37:001", "art-37", .tasa, "general", .puntosBase, (some ⟨.ge, 8000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-38:001", "art-38", .tasa, "administracion", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-38:002", "art-38", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-38:003", "art-38", .tasa, "general", .puntosBase, none, (some ⟨.le, 3000, 1⟩), false, false, "limitado a"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-38:004", "art-38", .tasa, "administracion", .puntosBase, (some ⟨.gt, 5000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-39:001", "art-39", .plazo, "general", .dias, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-40:001", "art-40", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-41:001", "art-41", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-42:001", "art-42", .umbral, "general", .centavosUsd, (some ⟨.gt, 1000000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-46:001", "art-46", .tasa, "general", .puntosBase, (some ⟨.ge, 500, 1⟩), none, false, false, "rótulo mínimo"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-47:001", "art-47", .umbral, "general", .centavosUsd, (some ⟨.gt, 1000000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-48:001", "art-48", .umbral, "general", .centavosUsd, (some ⟨.gt, 1000000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-50:001", "art-50", .umbral, "general", .centavosUsd, none, (some ⟨.le, 1000000, 1⟩), false, false, "igual o menor"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-54:001", "art-54", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-55:001", "art-55", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-56:001", "art-56", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-57:001", "art-57", .plazo, "general", .meses, (some ⟨.eq, 13, 1⟩), (some ⟨.eq, 13, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-59:001", "art-59", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-60:001", "art-60", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-61:001", "art-61", .plazo, "general", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-62:001", "art-62", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-62:002", "art-62", .tasa, "general", .puntosBase, none, (some ⟨.le, 1000, 1⟩), false, false, "limitado a"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-62:003", "art-62", .plazo, "general", .meses, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-63:001", "art-63", .tasa, "juez", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-63:002", "art-63", .plazo, "general", .diasHabiles, (some ⟨.ge, 5, 1⟩), none, false, false, "hasta_antes"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-64:001", "art-64", .tasa, "general", .puntosBase, none, (some ⟨.lt, 1500, 1⟩), false, false, "inferior"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-69:001", "art-69", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-69:002", "art-69", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-69:003", "art-69", .plazo, "juez", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-72:001", "art-72", .plazo, "juez", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-75:001", "art-75", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-80:001", "art-80", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-81:001", "art-81", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-82:001", "art-82", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-84:001", "art-84", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-85:001", "art-85", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-85:002", "art-85", .tasa, "general", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "igual o mayor"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-85:003", "art-85", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-86:001", "art-86", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-87:001", "art-87", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-91:001", "art-91", .tasa, "general", .puntosBase, none, (some ⟨.le, 3000, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-93:001", "art-93", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-97:001", "art-97", .plazo, "general", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-97:002", "art-97", .plazo, "general", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-97:003", "art-97", .plazo, "juez", .dias, none, (some ⟨.lt, 60, 1⟩), false, false, "inferior"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-101:001", "art-101", .tasa, "general", .puntosBase, none, (some ⟨.le, 800, 1⟩), false, false, "limitado a"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-101:002", "art-101", .tasa, "general", .puntosBase, none, (some ⟨.le, 800, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-101:003", "art-101", .tasa, "general", .puntosBase, none, (some ⟨.le, 1500, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-101:004", "art-101", .tasa, "general", .puntosBase, none, (some ⟨.le, 1500, 1⟩), false, false, "limitado a"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-101:005", "art-101", .tasa, "administracion", .puntosBase, none, (some ⟨.le, 3500, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-101:006", "art-101", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-102:001", "art-102", .tasa, "general", .puntosBase, none, (some ⟨.le, 500, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-103:001", "art-103", .tasa, "general", .puntosBase, none, (some ⟨.le, 200, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-104:001", "art-104", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-106:001", "art-106", .plazo, "persona_juridica", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-107:001", "art-107", .plazo, "general", .meses, none, (some ⟨.le, 2, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-108:001", "art-108", .plazo, "general", .dias, (some ⟨.gt, 60, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-108:002", "art-108", .plazo, "general", .diasHabiles, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-109:001", "art-109", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-109:002", "art-109", .plazo, "general", .meses, none, (some ⟨.le, 1, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-109:003", "art-109", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-109:004", "art-109", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-110:001", "art-110", .plazo, "general", .dias, (some ⟨.gt, 60, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-110:002", "art-110", .plazo, "general", .dias, (some ⟨.gt, 60, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-111:001", "art-111", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-113:001", "art-113", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-113:002", "art-113", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-113:003", "art-113", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-113:004", "art-113", .tasa, "general", .puntosBase, (some ⟨.gt, 3500, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-113:005", "art-113", .tasa, "general", .puntosBase, (some ⟨.gt, 3500, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-114:001", "art-114", .plazo, "general", .meses, none, (some ⟨.le, 2, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-114:002", "art-114", .sancion, "administracion", .sbu, (some ⟨.ge, 1000, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-114:003", "art-114", .tasa, "administracion", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-115:001", "art-115", .plazo, "general", .diasHabiles, none, (some ⟨.le, 7, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-115:002", "art-115", .plazo, "general", .diasHabiles, (some ⟨.eq, 7, 1⟩), (some ⟨.eq, 7, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-115:003", "art-115", .plazo, "general", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-115:004", "art-115", .plazo, "general", .diasHabiles, (some ⟨.ge, 3, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-118:001", "art-118", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-120:001", "art-120", .plazo, "general", .dias, (some ⟨.ge, 60, 1⟩), (some ⟨.le, 180, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-120:002", "art-120", .plazo, "general", .dias, (some ⟨.ge, 181, 1⟩), (some ⟨.le, 360, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-120:003", "art-120", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-121:001", "art-121", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:art-121:002", "art-121", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:disposicion-general-segunda:001", "disposicion-general-segunda", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:disposicion-general-tercera:001", "disposicion-general-tercera", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:disposicion-general-quinta:001", "disposicion-general-quinta", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:disposicion-general-sexta:001", "disposicion-general-sexta", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:disposicion-general-octava:001", "disposicion-general-octava", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:disposicion-general-decima:001", "disposicion-general-decima", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:disposicion-general-novena-contribucion-mejoras:001", "disposicion-general-novena-contribucion-mejoras", .plazo, "administracion", .meses, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:disposicion-general-novena-contribucion-mejoras:002", "disposicion-general-novena-contribucion-mejoras", .plazo, "general", .dias, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:disposicion-general-novena-contribucion-mejoras:003", "disposicion-general-novena-contribucion-mejoras", .tasa, "general", .puntosBase, none, (some ⟨.le, 5000, 1⟩), false, false, "limitado a"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:disposicion-general-novena-contribucion-mejoras:004", "disposicion-general-novena-contribucion-mejoras", .plazo, "general", .anios, none, (some ⟨.le, 10, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .diasHabiles, none, (some ⟨.le, 240, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 45, 1⟩), (some ⟨.eq, 45, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .diasHabiles, none, (some ⟨.le, 240, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_organica_para_impulsar_la_economia_de_las_mujeres_emprendedoras_del_ecuador : ModeloNorma :=
  { slug := "ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 42
    totalUnidadesVigentes := 42
    articulosEjecutables := ["art-3", "art-7", "art-11", "art-13", "art-14", "disposicion-general-segunda", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-5", "art-6", "art-8", "art-9", "art-10", "art-12", "disposicion-general-primera", "disposicion-general-tercera", "disposicion-general-sexta", "disposicion-general-septima"]
    articulosEstructurales := ["disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-reformatoria-octava", "disposicion-reformatoria-novena", "disposicion-reformatoria-decima", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador:art-3:001", "art-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador:art-7:001", "art-7", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador:art-11:001", "art-11", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador:art-13:001", "art-13", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador:art-14:001", "art-14", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador:disposicion-general-segunda:001", "disposicion-general-segunda", .umbral, "administracion", .anios, none, (some ⟨.lt, 18, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador:disposicion-general-cuarta:001", "disposicion-general-cuarta", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador:disposicion-general-quinta:001", "disposicion-general-quinta", .umbral, "general", .centavosUsd, none, (some ⟨.lt, 300000, 1⟩), false, true, "menor"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "administracion", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador:disposicion-transitoria-septima:002", "disposicion-transitoria-septima", .umbral, "administracion", .anios, none, (some ⟨.lt, 18, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "juez", .meses, none, (some ⟨.le, 24, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_para_la_defensa_y_desarrollo_de_la_economia_familiar : ModeloNorma :=
  { slug := "ley-organica-para-la-defensa-y-desarrollo-de-la-economia-familiar"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 34
    totalUnidadesVigentes := 34
    articulosEjecutables := ["art-5", "art-11", "art-14", "art-15", "disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-6", "art-7", "art-8", "art-9", "art-10", "art-12", "art-13", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27"]
    articulosEstructurales := ["disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-para-la-defensa-y-desarrollo-de-la-economia-familiar:art-5:001", "art-5", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-para-la-defensa-y-desarrollo-de-la-economia-familiar:art-11:001", "art-11", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-defensa-y-desarrollo-de-la-economia-familiar:art-14:001", "art-14", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-defensa-y-desarrollo-de-la-economia-familiar:art-15:001", "art-15", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-para-la-defensa-y-desarrollo-de-la-economia-familiar:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .diasHabiles, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-para-la-defensa-y-desarrollo-de-la-economia-familiar:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .diasHabiles, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelosShard05 : List ModeloNorma := [
  modelo_ley_organica_de_regulacion_y_control_del_poder_de_mercado,
  modelo_ley_organica_de_vivienda_de_interes_social,
  modelo_ley_organica_del_sistema_nacional_de_contratacion_publica,
  modelo_ley_organica_para_impulsar_la_economia_de_las_mujeres_emprendedoras_del_ecuador,
  modelo_ley_organica_para_la_defensa_y_desarrollo_de_la_economia_familiar
]

noncomputable def shard05FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_organica_de_regulacion_y_control_del_poder_de_mercado LeyesEc.Corpus.«ley-organica-de-regulacion-y-control-del-poder-de-mercado» &&
  modeloFielAlCorpus modelo_ley_organica_de_vivienda_de_interes_social LeyesEc.Corpus.«ley-organica-de-vivienda-de-interes-social» &&
  modeloFielAlCorpus modelo_ley_organica_del_sistema_nacional_de_contratacion_publica LeyesEc.Corpus.«ley-organica-del-sistema-nacional-de-contratacion-publica» &&
  modeloFielAlCorpus modelo_ley_organica_para_impulsar_la_economia_de_las_mujeres_emprendedoras_del_ecuador LeyesEc.Corpus.«ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador» &&
  modeloFielAlCorpus modelo_ley_organica_para_la_defensa_y_desarrollo_de_la_economia_familiar LeyesEc.Corpus.«ley-organica-para-la-defensa-y-desarrollo-de-la-economia-familiar»

theorem shard05_fiel_al_corpus :
    shard05FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A3.Normas05
