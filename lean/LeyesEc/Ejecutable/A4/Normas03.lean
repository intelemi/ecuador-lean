-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C10
import LeyesEc.Corpus.C11
import LeyesEc.Corpus.C12
import LeyesEc.Corpus.C13
import LeyesEc.Corpus.C14
import LeyesEc.Corpus.C15

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A4.Normas03

open LeyesEc.Ejecutable

def modelo_ley_de_arbitraje_y_mediacion : ModeloNorma :=
  { slug := "ley-de-arbitraje-y-mediacion"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 67
    totalUnidadesVigentes := 67
    articulosEjecutables := ["art-3", "art-4", "art-5", "art-7", "art-8", "art-10", "art-11", "art-12", "art-13", "art-16", "art-17", "art-21", "art-22", "art-25", "art-26", "art-30", "art-31", "art-32", "art-33", "art-35", "art-39", "art-40", "art-45", "art-46", "art-48", "art-50", "art-53", "art-54", "art-56", "art-61"]
    articulosL4 := ["art-1", "art-2", "art-6", "art-9", "art-14", "art-15", "art-18", "art-19", "art-20", "art-23", "art-24", "art-27", "art-28", "art-29", "art-34", "art-36", "art-37", "art-38", "art-41", "art-42", "art-43", "art-44", "art-47", "art-49", "art-51", "art-52", "art-55", "art-57", "art-58", "art-59", "art-60", "art-62", "art-63", "art-64"]
    articulosEstructurales := ["disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-arbitraje-y-mediacion:art-3:001", "art-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-4:001", "art-4", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-7:001", "art-7", .plazo, "general", .diasHabiles, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-8:001", "art-8", .plazo, "general", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-10:001", "art-10", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-11:001", "art-11", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-11:002", "art-11", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-11:003", "art-11", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-12:001", "art-12", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-13:001", "art-13", .plazo, "general", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-13:002", "art-13", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-16:001", "art-16", .plazo, "juez", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-17:001", "art-17", .plazo, "general", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-21:001", "art-21", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-22:001", "art-22", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-25:001", "art-25", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 150, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-26:001", "art-26", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-30:001", "art-30", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-30:002", "art-30", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-31:001", "art-31", .plazo, "juez", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-31:002", "art-31", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-31:003", "art-31", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-31:004", "art-31", .plazo, "juez", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-31:005", "art-31", .plazo, "general", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-32:001", "art-32", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-33:001", "art-33", .sancion, "general", .otra, (some ⟨.ge, 10, 1⟩), (some ⟨.le, 100, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-35:001", "art-35", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-39:001", "art-39", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-40:001", "art-40", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-45:001", "art-45", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-46:001", "art-46", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-46:002", "art-46", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-48:001", "art-48", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-50:001", "art-50", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-53:001", "art-53", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-54:001", "art-54", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-56:001", "art-56", .prohibicion, "juez", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-arbitraje-y-mediacion:art-61:001", "art-61", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_armas_municiones_explosivos_y_materiales_relacionados : ModeloNorma :=
  { slug := "ley-de-armas-municiones-explosivos-y-materiales-relacionados"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 109
    totalUnidadesVigentes := 109
    articulosEjecutables := ["art-5", "art-22", "art-23", "art-25", "art-28", "art-30", "art-31", "art-32", "art-33", "art-39", "art-41", "art-42", "art-44", "art-45", "art-46", "art-47", "art-49", "art-51", "art-53", "art-57", "art-58", "art-60", "art-63", "art-64", "art-65", "art-69", "art-76", "art-77", "art-83", "art-84", "art-85", "disposicion-general-segunda", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-octava", "disposicion-transitoria-segunda", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-24", "art-26", "art-27", "art-29", "art-34", "art-35", "art-36", "art-37", "art-38", "art-40", "art-43", "art-48", "art-50", "art-52", "art-54", "art-55", "art-56", "art-59", "art-61", "art-62", "art-66", "art-67", "art-68", "art-70", "art-71", "art-72", "art-73", "art-74", "art-75", "art-78", "art-79", "art-80", "art-81", "art-82", "art-86", "art-87", "disposicion-general-primera", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-novena", "disposicion-general-decima"]
    articulosEstructurales := ["art-13", "disposicion-transitoria-primera", "disposicion-transitoria-tercera", "disposicion-transitoria-sexta", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-22:001", "art-22", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-23:001", "art-23", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-25:001", "art-25", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-28:001", "art-28", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-30:001", "art-30", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-31:001", "art-31", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-32:001", "art-32", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-33:001", "art-33", .prohibicion, "militar_policial", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-39:001", "art-39", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-41:001", "art-41", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-42:001", "art-42", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-44:001", "art-44", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-45:001", "art-45", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-46:001", "art-46", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-47:001", "art-47", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-49:001", "art-49", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-51:001", "art-51", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-53:001", "art-53", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-57:001", "art-57", .umbral, "general", .anios, (some ⟨.ge, 25, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-58:001", "art-58", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-60:001", "art-60", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-63:001", "art-63", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-63:002", "art-63", .plazo, "militar_policial", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-64:001", "art-64", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-65:001", "art-65", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-69:001", "art-69", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-76:001", "art-76", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-77:001", "art-77", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-83:001", "art-83", .sancion, "general", .sbu, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-83:002", "art-83", .plazo, "general", .meses, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-84:001", "art-84", .sancion, "general", .sbu, (some ⟨.eq, 75, 1⟩), (some ⟨.eq, 75, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-84:002", "art-84", .plazo, "general", .meses, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-85:001", "art-85", .sancion, "general", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:art-85:002", "art-85", .plazo, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:disposicion-general-segunda:001", "disposicion-general-segunda", .prohibicion, "militar_policial", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:disposicion-general-sexta:001", "disposicion-general-sexta", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:disposicion-general-septima:001", "disposicion-general-septima", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:disposicion-general-octava:001", "disposicion-general-octava", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "militar_policial", .anios, none, (some ⟨.le, 2, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-armas-municiones-explosivos-y-materiales-relacionados:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_defensa_contra_incendios : ModeloNorma :=
  { slug := "ley-de-defensa-contra-incendios"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 59
    totalUnidadesVigentes := 41
    articulosEjecutables := ["art-25", "art-26", "art-32", "art-33", "art-34", "art-36", "disposicion-transitoria-segunda"]
    articulosL4 := ["art-3", "art-4", "art-5", "art-6", "art-12", "art-20", "art-21", "art-23", "art-24", "art-27", "art-28", "art-29", "art-31", "art-35", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-53", "art-54"]
    articulosEstructurales := ["art-55", "disposicion-transitoria-primera", "disposicion-transitoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-defensa-contra-incendios:art-25:001", "art-25", .sancion, "general", .otra, (some ⟨.ge, 1, 1⟩), (some ⟨.le, 2, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-defensa-contra-incendios:art-25:002", "art-25", .sancion, "general", .dias, (some ⟨.ge, 6, 1⟩), (some ⟨.le, 15, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-defensa-contra-incendios:art-26:001", "art-26", .sancion, "general", .otra, (some ⟨.ge, 2, 1⟩), (some ⟨.le, 3, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-defensa-contra-incendios:art-26:002", "art-26", .sancion, "general", .dias, (some ⟨.ge, 16, 1⟩), (some ⟨.le, 30, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-defensa-contra-incendios:art-32:001", "art-32", .umbral, "trabajador", .sbu, (some ⟨.eq, 1, 2⟩), (some ⟨.eq, 1, 2⟩), false, false, "exacto"⟩,
      ⟨"ley-de-defensa-contra-incendios:art-32:002", "art-32", .umbral, "trabajador", .sbu, (some ⟨.eq, 3, 2⟩), (some ⟨.eq, 3, 2⟩), false, false, "exacto"⟩,
      ⟨"ley-de-defensa-contra-incendios:art-32:003", "art-32", .umbral, "trabajador", .sbu, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-defensa-contra-incendios:art-32:004", "art-32", .umbral, "trabajador", .sbu, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-defensa-contra-incendios:art-32:005", "art-32", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-defensa-contra-incendios:art-32:006", "art-32", .tasa, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-defensa-contra-incendios:art-32:007", "art-32", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-defensa-contra-incendios:art-32:008", "art-32", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-defensa-contra-incendios:art-32:009", "art-32", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-defensa-contra-incendios:art-33:001", "art-33", .tasa, "general", .porMil, (some ⟨.eq, 3, 2⟩), (some ⟨.eq, 3, 2⟩), false, false, "exacto"⟩,
      ⟨"ley-de-defensa-contra-incendios:art-34:001", "art-34", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-defensa-contra-incendios:art-36:001", "art-36", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-defensa-contra-incendios:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_gracia : ModeloNorma :=
  { slug := "ley-de-gracia"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 8
    totalUnidadesVigentes := 8
    articulosEjecutables := ["art-2", "art-7"]
    articulosL4 := ["art-1", "art-3", "art-4", "art-5", "art-6"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-gracia:art-2:001", "art-2", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-gracia:art-7:001", "art-7", .plazo, "general", .anios, none, (some ⟨.lt, 1, 1⟩), false, false, "no cumplido"⟩
    ]
  }

def modelo_ley_de_la_comision_de_control_civico_de_la_corrupcion : ModeloNorma :=
  { slug := "ley-de-la-comision-de-control-civico-de-la-corrupcion"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 26
    totalUnidadesVigentes := 26
    articulosEjecutables := ["art-3", "art-4", "art-5", "art-7", "art-10", "art-13", "art-15", "art-17", "art-18", "art-19", "art-20", "art-21", "disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-6", "art-8", "art-9", "art-11", "art-12", "art-16", "art-22", "art-23"]
    articulosEstructurales := ["art-14", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-la-comision-de-control-civico-de-la-corrupcion:art-3:001", "art-3", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-la-comision-de-control-civico-de-la-corrupcion:art-4:001", "art-4", .plazo, "juez", .dias, (some ⟨.ge, 30, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-de-la-comision-de-control-civico-de-la-corrupcion:art-5:001", "art-5", .umbral, "persona_natural", .anios, (some ⟨.gt, 30, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-de-la-comision-de-control-civico-de-la-corrupcion:art-7:001", "art-7", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-la-comision-de-control-civico-de-la-corrupcion:art-7:002", "art-7", .plazo, "general", .dias, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-la-comision-de-control-civico-de-la-corrupcion:art-10:001", "art-10", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-la-comision-de-control-civico-de-la-corrupcion:art-13:001", "art-13", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-la-comision-de-control-civico-de-la-corrupcion:art-15:001", "art-15", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, true, "al menos"⟩,
      ⟨"ley-de-la-comision-de-control-civico-de-la-corrupcion:art-17:001", "art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-la-comision-de-control-civico-de-la-corrupcion:art-18:001", "art-18", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-la-comision-de-control-civico-de-la-corrupcion:art-19:001", "art-19", .plazo, "general", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-la-comision-de-control-civico-de-la-corrupcion:art-20:001", "art-20", .plazo, "general", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-la-comision-de-control-civico-de-la-corrupcion:art-20:002", "art-20", .plazo, "general", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-la-comision-de-control-civico-de-la-corrupcion:art-21:001", "art-21", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-la-comision-de-control-civico-de-la-corrupcion:art-21:002", "art-21", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-la-comision-de-control-civico-de-la-corrupcion:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "juez", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelo_ley_de_proteccion_e_inmunidad_de_la_comision_de_la_verdad : ModeloNorma :=
  { slug := "ley-de-proteccion-e-inmunidad-de-la-comision-de-la-verdad"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 8
    totalUnidadesVigentes := 8
    articulosEjecutables := ["art-6"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-7"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-proteccion-e-inmunidad-de-la-comision-de-la-verdad:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_de_reduccion_de_penas_a_favor_de_los_encarcelados_por_motivo : ModeloNorma :=
  { slug := "ley-de-reduccion-de-penas-a-favor-de-los-encarcelados-por-motivo"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 4
    totalUnidadesVigentes := 4
    articulosEjecutables := ["art-1", "art-2", "art-3"]
    articulosL4 := ["art-4"]
    articulosEstructurales := []
    reglas := [
      ⟨"ley-de-reduccion-de-penas-a-favor-de-los-encarcelados-por-motivo:art-1:001", "art-1", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-reduccion-de-penas-a-favor-de-los-encarcelados-por-motivo:art-2:001", "art-2", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-reduccion-de-penas-a-favor-de-los-encarcelados-por-motivo:art-2:002", "art-2", .umbral, "general", .anios, (some ⟨.gt, 65, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-de-reduccion-de-penas-a-favor-de-los-encarcelados-por-motivo:art-3:001", "art-3", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "hasta"⟩
    ]
  }

def modelo_ley_de_seguridad_publica_y_del_estado : ModeloNorma :=
  { slug := "ley-de-seguridad-publica-y-del-estado"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 66
    totalUnidadesVigentes := 63
    articulosEjecutables := ["art-6", "art-10", "art-13", "art-15", "art-17", "art-19", "art-20", "art-21", "art-26", "art-27-innum-4", "art-27-innum-5", "art-30", "art-31", "art-35", "art-37", "art-39", "art-40", "disposicion-general-primera", "disposicion-transitoria-primera", "disposicion-transitoria-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-5", "art-7", "art-8", "art-9", "art-10-1", "art-10-2", "art-10-3", "art-10-4", "art-10-5", "art-12", "art-14", "art-16", "art-18", "art-22", "art-23", "art-25", "art-27", "art-27-innum-1", "art-27-innum-2", "art-27-innum-3", "art-28", "art-32", "art-33", "art-34", "art-36", "art-38", "art-41", "art-42", "art-43", "art-43-1", "art-44", "art-45", "art-46", "disposicion-general-segunda", "disposicion-general-tercera"]
    articulosEstructurales := ["art-4", "art-29", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-seguridad-publica-y-del-estado:art-6:001", "art-6", .plazo, "administracion", .meses, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-10:001", "art-10", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-13:001", "art-13", .prohibicion, "militar_policial", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-15:001", "art-15", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-17:001", "art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-19:001", "art-19", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-19:002", "art-19", .plazo, "general", .anios, (some ⟨.ge, 15, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-19:003", "art-19", .plazo, "general", .anios, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-20:001", "art-20", .plazo, "general", .anios, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-20:002", "art-20", .plazo, "juez", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-20:003", "art-20", .plazo, "juez", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-20:004", "art-20", .plazo, "juez", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-20:005", "art-20", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-21:001", "art-21", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-26:001", "art-26", .plazo, "general", .anios, none, (some ⟨.le, 15, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-27-innum-4:001", "art-27-innum-4", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-27-innum-5:001", "art-27-innum-5", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-30:001", "art-30", .plazo, "administracion", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-30:002", "art-30", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-31:001", "art-31", .plazo, "general", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-31:002", "art-31", .plazo, "administracion", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-35:001", "art-35", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-37:001", "art-37", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-39:001", "art-39", .umbral, "general", .otra, (some ⟨.eq, 40, 1⟩), (some ⟨.eq, 40, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-40:001", "art-40", .plazo, "persona_juridica", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:art-40:002", "art-40", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:disposicion-general-primera:001", "disposicion-general-primera", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-publica-y-del-estado:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, none, (some ⟨.le, 360, 1⟩), false, false, "dentro de"⟩
    ]
  }

def modelo_ley_de_servicio_militar_obligatorio_en_las_fuerzas_armadas_nacion : ModeloNorma :=
  { slug := "ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 109
    totalUnidadesVigentes := 107
    articulosEjecutables := ["art-5", "art-15", "art-19", "art-20", "art-21", "art-24", "art-32", "art-45", "art-46", "art-49", "art-53", "art-58", "art-64", "art-65", "art-66", "art-67", "art-71", "art-72", "art-73", "art-81", "art-89", "art-96", "art-97", "art-99", "art-101", "art-102", "art-105", "art-106", "art-107"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-16", "art-17", "art-18", "art-22", "art-23", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-47", "art-48", "art-50", "art-51", "art-52", "art-54", "art-55", "art-56", "art-57", "art-59", "art-60", "art-61", "art-62", "art-63", "art-68", "art-69", "art-70", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-90", "art-91", "art-92", "art-93", "art-94", "art-95", "art-98", "art-100", "art-103", "art-104"]
    articulosEstructurales := ["art-109"]
    reglas := [
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-5:001", "art-5", .plazo, "general", .anios, (some ⟨.eq, 18, 1⟩), (some ⟨.eq, 18, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-5:002", "art-5", .umbral, "general", .anios, (some ⟨.ge, 55, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-5:003", "art-5", .plazo, "militar_policial", .anios, (some ⟨.ge, 18, 1⟩), (some ⟨.le, 55, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-15:001", "art-15", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-19:001", "art-19", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-20:001", "art-20", .plazo, "militar_policial", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-21:001", "art-21", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-24:001", "art-24", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-32:001", "art-32", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-45:001", "art-45", .plazo, "general", .meses, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-46:001", "art-46", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-49:001", "art-49", .plazo, "militar_policial", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-49:002", "art-49", .plazo, "militar_policial", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-53:001", "art-53", .plazo, "militar_policial", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-58:001", "art-58", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-64:001", "art-64", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-65:001", "art-65", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-66:001", "art-66", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-67:001", "art-67", .umbral, "general", .anios, (some ⟨.ge, 55, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-71:001", "art-71", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-71:002", "art-71", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-72:001", "art-72", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-73:001", "art-73", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-81:001", "art-81", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-81:002", "art-81", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-81:003", "art-81", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-89:001", "art-89", .sancion, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-89:002", "art-89", .sancion, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-89:003", "art-89", .sancion, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-89:004", "art-89", .sancion, "trabajador", .otra, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-89:005", "art-89", .sancion, "general", .otra, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-89:006", "art-89", .sancion, "militar_policial", .otra, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-96:001", "art-96", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-97:001", "art-97", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-97:002", "art-97", .umbral, "militar_policial", .otra, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-97:003", "art-97", .umbral, "general", .otra, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-97:004", "art-97", .umbral, "militar_policial", .otra, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-99:001", "art-99", .umbral, "militar_policial", .anios, (some ⟨.eq, 55, 1⟩), (some ⟨.eq, 55, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-101:001", "art-101", .umbral, "general", .anios, (some ⟨.ge, 18, 1⟩), (some ⟨.le, 55, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-102:001", "art-102", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-105:001", "art-105", .plazo, "militar_policial", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-106:001", "art-106", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion:art-107:001", "art-107", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_de_situacion_militar_y_ascenso : ModeloNorma :=
  { slug := "ley-de-situacion-militar-y-ascenso"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 109
    totalUnidadesVigentes := 109
    articulosEjecutables := ["art-21", "art-22", "art-23", "art-24", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-45", "art-46", "art-62", "art-66", "art-67", "art-70", "art-76", "art-77", "art-81", "art-86", "art-89", "art-90", "art-91", "art-92", "art-93", "art-100", "art-104", "art-105"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-25", "art-26", "art-27", "art-28", "art-29", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61", "art-63", "art-64", "art-65", "art-68", "art-69", "art-71", "art-72", "art-73", "art-74", "art-75", "art-78", "art-79", "art-80", "art-82", "art-83", "art-84", "art-87", "art-88", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-101", "art-102", "art-103", "art-106", "art-107", "art-108"]
    articulosEstructurales := ["art-85", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-situacion-militar-y-ascenso:art-21:001", "art-21", .prohibicion, "militar_policial", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-22:001", "art-22", .plazo, "militar_policial", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-23:001", "art-23", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-24:001", "art-24", .plazo, "militar_policial", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-30:001", "art-30", .plazo, "militar_policial", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "no exceder"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-31:001", "art-31", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-32:001", "art-32", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-33:001", "art-33", .plazo, "militar_policial", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-34:001", "art-34", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-34:002", "art-34", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-35:001", "art-35", .plazo, "militar_policial", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-36:001", "art-36", .plazo, "general", .diasHabiles, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-37:001", "art-37", .plazo, "administracion", .anios, (some ⟨.gt, 1, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-45:001", "art-45", .prohibicion, "militar_policial", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-46:001", "art-46", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-62:001", "art-62", .plazo, "militar_policial", .anios, (some ⟨.gt, 7, 1⟩), none, false, true, "más de"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-66:001", "art-66", .plazo, "militar_policial", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-66:002", "art-66", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-67:001", "art-67", .plazo, "general", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-70:001", "art-70", .plazo, "militar_policial", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-70:002", "art-70", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-76:001", "art-76", .tasa, "general", .puntosBase, none, (some ⟨.le, 5000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-77:001", "art-77", .plazo, "administracion", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-77:002", "art-77", .umbral, "administracion", .anios, none, (some ⟨.lt, 4, 1⟩), false, false, "inferior"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-81:001", "art-81", .tasa, "militar_policial", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-86:001", "art-86", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-89:001", "art-89", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-89:002", "art-89", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-89:003", "art-89", .plazo, "militar_policial", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-90:001", "art-90", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-90:002", "art-90", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-90:003", "art-90", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-91:001", "art-91", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-91:002", "art-91", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-91:003", "art-91", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-91:004", "art-91", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-92:001", "art-92", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-93:001", "art-93", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-100:001", "art-100", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-104:001", "art-104", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-situacion-militar-y-ascenso:art-105:001", "art-105", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_de_situacion_policial_y_ascensos_de_la_policia_civil_nacional : ModeloNorma :=
  { slug := "ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 77
    totalUnidadesVigentes := 77
    articulosEjecutables := ["art-10", "art-11", "art-12", "art-19", "art-20", "art-21", "art-26", "art-27", "art-28", "art-30", "art-31", "art-32", "art-37", "art-44", "art-45", "art-48", "art-54", "art-60", "art-61", "art-62", "art-63", "art-67", "art-68", "art-70", "art-71"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-22", "art-23", "art-24", "art-25", "art-29", "art-33", "art-34", "art-35", "art-36", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-46", "art-47", "art-49", "art-50", "art-51", "art-52", "art-53", "art-55", "art-56", "art-57", "art-58", "art-59", "art-64", "art-65", "art-66", "art-69", "art-72", "art-73", "art-74", "art-75", "art-76"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-10:001", "art-10", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-11:001", "art-11", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-12:001", "art-12", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-19:001", "art-19", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-20:001", "art-20", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-21:001", "art-21", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-26:001", "art-26", .plazo, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-27:001", "art-27", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-28:001", "art-28", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-30:001", "art-30", .plazo, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-30:002", "art-30", .tasa, "general", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-31:001", "art-31", .plazo, "general", .diasHabiles, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-31:002", "art-31", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-32:001", "art-32", .plazo, "general", .meses, (some ⟨.gt, 6, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-37:001", "art-37", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-44:001", "art-44", .plazo, "general", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-44:002", "art-44", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-45:001", "art-45", .plazo, "general", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-48:001", "art-48", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-48:002", "art-48", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-54:001", "art-54", .plazo, "administracion", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-54:002", "art-54", .umbral, "administracion", .anios, (some ⟨.ge, 4, 1⟩), none, false, false, "como mínimo tras"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-60:001", "art-60", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-61:001", "art-61", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-61:002", "art-61", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-61:003", "art-61", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-61:004", "art-61", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-62:001", "art-62", .plazo, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, true, "como mínimo tras"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-63:001", "art-63", .plazo, "general", .anios, (some ⟨.gt, 1, 1⟩), none, false, true, "más de"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-67:001", "art-67", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-68:001", "art-68", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-70:001", "art-70", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-70:002", "art-70", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-70:003", "art-70", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional:art-71:001", "art-71", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_del_sistema_nacional_de_archivos : ModeloNorma :=
  { slug := "ley-del-sistema-nacional-de-archivos"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 32
    totalUnidadesVigentes := 32
    articulosEjecutables := ["art-5", "art-7", "art-8", "art-14", "art-15", "art-17", "art-21", "disposicion-transitoria-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-9", "art-11", "art-13", "art-18", "art-19", "art-20", "art-22", "art-23", "art-24", "art-25", "art-25-1"]
    articulosEstructurales := ["art-6", "art-10", "art-12", "art-16", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-quinta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-del-sistema-nacional-de-archivos:art-5:001", "art-5", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-sistema-nacional-de-archivos:art-7:001", "art-7", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-del-sistema-nacional-de-archivos:art-8:001", "art-8", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-sistema-nacional-de-archivos:art-14:001", "art-14", .plazo, "general", .anios, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-sistema-nacional-de-archivos:art-15:001", "art-15", .plazo, "general", .anios, (some ⟨.gt, 15, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-del-sistema-nacional-de-archivos:art-17:001", "art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-sistema-nacional-de-archivos:art-21:001", "art-21", .plazo, "administracion", .anios, (some ⟨.ge, 2, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-del-sistema-nacional-de-archivos:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_del_sistema_nacional_de_registro_de_datos_publicos : ModeloNorma :=
  { slug := "ley-del-sistema-nacional-de-registro-de-datos-publicos"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 57
    totalUnidadesVigentes := 56
    articulosEjecutables := ["art-6", "art-19", "art-20", "art-24", "art-25", "art-31", "art-32", "disposicion-transitoria-tercera", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decimo-primera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-21", "art-22", "art-23", "art-26", "art-27", "art-28", "art-29", "art-30", "art-33", "art-34", "art-35", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-cuarta", "disposicion-transitoria-decimo-segunda", "disposicion-derogatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-derogatoria-quinta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-del-sistema-nacional-de-registro-de-datos-publicos:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-sistema-nacional-de-registro-de-datos-publicos:art-19:001", "art-19", .plazo, "persona_natural", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-del-sistema-nacional-de-registro-de-datos-publicos:art-19:002", "art-19", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-sistema-nacional-de-registro-de-datos-publicos:art-20:001", "art-20", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-sistema-nacional-de-registro-de-datos-publicos:art-24:001", "art-24", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-sistema-nacional-de-registro-de-datos-publicos:art-25:001", "art-25", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-sistema-nacional-de-registro-de-datos-publicos:art-31:001", "art-31", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-sistema-nacional-de-registro-de-datos-publicos:art-32:001", "art-32", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-del-sistema-nacional-de-registro-de-datos-publicos:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 365, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-del-sistema-nacional-de-registro-de-datos-publicos:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-sistema-nacional-de-registro-de-datos-publicos:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-del-sistema-nacional-de-registro-de-datos-publicos:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "administracion", .anios, none, (some ⟨.le, 3, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-del-sistema-nacional-de-registro-de-datos-publicos:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-sistema-nacional-de-registro-de-datos-publicos:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-del-sistema-nacional-de-registro-de-datos-publicos:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "administracion", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-sistema-nacional-de-registro-de-datos-publicos:disposicion-transitoria-decimo-primera:001", "disposicion-transitoria-decimo-primera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "como máximo"⟩
    ]
  }

def modelo_ley_notarial : ModeloNorma :=
  { slug := "ley-notarial"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 70
    totalUnidadesVigentes := 59
    articulosEjecutables := ["art-18-1", "art-19-innum-2", "art-20", "art-22", "art-23", "art-28", "art-29", "art-30", "art-39", "art-43-innum-1", "art-48", "disposicion-general-segunda", "disposicion-transitoria-unica", "disposicion-general-primera-2", "disposicion-transitoria-primera-2", "disposicion-transitoria-segunda-2"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-8-innum-1", "art-18-2", "art-19-innum-1", "art-21", "art-24", "art-25", "art-26", "art-27", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-40", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-49", "art-49-innum-1", "art-49-innum-2", "art-49-innum-3", "disposiciones-de-la-ley-reformatoria-a-l--art-18", "disposicion-general-primera", "disposicion-general-tercera", "disposicion-general-segunda-2"]
    articulosEstructurales := ["art-41", "disposicion-final-unica", "disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    reglas := [
      ⟨"ley-notarial:art-18-1:001", "art-18-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-notarial:art-19-innum-2:001", "art-19-innum-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-notarial:art-20:001", "art-20", .umbral, "general", .sbu, (some ⟨.gt, 10000, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-notarial:art-22:001", "art-22", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-notarial:art-23:001", "art-23", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-notarial:art-28:001", "art-28", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-notarial:art-29:001", "art-29", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-notarial:art-30:001", "art-30", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-notarial:art-39:001", "art-39", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-notarial:art-43-innum-1:001", "art-43-innum-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-notarial:art-48:001", "art-48", .sancion, "general", .otra, none, (some ⟨.le, 1000, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-notarial:disposicion-general-segunda:001", "disposicion-general-segunda", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-notarial:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-notarial:disposicion-general-primera-2:001", "disposicion-general-primera-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-notarial:disposicion-transitoria-primera-2:001", "disposicion-transitoria-primera-2", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-notarial:disposicion-transitoria-segunda-2:001", "disposicion-transitoria-segunda-2", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_contra_la_trata_de_personas_y_el_trafico_ilicito_de_migrantes : ModeloNorma :=
  { slug := "ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 64
    totalUnidadesVigentes := 53
    articulosEjecutables := ["art-4", "art-5", "art-13", "art-14-1", "art-20", "art-22", "art-23", "art-25", "art-28", "art-29", "art-31", "art-33", "art-38", "art-40", "art-42", "art-43", "disposicion-general-segunda", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-6", "art-9", "art-10", "art-11", "art-12", "art-14", "art-14-2", "art-14-3", "art-14-4", "art-18", "art-19", "art-21", "art-26", "art-27", "art-31-1", "art-32", "art-39", "art-44", "art-45", "disposicion-general-primera", "disposicion-general-tercera"]
    articulosEstructurales := ["art-5-1", "art-7", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes:art-4:001", "art-4", .plazo, "general", .anios, none, (some ⟨.lt, 18, 1⟩), false, false, "menos de"⟩,
      ⟨"ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes:art-5:001", "art-5", .plazo, "general", .horas, (some ⟨.eq, 48, 1⟩), (some ⟨.eq, 48, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes:art-13:001", "art-13", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes:art-14-1:001", "art-14-1", .plazo, "general", .meses, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes:art-20:001", "art-20", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes:art-22:001", "art-22", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes:art-23:001", "art-23", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes:art-25:001", "art-25", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes:art-28:001", "art-28", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes:art-29:001", "art-29", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes:art-31:001", "art-31", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes:art-33:001", "art-33", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes:art-38:001", "art-38", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes:art-40:001", "art-40", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes:art-42:001", "art-42", .umbral, "general", .anios, (some ⟨.gt, 18, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes:art-43:001", "art-43", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes:disposicion-general-segunda:001", "disposicion-general-segunda", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .meses, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_organica_de_actuacion_en_casos_de_personas_desaparecidas_y_ex : ModeloNorma :=
  { slug := "ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 81
    totalUnidadesVigentes := 81
    articulosEjecutables := ["art-3", "art-7", "art-15", "art-16", "art-17", "art-19", "art-20", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-33", "art-37", "art-42", "art-46", "art-47", "art-50", "art-52", "art-53", "art-54", "art-56", "art-57", "art-58", "art-59", "art-61", "art-62", "art-63", "art-65", "art-67", "disposicion-general-cuarta", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"]
    articulosL4 := ["art-1", "art-2", "art-5", "art-6", "art-8", "art-9", "art-10", "art-11", "art-13", "art-14", "art-18", "art-21", "art-30", "art-31", "art-32", "art-34", "art-35", "art-36", "art-38", "art-39", "art-40", "art-41", "art-43", "art-45", "art-48", "art-49", "art-51", "art-55", "art-60", "art-64", "art-66", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"]
    articulosEstructurales := ["art-4", "art-12", "art-44", "disposicion-transitoria-septima", "disposicion-reformatoria-primera", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-3:001", "art-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-7:001", "art-7", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-15:001", "art-15", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-16:001", "art-16", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-17:001", "art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-19:001", "art-19", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-20:001", "art-20", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-22:001", "art-22", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-23:001", "art-23", .plazo, "juez", .horas, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-24:001", "art-24", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-25:001", "art-25", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-26:001", "art-26", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-27:001", "art-27", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-28:001", "art-28", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-29:001", "art-29", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-33:001", "art-33", .obligacion, "beneficiario", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-37:001", "art-37", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-42:001", "art-42", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-46:001", "art-46", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-47:001", "art-47", .plazo, "general", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-50:001", "art-50", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-52:001", "art-52", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-53:001", "art-53", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-54:001", "art-54", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-56:001", "art-56", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-57:001", "art-57", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-58:001", "art-58", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-59:001", "art-59", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-61:001", "art-61", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-62:001", "art-62", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-63:001", "art-63", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-65:001", "art-65", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:art-67:001", "art-67", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:disposicion-general-cuarta:001", "disposicion-general-cuarta", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_organica_de_cooperacion_entre_el_estado_ecuatoriano_y_la_corte_penal_internacional : ModeloNorma :=
  { slug := "ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 39
    totalUnidadesVigentes := 39
    articulosEjecutables := ["art-5", "art-9", "art-10", "art-11", "art-13", "art-14", "art-15", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-26", "art-27", "art-29", "art-35", "disposicion-transitoria-unica"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-6", "art-7", "art-8", "art-12", "art-16", "art-25", "art-28", "art-30", "art-31", "art-32", "art-33", "art-34", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["art-4", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-5:001", "art-5", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-9:001", "art-9", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-10:001", "art-10", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-11:001", "art-11", .plazo, "juez", .horas, (some ⟨.eq, 72, 1⟩), (some ⟨.eq, 72, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-11:002", "art-11", .plazo, "juez", .horas, (some ⟨.eq, 48, 1⟩), (some ⟨.eq, 48, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-11:003", "art-11", .plazo, "juez", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-11:004", "art-11", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-11:005", "art-11", .plazo, "juez", .horas, none, (some ⟨.le, 72, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-11:006", "art-11", .plazo, "juez", .horas, none, (some ⟨.le, 72, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-11:007", "art-11", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-13:001", "art-13", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-14:001", "art-14", .plazo, "juez", .horas, (some ⟨.eq, 72, 1⟩), (some ⟨.eq, 72, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-14:002", "art-14", .plazo, "juez", .horas, (some ⟨.eq, 48, 1⟩), (some ⟨.eq, 48, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-14:003", "art-14", .plazo, "juez", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-14:004", "art-14", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-15:001", "art-15", .plazo, "juez", .horas, (some ⟨.eq, 72, 1⟩), (some ⟨.eq, 72, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-15:002", "art-15", .plazo, "juez", .horas, none, (some ⟨.le, 72, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-17:001", "art-17", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-18:001", "art-18", .plazo, "juez", .horas, none, (some ⟨.le, 72, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-18:002", "art-18", .plazo, "juez", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-18:003", "art-18", .plazo, "juez", .horas, none, (some ⟨.le, 96, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-19:001", "art-19", .plazo, "juez", .horas, none, (some ⟨.le, 72, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-20:001", "art-20", .plazo, "juez", .horas, none, (some ⟨.le, 96, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-20:002", "art-20", .plazo, "general", .horas, none, (some ⟨.le, 96, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-21:001", "art-21", .plazo, "juez", .horas, none, (some ⟨.le, 72, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-21:002", "art-21", .plazo, "juez", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-22:001", "art-22", .plazo, "juez", .horas, none, (some ⟨.le, 72, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-22:002", "art-22", .plazo, "juez", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-23:001", "art-23", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-24:001", "art-24", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-26:001", "art-26", .plazo, "juez", .horas, none, (some ⟨.le, 72, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-27:001", "art-27", .plazo, "juez", .horas, none, (some ⟨.le, 72, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-27:002", "art-27", .plazo, "juez", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-29:001", "art-29", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-35:001", "art-35", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_extincion_de_dominio : ModeloNorma :=
  { slug := "ley-organica-de-extincion-de-dominio"
    area := .a4ProcesalPenalAdministrativo
    totalUnidadesCorpus := 111
    totalUnidadesVigentes := 110
    articulosEjecutables := ["art-4", "art-5-1", "art-22-1", "art-23", "art-24", "art-29", "art-29-1", "art-30", "art-31", "art-32", "art-33", "art-35", "art-39", "art-41-2", "art-42", "art-44", "art-46", "art-47", "art-48", "art-51", "art-55", "art-56", "art-57", "art-70", "art-72", "art-73", "art-75", "disposicion-general-segunda", "disposicion-general-quinta", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4-1", "art-5", "art-6", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-19", "art-20", "art-21", "art-22", "art-25", "art-26", "art-27", "art-28", "art-34", "art-36", "art-37", "art-38", "art-40", "art-41", "art-41-1", "art-43", "art-45", "art-46-1", "art-49", "art-50", "art-52", "art-53", "art-54", "art-56-1", "art-56-2", "art-56-3", "art-56-4", "art-58", "art-59", "art-60", "art-61", "art-62", "art-65", "art-66", "art-67", "art-68", "art-69", "art-71", "art-74", "art-76", "art-77", "disposicion-general-primera", "disposicion-general-tercera", "disposicion-general-cuarta"]
    articulosEstructurales := ["art-3-1", "art-17", "art-18", "art-63", "art-64", "disposicion-transitoria-primera", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-undecima", "disposicion-transitoria-duodecima", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-extincion-de-dominio:art-4:001", "art-4", .plazo, "general", .anios, (some ⟨.ge, 80, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-5-1:001", "art-5-1", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-22-1:001", "art-22-1", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-23:001", "art-23", .plazo, "juez", .diasHabiles, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-24:001", "art-24", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 7, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-29:001", "art-29", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-29:002", "art-29", .plazo, "juez", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-29:003", "art-29", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-29:004", "art-29", .plazo, "general", .meses, none, (some ⟨.le, 24, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-29-1:001", "art-29-1", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-29-1:002", "art-29-1", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-30:001", "art-30", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-31:001", "art-31", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-32:001", "art-32", .plazo, "juez", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-33:001", "art-33", .plazo, "juez", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-35:001", "art-35", .plazo, "juez", .dias, none, (some ⟨.le, 2, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-39:001", "art-39", .plazo, "juez", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-41-2:001", "art-41-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-42:001", "art-42", .plazo, "juez", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-42:002", "art-42", .plazo, "juez", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-44:001", "art-44", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-46:001", "art-46", .plazo, "general", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-46:002", "art-46", .tasa, "general", .puntosBase, none, (some ⟨.le, 1000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-47:001", "art-47", .plazo, "juez", .diasHabiles, (some ⟨.ge, 3, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-48:001", "art-48", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-51:001", "art-51", .plazo, "general", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-51:002", "art-51", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-55:001", "art-55", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-56:001", "art-56", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-57:001", "art-57", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-70:001", "art-70", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-72:001", "art-72", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-73:001", "art-73", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:art-75:001", "art-75", .plazo, "administracion", .meses, none, (some ⟨.le, 12, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:disposicion-general-segunda:001", "disposicion-general-segunda", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:disposicion-general-quinta:001", "disposicion-general-quinta", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "juez", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:disposicion-transitoria-cuarta:002", "disposicion-transitoria-cuarta", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "no exceder"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-extincion-de-dominio:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "juez", .diasHabiles, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelosShard03 : List ModeloNorma := [
  modelo_ley_de_arbitraje_y_mediacion,
  modelo_ley_de_armas_municiones_explosivos_y_materiales_relacionados,
  modelo_ley_de_defensa_contra_incendios,
  modelo_ley_de_gracia,
  modelo_ley_de_la_comision_de_control_civico_de_la_corrupcion,
  modelo_ley_de_proteccion_e_inmunidad_de_la_comision_de_la_verdad,
  modelo_ley_de_reduccion_de_penas_a_favor_de_los_encarcelados_por_motivo,
  modelo_ley_de_seguridad_publica_y_del_estado,
  modelo_ley_de_servicio_militar_obligatorio_en_las_fuerzas_armadas_nacion,
  modelo_ley_de_situacion_militar_y_ascenso,
  modelo_ley_de_situacion_policial_y_ascensos_de_la_policia_civil_nacional,
  modelo_ley_del_sistema_nacional_de_archivos,
  modelo_ley_del_sistema_nacional_de_registro_de_datos_publicos,
  modelo_ley_notarial,
  modelo_ley_organica_contra_la_trata_de_personas_y_el_trafico_ilicito_de_migrantes,
  modelo_ley_organica_de_actuacion_en_casos_de_personas_desaparecidas_y_ex,
  modelo_ley_organica_de_cooperacion_entre_el_estado_ecuatoriano_y_la_corte_penal_internacional,
  modelo_ley_organica_de_extincion_de_dominio
]

noncomputable def shard03FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_de_arbitraje_y_mediacion LeyesEc.Corpus.«ley-de-arbitraje-y-mediacion» &&
  modeloFielAlCorpus modelo_ley_de_armas_municiones_explosivos_y_materiales_relacionados LeyesEc.Corpus.«ley-de-armas-municiones-explosivos-y-materiales-relacionados» &&
  modeloFielAlCorpus modelo_ley_de_defensa_contra_incendios LeyesEc.Corpus.«ley-de-defensa-contra-incendios» &&
  modeloFielAlCorpus modelo_ley_de_gracia LeyesEc.Corpus.«ley-de-gracia» &&
  modeloFielAlCorpus modelo_ley_de_la_comision_de_control_civico_de_la_corrupcion LeyesEc.Corpus.«ley-de-la-comision-de-control-civico-de-la-corrupcion» &&
  modeloFielAlCorpus modelo_ley_de_proteccion_e_inmunidad_de_la_comision_de_la_verdad LeyesEc.Corpus.«ley-de-proteccion-e-inmunidad-de-la-comision-de-la-verdad» &&
  modeloFielAlCorpus modelo_ley_de_reduccion_de_penas_a_favor_de_los_encarcelados_por_motivo LeyesEc.Corpus.«ley-de-reduccion-de-penas-a-favor-de-los-encarcelados-por-motivo» &&
  modeloFielAlCorpus modelo_ley_de_seguridad_publica_y_del_estado LeyesEc.Corpus.«ley-de-seguridad-publica-y-del-estado» &&
  modeloFielAlCorpus modelo_ley_de_servicio_militar_obligatorio_en_las_fuerzas_armadas_nacion LeyesEc.Corpus.«ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion» &&
  modeloFielAlCorpus modelo_ley_de_situacion_militar_y_ascenso LeyesEc.Corpus.«ley-de-situacion-militar-y-ascenso» &&
  modeloFielAlCorpus modelo_ley_de_situacion_policial_y_ascensos_de_la_policia_civil_nacional LeyesEc.Corpus.«ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional» &&
  modeloFielAlCorpus modelo_ley_del_sistema_nacional_de_archivos LeyesEc.Corpus.«ley-del-sistema-nacional-de-archivos» &&
  modeloFielAlCorpus modelo_ley_del_sistema_nacional_de_registro_de_datos_publicos LeyesEc.Corpus.«ley-del-sistema-nacional-de-registro-de-datos-publicos» &&
  modeloFielAlCorpus modelo_ley_notarial LeyesEc.Corpus.«ley-notarial» &&
  modeloFielAlCorpus modelo_ley_organica_contra_la_trata_de_personas_y_el_trafico_ilicito_de_migrantes LeyesEc.Corpus.«ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes» &&
  modeloFielAlCorpus modelo_ley_organica_de_actuacion_en_casos_de_personas_desaparecidas_y_ex LeyesEc.Corpus.«ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex» &&
  modeloFielAlCorpus modelo_ley_organica_de_cooperacion_entre_el_estado_ecuatoriano_y_la_corte_penal_internacional LeyesEc.Corpus.«ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional» &&
  modeloFielAlCorpus modelo_ley_organica_de_extincion_de_dominio LeyesEc.Corpus.«ley-organica-de-extincion-de-dominio»

theorem shard03_fiel_al_corpus :
    shard03FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A4.Normas03
