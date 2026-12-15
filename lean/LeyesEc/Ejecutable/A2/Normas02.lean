-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C10
import LeyesEc.Corpus.C11
import LeyesEc.Corpus.C12
import LeyesEc.Corpus.C13

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A2.Normas02

open LeyesEc.Ejecutable

def modelo_ley_de_amparo_laboral_de_la_mujer : ModeloNorma :=
  { slug := "ley-de-amparo-laboral-de-la-mujer"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 5
    articulosEjecutables := ["art-5"]
    articulosL4 := ["art-1", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-amparo-laboral-de-la-mujer:art-5:001", "art-5", .sancion, "empleador", .otra, (some ⟨.ge, 20, 1⟩), (some ⟨.le, 100, 1⟩), false, false, "rango"⟩
    ]
  }

def modelo_ley_de_cuentas_de_menores_beneficiarios_del_iess : ModeloNorma :=
  { slug := "ley-de-cuentas-de-menores-beneficiarios-del-iess"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 4
    totalUnidadesVigentes := 4
    articulosEjecutables := ["disposicion-transitoria-unica"]
    articulosL4 := ["art-1", "art-2"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-cuentas-de-menores-beneficiarios-del-iess:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "persona_natural", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelo_ley_de_defensa_de_los_profesionales_en_nutricion_y_dietetica : ModeloNorma :=
  { slug := "ley-de-defensa-de-los-profesionales-en-nutricion-y-dietetica"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 14
    totalUnidadesVigentes := 14
    articulosEjecutables := ["art-5", "art-6"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-7", "art-8", "art-9", "art-10"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-defensa-de-los-profesionales-en-nutricion-y-dietetica:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-defensa-de-los-profesionales-en-nutricion-y-dietetica:art-6:001", "art-6", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩
    ]
  }

def modelo_ley_de_defensa_del_artesano : ModeloNorma :=
  { slug := "ley-de-defensa-del-artesano"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 28
    totalUnidadesVigentes := 27
    articulosEjecutables := ["art-2", "art-3", "art-5", "art-6", "art-7", "art-10", "art-21", "disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-4", "art-8", "art-9", "art-11", "art-12", "art-13", "art-14", "art-16", "art-17", "art-18", "art-19", "art-20", "art-22", "art-23", "disposicion-general-unica"]
    articulosEstructurales := ["art-24", "disposicion-transitoria-tercera"]
    reglas := [
      ⟨"ley-de-defensa-del-artesano:art-2:001", "art-2", .tasa, "trabajador", .puntosBase, none, (some ⟨.le, 2500, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-defensa-del-artesano:art-3:001", "art-3", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-defensa-del-artesano:art-5:001", "art-5", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-defensa-del-artesano:art-6:001", "art-6", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-defensa-del-artesano:art-7:001", "art-7", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-defensa-del-artesano:art-7:002", "art-7", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-defensa-del-artesano:art-10:001", "art-10", .tasa, "trabajador", .puntosBase, none, (some ⟨.le, 6000, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-de-defensa-del-artesano:art-21:001", "art-21", .tasa, "general", .puntosBase, (some ⟨.eq, 800, 1⟩), (some ⟨.eq, 800, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-defensa-del-artesano:art-21:002", "art-21", .tasa, "administracion", .puntosBase, (some ⟨.eq, 1300, 1⟩), (some ⟨.eq, 1300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-defensa-del-artesano:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-defensa-del-artesano:disposicion-transitoria-primera:002", "disposicion-transitoria-primera", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-defensa-del-artesano:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelo_ley_de_defensa_profesional_de_graduados_en_pedagogia : ModeloNorma :=
  { slug := "ley-de-defensa-profesional-de-graduados-en-pedagogia"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 8
    totalUnidadesVigentes := 8
    articulosEjecutables := ["art-4", "art-5"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-6"]
    articulosEstructurales := ["art-7", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-defensa-profesional-de-graduados-en-pedagogia:art-4:001", "art-4", .plazo, "general", .anios, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-defensa-profesional-de-graduados-en-pedagogia:art-5:001", "art-5", .tasa, "general", .puntosBase, (some ⟨.ge, 2000, 1⟩), none, false, true, "al menos"⟩
    ]
  }

def modelo_ley_de_defensa_profesional_de_medicos_veterinarios : ModeloNorma :=
  { slug := "ley-de-defensa-profesional-de-medicos-veterinarios"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_defensa_profesional_de_odontologos_y_mecanicos_dentales : ModeloNorma :=
  { slug := "ley-de-defensa-profesional-de-odontologos-y-mecanicos-dentales"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := ["art-1", "art-5", "art-6"]
    articulosL4 := ["art-2", "art-3", "art-7"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-defensa-profesional-de-odontologos-y-mecanicos-dentales:art-1:001", "art-1", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-defensa-profesional-de-odontologos-y-mecanicos-dentales:art-5:001", "art-5", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-de-defensa-profesional-de-odontologos-y-mecanicos-dentales:art-6:001", "art-6", .sancion, "general", .otra, (some ⟨.ge, 200, 1⟩), (some ⟨.le, 1000, 1⟩), false, false, "rango"⟩
    ]
  }

def modelo_ley_de_defensa_y_desarrollo_del_trabajador_autonomo_y_del_comerci : ModeloNorma :=
  { slug := "ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 19
    totalUnidadesVigentes := 18
    articulosEjecutables := ["art-3", "art-5", "art-9", "art-12", "art-13", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-6", "art-7", "art-8", "art-10", "art-14", "art-15"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci:art-3:001", "art-3", .umbral, "trabajador", .sbu, none, (some ⟨.le, 3600, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci:art-3:002", "art-3", .umbral, "trabajador", .sbu, none, (some ⟨.le, 3600, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci:art-5:001", "art-5", .obligacion, "trabajador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci:art-9:001", "art-9", .umbral, "trabajador", .sbu, none, (some ⟨.le, 2500, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci:art-12:001", "art-12", .prohibicion, "trabajador", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci:art-13:001", "art-13", .prohibicion, "trabajador", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "trabajador", .meses, none, (some ⟨.le, 12, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelo_ley_de_ejercicio_profesional_de_la_ingenieria_civil : ModeloNorma :=
  { slug := "ley-de-ejercicio-profesional-de-la-ingenieria-civil"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 15
    totalUnidadesVigentes := 15
    articulosEjecutables := ["art-4", "art-7", "art-9", "art-10", "art-12"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-5", "art-6", "art-8", "art-11", "art-13", "art-14"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-ejercicio-profesional-de-la-ingenieria-civil:art-4:001", "art-4", .sancion, "general", .meses, (some ⟨.ge, 6, 1⟩), (some ⟨.le, 12, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-ejercicio-profesional-de-la-ingenieria-civil:art-4:002", "art-4", .sancion, "general", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-ejercicio-profesional-de-la-ingenieria-civil:art-7:001", "art-7", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-ejercicio-profesional-de-la-ingenieria-civil:art-9:001", "art-9", .tasa, "general", .puntosBase, (some ⟨.eq, 8000, 1⟩), (some ⟨.eq, 8000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-ejercicio-profesional-de-la-ingenieria-civil:art-9:002", "art-9", .tasa, "general", .puntosBase, (some ⟨.eq, 400, 1⟩), (some ⟨.eq, 400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-ejercicio-profesional-de-la-ingenieria-civil:art-9:003", "art-9", .tasa, "general", .puntosBase, (some ⟨.ge, 9200, 1⟩), none, false, false, "como mínimo tras"⟩,
      ⟨"ley-de-ejercicio-profesional-de-la-ingenieria-civil:art-10:001", "art-10", .tasa, "general", .porMil, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-ejercicio-profesional-de-la-ingenieria-civil:art-12:001", "art-12", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_de_ejercicio_profesional_de_las_enfermeras_y_enfermeros_del_e : ModeloNorma :=
  { slug := "ley-de-ejercicio-profesional-de-las-enfermeras-y-enfermeros-del-e"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 20
    totalUnidadesVigentes := 20
    articulosEjecutables := ["art-4", "art-6", "art-12", "art-13", "disposicion-transitoria-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-5", "art-8", "art-9", "art-10", "art-11", "art-14"]
    articulosEstructurales := ["art-7", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-quinta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-ejercicio-profesional-de-las-enfermeras-y-enfermeros-del-e:art-4:001", "art-4", .obligacion, "trabajador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-ejercicio-profesional-de-las-enfermeras-y-enfermeros-del-e:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-ejercicio-profesional-de-las-enfermeras-y-enfermeros-del-e:art-12:001", "art-12", .sancion, "empleador", .otra, (some ⟨.ge, 5, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-de-ejercicio-profesional-de-las-enfermeras-y-enfermeros-del-e:art-13:001", "art-13", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-ejercicio-profesional-de-las-enfermeras-y-enfermeros-del-e:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "persona_natural", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_ejercicio_profesional_de_los_artistas_plasticos_del_ecuado : ModeloNorma :=
  { slug := "ley-de-ejercicio-profesional-de-los-artistas-plasticos-del-ecuado"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 11
    totalUnidadesVigentes := 11
    articulosEjecutables := ["art-7", "disposicion-transitoria-unica"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-8", "art-9", "art-10"]
    articulosEstructurales := []
    reglas := [
      ⟨"ley-de-ejercicio-profesional-de-los-artistas-plasticos-del-ecuado:art-7:001", "art-7", .tasa, "general", .puntosBase, (some ⟨.ge, 100, 1⟩), none, false, true, "no menor"⟩,
      ⟨"ley-de-ejercicio-profesional-de-los-artistas-plasticos-del-ecuado:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "general", .anios, (some ⟨.gt, 15, 1⟩), none, false, false, "más de"⟩
    ]
  }

def modelo_ley_de_ejercicio_profesional_de_los_choferes_profesionales : ModeloNorma :=
  { slug := "ley-de-ejercicio-profesional-de-los-choferes-profesionales"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 8
    totalUnidadesVigentes := 8
    articulosEjecutables := ["art-2", "art-5"]
    articulosL4 := ["art-1", "art-3", "art-4", "art-6", "art-7"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-ejercicio-profesional-de-los-choferes-profesionales:art-2:001", "art-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-ejercicio-profesional-de-los-choferes-profesionales:art-5:001", "art-5", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_de_ejercicio_profesional_de_los_doctores_y_profesionales_en_q : ModeloNorma :=
  { slug := "ley-de-ejercicio-profesional-de-los-doctores-y-profesionales-en-q"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 19
    totalUnidadesVigentes := 19
    articulosEjecutables := ["art-3", "art-5", "art-6", "art-7", "art-13", "art-15", "disposicion-final-unica"]
    articulosL4 := ["art-1", "art-4", "art-8", "art-9", "art-10", "art-11", "art-12", "art-14", "disposicion-general-unica"]
    articulosEstructurales := ["art-2", "disposicion-transitoria-unica", "disposicion-derogatoria-unica"]
    reglas := [
      ⟨"ley-de-ejercicio-profesional-de-los-doctores-y-profesionales-en-q:art-3:001", "art-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-ejercicio-profesional-de-los-doctores-y-profesionales-en-q:art-5:001", "art-5", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-ejercicio-profesional-de-los-doctores-y-profesionales-en-q:art-6:001", "art-6", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-ejercicio-profesional-de-los-doctores-y-profesionales-en-q:art-7:001", "art-7", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-de-ejercicio-profesional-de-los-doctores-y-profesionales-en-q:art-13:001", "art-13", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-ejercicio-profesional-de-los-doctores-y-profesionales-en-q:art-15:001", "art-15", .plazo, "general", .horas, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-ejercicio-profesional-de-los-doctores-y-profesionales-en-q:art-15:002", "art-15", .plazo, "general", .horas, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-ejercicio-profesional-de-los-doctores-y-profesionales-en-q:art-15:003", "art-15", .plazo, "administracion", .horas, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-ejercicio-profesional-de-los-doctores-y-profesionales-en-q:disposicion-final-unica:001", "disposicion-final-unica", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "hasta"⟩
    ]
  }

def modelo_ley_de_ejercicio_profesional_de_los_medicos_anestesiologos : ModeloNorma :=
  { slug := "ley-de-ejercicio-profesional-de-los-medicos-anestesiologos"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 13
    totalUnidadesVigentes := 13
    articulosEjecutables := ["art-1", "disposicion-transitoria-unica"]
    articulosL4 := ["art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12"]
    articulosEstructurales := []
    reglas := [
      ⟨"ley-de-ejercicio-profesional-de-los-medicos-anestesiologos:art-1:001", "art-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-ejercicio-profesional-de-los-medicos-anestesiologos:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_ejercicio_profesional_de_los_tecnologos_medicos : ModeloNorma :=
  { slug := "ley-de-ejercicio-profesional-de-los-tecnologos-medicos"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 13
    totalUnidadesVigentes := 12
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-7", "art-8", "art-9", "art-10"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_escalafon_para_medicos : ModeloNorma :=
  { slug := "ley-de-escalafon-para-medicos"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 20
    totalUnidadesVigentes := 18
    articulosEjecutables := ["art-5", "art-12", "art-14", "art-14-innum-1", "art-15"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-6", "art-7", "art-8", "art-9", "art-13", "art-16"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-escalafon-para-medicos:art-5:001", "art-5", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-para-medicos:art-12:001", "art-12", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-para-medicos:art-12:002", "art-12", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-para-medicos:art-12:003", "art-12", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-para-medicos:art-12:004", "art-12", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-para-medicos:art-14:001", "art-14", .tasa, "general", .puntosBase, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-para-medicos:art-14:002", "art-14", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-para-medicos:art-14:003", "art-14", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-para-medicos:art-14:004", "art-14", .tasa, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-para-medicos:art-14:005", "art-14", .tasa, "general", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-para-medicos:art-14-innum-1:001", "art-14-innum-1", .umbral, "general", .otra, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-para-medicos:art-15:001", "art-15", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_escalafon_y_sueldos_de_los_administradores_profesionales_d : ModeloNorma :=
  { slug := "ley-de-escalafon-y-sueldos-de-los-administradores-profesionales-d"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 15
    totalUnidadesVigentes := 15
    articulosEjecutables := ["art-5", "art-8", "art-12", "disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-6", "art-7", "art-9", "art-10", "art-11", "art-13"]
    articulosEstructurales := ["disposicion-transitoria-primera"]
    reglas := [
      ⟨"ley-de-escalafon-y-sueldos-de-los-administradores-profesionales-d:art-5:001", "art-5", .plazo, "administracion", .anios, (some ⟨.gt, 1, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-administradores-profesionales-d:art-8:001", "art-8", .umbral, "general", .otra, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-administradores-profesionales-d:art-8:002", "art-8", .tasa, "general", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-administradores-profesionales-d:art-12:001", "art-12", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-administradores-profesionales-d:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-administradores-profesionales-d:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-administradores-profesionales-d:disposicion-transitoria-segunda:003", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩
    ]
  }

def modelo_ley_de_escalafon_y_sueldos_de_los_arquitectos_del_ecuador : ModeloNorma :=
  { slug := "ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 25
    totalUnidadesVigentes := 25
    articulosEjecutables := ["art-9", "art-10", "art-14", "art-15", "art-16-innum-1", "disposicion-transitoria-segunda", "disposicion-transitoria-quinta", "ley-81--disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-11", "art-12", "art-13", "art-16", "ley-81--disposicion-transitoria-segunda"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador:art-9:001", "art-9", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador:art-10:001", "art-10", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador:art-14:001", "art-14", .umbral, "general", .otra, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador:art-15:001", "art-15", .tasa, "general", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador:art-15:002", "art-15", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador:art-16-innum-1:001", "art-16-innum-1", .tasa, "administracion", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador:ley-81--disposicion-transitoria-primera:001", "ley-81--disposicion-transitoria-primera", .umbral, "general", .otra, (some ⟨.ge, 7, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador:ley-81--disposicion-transitoria-primera:002", "ley-81--disposicion-transitoria-primera", .umbral, "general", .otra, (some ⟨.ge, 12, 1⟩), none, false, false, "al menos"⟩
    ]
  }

def modelo_ley_de_escalafon_y_sueldos_de_los_economistas_y_doctores_en_cienc : ModeloNorma :=
  { slug := "ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 17
    totalUnidadesVigentes := 17
    articulosEjecutables := ["art-5", "art-6", "art-8", "art-12", "disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-7", "art-9", "art-10", "art-11", "art-13", "art-14"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-tercera"]
    reglas := [
      ⟨"ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc:art-5:001", "art-5", .plazo, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc:art-8:001", "art-8", .umbral, "general", .otra, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc:art-8:002", "art-8", .tasa, "general", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc:art-8:003", "art-8", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc:art-12:001", "art-12", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc:disposicion-transitoria-segunda:003", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "no mayor de"⟩
    ]
  }

def modelo_ley_de_escalafon_y_sueldos_de_los_ingenieros_civiles_del_ecuador : ModeloNorma :=
  { slug := "ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 24
    totalUnidadesVigentes := 24
    articulosEjecutables := ["art-3", "art-8", "art-11", "art-12", "art-14", "art-15", "art-15-innum-1", "disposicion-transitoria-tercera", "disposicion-transitoria-segunda-2"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-5", "art-6", "art-7", "art-9", "art-10", "art-13", "art-16"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica", "disposicion-transitoria-primera-2", "disposicion-final-unica-2"]
    reglas := [
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador:art-3:001", "art-3", .obligacion, "empleador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador:art-8:001", "art-8", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador:art-11:001", "art-11", .umbral, "general", .otra, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador:art-11:002", "art-11", .tasa, "general", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador:art-12:001", "art-12", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador:art-14:001", "art-14", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador:art-15:001", "art-15", .tasa, "administracion", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador:art-15-innum-1:001", "art-15-innum-1", .plazo, "institucion_financiera", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador:disposicion-transitoria-segunda-2:001", "disposicion-transitoria-segunda-2", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_de_escalafon_y_sueldos_de_los_ingenieros_en_geologia_minas_y : ModeloNorma :=
  { slug := "ley-de-escalafon-y-sueldos-de-los-ingenieros-en-geologia-minas-y"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 18
    totalUnidadesVigentes := 18
    articulosEjecutables := ["art-8", "art-12", "disposicion-transitoria-segunda", "disposicion-transitoria-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-9", "art-10", "art-11", "art-13"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-en-geologia-minas-y:art-8:001", "art-8", .umbral, "general", .otra, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-en-geologia-minas-y:art-8:002", "art-8", .tasa, "general", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-en-geologia-minas-y:art-12:001", "art-12", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-en-geologia-minas-y:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-en-geologia-minas-y:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-en-geologia-minas-y:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_escalafon_y_sueldos_de_los_ingenieros_quimicos_del_ecuador : ModeloNorma :=
  { slug := "ley-de-escalafon-y-sueldos-de-los-ingenieros-quimicos-del-ecuador"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 16
    totalUnidadesVigentes := 16
    articulosEjecutables := ["art-5", "art-8", "art-13", "disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-6", "art-7", "art-9", "art-10", "art-11", "art-12", "art-14"]
    articulosEstructurales := ["disposicion-transitoria-primera"]
    reglas := [
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-quimicos-del-ecuador:art-5:001", "art-5", .plazo, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-quimicos-del-ecuador:art-8:001", "art-8", .umbral, "general", .otra, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-quimicos-del-ecuador:art-8:002", "art-8", .tasa, "general", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-quimicos-del-ecuador:art-13:001", "art-13", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-quimicos-del-ecuador:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-escalafon-y-sueldos-de-los-ingenieros-quimicos-del-ecuador:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩
    ]
  }

def modelo_ley_de_escalafon_y_sueldos_del_periodista_profesional : ModeloNorma :=
  { slug := "ley-de-escalafon-y-sueldos-del-periodista-profesional"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 16
    totalUnidadesVigentes := 16
    articulosEjecutables := ["art-5", "art-7", "art-11", "disposicion-transitoria-primera", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-6", "art-8", "art-9", "art-10", "art-12"]
    articulosEstructurales := ["disposicion-transitoria-segunda"]
    reglas := [
      ⟨"ley-de-escalafon-y-sueldos-del-periodista-profesional:art-5:001", "art-5", .plazo, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-de-escalafon-y-sueldos-del-periodista-profesional:art-7:001", "art-7", .umbral, "general", .otra, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-del-periodista-profesional:art-7:002", "art-7", .tasa, "general", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-del-periodista-profesional:art-11:001", "art-11", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-escalafon-y-sueldos-del-periodista-profesional:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-del-periodista-profesional:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-escalafon-y-sueldos-del-periodista-profesional:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_de_extension_del_seguro_social_campesino : ModeloNorma :=
  { slug := "ley-de-extension-del-seguro-social-campesino"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 19
    totalUnidadesVigentes := 18
    articulosEjecutables := ["art-3", "art-4", "art-6", "art-7", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"]
    articulosL4 := ["art-1", "art-2", "art-5", "art-8", "art-9", "art-10", "art-11", "art-14", "art-15", "art-16"]
    articulosEstructurales := ["art-13"]
    reglas := [
      ⟨"ley-de-extension-del-seguro-social-campesino:art-3:001", "art-3", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:art-3:002", "art-3", .tasa, "general", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:art-4:001", "art-4", .plazo, "general", .anios, (some ⟨.eq, 65, 1⟩), (some ⟨.eq, 65, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:art-4:002", "art-4", .umbral, "general", .anios, none, (some ⟨.le, 70, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:art-4:003", "art-4", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:art-4:004", "art-4", .umbral, "general", .anios, (some ⟨.eq, 71, 1⟩), (some ⟨.eq, 71, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:art-4:005", "art-4", .plazo, "general", .anios, (some ⟨.eq, 9, 1⟩), (some ⟨.eq, 9, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:art-4:006", "art-4", .umbral, "general", .anios, (some ⟨.eq, 72, 1⟩), (some ⟨.eq, 72, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:art-4:007", "art-4", .plazo, "general", .anios, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:art-4:008", "art-4", .umbral, "general", .anios, (some ⟨.eq, 73, 1⟩), (some ⟨.eq, 73, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:art-4:009", "art-4", .plazo, "general", .anios, (some ⟨.eq, 7, 1⟩), (some ⟨.eq, 7, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:art-4:010", "art-4", .umbral, "general", .anios, (some ⟨.eq, 74, 1⟩), (some ⟨.eq, 74, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:art-4:011", "art-4", .plazo, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:art-4:012", "art-4", .umbral, "general", .anios, (some ⟨.ge, 75, 1⟩), none, false, false, "en adelante"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:art-4:013", "art-4", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:art-6:001", "art-6", .tasa, "administracion", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:art-6:002", "art-6", .tasa, "administracion", .puntosBase, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:art-6:003", "art-6", .tasa, "general", .puntosBase, (some ⟨.eq, 35, 1⟩), (some ⟨.eq, 35, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:art-6:004", "art-6", .tasa, "empleador", .puntosBase, (some ⟨.eq, 35, 1⟩), (some ⟨.eq, 35, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:art-6:005", "art-6", .tasa, "trabajador", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:art-7:001", "art-7", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:disposicion-transitoria-primera:002", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 6250, 1⟩), (some ⟨.eq, 6250, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .umbral, "general", .otra, (some ⟨.eq, 100000000, 1⟩), (some ⟨.eq, 100000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-extension-del-seguro-social-campesino:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_de_financiamiento_de_las_centrales_sindicales : ModeloNorma :=
  { slug := "ley-de-financiamiento-de-las-centrales-sindicales"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 3
    totalUnidadesVigentes := 3
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2"]
    articulosEstructurales := ["art-3"]
    reglas := []
  }

def modelo_ley_de_incremento_de_las_pensiones_jubilares_del_instituto_ecuato : ModeloNorma :=
  { slug := "ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 11
    totalUnidadesVigentes := 11
    articulosEjecutables := ["art-1", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"]
    articulosL4 := ["art-3", "art-4", "disposicion-general-tercera"]
    articulosEstructurales := ["art-2", "disposicion-transitoria-primera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato:art-1:001", "art-1", .umbral, "general", .centavosUsd, none, (some ⟨.le, 20000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato:art-1:002", "art-1", .umbral, "general", .centavosUsd, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato:art-1:003", "art-1", .umbral, "general", .centavosUsd, (some ⟨.ge, 20001, 1⟩), (some ⟨.le, 30000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato:art-1:004", "art-1", .umbral, "general", .centavosUsd, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato:art-1:005", "art-1", .umbral, "general", .centavosUsd, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato:art-1:006", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato:disposicion-general-primera:001", "disposicion-general-primera", .prohibicion, "persona_natural", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato:disposicion-general-segunda:001", "disposicion-general-segunda", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "rótulo máximo"⟩,
      ⟨"ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "persona_natural", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "institucion_financiera", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_jubilacion_especial_de_los_trabajadores_de_la_industria_de : ModeloNorma :=
  { slug := "ley-de-jubilacion-especial-de-los-trabajadores-de-la-industria-de"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 0
    articulosEjecutables := []
    articulosL4 := []
    articulosEstructurales := []
    reglas := []
  }

def modelo_ley_de_los_administradores_profesionales_del_ecuador : ModeloNorma :=
  { slug := "ley-de-los-administradores-profesionales-del-ecuador"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 13
    totalUnidadesVigentes := 13
    articulosEjecutables := ["art-3", "art-4"]
    articulosL4 := ["art-1", "art-2", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"]
    articulosEstructurales := ["art-11", "disposicion-transitoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-los-administradores-profesionales-del-ecuador:art-3:001", "art-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-los-administradores-profesionales-del-ecuador:art-4:001", "art-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_de_pasantias_en_el_sector_empresarial : ModeloNorma :=
  { slug := "ley-de-pasantias-en-el-sector-empresarial"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 11
    totalUnidadesVigentes := 11
    articulosEjecutables := ["art-3", "art-6", "art-7", "art-9"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-5", "art-7-1", "art-8"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-pasantias-en-el-sector-empresarial:art-3:001", "art-3", .plazo, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-de-pasantias-en-el-sector-empresarial:art-6:001", "art-6", .plazo, "general", .horas, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-pasantias-en-el-sector-empresarial:art-6:002", "art-6", .plazo, "general", .dias, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-pasantias-en-el-sector-empresarial:art-7:001", "art-7", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-de-pasantias-en-el-sector-empresarial:art-7:002", "art-7", .tasa, "general", .puntosBase, (some ⟨.ge, 10000, 3⟩), none, false, false, "no menor"⟩,
      ⟨"ley-de-pasantias-en-el-sector-empresarial:art-9:001", "art-9", .sancion, "general", .meses, (some ⟨.ge, 6, 1⟩), (some ⟨.le, 24, 1⟩), false, false, "rango"⟩
    ]
  }

def modelo_ley_de_seguridad_social : ModeloNorma :=
  { slug := "ley-de-seguridad-social"
    area := .a2LaboralSeguridadSocial
    totalUnidadesCorpus := 412
    totalUnidadesVigentes := 366
    articulosEjecutables := ["art-1-1", "art-6", "art-10", "art-12", "art-14", "art-15", "art-16", "art-24", "art-25", "art-28", "art-28-2", "art-29", "art-33", "art-37", "art-41", "art-42", "art-44", "art-49", "art-50", "art-52", "art-53", "art-54", "art-62-innum-1", "art-63", "art-65", "art-73", "art-74", "art-85", "art-87", "art-88", "art-91", "art-93", "art-94", "art-95", "art-97", "art-98", "art-99", "art-102", "art-105", "art-106", "art-107", "art-113", "art-115", "art-116", "art-117", "art-120", "art-121", "art-126", "art-128", "art-129", "art-132", "art-134", "art-139", "art-142", "art-144", "art-146", "art-147", "art-148", "art-149", "art-158", "art-159", "art-162", "art-163", "art-164", "art-168", "art-169", "art-170", "art-172", "art-177", "art-178", "art-180", "art-181", "art-185", "art-186", "art-189", "art-191", "art-195", "art-197", "art-199", "art-200", "art-201", "art-202", "art-203", "art-206", "art-218", "art-219-innum-1", "art-219-innum-2", "art-219-innum-5", "art-219-innum-6", "art-219-innum-7", "art-219-innum-8", "art-219-innum-9", "art-219-innum-10", "art-219-innum-11", "art-219-innum-12", "art-219-innum-13", "art-219-innum-15", "art-219-innum-16", "art-219-innum-17", "art-220-1", "art-221", "art-223", "art-228", "art-229", "art-231", "art-234", "art-235", "art-237", "art-238", "art-239", "art-242", "art-247", "art-248", "art-275", "art-275-innum-2", "art-275-innum-3", "art-275-innum-4", "art-275-innum-6", "art-275-innum-7", "disposicion-general-segunda", "art-280", "art-282", "art-283-innum-1", "art-285", "art-287", "art-296", "art-307", "disposicion-general-unica", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-decima", "disposicion-transitoria-decimoprimera", "disposicion-transitoria-decimotercera", "disposicion-transitoria-decimocuarta", "disposicion-transitoria-decimoquinta", "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesimo-tercera", "disposicion-transitoria-primera-3", "disposicion-transitoria-segunda-3", "disposicion-transitoria-quinta-2", "disposicion-transitoria-sexta-2", "disposicion-transitoria-primera-4", "disposicion-transitoria-primera-5", "disposicion-transitoria-segunda-5", "disposicion-transitoria-primera-6", "disposicion-transitoria-segunda-6", "disposicion-transitoria-tercera-5", "disposicion-general-primera-3", "disposicion-transitoria-segunda-7", "disposicion-transitoria-tercera-6"]
    articulosL4 := ["art-1", "art-3", "art-4", "art-5", "art-7", "art-8", "art-11", "art-13", "art-15-1", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-26", "art-27", "art-28-3", "art-30", "art-31", "art-32", "art-34", "art-35", "art-36", "art-39", "art-40", "art-43", "art-45", "art-51", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61", "art-62", "art-62-innum-2", "art-64", "art-66", "art-67", "art-68", "art-69", "art-70", "art-71", "art-72", "art-75", "art-76", "art-77", "art-79", "art-80", "art-81", "art-82", "art-83", "art-84", "art-86", "art-89", "art-90", "art-92", "art-96", "art-100", "art-101", "art-104", "art-108", "art-110", "art-111", "art-112", "art-114", "art-118", "art-119", "art-122", "art-123", "art-124", "art-125", "art-127", "art-130", "art-131", "art-133", "art-136", "art-137", "art-138", "art-140", "art-141", "art-143", "art-145", "art-150", "art-151", "art-152", "art-153", "art-154", "art-155", "art-156", "art-157", "art-160", "art-161", "art-165", "art-166", "art-171", "art-173", "art-179", "art-182", "art-183", "art-184", "art-187", "art-188", "art-190", "art-192", "art-193", "art-194", "art-196", "art-198", "art-205", "art-207", "art-208", "art-209", "art-210", "art-211", "art-212", "art-213", "art-214", "art-215", "art-216", "art-217", "art-219", "art-219-innum-3", "art-219-innum-4", "art-219-innum-14", "art-220", "art-224", "art-225", "art-226", "art-227", "art-230", "art-232", "art-233", "art-236", "art-240", "art-241", "art-243", "art-244", "art-245", "art-246", "art-247-1", "art-249", "art-250", "art-251", "art-252", "art-253", "art-254", "art-274", "art-275-innum-1", "art-275-innum-5", "art-275-innum-8", "art-275-innum-9", "art-275-innum-10", "art-275-1", "disposicion-general-primera", "disposicion-general-tercera", "art-279", "art-280-innum-1", "art-281", "art-283-innum-4", "art-284", "art-286", "art-288", "art-289", "art-290", "art-291", "art-292", "art-293", "art-294", "art-295", "art-297", "art-298", "art-299", "art-300", "art-301", "art-302", "art-303", "art-304", "art-305", "art-306", "art-308", "disposicion-especial-unica", "disposicion-general-primera-2", "disposicion-general-segunda-2", "disposicion-general-unica-2", "disposicion-general-segunda-3", "disposicion-general-tercera-2"]
    articulosEstructurales := ["art-38", "art-174", "art-175", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decimosegunda", "disposicion-transitoria-decimoseptima", "disposicion-transitoria-decimonovena", "disposicion-transitoria-vigesimo-primera", "disposicion-transitoria-primera-2", "disposicion-transitoria-segunda-2", "disposicion-transitoria-tercera-2", "disposicion-transitoria-unica-2", "disposicion-transitoria-tercera-3", "disposicion-transitoria-cuarta-2", "disposicion-transitoria-unica-3", "disposicion-transitoria-segunda-4", "disposicion-transitoria-tercera-4", "disposicion-transitoria-cuarta-3", "disposicion-transitoria-quinta-3", "disposicion-transitoria-cuarta-4", "disposicion-transitoria-primera-7"]
    reglas := [
      ⟨"ley-de-seguridad-social:art-1-1:001", "art-1-1", .plazo, "juez", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-6:001", "art-6", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-10:001", "art-10", .umbral, "beneficiario", .anios, none, (some ⟨.le, 18, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-seguridad-social:art-12:001", "art-12", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-14:001", "art-14", .umbral, "empleador", .anios, none, (some ⟨.lt, 18, 1⟩), false, false, "menor"⟩,
      ⟨"ley-de-seguridad-social:art-14:002", "art-14", .tasa, "trabajador", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-15:001", "art-15", .tasa, "general", .puntosBase, (some ⟨.ge, 200, 1⟩), (some ⟨.le, 300, 1⟩), false, true, "rango"⟩,
      ⟨"ley-de-seguridad-social:art-16:001", "art-16", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-seguridad-social:art-24:001", "art-24", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-24:002", "art-24", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:art-25:001", "art-25", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-28:001", "art-28", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-28-2:001", "art-28-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-29:001", "art-29", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-de-seguridad-social:art-33:001", "art-33", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-seguridad-social:art-37:001", "art-37", .plazo, "persona_natural", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"ley-de-seguridad-social:art-41:001", "art-41", .plazo, "general", .diasHabiles, none, (some ⟨.le, 8, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:art-41:002", "art-41", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-seguridad-social:art-42:001", "art-42", .plazo, "general", .anios, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-44:001", "art-44", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-49:001", "art-49", .prohibicion, "persona_natural", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-seguridad-social:art-50:001", "art-50", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-52:001", "art-52", .tasa, "empleador", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-52:002", "art-52", .tasa, "empleador", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-53:001", "art-53", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-54:001", "art-54", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-seguridad-social:art-62-innum-1:001", "art-62-innum-1", .plazo, "general", .anios, none, (some ⟨.le, 25, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-seguridad-social:art-62-innum-1:002", "art-62-innum-1", .plazo, "general", .anios, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-62-innum-1:003", "art-62-innum-1", .plazo, "trabajador", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-seguridad-social:art-63:001", "art-63", .umbral, "trabajador", .sbu, none, (some ⟨.le, 6000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-seguridad-social:art-63:002", "art-63", .plazo, "trabajador", .otra, (some ⟨.ge, 26, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"ley-de-seguridad-social:art-63:003", "art-63", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-seguridad-social:art-65:001", "art-65", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-73:001", "art-73", .plazo, "empleador", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:art-73:002", "art-73", .plazo, "empleador", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:art-73:003", "art-73", .plazo, "trabajador", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:art-73:004", "art-73", .plazo, "empleador", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:art-74:001", "art-74", .plazo, "general", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:art-85:001", "art-85", .plazo, "persona_natural", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:art-85:002", "art-85", .tasa, "institucion_financiera", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-87:001", "art-87", .obligacion, "trabajador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-88:001", "art-88", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-88:002", "art-88", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-seguridad-social:art-91:001", "art-91", .prohibicion, "empleador", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-seguridad-social:art-93:001", "art-93", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-94:001", "art-94", .plazo, "empleador", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-94:002", "art-94", .plazo, "empleador", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-seguridad-social:art-95:001", "art-95", .plazo, "empleador", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:art-97:001", "art-97", .plazo, "persona_natural", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:art-98:001", "art-98", .plazo, "general", .dias, (some ⟨.gt, 90, 1⟩), none, false, true, "más de"⟩,
      ⟨"ley-de-seguridad-social:art-99:001", "art-99", .plazo, "persona_natural", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-102:001", "art-102", .umbral, "administracion", .anios, none, (some ⟨.le, 18, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-seguridad-social:art-105:001", "art-105", .umbral, "general", .anios, none, (some ⟨.le, 18, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-seguridad-social:art-106:001", "art-106", .tasa, "empleador", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-106:002", "art-106", .plazo, "empleador", .dias, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-107:001", "art-107", .plazo, "beneficiario", .meses, none, (some ⟨.le, 2, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-de-seguridad-social:art-113:001", "art-113", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-115:001", "art-115", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-116:001", "art-116", .obligacion, "beneficiario", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-117:001", "art-117", .tasa, "beneficiario", .puntosBase, none, (some ⟨.le, 1000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-seguridad-social:art-117:002", "art-117", .umbral, "beneficiario", .anios, none, (some ⟨.le, 18, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-seguridad-social:art-120:001", "art-120", .tasa, "general", .puntosBase, (some ⟨.eq, 400, 1⟩), (some ⟨.eq, 400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-121:001", "art-121", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-126:001", "art-126", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-de-seguridad-social:art-128:001", "art-128", .plazo, "general", .meses, (some ⟨.ge, 3, 1⟩), none, false, true, "no menor"⟩,
      ⟨"ley-de-seguridad-social:art-129:001", "art-129", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-132:001", "art-132", .plazo, "general", .meses, none, (some ⟨.le, 2, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-de-seguridad-social:art-134:001", "art-134", .tasa, "general", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-134:002", "art-134", .tasa, "general", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-134:003", "art-134", .umbral, "general", .anios, (some ⟨.ge, 65, 1⟩), (some ⟨.le, 70, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-seguridad-social:art-134:004", "art-134", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-134:005", "art-134", .umbral, "general", .anios, (some ⟨.gt, 70, 1⟩), none, false, false, "después de"⟩,
      ⟨"ley-de-seguridad-social:art-134:006", "art-134", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-134:007", "art-134", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "no menos de"⟩,
      ⟨"ley-de-seguridad-social:art-134:008", "art-134", .tasa, "beneficiario", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-134:009", "art-134", .umbral, "general", .centavosUsd, (some ⟨.ge, 10000, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-de-seguridad-social:art-139:001", "art-139", .tasa, "general", .puntosBase, (some ⟨.eq, 400, 1⟩), (some ⟨.eq, 400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-142:001", "art-142", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-144:001", "art-144", .plazo, "trabajador", .dias, none, (some ⟨.lt, 30, 1⟩), false, true, "menor"⟩,
      ⟨"ley-de-seguridad-social:art-146:001", "art-146", .obligacion, "trabajador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-147:001", "art-147", .obligacion, "empleador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-148:001", "art-148", .obligacion, "empleador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-149:001", "art-149", .tasa, "empleador", .puntosBase, (some ⟨.eq, 2500, 3⟩), (some ⟨.eq, 2500, 3⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-158:001", "art-158", .tasa, "empleador", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-159:001", "art-159", .tasa, "beneficiario", .puntosBase, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-162:001", "art-162", .tasa, "general", .puntosBase, (some ⟨.eq, 400, 1⟩), (some ⟨.eq, 400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-163:001", "art-163", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-164:001", "art-164", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-168:001", "art-168", .tasa, "general", .puntosBase, (some ⟨.eq, 400, 1⟩), (some ⟨.eq, 400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-169:001", "art-169", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-170:001", "art-170", .umbral, "trabajador", .anios, none, (some ⟨.lt, 40, 1⟩), false, false, "menor"⟩,
      ⟨"ley-de-seguridad-social:art-170:002", "art-170", .plazo, "trabajador", .anios, (some ⟨.ge, 40, 1⟩), (some ⟨.le, 49, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-seguridad-social:art-170:003", "art-170", .umbral, "trabajador", .anios, (some ⟨.gt, 40, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-de-seguridad-social:art-170:004", "art-170", .umbral, "trabajador", .anios, (some ⟨.gt, 50, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-de-seguridad-social:art-172:001", "art-172", .umbral, "general", .anios, none, (some ⟨.lt, 40, 1⟩), false, false, "menor"⟩,
      ⟨"ley-de-seguridad-social:art-177:001", "art-177", .umbral, "empleador", .centavosUsd, (some ⟨.gt, 50000, 1⟩), none, false, true, "exceder"⟩,
      ⟨"ley-de-seguridad-social:art-178:001", "art-178", .umbral, "beneficiario", .centavosUsd, (some ⟨.eq, 16500, 1⟩), (some ⟨.eq, 16500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-180:001", "art-180", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-181:001", "art-181", .umbral, "general", .centavosUsd, none, (some ⟨.le, 16500, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-de-seguridad-social:art-185:001", "art-185", .umbral, "beneficiario", .anios, (some ⟨.ge, 60, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-de-seguridad-social:art-186:001", "art-186", .plazo, "beneficiario", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:art-186:002", "art-186", .tasa, "trabajador", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social:art-189:001", "art-189", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-seguridad-social:art-191:001", "art-191", .obligacion, "beneficiario", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-195:001", "art-195", .umbral, "beneficiario", .anios, none, (some ⟨.le, 18, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-seguridad-social:art-197:001", "art-197", .plazo, "beneficiario", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:art-199:001", "art-199", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-199:002", "art-199", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-200:001", "art-200", .tasa, "beneficiario", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-201:001", "art-201", .umbral, "beneficiario", .anios, (some ⟨.ge, 60, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-de-seguridad-social:art-201:002", "art-201", .tasa, "beneficiario", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-202:001", "art-202", .tasa, "beneficiario", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-202:002", "art-202", .plazo, "beneficiario", .anios, (some ⟨.gt, 5, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-de-seguridad-social:art-203:001", "art-203", .tasa, "beneficiario", .puntosBase, (some ⟨.eq, 6500, 1⟩), (some ⟨.eq, 6500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-206:001", "art-206", .umbral, "general", .centavosUsd, (some ⟨.gt, 16500, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-de-seguridad-social:art-206:002", "art-206", .umbral, "general", .centavosUsd, none, (some ⟨.le, 50000, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-seguridad-social:art-218:001", "art-218", .tasa, "general", .puntosBase, (some ⟨.eq, 4500, 1⟩), (some ⟨.eq, 4500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-1:001", "art-219-innum-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-2:001", "art-219-innum-2", .umbral, "general", .sbu, none, (some ⟨.lt, 50, 1⟩), false, false, "inferior"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-2:002", "art-219-innum-2", .umbral, "general", .sbu, (some ⟨.eq, 25, 1⟩), (some ⟨.eq, 25, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-2:003", "art-219-innum-2", .umbral, "general", .sbu, (some ⟨.ge, 50, 1⟩), (some ⟨.lt, 100, 1⟩), false, false, "igual o mayor"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-2:004", "art-219-innum-2", .umbral, "general", .sbu, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-2:005", "art-219-innum-2", .umbral, "general", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.lt, 150, 1⟩), false, false, "igual o mayor"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-2:006", "art-219-innum-2", .umbral, "general", .sbu, (some ⟨.eq, 75, 1⟩), (some ⟨.eq, 75, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-2:007", "art-219-innum-2", .umbral, "general", .sbu, (some ⟨.ge, 150, 1⟩), none, false, false, "igual o mayor"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-2:008", "art-219-innum-2", .tasa, "general", .puntosBase, (some ⟨.ge, 10000, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-5:001", "art-219-innum-5", .umbral, "general", .anios, (some ⟨.ge, 15, 1⟩), (some ⟨.le, 25, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-5:002", "art-219-innum-5", .umbral, "general", .anios, (some ⟨.ge, 26, 1⟩), (some ⟨.le, 45, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-5:003", "art-219-innum-5", .umbral, "general", .anios, (some ⟨.ge, 46, 1⟩), none, false, false, "desde"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-6:001", "art-219-innum-6", .umbral, "general", .sbu, none, (some ⟨.lt, 50, 1⟩), false, false, "inferior"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-6:002", "art-219-innum-6", .tasa, "general", .puntosBase, (some ⟨.eq, 8000, 1⟩), (some ⟨.eq, 8000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-6:003", "art-219-innum-6", .umbral, "general", .centavosUsd, (some ⟨.ge, 7000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-6:004", "art-219-innum-6", .umbral, "general", .sbu, (some ⟨.ge, 50, 1⟩), (some ⟨.lt, 100, 1⟩), false, false, "igual o mayor"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-6:005", "art-219-innum-6", .tasa, "general", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-6:006", "art-219-innum-6", .umbral, "general", .centavosUsd, (some ⟨.ge, 10600, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-6:007", "art-219-innum-6", .umbral, "general", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.lt, 150, 1⟩), false, false, "igual o mayor"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-6:008", "art-219-innum-6", .tasa, "general", .puntosBase, (some ⟨.eq, 5500, 1⟩), (some ⟨.eq, 5500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-6:009", "art-219-innum-6", .umbral, "general", .centavosUsd, (some ⟨.ge, 14600, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-6:010", "art-219-innum-6", .tasa, "general", .puntosBase, (some ⟨.ge, 15000, 1⟩), none, false, false, "igual o mayor"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-6:011", "art-219-innum-6", .tasa, "general", .puntosBase, (some ⟨.eq, 5500, 1⟩), (some ⟨.eq, 5500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-6:012", "art-219-innum-6", .umbral, "general", .centavosUsd, (some ⟨.ge, 19400, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-7:001", "art-219-innum-7", .umbral, "general", .sbu, none, (some ⟨.lt, 50, 1⟩), false, false, "inferior"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-7:002", "art-219-innum-7", .tasa, "general", .puntosBase, (some ⟨.eq, 9000, 1⟩), (some ⟨.eq, 9000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-7:003", "art-219-innum-7", .umbral, "general", .centavosUsd, (some ⟨.ge, 7900, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-7:004", "art-219-innum-7", .umbral, "general", .sbu, (some ⟨.ge, 50, 1⟩), (some ⟨.lt, 100, 1⟩), false, false, "igual o mayor"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-7:005", "art-219-innum-7", .tasa, "general", .puntosBase, (some ⟨.eq, 6500, 1⟩), (some ⟨.eq, 6500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-7:006", "art-219-innum-7", .umbral, "general", .centavosUsd, (some ⟨.ge, 11500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-7:007", "art-219-innum-7", .umbral, "general", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.lt, 150, 1⟩), false, false, "igual o mayor"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-7:008", "art-219-innum-7", .tasa, "general", .puntosBase, (some ⟨.eq, 6250, 1⟩), (some ⟨.eq, 6250, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-7:009", "art-219-innum-7", .umbral, "general", .centavosUsd, (some ⟨.ge, 16500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-7:010", "art-219-innum-7", .tasa, "general", .puntosBase, (some ⟨.ge, 15000, 1⟩), none, false, false, "igual o mayor"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-7:011", "art-219-innum-7", .tasa, "general", .puntosBase, (some ⟨.eq, 6250, 1⟩), (some ⟨.eq, 6250, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-7:012", "art-219-innum-7", .umbral, "general", .centavosUsd, (some ⟨.ge, 22100, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-8:001", "art-219-innum-8", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-9:001", "art-219-innum-9", .umbral, "general", .anios, (some ⟨.ge, 65, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-10:001", "art-219-innum-10", .umbral, "general", .sbu, none, (some ⟨.lt, 50, 1⟩), false, false, "inferior"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-10:002", "art-219-innum-10", .tasa, "general", .puntosBase, (some ⟨.eq, 9000, 1⟩), (some ⟨.eq, 9000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-10:003", "art-219-innum-10", .umbral, "general", .centavosUsd, (some ⟨.ge, 7900, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-10:004", "art-219-innum-10", .umbral, "general", .sbu, (some ⟨.ge, 50, 1⟩), (some ⟨.lt, 100, 1⟩), false, false, "igual o mayor"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-10:005", "art-219-innum-10", .tasa, "general", .puntosBase, (some ⟨.eq, 6500, 1⟩), (some ⟨.eq, 6500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-10:006", "art-219-innum-10", .umbral, "general", .centavosUsd, (some ⟨.ge, 11500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-10:007", "art-219-innum-10", .umbral, "general", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.lt, 150, 1⟩), false, false, "igual o mayor"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-10:008", "art-219-innum-10", .tasa, "general", .puntosBase, (some ⟨.eq, 6250, 1⟩), (some ⟨.eq, 6250, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-10:009", "art-219-innum-10", .tasa, "general", .puntosBase, (some ⟨.eq, 125, 1⟩), (some ⟨.eq, 125, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-10:010", "art-219-innum-10", .tasa, "general", .puntosBase, none, (some ⟨.le, 8500, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-10:011", "art-219-innum-10", .umbral, "general", .centavosUsd, (some ⟨.ge, 16500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-10:012", "art-219-innum-10", .tasa, "general", .puntosBase, (some ⟨.ge, 15000, 1⟩), none, false, false, "igual o mayor"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-10:013", "art-219-innum-10", .tasa, "general", .puntosBase, (some ⟨.eq, 6250, 1⟩), (some ⟨.eq, 6250, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-10:014", "art-219-innum-10", .tasa, "general", .puntosBase, (some ⟨.eq, 125, 1⟩), (some ⟨.eq, 125, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-10:015", "art-219-innum-10", .tasa, "general", .puntosBase, none, (some ⟨.le, 8500, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-10:016", "art-219-innum-10", .umbral, "general", .centavosUsd, (some ⟨.ge, 22100, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-11:001", "art-219-innum-11", .umbral, "general", .anios, (some ⟨.ge, 15, 1⟩), (some ⟨.le, 25, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-11:002", "art-219-innum-11", .umbral, "general", .anios, (some ⟨.ge, 26, 1⟩), (some ⟨.le, 45, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-11:003", "art-219-innum-11", .umbral, "general", .anios, (some ⟨.ge, 46, 1⟩), none, false, false, "desde"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-11:004", "art-219-innum-11", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-12:001", "art-219-innum-12", .umbral, "general", .sbu, none, (some ⟨.lt, 50, 1⟩), false, false, "inferior"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-12:002", "art-219-innum-12", .tasa, "general", .puntosBase, (some ⟨.eq, 8000, 1⟩), (some ⟨.eq, 8000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-12:003", "art-219-innum-12", .umbral, "general", .centavosUsd, (some ⟨.ge, 7000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-12:004", "art-219-innum-12", .umbral, "general", .sbu, (some ⟨.ge, 50, 1⟩), (some ⟨.lt, 100, 1⟩), false, false, "igual o mayor"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-12:005", "art-219-innum-12", .tasa, "general", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-12:006", "art-219-innum-12", .umbral, "general", .centavosUsd, (some ⟨.ge, 10600, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-12:007", "art-219-innum-12", .umbral, "general", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.lt, 150, 1⟩), false, false, "igual o mayor"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-12:008", "art-219-innum-12", .tasa, "general", .puntosBase, (some ⟨.eq, 5500, 1⟩), (some ⟨.eq, 5500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-12:009", "art-219-innum-12", .umbral, "general", .centavosUsd, (some ⟨.ge, 14600, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-12:010", "art-219-innum-12", .umbral, "general", .sbu, (some ⟨.ge, 150, 1⟩), none, false, false, "igual o mayor"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-12:011", "art-219-innum-12", .tasa, "general", .puntosBase, (some ⟨.eq, 5500, 1⟩), (some ⟨.eq, 5500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-12:012", "art-219-innum-12", .umbral, "general", .centavosUsd, (some ⟨.ge, 19400, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-13:001", "art-219-innum-13", .tasa, "beneficiario", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-13:002", "art-219-innum-13", .umbral, "general", .anios, none, (some ⟨.lt, 18, 1⟩), false, false, "menor"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-13:003", "art-219-innum-13", .tasa, "general", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-15:001", "art-219-innum-15", .plazo, "general", .anios, (some ⟨.eq, 18, 1⟩), (some ⟨.eq, 18, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-16:001", "art-219-innum-16", .plazo, "beneficiario", .meses, (some ⟨.ge, 12, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"ley-de-seguridad-social:art-219-innum-17:001", "art-219-innum-17", .umbral, "general", .sbu, (some ⟨.eq, 400, 1⟩), (some ⟨.eq, 400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-220-1:001", "art-220-1", .tasa, "administracion", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, true, "fracción de votos"⟩,
      ⟨"ley-de-seguridad-social:art-221:001", "art-221", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-223:001", "art-223", .umbral, "empleador", .centavosUsd, (some ⟨.gt, 50000, 1⟩), none, false, true, "exceder"⟩,
      ⟨"ley-de-seguridad-social:art-228:001", "art-228", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:art-229:001", "art-229", .umbral, "general", .anios, (some ⟨.ge, 60, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-de-seguridad-social:art-229:002", "art-229", .plazo, "general", .anios, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-229:003", "art-229", .tasa, "general", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-229:004", "art-229", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-231:001", "art-231", .umbral, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-231:002", "art-231", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-231:003", "art-231", .tasa, "general", .puntosBase, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-231:004", "art-231", .tasa, "empleador", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-231:005", "art-231", .tasa, "empleador", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-234:001", "art-234", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-234:002", "art-234", .tasa, "general", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-234:003", "art-234", .tasa, "general", .puntosBase, (some ⟨.eq, 7000, 1⟩), (some ⟨.eq, 7000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-234:004", "art-234", .tasa, "general", .puntosBase, (some ⟨.eq, 8000, 1⟩), (some ⟨.eq, 8000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-234:005", "art-234", .tasa, "general", .puntosBase, (some ⟨.eq, 9000, 1⟩), (some ⟨.eq, 9000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-234:006", "art-234", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-234:007", "art-234", .umbral, "general", .sbu, (some ⟨.ge, 50, 1⟩), none, false, false, "rótulo mínimo"⟩,
      ⟨"ley-de-seguridad-social:art-234:008", "art-234", .umbral, "general", .sbu, (some ⟨.ge, 50, 1⟩), none, false, false, "rótulo mínimo"⟩,
      ⟨"ley-de-seguridad-social:art-235:001", "art-235", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-237:001", "art-237", .tasa, "administracion", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-237:002", "art-237", .tasa, "administracion", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-237:003", "art-237", .tasa, "administracion", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-238:001", "art-238", .umbral, "general", .anios, (some ⟨.gt, 40, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-de-seguridad-social:art-238:002", "art-238", .umbral, "general", .anios, none, (some ⟨.lt, 50, 1⟩), false, false, "menor"⟩,
      ⟨"ley-de-seguridad-social:art-239:001", "art-239", .plazo, "general", .anios, (some ⟨.ge, 40, 1⟩), (some ⟨.le, 49, 1⟩), false, true, "rango"⟩,
      ⟨"ley-de-seguridad-social:art-242:001", "art-242", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-247:001", "art-247", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-seguridad-social:art-248:001", "art-248", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:art-275:001", "art-275", .plazo, "empleador", .anios, (some ⟨.gt, 1, 1⟩), none, false, true, "más de"⟩,
      ⟨"ley-de-seguridad-social:art-275-innum-2:001", "art-275-innum-2", .plazo, "general", .dias, (some ⟨.ge, 60, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-de-seguridad-social:art-275-innum-2:002", "art-275-innum-2", .plazo, "general", .dias, none, (some ⟨.le, 45, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-seguridad-social:art-275-innum-3:001", "art-275-innum-3", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-275-innum-4:001", "art-275-innum-4", .tasa, "empleador", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-275-innum-4:002", "art-275-innum-4", .tasa, "empleador", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-275-innum-6:001", "art-275-innum-6", .plazo, "beneficiario", .meses, none, (some ⟨.le, 12, 1⟩), false, true, "durante los últimos"⟩,
      ⟨"ley-de-seguridad-social:art-275-innum-7:001", "art-275-innum-7", .plazo, "general", .meses, none, (some ⟨.le, 5, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-seguridad-social:disposicion-general-segunda:001", "disposicion-general-segunda", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-280:001", "art-280", .tasa, "beneficiario", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-280:002", "art-280", .plazo, "general", .meses, (some ⟨.ge, 2, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-de-seguridad-social:art-280:003", "art-280", .tasa, "trabajador", .puntosBase, (some ⟨.eq, 833, 1⟩), (some ⟨.eq, 833, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-282:001", "art-282", .umbral, "empleador", .meses, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-283-innum-1:001", "art-283-innum-1", .plazo, "beneficiario", .dias, (some ⟨.ge, 60, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-de-seguridad-social:art-285:001", "art-285", .umbral, "general", .anios, none, (some ⟨.lt, 18, 1⟩), false, false, "menor"⟩,
      ⟨"ley-de-seguridad-social:art-287:001", "art-287", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-296:001", "art-296", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-seguridad-social:art-307:001", "art-307", .tasa, "administracion", .puntosBase, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:art-307:002", "art-307", .tasa, "general", .puntosBase, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-general-unica:001", "disposicion-general-unica", .tasa, "administracion", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .umbral, "general", .anios, (some ⟨.ge, 55, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-quinta:002", "disposicion-transitoria-quinta", .umbral, "general", .anios, (some ⟨.ge, 55, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-quinta:003", "disposicion-transitoria-quinta", .umbral, "general", .anios, (some ⟨.eq, 56, 1⟩), (some ⟨.eq, 56, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-quinta:004", "disposicion-transitoria-quinta", .umbral, "general", .anios, (some ⟨.eq, 57, 1⟩), (some ⟨.eq, 57, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-quinta:005", "disposicion-transitoria-quinta", .umbral, "general", .anios, (some ⟨.eq, 58, 1⟩), (some ⟨.eq, 58, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-quinta:006", "disposicion-transitoria-quinta", .umbral, "general", .anios, (some ⟨.eq, 59, 1⟩), (some ⟨.eq, 59, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-quinta:007", "disposicion-transitoria-quinta", .umbral, "general", .anios, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-decimoprimera:001", "disposicion-transitoria-decimoprimera", .plazo, "persona_natural", .meses, none, (some ⟨.le, 12, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-decimotercera:001", "disposicion-transitoria-decimotercera", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-decimocuarta:001", "disposicion-transitoria-decimocuarta", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-decimoquinta:001", "disposicion-transitoria-decimoquinta", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-vigesima:001", "disposicion-transitoria-vigesima", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-vigesima:002", "disposicion-transitoria-vigesima", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-vigesimo-tercera:001", "disposicion-transitoria-vigesimo-tercera", .tasa, "juez", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-vigesimo-tercera:002", "disposicion-transitoria-vigesimo-tercera", .plazo, "juez", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-vigesimo-tercera:003", "disposicion-transitoria-vigesimo-tercera", .tasa, "juez", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-primera-3:001", "disposicion-transitoria-primera-3", .umbral, "general", .centavosUsd, none, (some ⟨.le, 100000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-primera-3:002", "disposicion-transitoria-primera-3", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-primera-3:003", "disposicion-transitoria-primera-3", .umbral, "general", .centavosUsd, (some ⟨.gt, 100000, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-primera-3:004", "disposicion-transitoria-primera-3", .umbral, "general", .centavosUsd, none, (some ⟨.le, 150000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-primera-3:005", "disposicion-transitoria-primera-3", .umbral, "general", .centavosUsd, (some ⟨.eq, 100000, 1⟩), (some ⟨.eq, 100000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-primera-3:006", "disposicion-transitoria-primera-3", .umbral, "general", .centavosUsd, (some ⟨.gt, 150000, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-segunda-3:001", "disposicion-transitoria-segunda-3", .plazo, "persona_natural", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-quinta-2:001", "disposicion-transitoria-quinta-2", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-sexta-2:001", "disposicion-transitoria-sexta-2", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-primera-4:001", "disposicion-transitoria-primera-4", .plazo, "administracion", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-primera-5:001", "disposicion-transitoria-primera-5", .tasa, "institucion_financiera", .puntosBase, (some ⟨.eq, 400, 1⟩), (some ⟨.eq, 400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-primera-5:002", "disposicion-transitoria-primera-5", .tasa, "institucion_financiera", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-primera-5:003", "disposicion-transitoria-primera-5", .tasa, "institucion_financiera", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-primera-5:004", "disposicion-transitoria-primera-5", .tasa, "general", .puntosBase, (some ⟨.eq, 400, 1⟩), (some ⟨.eq, 400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-primera-5:005", "disposicion-transitoria-primera-5", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-segunda-5:001", "disposicion-transitoria-segunda-5", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-primera-6:001", "disposicion-transitoria-primera-6", .tasa, "empleador", .puntosBase, (some ⟨.eq, 833, 1⟩), (some ⟨.eq, 833, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-segunda-6:001", "disposicion-transitoria-segunda-6", .plazo, "persona_natural", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-segunda-6:002", "disposicion-transitoria-segunda-6", .tasa, "persona_natural", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-segunda-6:003", "disposicion-transitoria-segunda-6", .plazo, "persona_natural", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-tercera-5:001", "disposicion-transitoria-tercera-5", .plazo, "persona_natural", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-tercera-5:002", "disposicion-transitoria-tercera-5", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-tercera-5:003", "disposicion-transitoria-tercera-5", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-tercera-5:004", "disposicion-transitoria-tercera-5", .plazo, "beneficiario", .dias, (some ⟨.gt, 90, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-tercera-5:005", "disposicion-transitoria-tercera-5", .plazo, "beneficiario", .dias, (some ⟨.ge, 60, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-seguridad-social:disposicion-general-primera-3:001", "disposicion-general-primera-3", .tasa, "beneficiario", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-general-primera-3:002", "disposicion-general-primera-3", .tasa, "beneficiario", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-general-primera-3:003", "disposicion-general-primera-3", .tasa, "beneficiario", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-segunda-7:001", "disposicion-transitoria-segunda-7", .plazo, "persona_natural", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-seguridad-social:disposicion-transitoria-tercera-6:001", "disposicion-transitoria-tercera-6", .plazo, "general", .dias, (some ⟨.ge, 90, 1⟩), none, false, true, "cumplido"⟩
    ]
  }

def modelosShard02 : List ModeloNorma := [
  modelo_ley_de_amparo_laboral_de_la_mujer,
  modelo_ley_de_cuentas_de_menores_beneficiarios_del_iess,
  modelo_ley_de_defensa_de_los_profesionales_en_nutricion_y_dietetica,
  modelo_ley_de_defensa_del_artesano,
  modelo_ley_de_defensa_profesional_de_graduados_en_pedagogia,
  modelo_ley_de_defensa_profesional_de_medicos_veterinarios,
  modelo_ley_de_defensa_profesional_de_odontologos_y_mecanicos_dentales,
  modelo_ley_de_defensa_y_desarrollo_del_trabajador_autonomo_y_del_comerci,
  modelo_ley_de_ejercicio_profesional_de_la_ingenieria_civil,
  modelo_ley_de_ejercicio_profesional_de_las_enfermeras_y_enfermeros_del_e,
  modelo_ley_de_ejercicio_profesional_de_los_artistas_plasticos_del_ecuado,
  modelo_ley_de_ejercicio_profesional_de_los_choferes_profesionales,
  modelo_ley_de_ejercicio_profesional_de_los_doctores_y_profesionales_en_q,
  modelo_ley_de_ejercicio_profesional_de_los_medicos_anestesiologos,
  modelo_ley_de_ejercicio_profesional_de_los_tecnologos_medicos,
  modelo_ley_de_escalafon_para_medicos,
  modelo_ley_de_escalafon_y_sueldos_de_los_administradores_profesionales_d,
  modelo_ley_de_escalafon_y_sueldos_de_los_arquitectos_del_ecuador,
  modelo_ley_de_escalafon_y_sueldos_de_los_economistas_y_doctores_en_cienc,
  modelo_ley_de_escalafon_y_sueldos_de_los_ingenieros_civiles_del_ecuador,
  modelo_ley_de_escalafon_y_sueldos_de_los_ingenieros_en_geologia_minas_y,
  modelo_ley_de_escalafon_y_sueldos_de_los_ingenieros_quimicos_del_ecuador,
  modelo_ley_de_escalafon_y_sueldos_del_periodista_profesional,
  modelo_ley_de_extension_del_seguro_social_campesino,
  modelo_ley_de_financiamiento_de_las_centrales_sindicales,
  modelo_ley_de_incremento_de_las_pensiones_jubilares_del_instituto_ecuato,
  modelo_ley_de_jubilacion_especial_de_los_trabajadores_de_la_industria_de,
  modelo_ley_de_los_administradores_profesionales_del_ecuador,
  modelo_ley_de_pasantias_en_el_sector_empresarial,
  modelo_ley_de_seguridad_social
]

noncomputable def shard02FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_de_amparo_laboral_de_la_mujer LeyesEc.Corpus.«ley-de-amparo-laboral-de-la-mujer» &&
  modeloFielAlCorpus modelo_ley_de_cuentas_de_menores_beneficiarios_del_iess LeyesEc.Corpus.«ley-de-cuentas-de-menores-beneficiarios-del-iess» &&
  modeloFielAlCorpus modelo_ley_de_defensa_de_los_profesionales_en_nutricion_y_dietetica LeyesEc.Corpus.«ley-de-defensa-de-los-profesionales-en-nutricion-y-dietetica» &&
  modeloFielAlCorpus modelo_ley_de_defensa_del_artesano LeyesEc.Corpus.«ley-de-defensa-del-artesano» &&
  modeloFielAlCorpus modelo_ley_de_defensa_profesional_de_graduados_en_pedagogia LeyesEc.Corpus.«ley-de-defensa-profesional-de-graduados-en-pedagogia» &&
  modeloFielAlCorpus modelo_ley_de_defensa_profesional_de_medicos_veterinarios LeyesEc.Corpus.«ley-de-defensa-profesional-de-medicos-veterinarios» &&
  modeloFielAlCorpus modelo_ley_de_defensa_profesional_de_odontologos_y_mecanicos_dentales LeyesEc.Corpus.«ley-de-defensa-profesional-de-odontologos-y-mecanicos-dentales» &&
  modeloFielAlCorpus modelo_ley_de_defensa_y_desarrollo_del_trabajador_autonomo_y_del_comerci LeyesEc.Corpus.«ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci» &&
  modeloFielAlCorpus modelo_ley_de_ejercicio_profesional_de_la_ingenieria_civil LeyesEc.Corpus.«ley-de-ejercicio-profesional-de-la-ingenieria-civil» &&
  modeloFielAlCorpus modelo_ley_de_ejercicio_profesional_de_las_enfermeras_y_enfermeros_del_e LeyesEc.Corpus.«ley-de-ejercicio-profesional-de-las-enfermeras-y-enfermeros-del-e» &&
  modeloFielAlCorpus modelo_ley_de_ejercicio_profesional_de_los_artistas_plasticos_del_ecuado LeyesEc.Corpus.«ley-de-ejercicio-profesional-de-los-artistas-plasticos-del-ecuado» &&
  modeloFielAlCorpus modelo_ley_de_ejercicio_profesional_de_los_choferes_profesionales LeyesEc.Corpus.«ley-de-ejercicio-profesional-de-los-choferes-profesionales» &&
  modeloFielAlCorpus modelo_ley_de_ejercicio_profesional_de_los_doctores_y_profesionales_en_q LeyesEc.Corpus.«ley-de-ejercicio-profesional-de-los-doctores-y-profesionales-en-q» &&
  modeloFielAlCorpus modelo_ley_de_ejercicio_profesional_de_los_medicos_anestesiologos LeyesEc.Corpus.«ley-de-ejercicio-profesional-de-los-medicos-anestesiologos» &&
  modeloFielAlCorpus modelo_ley_de_ejercicio_profesional_de_los_tecnologos_medicos LeyesEc.Corpus.«ley-de-ejercicio-profesional-de-los-tecnologos-medicos» &&
  modeloFielAlCorpus modelo_ley_de_escalafon_para_medicos LeyesEc.Corpus.«ley-de-escalafon-para-medicos» &&
  modeloFielAlCorpus modelo_ley_de_escalafon_y_sueldos_de_los_administradores_profesionales_d LeyesEc.Corpus.«ley-de-escalafon-y-sueldos-de-los-administradores-profesionales-d» &&
  modeloFielAlCorpus modelo_ley_de_escalafon_y_sueldos_de_los_arquitectos_del_ecuador LeyesEc.Corpus.«ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador» &&
  modeloFielAlCorpus modelo_ley_de_escalafon_y_sueldos_de_los_economistas_y_doctores_en_cienc LeyesEc.Corpus.«ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc» &&
  modeloFielAlCorpus modelo_ley_de_escalafon_y_sueldos_de_los_ingenieros_civiles_del_ecuador LeyesEc.Corpus.«ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador» &&
  modeloFielAlCorpus modelo_ley_de_escalafon_y_sueldos_de_los_ingenieros_en_geologia_minas_y LeyesEc.Corpus.«ley-de-escalafon-y-sueldos-de-los-ingenieros-en-geologia-minas-y» &&
  modeloFielAlCorpus modelo_ley_de_escalafon_y_sueldos_de_los_ingenieros_quimicos_del_ecuador LeyesEc.Corpus.«ley-de-escalafon-y-sueldos-de-los-ingenieros-quimicos-del-ecuador» &&
  modeloFielAlCorpus modelo_ley_de_escalafon_y_sueldos_del_periodista_profesional LeyesEc.Corpus.«ley-de-escalafon-y-sueldos-del-periodista-profesional» &&
  modeloFielAlCorpus modelo_ley_de_extension_del_seguro_social_campesino LeyesEc.Corpus.«ley-de-extension-del-seguro-social-campesino» &&
  modeloFielAlCorpus modelo_ley_de_financiamiento_de_las_centrales_sindicales LeyesEc.Corpus.«ley-de-financiamiento-de-las-centrales-sindicales» &&
  modeloFielAlCorpus modelo_ley_de_incremento_de_las_pensiones_jubilares_del_instituto_ecuato LeyesEc.Corpus.«ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato» &&
  modeloFielAlCorpus modelo_ley_de_jubilacion_especial_de_los_trabajadores_de_la_industria_de LeyesEc.Corpus.«ley-de-jubilacion-especial-de-los-trabajadores-de-la-industria-de» &&
  modeloFielAlCorpus modelo_ley_de_los_administradores_profesionales_del_ecuador LeyesEc.Corpus.«ley-de-los-administradores-profesionales-del-ecuador» &&
  modeloFielAlCorpus modelo_ley_de_pasantias_en_el_sector_empresarial LeyesEc.Corpus.«ley-de-pasantias-en-el-sector-empresarial» &&
  modeloFielAlCorpus modelo_ley_de_seguridad_social LeyesEc.Corpus.«ley-de-seguridad-social»

theorem shard02_fiel_al_corpus :
    shard02FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A2.Normas02
