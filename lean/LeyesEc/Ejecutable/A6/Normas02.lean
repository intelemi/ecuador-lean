-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C12
import LeyesEc.Corpus.C13
import LeyesEc.Corpus.C14
import LeyesEc.Corpus.C15

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A6.Normas02

open LeyesEc.Ejecutable

def modelo_ley_de_prevencion_proteccion_y_atencion_integral_de_las_personas : ModeloNorma :=
  { slug := "ley-de-prevencion-proteccion-y-atencion-integral-de-las-personas"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 23
    totalUnidadesVigentes := 23
    articulosEjecutables := ["art-1", "art-4", "art-5", "art-6", "art-12", "art-17", "art-18", "art-19", "disposicion-transitoria-unica"]
    articulosL4 := ["art-2", "art-3", "art-7", "art-8", "art-9", "art-10", "art-11", "art-13", "art-14", "art-15", "art-16", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-prevencion-proteccion-y-atencion-integral-de-las-personas:art-1:001", "art-1", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-prevencion-proteccion-y-atencion-integral-de-las-personas:art-4:001", "art-4", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-prevencion-proteccion-y-atencion-integral-de-las-personas:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-prevencion-proteccion-y-atencion-integral-de-las-personas:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-prevencion-proteccion-y-atencion-integral-de-las-personas:art-12:001", "art-12", .obligacion, "empleador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-prevencion-proteccion-y-atencion-integral-de-las-personas:art-17:001", "art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-prevencion-proteccion-y-atencion-integral-de-las-personas:art-18:001", "art-18", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-prevencion-proteccion-y-atencion-integral-de-las-personas:art-19:001", "art-19", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-prevencion-proteccion-y-atencion-integral-de-las-personas:art-19:002", "art-19", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-prevencion-proteccion-y-atencion-integral-de-las-personas:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelo_ley_de_produccion_importacion_comercializacion_y_expendio_de_me : ModeloNorma :=
  { slug := "ley-de-produccion-importacion-comercializacion-y-expendio-de-me"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 32
    totalUnidadesVigentes := 26
    articulosEjecutables := ["art-2", "art-6", "art-12", "art-15", "art-16", "art-17", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27"]
    articulosL4 := ["art-1", "art-3", "art-5", "art-13", "art-14", "art-18", "art-28"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-2:001", "art-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-12:001", "art-12", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-15:001", "art-15", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-16:001", "art-16", .tasa, "general", .puntosBase, (some ⟨.ge, 2000, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-17:001", "art-17", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-19:001", "art-19", .sancion, "general", .meses, (some ⟨.ge, 6, 1⟩), (some ⟨.le, 12, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-19:002", "art-19", .sancion, "general", .centavosUsd, (some ⟨.eq, 1500000, 1⟩), (some ⟨.eq, 1500000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-19:003", "art-19", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-20:001", "art-20", .sancion, "general", .meses, (some ⟨.ge, 6, 1⟩), (some ⟨.le, 12, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-20:002", "art-20", .sancion, "general", .centavosUsd, (some ⟨.eq, 1500000, 1⟩), (some ⟨.eq, 1500000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-21:001", "art-21", .sancion, "general", .meses, (some ⟨.ge, 1, 1⟩), (some ⟨.le, 12, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-21:002", "art-21", .sancion, "general", .centavosUsd, (some ⟨.eq, 1500000, 1⟩), (some ⟨.eq, 1500000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-21:003", "art-21", .sancion, "general", .anios, none, (some ⟨.lt, 1, 1⟩), false, false, "menor"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-22:001", "art-22", .plazo, "general", .meses, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-22:002", "art-22", .plazo, "general", .meses, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-23:001", "art-23", .sancion, "general", .centavosUsd, (some ⟨.ge, 2500, 1⟩), (some ⟨.le, 5000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-23:002", "art-23", .plazo, "juez", .dias, (some ⟨.ge, 30, 1⟩), (some ⟨.le, 90, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-24:001", "art-24", .sancion, "general", .centavosUsd, (some ⟨.ge, 5000, 1⟩), (some ⟨.le, 50000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-24:002", "art-24", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-25:001", "art-25", .sancion, "general", .meses, (some ⟨.ge, 6, 1⟩), (some ⟨.le, 24, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-25:002", "art-25", .sancion, "general", .centavosUsd, (some ⟨.eq, 1000000, 1⟩), (some ⟨.eq, 1000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-26:001", "art-26", .sancion, "general", .centavosUsd, (some ⟨.eq, 1000000, 1⟩), (some ⟨.eq, 1000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-27:001", "art-27", .sancion, "persona_natural", .meses, (some ⟨.ge, 6, 1⟩), (some ⟨.le, 24, 1⟩), false, false, "rango"⟩
    ]
  }

def modelo_ley_de_promocion_y_auspicio_de_los_encuentros_sobre_literatura_ec : ModeloNorma :=
  { slug := "ley-de-promocion-y-auspicio-de-los-encuentros-sobre-literatura-ec"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 4
    totalUnidadesVigentes := 4
    articulosEjecutables := ["art-1", "art-2"]
    articulosL4 := ["art-3"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-promocion-y-auspicio-de-los-encuentros-sobre-literatura-ec:art-1:001", "art-1", .plazo, "persona_natural", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-promocion-y-auspicio-de-los-encuentros-sobre-literatura-ec:art-2:001", "art-2", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_proteccion_y_conservacion_del_camino_del_inca : ModeloNorma :=
  { slug := "ley-de-proteccion-y-conservacion-del-camino-del-inca"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := ["art-4"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-5", "art-6", "art-7"]
    articulosEstructurales := []
    reglas := [
      ⟨"ley-de-proteccion-y-conservacion-del-camino-del-inca:art-4:001", "art-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_de_reconocimiento_publico_del_estado_en_las_areas_cultural_c : ModeloNorma :=
  { slug := "ley-de-reconocimiento-publico-del-estado-en-las-areas-cultural-c"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 18
    totalUnidadesVigentes := 18
    articulosEjecutables := ["art-3", "art-4", "art-5", "art-6", "art-7", "disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-8", "art-10", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["art-2", "art-9", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-reconocimiento-publico-del-estado-en-las-areas-cultural-c:art-3:001", "art-3", .umbral, "trabajador", .sbu, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-reconocimiento-publico-del-estado-en-las-areas-cultural-c:art-4:001", "art-4", .sancion, "general", .anios, (some ⟨.gt, 5, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-de-reconocimiento-publico-del-estado-en-las-areas-cultural-c:art-5:001", "art-5", .plazo, "general", .anios, (some ⟨.gt, 10, 1⟩), none, false, true, "más de"⟩,
      ⟨"ley-de-reconocimiento-publico-del-estado-en-las-areas-cultural-c:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-reconocimiento-publico-del-estado-en-las-areas-cultural-c:art-7:001", "art-7", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-reconocimiento-publico-del-estado-en-las-areas-cultural-c:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "administracion", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-reconocimiento-publico-del-estado-en-las-areas-cultural-c:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_regulacion_de_la_produccion_y_comercializacion_de_combusti : ModeloNorma :=
  { slug := "ley-de-regulacion-de-la-produccion-y-comercializacion-de-combusti"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 5
    totalUnidadesVigentes := 5
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "disposicion-general-unica"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_turismo : ModeloNorma :=
  { slug := "ley-de-turismo"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 71
    totalUnidadesVigentes := 66
    articulosEjecutables := ["art-5", "art-6-1", "art-11", "art-14", "art-19", "art-20", "art-24", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-34", "art-37", "art-43", "art-52", "art-53-innum-2", "art-60", "disposiciones-en-leyes-reformatorias--art-52"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-6", "art-8", "art-9", "art-10", "art-12", "art-13", "art-15", "art-16", "art-17", "art-21", "art-22", "art-23", "art-25", "art-33", "art-35", "art-36", "art-38", "art-39", "art-39-innum-1", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-53-innum-1", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-62"]
    articulosEstructurales := ["art-4", "art-42", "art-53", "art-60-1", "art-61", "art-63", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-turismo:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-turismo:art-6-1:001", "art-6-1", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-turismo:art-11:001", "art-11", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-turismo:art-14:001", "art-14", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-turismo:art-19:001", "art-19", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-turismo:art-20:001", "art-20", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-turismo:art-24:001", "art-24", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-turismo:art-24:002", "art-24", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-turismo:art-24:003", "art-24", .tasa, "general", .puntosBase, none, (some ⟨.le, 500, 1⟩), false, false, "no superior"⟩,
      ⟨"ley-de-turismo:art-26:001", "art-26", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-turismo:art-26:002", "art-26", .plazo, "administracion", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-turismo:art-27:001", "art-27", .plazo, "administracion", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-turismo:art-27:002", "art-27", .plazo, "administracion", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-turismo:art-28:001", "art-28", .tasa, "general", .puntosBase, none, (some ⟨.le, 500, 1⟩), false, false, "limitado a"⟩,
      ⟨"ley-de-turismo:art-29:001", "art-29", .tasa, "general", .puntosBase, none, (some ⟨.le, 800, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-de-turismo:art-30:001", "art-30", .umbral, "general", .centavosUsd, (some ⟨.ge, 5000, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-de-turismo:art-31:001", "art-31", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-turismo:art-31:002", "art-31", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-turismo:art-31:003", "art-31", .tasa, "administracion", .puntosBase, none, (some ⟨.le, 1200, 1⟩), false, false, "limitado a"⟩,
      ⟨"ley-de-turismo:art-32:001", "art-32", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-turismo:art-34:001", "art-34", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-turismo:art-37:001", "art-37", .prohibicion, "general", .otra, none, none, false, false, "prohibicion_expresa"⟩,
      ⟨"ley-de-turismo:art-43:001", "art-43", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-turismo:art-52:001", "art-52", .sancion, "administracion", .centavosUsd, (some ⟨.ge, 10000, 1⟩), (some ⟨.le, 20000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-turismo:art-52:002", "art-52", .sancion, "general", .centavosUsd, (some ⟨.ge, 100000, 1⟩), (some ⟨.le, 500000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-turismo:art-53-innum-2:001", "art-53-innum-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-turismo:art-60:001", "art-60", .prohibicion, "militar_policial", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-turismo:disposiciones-en-leyes-reformatorias--art-52:001", "disposiciones-en-leyes-reformatorias--art-52", .plazo, "administracion", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_del_instituto_nacional_de_meteorologia_e_hidrologia : ModeloNorma :=
  { slug := "ley-del-instituto-nacional-de-meteorologia-e-hidrologia"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 26
    totalUnidadesVigentes := 26
    articulosEjecutables := ["art-5", "disposicion-transitoria-tercera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-7", "art-9", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20"]
    articulosEstructurales := ["art-6", "art-8", "art-10", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-primera", "disposicion-final-segunda", "disposicion-final-tercera"]
    reglas := [
      ⟨"ley-del-instituto-nacional-de-meteorologia-e-hidrologia:art-5:001", "art-5", .plazo, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-instituto-nacional-de-meteorologia-e-hidrologia:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelo_ley_del_instituto_oceanografico_de_la_armada : ModeloNorma :=
  { slug := "ley-del-instituto-oceanografico-de-la-armada"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 17
    totalUnidadesVigentes := 17
    articulosEjecutables := ["art-13"]
    articulosL4 := ["art-1", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-10", "art-11", "art-12", "art-14", "art-17"]
    articulosEstructurales := ["art-2", "art-9", "art-15", "art-16"]
    reglas := [
      ⟨"ley-del-instituto-oceanografico-de-la-armada:art-13:001", "art-13", .plazo, "administracion", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_del_libro : ModeloNorma :=
  { slug := "ley-del-libro"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 25
    totalUnidadesVigentes := 19
    articulosEjecutables := ["art-11", "art-17", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosL4 := ["art-1", "art-2", "art-9", "art-10", "art-12", "art-13", "art-14", "art-15", "art-16", "art-18", "art-19", "art-20", "art-21", "disposicion-general-tercera"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-del-libro:art-11:001", "art-11", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-libro:art-17:001", "art-17", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-libro:disposicion-general-primera:001", "disposicion-general-primera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-libro:disposicion-general-segunda:001", "disposicion-general-segunda", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_en_beneficio_de_las_instituciones_educativas_fiscales_del_pai : ModeloNorma :=
  { slug := "ley-en-beneficio-de-las-instituciones-educativas-fiscales-del-pai"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["art-4", "art-5", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_especial_de_electrificacion_rural_y_urbano_marginal_leeryu : ModeloNorma :=
  { slug := "ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 14
    totalUnidadesVigentes := 13
    articulosEjecutables := ["art-1", "art-3", "art-4", "art-6", "art-11", "disposicion-transitoria-primera"]
    articulosL4 := ["art-2", "art-5", "art-7", "art-8", "art-9", "art-10"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu:art-1:001", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu:art-3:001", "art-3", .tasa, "general", .puntosBase, none, (some ⟨.le, 500, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu:art-4:001", "art-4", .tasa, "persona_natural", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu:art-4:002", "art-4", .tasa, "institucion_financiera", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu:art-4:003", "art-4", .tasa, "general", .puntosBase, (some ⟨.ge, 350, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu:art-6:001", "art-6", .sancion, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu:art-11:001", "art-11", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_especial_para_la_construccion_del_museo_del_banco_central_del : ModeloNorma :=
  { slug := "ley-especial-para-la-construccion-del-museo-del-banco-central-del"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 3
    totalUnidadesVigentes := 3
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := []
    reglas := []
  }

def modelo_ley_general_de_los_servicios_postales : ModeloNorma :=
  { slug := "ley-general-de-los-servicios-postales"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 61
    totalUnidadesVigentes := 61
    articulosEjecutables := ["art-5", "art-12", "art-18", "art-20", "art-26", "art-31", "art-36", "art-37", "art-42", "art-43", "art-45", "art-46", "art-47", "art-49", "art-50", "art-52", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-7", "art-8", "art-10", "art-14", "art-15", "art-16", "art-17", "art-19", "art-21", "art-22", "art-23", "art-24", "art-25", "art-27", "art-28", "art-29", "art-30", "art-32", "art-33", "art-34", "art-35", "art-38", "art-40", "art-41", "art-44", "art-48", "art-51", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["art-4", "art-6", "art-9", "art-11", "art-13", "art-39", "disposicion-transitoria-primera", "disposicion-derogatoria-unica", "disposicion-final-primera", "disposicion-final-segunda", "disposicion-final-tercera"]
    reglas := [
      ⟨"ley-general-de-los-servicios-postales:art-5:001", "art-5", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-general-de-los-servicios-postales:art-12:001", "art-12", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-general-de-los-servicios-postales:art-18:001", "art-18", .plazo, "administracion", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-general-de-los-servicios-postales:art-20:001", "art-20", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-general-de-los-servicios-postales:art-26:001", "art-26", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-general-de-los-servicios-postales:art-26:002", "art-26", .plazo, "administracion", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-general-de-los-servicios-postales:art-31:001", "art-31", .plazo, "juez", .meses, none, (some ⟨.le, 4, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-general-de-los-servicios-postales:art-36:001", "art-36", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-general-de-los-servicios-postales:art-37:001", "art-37", .plazo, "administracion", .dias, (some ⟨.gt, 30, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-general-de-los-servicios-postales:art-42:001", "art-42", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-general-de-los-servicios-postales:art-43:001", "art-43", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-general-de-los-servicios-postales:art-45:001", "art-45", .sancion, "persona_juridica", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 300, 1⟩), false, false, "rango"⟩,
      ⟨"ley-general-de-los-servicios-postales:art-46:001", "art-46", .sancion, "persona_juridica", .sbu, (some ⟨.ge, 400, 1⟩), (some ⟨.le, 600, 1⟩), false, false, "rango"⟩,
      ⟨"ley-general-de-los-servicios-postales:art-47:001", "art-47", .sancion, "persona_juridica", .sbu, (some ⟨.ge, 700, 1⟩), (some ⟨.le, 900, 1⟩), false, false, "rango"⟩,
      ⟨"ley-general-de-los-servicios-postales:art-49:001", "art-49", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-general-de-los-servicios-postales:art-50:001", "art-50", .plazo, "general", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-general-de-los-servicios-postales:art-52:001", "art-52", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-general-de-los-servicios-postales:art-52:002", "art-52", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-general-de-los-servicios-postales:art-52:003", "art-52", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-general-de-los-servicios-postales:art-52:004", "art-52", .plazo, "general", .meses, (some ⟨.gt, 1, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-general-de-los-servicios-postales:art-52:005", "art-52", .plazo, "general", .meses, (some ⟨.gt, 1, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-general-de-los-servicios-postales:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-general-de-los-servicios-postales:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_agrobiodiversidad_semillas_y_fomento_de_la_agricultura_sustentable : ModeloNorma :=
  { slug := "ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 78
    totalUnidadesVigentes := 73
    articulosEjecutables := ["art-23", "art-28", "art-30", "art-39", "art-40", "art-41", "art-42", "art-45", "art-52", "art-60", "art-62", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-18", "art-19", "art-20", "art-21", "art-22", "art-24", "art-25", "art-26", "art-27", "art-29", "art-31", "art-32", "art-33", "art-34", "art-36", "art-38", "art-43", "art-44", "art-46", "art-47", "art-49", "art-50", "art-51", "art-53", "art-54", "art-57", "art-58", "art-59", "art-61", "art-63", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["art-17", "art-48", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda"]
    reglas := [
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:art-23:001", "art-23", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:art-28:001", "art-28", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:art-30:001", "art-30", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:art-39:001", "art-39", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:art-40:001", "art-40", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:art-41:001", "art-41", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:art-42:001", "art-42", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:art-45:001", "art-45", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:art-52:001", "art-52", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:art-60:001", "art-60", .sancion, "general", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 300, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:art-60:002", "art-60", .sancion, "general", .sbu, (some ⟨.ge, 400, 1⟩), (some ⟨.le, 2000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:art-60:003", "art-60", .sancion, "general", .sbu, (some ⟨.ge, 2100, 1⟩), (some ⟨.le, 5000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:art-62:001", "art-62", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "administracion", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_alimentacion_escolar : ModeloNorma :=
  { slug := "ley-organica-de-alimentacion-escolar"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 39
    totalUnidadesVigentes := 39
    articulosEjecutables := ["art-6", "art-11", "art-17", "art-20", "art-21", "art-22", "disposicion-general-tercera", "disposicion-general-sexta", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-7", "art-8", "art-9", "art-10", "art-12", "art-14", "art-15", "art-16", "art-18", "art-19", "art-23", "art-24", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-cuarta", "disposicion-general-quinta"]
    articulosEstructurales := ["art-5", "art-13", "disposicion-transitoria-octava", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-alimentacion-escolar:art-6:001", "art-6", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-alimentacion-escolar:art-11:001", "art-11", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-alimentacion-escolar:art-17:001", "art-17", .prohibicion, "juez", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-alimentacion-escolar:art-20:001", "art-20", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-alimentacion-escolar:art-21:001", "art-21", .tasa, "general", .puntosBase, (some ⟨.ge, 3500, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-alimentacion-escolar:art-22:001", "art-22", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-alimentacion-escolar:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-alimentacion-escolar:disposicion-general-sexta:001", "disposicion-general-sexta", .plazo, "general", .anios, (some ⟨.ge, 1, 1⟩), (some ⟨.le, 4, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-alimentacion-escolar:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-alimentacion-escolar:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-alimentacion-escolar:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-alimentacion-escolar:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-alimentacion-escolar:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-alimentacion-escolar:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-alimentacion-escolar:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_aviacion_civil : ModeloNorma :=
  { slug := "ley-organica-de-aviacion-civil"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 235
    totalUnidadesVigentes := 235
    articulosEjecutables := ["art-10", "art-11", "art-19", "art-22", "art-29", "art-30", "art-31", "art-43", "art-45", "art-54", "art-56", "art-58", "art-59", "art-60", "art-64", "art-65", "art-69", "art-73", "art-80", "art-82", "art-90", "art-92", "art-93", "art-96", "art-97", "art-99", "art-101", "art-103", "art-113", "art-119", "art-121", "art-127", "art-129", "art-133", "art-152", "art-153", "art-161", "art-162", "art-163", "art-164", "art-165", "art-166", "art-167", "art-168", "art-169", "art-170", "art-171", "art-172", "art-173", "art-174", "art-175", "art-178", "art-179", "art-180", "art-183", "art-185", "art-192", "art-194", "art-197", "art-201", "art-202", "art-203", "art-204", "art-205", "art-206", "art-208", "art-211", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-transitoria-primera", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-final-primera", "disposicion-final-segunda"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-9", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-20", "art-21", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-44", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53", "art-55", "art-57", "art-61", "art-62", "art-63", "art-66", "art-67", "art-68", "art-70", "art-71", "art-72", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-81", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-91", "art-94", "art-95", "art-98", "art-100", "art-102", "art-104", "art-105", "art-106", "art-107", "art-108", "art-111", "art-112", "art-114", "art-115", "art-116", "art-117", "art-118", "art-120", "art-122", "art-123", "art-124", "art-125", "art-126", "art-128", "art-130", "art-131", "art-132", "art-134", "art-135", "art-136", "art-137", "art-138", "art-139", "art-141", "art-142", "art-143", "art-144", "art-145", "art-146", "art-147", "art-148", "art-149", "art-150", "art-151", "art-154", "art-155", "art-156", "art-157", "art-158", "art-159", "art-160", "art-176", "art-177", "art-181", "art-182", "art-184", "art-186", "art-187", "art-188", "art-189", "art-190", "art-191", "art-193", "art-195", "art-196", "art-198", "art-199", "art-200", "art-207", "art-209", "art-210", "art-212", "art-213", "art-214", "art-215", "disposicion-general-quinta"]
    articulosEstructurales := ["art-6", "art-7", "art-8", "art-12", "art-109", "art-110", "art-140", "disposicion-reformatoria-unica", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-septima", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera", "disposicion-derogatoria-cuarta", "disposicion-derogatoria-quinta"]
    reglas := [
      ⟨"ley-organica-de-aviacion-civil:art-10:001", "art-10", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-11:001", "art-11", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-19:001", "art-19", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-22:001", "art-22", .plazo, "general", .dias, (some ⟨.ge, 45, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-29:001", "art-29", .plazo, "general", .dias, none, (some ⟨.le, 10, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-30:001", "art-30", .plazo, "institucion_financiera", .dias, (some ⟨.ge, 30, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-31:001", "art-31", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-43:001", "art-43", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-45:001", "art-45", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-54:001", "art-54", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-56:001", "art-56", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-58:001", "art-58", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-59:001", "art-59", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-60:001", "art-60", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-64:001", "art-64", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-65:001", "art-65", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-69:001", "art-69", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-73:001", "art-73", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-80:001", "art-80", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-82:001", "art-82", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-90:001", "art-90", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-92:001", "art-92", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-93:001", "art-93", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-96:001", "art-96", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-97:001", "art-97", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-99:001", "art-99", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-101:001", "art-101", .prohibicion, "general", .otra, none, none, false, false, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-103:001", "art-103", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-113:001", "art-113", .plazo, "administracion", .meses, (some ⟨.ge, 3, 1⟩), (some ⟨.le, 6, 1⟩), false, false, "no menor"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-119:001", "art-119", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-121:001", "art-121", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-127:001", "art-127", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-129:001", "art-129", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-133:001", "art-133", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-152:001", "art-152", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-153:001", "art-153", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-161:001", "art-161", .sancion, "general", .sbu, (some ⟨.ge, 300, 1⟩), (some ⟨.le, 600, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-162:001", "art-162", .sancion, "persona_juridica", .sbu, (some ⟨.ge, 1100, 1⟩), (some ⟨.le, 2000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-162:002", "art-162", .plazo, "persona_juridica", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-162:003", "art-162", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-163:001", "art-163", .sancion, "persona_juridica", .sbu, (some ⟨.ge, 2100, 1⟩), (some ⟨.le, 3000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-163:002", "art-163", .plazo, "persona_juridica", .meses, (some ⟨.ge, 3, 1⟩), (some ⟨.le, 6, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-163:003", "art-163", .plazo, "general", .diasHabiles, none, (some ⟨.le, 1, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-164:001", "art-164", .sancion, "general", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-165:001", "art-165", .sancion, "general", .sbu, (some ⟨.ge, 600, 1⟩), (some ⟨.le, 2000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-165:002", "art-165", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-166:001", "art-166", .plazo, "general", .meses, (some ⟨.ge, 6, 1⟩), (some ⟨.le, 12, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-167:001", "art-167", .sancion, "general", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-168:001", "art-168", .sancion, "general", .sbu, (some ⟨.ge, 600, 1⟩), (some ⟨.le, 2200, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-168:002", "art-168", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-169:001", "art-169", .plazo, "general", .meses, (some ⟨.ge, 6, 1⟩), (some ⟨.le, 12, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-170:001", "art-170", .sancion, "general", .sbu, (some ⟨.ge, 200, 1⟩), (some ⟨.le, 600, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-171:001", "art-171", .sancion, "general", .sbu, (some ⟨.ge, 400, 1⟩), (some ⟨.le, 1100, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-171:002", "art-171", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-172:001", "art-172", .plazo, "general", .meses, (some ⟨.ge, 6, 1⟩), (some ⟨.le, 12, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-172:002", "art-172", .plazo, "general", .diasHabiles, none, (some ⟨.le, 1, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-173:001", "art-173", .sancion, "general", .sbu, (some ⟨.ge, 400, 1⟩), (some ⟨.le, 1100, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-174:001", "art-174", .sancion, "general", .sbu, (some ⟨.ge, 400, 1⟩), (some ⟨.le, 1100, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-175:001", "art-175", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-178:001", "art-178", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-178:002", "art-178", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-178:003", "art-178", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-179:001", "art-179", .plazo, "administracion", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-180:001", "art-180", .plazo, "persona_natural", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-183:001", "art-183", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-185:001", "art-185", .plazo, "general", .diasHabiles, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-192:001", "art-192", .plazo, "general", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-194:001", "art-194", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-197:001", "art-197", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-201:001", "art-201", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-202:001", "art-202", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-203:001", "art-203", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-204:001", "art-204", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-205:001", "art-205", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-206:001", "art-206", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-208:001", "art-208", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-aviacion-civil:art-211:001", "art-211", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:disposicion-general-primera:001", "disposicion-general-primera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:disposicion-general-segunda:001", "disposicion-general-segunda", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:disposicion-general-cuarta:001", "disposicion-general-cuarta", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-aviacion-civil:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .diasHabiles, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-aviacion-civil:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-aviacion-civil:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-aviacion-civil:disposicion-final-primera:001", "disposicion-final-primera", .plazo, "general", .diasHabiles, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-aviacion-civil:disposicion-final-segunda:001", "disposicion-final-segunda", .plazo, "general", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_competitividad_energetica : ModeloNorma :=
  { slug := "ley-organica-de-competitividad-energetica"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 42
    totalUnidadesVigentes := 42
    articulosEjecutables := ["art-5", "art-8", "art-9", "art-13", "art-14", "art-15", "art-16", "art-23", "art-24", "art-26", "disposicion-general-segunda", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-6", "art-10", "art-11", "art-17", "art-20", "art-21", "art-25", "disposicion-general-primera", "disposicion-general-tercera"]
    articulosEstructurales := ["art-3", "art-4", "art-7", "art-12", "art-18", "art-19", "art-22", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-competitividad-energetica:art-5:001", "art-5", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-competitividad-energetica:art-8:001", "art-8", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-competitividad-energetica:art-9:001", "art-9", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-competitividad-energetica:art-13:001", "art-13", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-competitividad-energetica:art-14:001", "art-14", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-competitividad-energetica:art-15:001", "art-15", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-competitividad-energetica:art-16:001", "art-16", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-competitividad-energetica:art-23:001", "art-23", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-competitividad-energetica:art-24:001", "art-24", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-competitividad-energetica:art-26:001", "art-26", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-competitividad-energetica:disposicion-general-segunda:001", "disposicion-general-segunda", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-competitividad-energetica:disposicion-general-cuarta:001", "disposicion-general-cuarta", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-competitividad-energetica:disposicion-general-quinta:001", "disposicion-general-quinta", .tasa, "administracion", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-competitividad-energetica:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-competitividad-energetica:disposicion-transitoria-primera:002", "disposicion-transitoria-primera", .tasa, "administracion", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-competitividad-energetica:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-competitividad-energetica:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-competitividad-energetica:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-competitividad-energetica:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_comunicacion : ModeloNorma :=
  { slug := "ley-organica-de-comunicacion"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 184
    totalUnidadesVigentes := 170
    articulosEjecutables := ["art-6", "art-8", "art-9-1", "art-18", "art-22", "art-23", "art-24", "art-25", "art-28", "art-31", "art-36", "art-42", "art-50", "art-62", "art-65", "art-67", "art-68-1", "art-71", "art-74", "art-79", "art-86", "art-88", "art-89", "art-90", "art-91", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100", "art-101", "art-102", "art-103", "art-105", "art-106", "art-107", "art-111", "art-114", "art-116", "art-117", "art-119", "disposicion-general-segunda", "disposicion-transitoria-primera", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-decima", "disposicion-transitoria-undecima", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-octava", "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima-segunda", "disposicion-transitoria-vigesima-tercera", "disposicion-transitoria-primera-2", "disposicion-transitoria-segunda-2", "disposicion-transitoria-tercera-2", "disposicion-transitoria-sexta-2", "disposicion-transitoria-septima-2", "disposicion-transitoria-octava-2"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-7", "art-9-innum-1", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-19", "art-20", "art-21", "art-25-innum-1", "art-30", "art-32", "art-33", "art-34", "art-35", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42-1", "art-43", "art-44", "art-44-1", "art-45", "art-46", "art-47", "art-48", "art-48-1", "art-49", "art-51", "art-52", "art-53", "art-54", "art-60", "art-61", "art-63", "art-66", "art-68", "art-68-innum-1", "art-69", "art-70", "art-72", "art-75", "art-76", "art-77", "art-78", "art-78-1", "art-81", "art-82", "art-84", "art-84-1", "art-85", "art-87", "art-91-1", "art-91-2", "art-91-3", "art-91-4", "art-91-5", "art-91-6", "art-91-7", "art-92", "art-93", "art-104", "art-108", "art-109", "art-110", "art-112", "art-113", "art-115", "art-118", "disposicion-general-primera", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"]
    articulosEstructurales := ["disposicion-transitoria-segunda", "disposicion-transitoria-novena", "disposicion-transitoria-duodecima", "disposicion-transitoria-decima-septima", "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesima-primera", "disposicion-transitoria-vigesima-cuarta", "disposicion-transitoria-cuarta-2", "disposicion-transitoria-quinta-2", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-comunicacion:art-6:001", "art-6", .tasa, "general", .puntosBase, (some ⟨.ge, 3000, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-organica-de-comunicacion:art-6:002", "art-6", .tasa, "general", .puntosBase, (some ⟨.ge, 500, 1⟩), (some ⟨.le, 3000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-comunicacion:art-6:003", "art-6", .tasa, "general", .puntosBase, none, (some ⟨.le, 500, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-comunicacion:art-8:001", "art-8", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-comunicacion:art-9-1:001", "art-9-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-comunicacion:art-18:001", "art-18", .prohibicion, "persona_juridica", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-comunicacion:art-22:001", "art-22", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-comunicacion:art-23:001", "art-23", .plazo, "general", .horas, (some ⟨.eq, 72, 1⟩), (some ⟨.eq, 72, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:art-24:001", "art-24", .plazo, "persona_juridica", .horas, (some ⟨.eq, 72, 1⟩), (some ⟨.eq, 72, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:art-25:001", "art-25", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-comunicacion:art-28:001", "art-28", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-comunicacion:art-31:001", "art-31", .prohibicion, "juez", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-comunicacion:art-36:001", "art-36", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:art-42:001", "art-42", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-comunicacion:art-50:001", "art-50", .tasa, "general", .puntosBase, (some ⟨.gt, 600, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-de-comunicacion:art-50:002", "art-50", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"ley-organica-de-comunicacion:art-50:003", "art-50", .plazo, "administracion", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:art-62:001", "art-62", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-comunicacion:art-65:001", "art-65", .plazo, "general", .anios, (some ⟨.ge, 12, 1⟩), (some ⟨.le, 18, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-comunicacion:art-65:002", "art-65", .umbral, "general", .anios, (some ⟨.gt, 18, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-comunicacion:art-67:001", "art-67", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-comunicacion:art-68-1:001", "art-68-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-comunicacion:art-71:001", "art-71", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-comunicacion:art-74:001", "art-74", .plazo, "general", .horas, (some ⟨.ge, 24, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-comunicacion:art-74:002", "art-74", .plazo, "militar_policial", .horas, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:art-79:001", "art-79", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-comunicacion:art-86:001", "art-86", .tasa, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:art-88:001", "art-88", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-comunicacion:art-89:001", "art-89", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-comunicacion:art-90:001", "art-90", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-comunicacion:art-91:001", "art-91", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-comunicacion:art-94:001", "art-94", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-comunicacion:art-95:001", "art-95", .tasa, "general", .puntosBase, (some ⟨.eq, 3300, 1⟩), (some ⟨.eq, 3300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:art-95:002", "art-95", .tasa, "general", .puntosBase, (some ⟨.eq, 3300, 1⟩), (some ⟨.eq, 3300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:art-95:003", "art-95", .tasa, "general", .puntosBase, (some ⟨.eq, 3400, 1⟩), (some ⟨.eq, 3400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:art-96:001", "art-96", .tasa, "general", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-de-comunicacion:art-97:001", "art-97", .tasa, "general", .puntosBase, (some ⟨.ge, 6000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-comunicacion:art-97:002", "art-97", .tasa, "general", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-comunicacion:art-98:001", "art-98", .tasa, "persona_natural", .puntosBase, (some ⟨.ge, 8000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-comunicacion:art-99:001", "art-99", .tasa, "general", .puntosBase, none, (some ⟨.le, 2500, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-organica-de-comunicacion:art-100:001", "art-100", .tasa, "persona_natural", .puntosBase, (some ⟨.ge, 8000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-comunicacion:art-101:001", "art-101", .tasa, "persona_juridica", .puntosBase, (some ⟨.gt, 600, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-comunicacion:art-102:001", "art-102", .tasa, "juez", .puntosBase, (some ⟨.ge, 200, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-de-comunicacion:art-102:002", "art-102", .tasa, "persona_juridica", .puntosBase, (some ⟨.ge, 500, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-organica-de-comunicacion:art-103:001", "art-103", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-comunicacion:art-103:002", "art-103", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:art-105:001", "art-105", .plazo, "administracion", .anios, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:art-106:001", "art-106", .tasa, "general", .puntosBase, none, (some ⟨.le, 3400, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-comunicacion:art-106:002", "art-106", .tasa, "general", .puntosBase, (some ⟨.eq, 6600, 1⟩), (some ⟨.eq, 6600, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:art-106:003", "art-106", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:art-107:001", "art-107", .tasa, "persona_juridica", .puntosBase, none, (some ⟨.le, 3000, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-comunicacion:art-111:001", "art-111", .tasa, "general", .puntosBase, (some ⟨.gt, 600, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-organica-de-comunicacion:art-114:001", "art-114", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:art-116:001", "art-116", .plazo, "general", .anios, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:art-117:001", "art-117", .sancion, "administracion", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:art-119:001", "art-119", .plazo, "general", .horas, none, (some ⟨.le, 4, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-general-segunda:001", "disposicion-general-segunda", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "persona_natural", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-tercera:002", "disposicion-transitoria-tercera", .plazo, "persona_natural", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-sexta:002", "disposicion-transitoria-sexta", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-sexta:003", "disposicion-transitoria-sexta", .tasa, "general", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-sexta:004", "disposicion-transitoria-sexta", .tasa, "general", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-sexta:005", "disposicion-transitoria-sexta", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-sexta:006", "disposicion-transitoria-sexta", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-sexta:007", "disposicion-transitoria-sexta", .tasa, "general", .puntosBase, (some ⟨.eq, 3500, 1⟩), (some ⟨.eq, 3500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-sexta:008", "disposicion-transitoria-sexta", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-septima:002", "disposicion-transitoria-septima", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-decima:002", "disposicion-transitoria-decima", .plazo, "general", .anios, (some ⟨.gt, 2, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-undecima:001", "disposicion-transitoria-undecima", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-undecima:002", "disposicion-transitoria-undecima", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "no mayor"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-decima-tercera:001", "disposicion-transitoria-decima-tercera", .plazo, "persona_natural", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-decima-tercera:002", "disposicion-transitoria-decima-tercera", .plazo, "persona_natural", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-decima-cuarta:001", "disposicion-transitoria-decima-cuarta", .plazo, "persona_juridica", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-decima-cuarta:002", "disposicion-transitoria-decima-cuarta", .tasa, "persona_juridica", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-decima-quinta:001", "disposicion-transitoria-decima-quinta", .tasa, "general", .puntosBase, (some ⟨.ge, 500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-decima-quinta:002", "disposicion-transitoria-decima-quinta", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-decima-sexta:001", "disposicion-transitoria-decima-sexta", .plazo, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-decima-octava:001", "disposicion-transitoria-decima-octava", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-decima-novena:001", "disposicion-transitoria-decima-novena", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-decima-novena:002", "disposicion-transitoria-decima-novena", .plazo, "administracion", .dias, none, (some ⟨.le, 120, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-vigesima-segunda:001", "disposicion-transitoria-vigesima-segunda", .plazo, "administracion", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-vigesima-tercera:001", "disposicion-transitoria-vigesima-tercera", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-primera-2:001", "disposicion-transitoria-primera-2", .plazo, "general", .dias, none, (some ⟨.le, 365, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-segunda-2:001", "disposicion-transitoria-segunda-2", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "limitado a"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-segunda-2:002", "disposicion-transitoria-segunda-2", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-tercera-2:001", "disposicion-transitoria-tercera-2", .plazo, "administracion", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-tercera-2:002", "disposicion-transitoria-tercera-2", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-tercera-2:003", "disposicion-transitoria-tercera-2", .plazo, "administracion", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-sexta-2:001", "disposicion-transitoria-sexta-2", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-septima-2:001", "disposicion-transitoria-septima-2", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-octava-2:001", "disposicion-transitoria-octava-2", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-comunicacion:disposicion-transitoria-octava-2:002", "disposicion-transitoria-octava-2", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "no mayor de"⟩
    ]
  }

def modelo_ley_organica_de_cuidados_paliativos : ModeloNorma :=
  { slug := "ley-organica-de-cuidados-paliativos"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 30
    totalUnidadesVigentes := 30
    articulosEjecutables := ["art-11", "art-17", "art-18", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-sexta"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-12", "art-13", "art-14", "art-15", "art-16", "art-19", "art-20", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["art-3", "disposicion-transitoria-quinta", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-cuidados-paliativos:art-11:001", "art-11", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cuidados-paliativos:art-17:001", "art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cuidados-paliativos:art-18:001", "art-18", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cuidados-paliativos:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cuidados-paliativos:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cuidados-paliativos:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cuidados-paliativos:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cuidados-paliativos:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_cultura : ModeloNorma :=
  { slug := "ley-organica-de-cultura"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 217
    totalUnidadesVigentes := 217
    articulosEjecutables := ["art-4", "art-39", "art-43", "art-46", "art-54", "art-55", "art-57", "art-58", "art-61", "art-62", "art-65", "art-67", "art-68", "art-70", "art-72", "art-73", "art-77", "art-80", "art-86", "art-91", "art-94", "art-100", "art-104", "art-105", "art-111", "art-115", "art-118", "art-119", "art-129", "art-131", "art-137", "art-139", "art-150", "art-156", "art-157", "art-161", "art-165", "art-170", "art-173", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-septima", "disposicion-transitoria-decima-octava", "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesima-primera", "disposicion-transitoria-vigesima-tercera", "disposicion-transitoria-vigesima-cuarta", "disposicion-transitoria-vigesima-quinta", "disposicion-transitoria-vigesima-sexta", "disposicion-transitoria-vigesima-septima", "disposicion-transitoria-vigesima-octava", "disposicion-transitoria-vigesima-novena"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-5", "art-6", "art-7", "art-8", "art-8-1", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-40", "art-41", "art-42", "art-44", "art-45", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53", "art-56", "art-59", "art-60", "art-63", "art-64", "art-66", "art-69", "art-71", "art-74", "art-75", "art-76", "art-78", "art-79", "art-81", "art-82", "art-83", "art-84", "art-87", "art-88", "art-89", "art-90", "art-92", "art-93", "art-95", "art-96", "art-97", "art-98", "art-99", "art-101", "art-102", "art-103", "art-106", "art-107", "art-108", "art-109", "art-110", "art-112", "art-113", "art-114", "art-116", "art-117", "art-120", "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-130", "art-132", "art-133", "art-134", "art-135", "art-136", "art-138", "art-140", "art-141", "art-142", "art-143", "art-144", "art-145", "art-146", "art-147", "art-148", "art-149", "art-151", "art-152", "art-153", "art-154", "art-158", "art-159", "art-162", "art-163", "art-164", "art-166", "art-167", "art-168", "art-169", "art-171", "art-172", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta"]
    articulosEstructurales := ["art-25", "art-85", "art-155", "art-160", "disposicion-transitoria-decima", "disposicion-transitoria-vigesima-segunda", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-derogatoria-unica", "disposicion-final-primera"]
    reglas := [
      ⟨"ley-organica-de-cultura:art-4:001", "art-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-39:001", "art-39", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-43:001", "art-43", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-46:001", "art-46", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:art-46:002", "art-46", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:art-54:001", "art-54", .plazo, "general", .anios, (some ⟨.ge, 100, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-cultura:art-54:002", "art-54", .plazo, "general", .anios, (some ⟨.ge, 100, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-cultura:art-54:003", "art-54", .plazo, "general", .anios, (some ⟨.ge, 100, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-cultura:art-54:004", "art-54", .plazo, "general", .anios, (some ⟨.gt, 50, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-cultura:art-54:005", "art-54", .plazo, "general", .anios, (some ⟨.gt, 30, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-cultura:art-55:001", "art-55", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-57:001", "art-57", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-58:001", "art-58", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-61:001", "art-61", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-cultura:art-62:001", "art-62", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-65:001", "art-65", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-67:001", "art-67", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-cultura:art-68:001", "art-68", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-70:001", "art-70", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-72:001", "art-72", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-73:001", "art-73", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-77:001", "art-77", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-80:001", "art-80", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-86:001", "art-86", .prohibicion, "general", .otra, none, none, false, false, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-cultura:art-91:001", "art-91", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-cultura:art-94:001", "art-94", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-100:001", "art-100", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-104:001", "art-104", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-105:001", "art-105", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-111:001", "art-111", .tasa, "institucion_financiera", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:art-115:001", "art-115", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-118:001", "art-118", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:art-119:001", "art-119", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-cultura:art-129:001", "art-129", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:art-129:002", "art-129", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:art-131:001", "art-131", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-137:001", "art-137", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:art-137:002", "art-137", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:art-139:001", "art-139", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-150:001", "art-150", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:art-156:001", "art-156", .plazo, "persona_natural", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:art-157:001", "art-157", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-cultura:art-161:001", "art-161", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:art-165:001", "art-165", .plazo, "persona_natural", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:art-170:001", "art-170", .sancion, "general", .sbu, none, (some ⟨.le, 2000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-cultura:art-170:002", "art-170", .sancion, "general", .sbu, (some ⟨.ge, 2000, 1⟩), (some ⟨.le, 4000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-cultura:art-173:001", "art-173", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "administracion", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "persona_juridica", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "persona_juridica", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-decima-primera:001", "disposicion-transitoria-decima-primera", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-decima-segunda:001", "disposicion-transitoria-decima-segunda", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-decima-tercera:001", "disposicion-transitoria-decima-tercera", .plazo, "persona_juridica", .dias, none, (some ⟨.le, 120, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-decima-cuarta:001", "disposicion-transitoria-decima-cuarta", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-decima-quinta:001", "disposicion-transitoria-decima-quinta", .plazo, "general", .meses, none, (some ⟨.le, 24, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-decima-sexta:001", "disposicion-transitoria-decima-sexta", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-decima-septima:001", "disposicion-transitoria-decima-septima", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-decima-octava:001", "disposicion-transitoria-decima-octava", .plazo, "persona_natural", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-decima-novena:001", "disposicion-transitoria-decima-novena", .plazo, "persona_natural", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-vigesima:001", "disposicion-transitoria-vigesima", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-vigesima-primera:001", "disposicion-transitoria-vigesima-primera", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-vigesima-primera:002", "disposicion-transitoria-vigesima-primera", .plazo, "general", .anios, (some ⟨.gt, 1, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-vigesima-tercera:001", "disposicion-transitoria-vigesima-tercera", .plazo, "trabajador", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-vigesima-cuarta:001", "disposicion-transitoria-vigesima-cuarta", .plazo, "trabajador", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-vigesima-quinta:001", "disposicion-transitoria-vigesima-quinta", .plazo, "trabajador", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-vigesima-sexta:001", "disposicion-transitoria-vigesima-sexta", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-vigesima-septima:001", "disposicion-transitoria-vigesima-septima", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-vigesima-octava:001", "disposicion-transitoria-vigesima-octava", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-cultura:disposicion-transitoria-vigesima-novena:001", "disposicion-transitoria-vigesima-novena", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "no mayor de"⟩
    ]
  }

def modelosShard02 : List ModeloNorma := [
  modelo_ley_de_prevencion_proteccion_y_atencion_integral_de_las_personas,
  modelo_ley_de_produccion_importacion_comercializacion_y_expendio_de_me,
  modelo_ley_de_promocion_y_auspicio_de_los_encuentros_sobre_literatura_ec,
  modelo_ley_de_proteccion_y_conservacion_del_camino_del_inca,
  modelo_ley_de_reconocimiento_publico_del_estado_en_las_areas_cultural_c,
  modelo_ley_de_regulacion_de_la_produccion_y_comercializacion_de_combusti,
  modelo_ley_de_turismo,
  modelo_ley_del_instituto_nacional_de_meteorologia_e_hidrologia,
  modelo_ley_del_instituto_oceanografico_de_la_armada,
  modelo_ley_del_libro,
  modelo_ley_en_beneficio_de_las_instituciones_educativas_fiscales_del_pai,
  modelo_ley_especial_de_electrificacion_rural_y_urbano_marginal_leeryu,
  modelo_ley_especial_para_la_construccion_del_museo_del_banco_central_del,
  modelo_ley_general_de_los_servicios_postales,
  modelo_ley_organica_de_agrobiodiversidad_semillas_y_fomento_de_la_agricultura_sustentable,
  modelo_ley_organica_de_alimentacion_escolar,
  modelo_ley_organica_de_aviacion_civil,
  modelo_ley_organica_de_competitividad_energetica,
  modelo_ley_organica_de_comunicacion,
  modelo_ley_organica_de_cuidados_paliativos,
  modelo_ley_organica_de_cultura
]

noncomputable def shard02FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_de_prevencion_proteccion_y_atencion_integral_de_las_personas LeyesEc.Corpus.«ley-de-prevencion-proteccion-y-atencion-integral-de-las-personas» &&
  modeloFielAlCorpus modelo_ley_de_produccion_importacion_comercializacion_y_expendio_de_me LeyesEc.Corpus.«ley-de-produccion-importacion-comercializacion-y-expendio-de-me» &&
  modeloFielAlCorpus modelo_ley_de_promocion_y_auspicio_de_los_encuentros_sobre_literatura_ec LeyesEc.Corpus.«ley-de-promocion-y-auspicio-de-los-encuentros-sobre-literatura-ec» &&
  modeloFielAlCorpus modelo_ley_de_proteccion_y_conservacion_del_camino_del_inca LeyesEc.Corpus.«ley-de-proteccion-y-conservacion-del-camino-del-inca» &&
  modeloFielAlCorpus modelo_ley_de_reconocimiento_publico_del_estado_en_las_areas_cultural_c LeyesEc.Corpus.«ley-de-reconocimiento-publico-del-estado-en-las-areas-cultural-c» &&
  modeloFielAlCorpus modelo_ley_de_regulacion_de_la_produccion_y_comercializacion_de_combusti LeyesEc.Corpus.«ley-de-regulacion-de-la-produccion-y-comercializacion-de-combusti» &&
  modeloFielAlCorpus modelo_ley_de_turismo LeyesEc.Corpus.«ley-de-turismo» &&
  modeloFielAlCorpus modelo_ley_del_instituto_nacional_de_meteorologia_e_hidrologia LeyesEc.Corpus.«ley-del-instituto-nacional-de-meteorologia-e-hidrologia» &&
  modeloFielAlCorpus modelo_ley_del_instituto_oceanografico_de_la_armada LeyesEc.Corpus.«ley-del-instituto-oceanografico-de-la-armada» &&
  modeloFielAlCorpus modelo_ley_del_libro LeyesEc.Corpus.«ley-del-libro» &&
  modeloFielAlCorpus modelo_ley_en_beneficio_de_las_instituciones_educativas_fiscales_del_pai LeyesEc.Corpus.«ley-en-beneficio-de-las-instituciones-educativas-fiscales-del-pai» &&
  modeloFielAlCorpus modelo_ley_especial_de_electrificacion_rural_y_urbano_marginal_leeryu LeyesEc.Corpus.«ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu» &&
  modeloFielAlCorpus modelo_ley_especial_para_la_construccion_del_museo_del_banco_central_del LeyesEc.Corpus.«ley-especial-para-la-construccion-del-museo-del-banco-central-del» &&
  modeloFielAlCorpus modelo_ley_general_de_los_servicios_postales LeyesEc.Corpus.«ley-general-de-los-servicios-postales» &&
  modeloFielAlCorpus modelo_ley_organica_de_agrobiodiversidad_semillas_y_fomento_de_la_agricultura_sustentable LeyesEc.Corpus.«ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable» &&
  modeloFielAlCorpus modelo_ley_organica_de_alimentacion_escolar LeyesEc.Corpus.«ley-organica-de-alimentacion-escolar» &&
  modeloFielAlCorpus modelo_ley_organica_de_aviacion_civil LeyesEc.Corpus.«ley-organica-de-aviacion-civil» &&
  modeloFielAlCorpus modelo_ley_organica_de_competitividad_energetica LeyesEc.Corpus.«ley-organica-de-competitividad-energetica» &&
  modeloFielAlCorpus modelo_ley_organica_de_comunicacion LeyesEc.Corpus.«ley-organica-de-comunicacion» &&
  modeloFielAlCorpus modelo_ley_organica_de_cuidados_paliativos LeyesEc.Corpus.«ley-organica-de-cuidados-paliativos» &&
  modeloFielAlCorpus modelo_ley_organica_de_cultura LeyesEc.Corpus.«ley-organica-de-cultura»

theorem shard02_fiel_al_corpus :
    shard02FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A6.Normas02
