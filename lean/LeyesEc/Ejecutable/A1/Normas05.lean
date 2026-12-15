-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C21

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A1.Normas05

open LeyesEc.Ejecutable

def modelo_ley_para_la_transformacion_economica_del_ecuador_ley_trole_i : ModeloNorma :=
  { slug := "ley-para-la-transformacion-economica-del-ecuador-ley-trole-i"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 148
    totalUnidadesVigentes := 67
    articulosEjecutables := ["art-41", "art-46", "art-49", "art-54", "art-57", "art-58", "art-102", "disposicion-general-quinta", "disposicion-general-septima", "disposicion-general-decima", "disposicion-general-decima-tercera", "disposicion-general-decima-quinta", "disposicion-general-decima-sexta", "disposicion-general-decima-septima", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesima-f", "disposicion-transitoria-2000-10--primera", "disposicion-transitoria-2000-10--cuarta"]
    articulosL4 := ["art-42", "art-45", "art-47", "art-48", "art-50", "art-51", "art-52", "art-53", "art-55", "art-56", "art-59", "art-91", "art-93", "art-94", "art-95", "art-99", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-sexta", "disposicion-general-octava", "disposicion-general-decima-segunda", "disposicion-general-decima-cuarta"]
    articulosEstructurales := ["art-92", "art-100", "disposicion-general-decima-primera", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima-septima", "disposicion-transitoria-vigesima-g", "disposicion-final-unica", "disposicion-transitoria-2000-10--segunda", "disposicion-transitoria-2000-10--tercera", "disposicion-transitoria-2000-10--quinta"]
    reglas := [
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:art-41:001", "art-41", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:art-46:001", "art-46", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:art-49:001", "art-49", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:art-54:001", "art-54", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:art-57:001", "art-57", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:art-58:001", "art-58", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:art-102:001", "art-102", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-general-quinta:001", "disposicion-general-quinta", .umbral, "general", .otra, (some ⟨.eq, 25000, 1⟩), (some ⟨.eq, 25000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-general-septima:001", "disposicion-general-septima", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-general-septima:002", "disposicion-general-septima", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-general-septima:003", "disposicion-general-septima", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-general-septima:004", "disposicion-general-septima", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-general-septima:005", "disposicion-general-septima", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-general-decima:001", "disposicion-general-decima", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-general-decima-tercera:001", "disposicion-general-decima-tercera", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-general-decima-quinta:001", "disposicion-general-decima-quinta", .tasa, "general", .puntosBase, none, (some ⟨.le, 5100, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-general-decima-quinta:002", "disposicion-general-decima-quinta", .tasa, "general", .puntosBase, (some ⟨.eq, 5100, 1⟩), (some ⟨.eq, 5100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-general-decima-sexta:001", "disposicion-general-decima-sexta", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-general-decima-sexta:002", "disposicion-general-decima-sexta", .tasa, "general", .puntosBase, none, (some ⟨.le, 8000, 1⟩), false, false, "no superior"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-general-decima-sexta:003", "disposicion-general-decima-sexta", .plazo, "institucion_financiera", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-general-decima-sexta:004", "disposicion-general-decima-sexta", .tasa, "institucion_financiera", .puntosBase, (some ⟨.gt, 8000, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-general-decima-sexta:005", "disposicion-general-decima-sexta", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-general-decima-sexta:006", "disposicion-general-decima-sexta", .tasa, "institucion_financiera", .puntosBase, (some ⟨.eq, 900, 1⟩), (some ⟨.eq, 900, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-general-decima-sexta:007", "disposicion-general-decima-sexta", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-general-decima-septima:001", "disposicion-general-decima-septima", .tasa, "institucion_financiera", .puntosBase, (some ⟨.gt, 5000, 1⟩), none, false, true, "superior"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-transitoria-sexta:002", "disposicion-transitoria-sexta", .plazo, "general", .anios, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 360, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-transitoria-decima-primera:001", "disposicion-transitoria-decima-primera", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-transitoria-decima-primera:002", "disposicion-transitoria-decima-primera", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-transitoria-decima-segunda:001", "disposicion-transitoria-decima-segunda", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-transitoria-decima-tercera:001", "disposicion-transitoria-decima-tercera", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-transitoria-decima-quinta:001", "disposicion-transitoria-decima-quinta", .plazo, "beneficiario", .anios, (some ⟨.gt, 10, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-transitoria-decima-quinta:002", "disposicion-transitoria-decima-quinta", .plazo, "administracion", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-transitoria-decima-sexta:001", "disposicion-transitoria-decima-sexta", .plazo, "general", .dias, none, (some ⟨.le, 45, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-transitoria-decima-novena:001", "disposicion-transitoria-decima-novena", .tasa, "administracion", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-transitoria-decima-novena:002", "disposicion-transitoria-decima-novena", .tasa, "administracion", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-transitoria-decima-novena:003", "disposicion-transitoria-decima-novena", .tasa, "administracion", .puntosBase, (some ⟨.eq, 578, 1⟩), (some ⟨.eq, 578, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-transitoria-decima-novena:004", "disposicion-transitoria-decima-novena", .tasa, "general", .puntosBase, (some ⟨.eq, 935, 1⟩), (some ⟨.eq, 935, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-transitoria-decima-novena:005", "disposicion-transitoria-decima-novena", .tasa, "general", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-transitoria-vigesima:001", "disposicion-transitoria-vigesima", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-transitoria-vigesima-f:001", "disposicion-transitoria-vigesima-f", .umbral, "trabajador", .otra, (some ⟨.eq, 25000, 1⟩), (some ⟨.eq, 25000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-transitoria-2000-10--primera:001", "disposicion-transitoria-2000-10--primera", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-transitoria-2000-10--primera:002", "disposicion-transitoria-2000-10--primera", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-transitoria-2000-10--cuarta:001", "disposicion-transitoria-2000-10--cuarta", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "rótulo máximo"⟩
    ]
  }

def modelo_ley_que_crea_el_fondo_de_ayuda_emergente_para_la_rehabilitacion_s : ModeloNorma :=
  { slug := "ley-que-crea-el-fondo-de-ayuda-emergente-para-la-rehabilitacion-s"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 10
    totalUnidadesVigentes := 10
    articulosEjecutables := ["art-2", "art-4", "art-6", "art-7"]
    articulosL4 := ["art-1", "art-3", "art-5", "art-8", "art-9"]
    articulosEstructurales := ["art-10"]
    reglas := [
      ⟨"ley-que-crea-el-fondo-de-ayuda-emergente-para-la-rehabilitacion-s:art-2:001", "art-2", .plazo, "trabajador", .dias, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-que-crea-el-fondo-de-ayuda-emergente-para-la-rehabilitacion-s:art-2:002", "art-2", .umbral, "general", .otra, (some ⟨.eq, 20000000000, 1⟩), (some ⟨.eq, 20000000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-que-crea-el-fondo-de-ayuda-emergente-para-la-rehabilitacion-s:art-2:003", "art-2", .umbral, "general", .otra, (some ⟨.eq, 20000000000, 1⟩), (some ⟨.eq, 20000000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-que-crea-el-fondo-de-ayuda-emergente-para-la-rehabilitacion-s:art-2:004", "art-2", .umbral, "juez", .otra, (some ⟨.eq, 15000000000, 1⟩), (some ⟨.eq, 15000000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-que-crea-el-fondo-de-ayuda-emergente-para-la-rehabilitacion-s:art-4:001", "art-4", .tasa, "institucion_financiera", .puntosBase, (some ⟨.eq, 7000, 1⟩), (some ⟨.eq, 7000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-que-crea-el-fondo-de-ayuda-emergente-para-la-rehabilitacion-s:art-4:002", "art-4", .tasa, "institucion_financiera", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-que-crea-el-fondo-de-ayuda-emergente-para-la-rehabilitacion-s:art-4:003", "art-4", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-que-crea-el-fondo-de-ayuda-emergente-para-la-rehabilitacion-s:art-6:001", "art-6", .plazo, "administracion", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-que-crea-el-fondo-de-ayuda-emergente-para-la-rehabilitacion-s:art-6:002", "art-6", .plazo, "administracion", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-que-crea-el-fondo-de-ayuda-emergente-para-la-rehabilitacion-s:art-7:001", "art-7", .umbral, "general", .otra, none, (some ⟨.le, 12000000, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-que-crea-el-fondo-de-ayuda-emergente-para-la-rehabilitacion-s:art-7:002", "art-7", .umbral, "general", .otra, none, (some ⟨.le, 12000000, 1⟩), false, false, "rótulo máximo"⟩
    ]
  }

def modelo_ley_que_crea_el_fondo_de_desarrollo_de_las_provincias_de_la_regio : ModeloNorma :=
  { slug := "ley-que-crea-el-fondo-de-desarrollo-de-las-provincias-de-la-regio"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 3
    articulosEjecutables := ["art-1"]
    articulosL4 := ["art-2"]
    articulosEstructurales := ["art-5"]
    reglas := [
      ⟨"ley-que-crea-el-fondo-de-desarrollo-de-las-provincias-de-la-regio:art-1:001", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 250, 1⟩), (some ⟨.eq, 250, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-que-crea-el-fondo-de-desarrollo-de-las-provincias-de-la-regio:art-1:002", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 450, 1⟩), (some ⟨.eq, 450, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_que_crea_el_fondo_permanente_de_desarrollo_universitario_y_po : ModeloNorma :=
  { slug := "ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 3
    totalUnidadesVigentes := 3
    articulosEjecutables := ["art-1", "disposicion-transitoria-unica"]
    articulosL4 := []
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po:art-1:001", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 1100, 1⟩), (some ⟨.eq, 1100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po:art-1:002", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po:art-1:003", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po:art-1:004", "art-1", .tasa, "administracion", .puntosBase, (some ⟨.eq, 400, 1⟩), (some ⟨.eq, 400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po:art-1:005", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 700, 1⟩), (some ⟨.eq, 700, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po:art-1:006", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po:art-1:007", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po:art-1:008", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po:art-1:009", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 3500, 1⟩), (some ⟨.eq, 3500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po:art-1:010", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 5500, 1⟩), (some ⟨.eq, 5500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po:art-1:011", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .tasa, "general", .puntosBase, none, (some ⟨.le, 2500, 1⟩), false, true, "hasta"⟩
    ]
  }

def modelo_ley_que_favorece_a_la_poblacion_y_sectores_turistico_artesanal : ModeloNorma :=
  { slug := "ley-que-favorece-a-la-poblacion-y-sectores-turistico-artesanal"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["art-2", "art-3", "disposicion-transitoria-segunda"]
    articulosL4 := ["art-1"]
    articulosEstructurales := ["art-4", "disposicion-transitoria-primera"]
    reglas := [
      ⟨"ley-que-favorece-a-la-poblacion-y-sectores-turistico-artesanal:art-2:001", "art-2", .plazo, "institucion_financiera", .anios, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-que-favorece-a-la-poblacion-y-sectores-turistico-artesanal:art-3:001", "art-3", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-que-favorece-a-la-poblacion-y-sectores-turistico-artesanal:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .umbral, "juez", .centavosUsd, (some ⟨.ge, 2000000000, 1⟩), none, false, false, "no menos de"⟩,
      ⟨"ley-que-favorece-a-la-poblacion-y-sectores-turistico-artesanal:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_reformatoria_para_la_equidad_tributaria_en_el_ecuador_lrete : ModeloNorma :=
  { slug := "ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 51
    totalUnidadesVigentes := 49
    articulosEjecutables := ["art-156", "art-159", "art-159-1", "art-161", "art-162", "art-162-innum-3", "art-163", "art-187", "art-189", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-octava", "disposicion-transitoria-decima", "disposicion-transitoria-decimo-primera", "disposicion-transitoria-decimo-segunda", "disposicion-transitoria-decimo-tercera", "disposicion-transitoria-decimo-cuarta", "disposicion-transitoria-decimo-quinta"]
    articulosL4 := ["art-155", "art-156-innum-1", "art-157", "art-158", "art-160", "art-162-innum-2", "art-183", "art-184", "art-186", "art-188", "art-190", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"]
    articulosEstructurales := ["art-182", "art-185", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera", "disposicion-derogatoria-cuarta", "disposicion-derogatoria-quinta", "disposicion-derogatoria-sexta", "disposicion-derogatoria-septima", "disposicion-derogatoria-octava", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-septima", "disposicion-transitoria-novena", "disposicion-final-primera", "disposicion-final-segunda"]
    reglas := [
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:art-156:001", "art-156", .obligacion, "institucion_financiera", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:art-159:001", "art-159", .umbral, "trabajador", .sbu, none, (some ⟨.le, 300, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:art-159:002", "art-159", .umbral, "trabajador", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:art-159:003", "art-159", .umbral, "trabajador", .sbu, none, (some ⟨.le, 300, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:art-159:004", "art-159", .umbral, "persona_natural", .centavosUsd, (some ⟨.eq, 501700, 1⟩), (some ⟨.eq, 501700, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:art-159:005", "art-159", .umbral, "persona_natural", .centavosUsd, (some ⟨.eq, 501733, 1⟩), (some ⟨.eq, 501733, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:art-159:006", "art-159", .plazo, "persona_natural", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:art-159:007", "art-159", .plazo, "general", .dias, (some ⟨.ge, 180, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:art-159:008", "art-159", .tasa, "administracion", .puntosBase, none, (some ⟨.le, 5000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:art-159:009", "art-159", .umbral, "administracion", .fraccionBasica, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:art-159:010", "art-159", .plazo, "general", .dias, (some ⟨.ge, 360, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:art-159-1:001", "art-159-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:art-161:001", "art-161", .sancion, "general", .puntosBase, none, (some ⟨.le, 5000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:art-161:002", "art-161", .plazo, "institucion_financiera", .diasHabiles, none, (some ⟨.le, 2, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:art-162:001", "art-162", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:art-162-innum-3:001", "art-162-innum-3", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:art-163:001", "art-163", .plazo, "administracion", .horas, none, (some ⟨.le, 24, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:art-187:001", "art-187", .tasa, "general", .puntosBase, (some ⟨.eq, 25, 1⟩), (some ⟨.eq, 25, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:art-187:002", "art-187", .tasa, "contribuyente", .puntosBase, (some ⟨.eq, 35, 1⟩), (some ⟨.eq, 35, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:art-189:001", "art-189", .sancion, "general", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:disposicion-transitoria-primera:002", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 600, 1⟩), (some ⟨.eq, 600, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .umbral, "trabajador", .sbu, none, (some ⟨.le, 100, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:disposicion-transitoria-octava:002", "disposicion-transitoria-octava", .plazo, "trabajador", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:disposicion-transitoria-decimo-primera:001", "disposicion-transitoria-decimo-primera", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:disposicion-transitoria-decimo-segunda:001", "disposicion-transitoria-decimo-segunda", .plazo, "institucion_financiera", .meses, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:disposicion-transitoria-decimo-tercera:001", "disposicion-transitoria-decimo-tercera", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:disposicion-transitoria-decimo-tercera:002", "disposicion-transitoria-decimo-tercera", .plazo, "institucion_financiera", .meses, none, (some ⟨.le, 18, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:disposicion-transitoria-decimo-tercera:003", "disposicion-transitoria-decimo-tercera", .plazo, "institucion_financiera", .anios, none, (some ⟨.le, 8, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:disposicion-transitoria-decimo-cuarta:001", "disposicion-transitoria-decimo-cuarta", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:disposicion-transitoria-decimo-quinta:001", "disposicion-transitoria-decimo-quinta", .umbral, "juez", .centavosUsd, none, (some ⟨.le, 30000, 1⟩), false, true, "no exceda"⟩
    ]
  }

def modelosShard05 : List ModeloNorma := [
  modelo_ley_para_la_transformacion_economica_del_ecuador_ley_trole_i,
  modelo_ley_que_crea_el_fondo_de_ayuda_emergente_para_la_rehabilitacion_s,
  modelo_ley_que_crea_el_fondo_de_desarrollo_de_las_provincias_de_la_regio,
  modelo_ley_que_crea_el_fondo_permanente_de_desarrollo_universitario_y_po,
  modelo_ley_que_favorece_a_la_poblacion_y_sectores_turistico_artesanal,
  modelo_ley_reformatoria_para_la_equidad_tributaria_en_el_ecuador_lrete
]

noncomputable def shard05FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_para_la_transformacion_economica_del_ecuador_ley_trole_i LeyesEc.Corpus.«ley-para-la-transformacion-economica-del-ecuador-ley-trole-i» &&
  modeloFielAlCorpus modelo_ley_que_crea_el_fondo_de_ayuda_emergente_para_la_rehabilitacion_s LeyesEc.Corpus.«ley-que-crea-el-fondo-de-ayuda-emergente-para-la-rehabilitacion-s» &&
  modeloFielAlCorpus modelo_ley_que_crea_el_fondo_de_desarrollo_de_las_provincias_de_la_regio LeyesEc.Corpus.«ley-que-crea-el-fondo-de-desarrollo-de-las-provincias-de-la-regio» &&
  modeloFielAlCorpus modelo_ley_que_crea_el_fondo_permanente_de_desarrollo_universitario_y_po LeyesEc.Corpus.«ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po» &&
  modeloFielAlCorpus modelo_ley_que_favorece_a_la_poblacion_y_sectores_turistico_artesanal LeyesEc.Corpus.«ley-que-favorece-a-la-poblacion-y-sectores-turistico-artesanal» &&
  modeloFielAlCorpus modelo_ley_reformatoria_para_la_equidad_tributaria_en_el_ecuador_lrete LeyesEc.Corpus.«ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete»

theorem shard05_fiel_al_corpus :
    shard05FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A1.Normas05
