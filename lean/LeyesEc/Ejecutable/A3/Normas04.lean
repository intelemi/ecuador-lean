-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C06
import LeyesEc.Corpus.C11
import LeyesEc.Corpus.C12
import LeyesEc.Corpus.C13
import LeyesEc.Corpus.C14
import LeyesEc.Corpus.C15
import LeyesEc.Corpus.C16
import LeyesEc.Corpus.C17

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A3.Normas04

open LeyesEc.Ejecutable

def modelo_ley_de_concurso_preventivo : ModeloNorma :=
  { slug := "ley-de-concurso-preventivo"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 57
    totalUnidadesVigentes := 57
    articulosEjecutables := ["art-1", "art-2", "art-3", "art-4", "art-7", "art-8", "art-10", "art-11", "art-12", "art-13", "art-14", "art-18", "art-26", "art-29", "art-30", "art-31", "art-32", "art-33", "art-37", "art-39", "art-40", "art-47", "art-50", "art-54", "art-55"]
    articulosL4 := ["art-5", "art-6", "art-9", "art-15", "art-16", "art-17", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-27", "art-28", "art-34", "art-35", "art-36", "art-38", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-48", "art-49", "art-51", "art-52", "art-53", "art-56"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-concurso-preventivo:art-1:001", "art-1", .umbral, "trabajador", .centavosUsd, (some ⟨.ge, 1051560, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-de-concurso-preventivo:art-1:002", "art-1", .umbral, "trabajador", .centavosUsd, (some ⟨.gt, 525780, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-de-concurso-preventivo:art-2:001", "art-2", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-concurso-preventivo:art-2:002", "art-2", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-concurso-preventivo:art-3:001", "art-3", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-concurso-preventivo:art-4:001", "art-4", .plazo, "general", .dias, (some ⟨.gt, 60, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-de-concurso-preventivo:art-4:002", "art-4", .tasa, "general", .puntosBase, (some ⟨.ge, 3000, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-de-concurso-preventivo:art-4:003", "art-4", .tasa, "general", .puntosBase, (some ⟨.ge, 3000, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-de-concurso-preventivo:art-4:004", "art-4", .plazo, "general", .anios, none, (some ⟨.lt, 2, 1⟩), false, false, "menor"⟩,
      ⟨"ley-de-concurso-preventivo:art-4:005", "art-4", .tasa, "general", .puntosBase, (some ⟨.gt, 8000, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-de-concurso-preventivo:art-4:006", "art-4", .tasa, "general", .puntosBase, (some ⟨.gt, 2000, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-de-concurso-preventivo:art-4:007", "art-4", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-de-concurso-preventivo:art-7:001", "art-7", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-concurso-preventivo:art-8:001", "art-8", .plazo, "administracion", .dias, (some ⟨.ge, 30, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"ley-de-concurso-preventivo:art-8:002", "art-8", .plazo, "general", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-concurso-preventivo:art-10:001", "art-10", .plazo, "general", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-concurso-preventivo:art-10:002", "art-10", .plazo, "general", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-concurso-preventivo:art-11:001", "art-11", .plazo, "persona_juridica", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-concurso-preventivo:art-12:001", "art-12", .tasa, "general", .puntosBase, (some ⟨.ge, 7500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-concurso-preventivo:art-12:002", "art-12", .plazo, "general", .diasHabiles, (some ⟨.ge, 30, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-de-concurso-preventivo:art-12:003", "art-12", .plazo, "general", .diasHabiles, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-concurso-preventivo:art-13:001", "art-13", .plazo, "general", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-concurso-preventivo:art-14:001", "art-14", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-concurso-preventivo:art-14:002", "art-14", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-concurso-preventivo:art-18:001", "art-18", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-concurso-preventivo:art-26:001", "art-26", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-concurso-preventivo:art-29:001", "art-29", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-concurso-preventivo:art-30:001", "art-30", .tasa, "general", .puntosBase, (some ⟨.ge, 7500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-concurso-preventivo:art-30:002", "art-30", .plazo, "general", .anios, none, (some ⟨.le, 7, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-de-concurso-preventivo:art-30:003", "art-30", .plazo, "general", .diasHabiles, (some ⟨.gt, 2, 1⟩), none, false, false, "después de"⟩,
      ⟨"ley-de-concurso-preventivo:art-31:001", "art-31", .tasa, "general", .puntosBase, (some ⟨.ge, 7500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-concurso-preventivo:art-31:002", "art-31", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-concurso-preventivo:art-32:001", "art-32", .tasa, "general", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-concurso-preventivo:art-32:002", "art-32", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-concurso-preventivo:art-33:001", "art-33", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-concurso-preventivo:art-37:001", "art-37", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, true, "no menos de"⟩,
      ⟨"ley-de-concurso-preventivo:art-39:001", "art-39", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-concurso-preventivo:art-40:001", "art-40", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-concurso-preventivo:art-47:001", "art-47", .tasa, "persona_juridica", .puntosBase, (some ⟨.ge, 7500, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-de-concurso-preventivo:art-50:001", "art-50", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-concurso-preventivo:art-54:001", "art-54", .plazo, "general", .anios, none, (some ⟨.le, 7, 1⟩), false, true, "no exceda"⟩,
      ⟨"ley-de-concurso-preventivo:art-55:001", "art-55", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_de_empresas_unipersonales_de_responsabilidad_limitada : ModeloNorma :=
  { slug := "ley-de-empresas-unipersonales-de-responsabilidad-limitada"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 72
    totalUnidadesVigentes := 71
    articulosEjecutables := ["art-4", "art-6", "art-8", "art-12", "art-13", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-25", "art-29", "art-32", "art-35", "art-36", "art-37", "art-38", "art-40", "art-42", "art-44", "art-46", "art-47", "art-48", "art-52", "art-54", "art-55", "art-56", "art-58", "art-60", "art-62", "art-63", "art-64", "art-65", "art-66", "art-68"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-5", "art-7", "art-9", "art-10", "art-11", "art-14", "art-15", "art-22", "art-23", "art-24", "art-26", "art-27", "art-28", "art-30", "art-31", "art-33", "art-34", "art-39", "art-41", "art-43", "art-45", "art-49", "art-50", "art-51", "art-53", "art-57", "art-59", "art-61", "art-67", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-4:001", "art-4", .plazo, "persona_juridica", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-6:001", "art-6", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-8:001", "art-8", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-12:001", "art-12", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-13:001", "art-13", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-16:001", "art-16", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-17:001", "art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-18:001", "art-18", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-19:001", "art-19", .plazo, "general", .meses, none, (some ⟨.le, 12, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-20:001", "art-20", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-21:001", "art-21", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-25:001", "art-25", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-29:001", "art-29", .obligacion, "institucion_financiera", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-32:001", "art-32", .plazo, "juez", .dias, none, (some ⟨.le, 20, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-35:001", "art-35", .plazo, "juez", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-36:001", "art-36", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-37:001", "art-37", .plazo, "persona_juridica", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-38:001", "art-38", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-40:001", "art-40", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-42:001", "art-42", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-44:001", "art-44", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-46:001", "art-46", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-47:001", "art-47", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-47:002", "art-47", .tasa, "general", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-47:003", "art-47", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-48:001", "art-48", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-52:001", "art-52", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-54:001", "art-54", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-55:001", "art-55", .tasa, "general", .puntosBase, (some ⟨.gt, 5000, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-56:001", "art-56", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-58:001", "art-58", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 8, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-60:001", "art-60", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-62:001", "art-62", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-63:001", "art-63", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-64:001", "art-64", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-65:001", "art-65", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-66:001", "art-66", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-68:001", "art-68", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_de_facilitacion_de_las_exportaciones_y_del_transporte_acuatic : ModeloNorma :=
  { slug := "ley-de-facilitacion-de-las-exportaciones-y-del-transporte-acuatic"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 29
    totalUnidadesVigentes := 29
    articulosEjecutables := ["art-9", "art-15", "art-21", "art-22", "art-23", "disposicion-transitoria-unica"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-10", "art-11", "art-12", "art-13", "art-14", "art-16", "art-17", "art-18", "art-19", "art-20", "art-24", "art-25", "art-26"]
    articulosEstructurales := ["art-27", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-facilitacion-de-las-exportaciones-y-del-transporte-acuatic:art-9:001", "art-9", .obligacion, "institucion_financiera", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-facilitacion-de-las-exportaciones-y-del-transporte-acuatic:art-15:001", "art-15", .tasa, "administracion", .puntosBase, (some ⟨.ge, 5100, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-facilitacion-de-las-exportaciones-y-del-transporte-acuatic:art-21:001", "art-21", .sancion, "general", .puntosBase, none, (some ⟨.le, 5000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-facilitacion-de-las-exportaciones-y-del-transporte-acuatic:art-22:001", "art-22", .sancion, "general", .puntosBase, none, (some ⟨.le, 5000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-facilitacion-de-las-exportaciones-y-del-transporte-acuatic:art-23:001", "art-23", .plazo, "general", .horas, (some ⟨.eq, 72, 1⟩), (some ⟨.eq, 72, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-facilitacion-de-las-exportaciones-y-del-transporte-acuatic:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "institucion_financiera", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_inquilinato : ModeloNorma :=
  { slug := "ley-de-inquilinato"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 66
    totalUnidadesVigentes := 65
    articulosEjecutables := ["art-3", "art-4", "art-5", "art-6", "art-7", "art-10", "art-11", "art-12", "art-14", "art-17", "art-18", "art-19", "art-21", "art-24", "art-25", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-35", "art-37", "art-38", "art-39", "art-47", "art-48", "art-50", "art-52", "art-53", "art-54", "art-55", "art-59", "art-61", "art-62", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-8", "art-9", "art-13", "art-15", "art-16", "art-20", "art-22", "art-23", "art-26", "art-27", "art-34", "art-36", "art-40", "art-41", "art-43", "art-44", "art-45", "art-46", "art-49", "art-51", "art-56", "art-57", "art-58", "art-60"]
    articulosEstructurales := ["disposicion-transitoria-primera"]
    reglas := [
      ⟨"ley-de-inquilinato:art-3:001", "art-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-inquilinato:art-4:001", "art-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-inquilinato:art-5:001", "art-5", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-6:001", "art-6", .plazo, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-7:001", "art-7", .tasa, "juez", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-10:001", "art-10", .plazo, "general", .meses, none, (some ⟨.le, 4, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-inquilinato:art-11:001", "art-11", .umbral, "general", .otra, none, (some ⟨.le, 5, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-de-inquilinato:art-12:001", "art-12", .sancion, "juez", .otra, (some ⟨.ge, 50, 1⟩), (some ⟨.le, 500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-inquilinato:art-14:001", "art-14", .sancion, "juez", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-14:002", "art-14", .tasa, "juez", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-14:003", "art-14", .tasa, "juez", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-14:004", "art-14", .sancion, "juez", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-17:001", "art-17", .tasa, "general", .puntosBase, none, (some ⟨.le, 2500, 3⟩), false, false, "limitado a"⟩,
      ⟨"ley-de-inquilinato:art-17:002", "art-17", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-18:001", "art-18", .umbral, "general", .otra, none, (some ⟨.le, 2, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-de-inquilinato:art-19:001", "art-19", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-21:001", "art-21", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-inquilinato:art-24:001", "art-24", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-25:001", "art-25", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-inquilinato:art-28:001", "art-28", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-inquilinato:art-29:001", "art-29", .umbral, "trabajador", .sbu, (some ⟨.gt, 100, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-de-inquilinato:art-29:002", "art-29", .plazo, "trabajador", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-inquilinato:art-30:001", "art-30", .plazo, "general", .meses, (some ⟨.ge, 3, 1⟩), none, false, false, "como mínimo tras"⟩,
      ⟨"ley-de-inquilinato:art-31:001", "art-31", .plazo, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-31:002", "art-31", .plazo, "general", .meses, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-32:001", "art-32", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-inquilinato:art-33:001", "art-33", .plazo, "general", .dias, (some ⟨.ge, 90, 1⟩), none, false, false, "como mínimo tras"⟩,
      ⟨"ley-de-inquilinato:art-33:002", "art-33", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-33:003", "art-33", .plazo, "general", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-33:004", "art-33", .umbral, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-35:001", "art-35", .plazo, "general", .meses, (some ⟨.ge, 1, 1⟩), none, false, true, "como mínimo tras"⟩,
      ⟨"ley-de-inquilinato:art-37:001", "art-37", .plazo, "general", .anios, (some ⟨.ge, 15, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-de-inquilinato:art-38:001", "art-38", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-inquilinato:art-39:001", "art-39", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-39:002", "art-39", .umbral, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-47:001", "art-47", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-inquilinato:art-48:001", "art-48", .plazo, "general", .meses, (some ⟨.gt, 1, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-de-inquilinato:art-50:001", "art-50", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-50:002", "art-50", .umbral, "general", .otra, none, (some ⟨.le, 2000, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-de-inquilinato:art-50:003", "art-50", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-52:001", "art-52", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-inquilinato:art-53:001", "art-53", .plazo, "juez", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-inquilinato:art-54:001", "art-54", .umbral, "juez", .otra, none, (some ⟨.le, 2000, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-de-inquilinato:art-55:001", "art-55", .plazo, "general", .meses, (some ⟨.gt, 2, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-de-inquilinato:art-59:001", "art-59", .umbral, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-61:001", "art-61", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-62:001", "art-62", .plazo, "juez", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-inquilinato:art-62:002", "art-62", .sancion, "juez", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:art-62:003", "art-62", .plazo, "juez", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .umbral, "general", .otra, none, (some ⟨.le, 6, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-de-inquilinato:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:disposicion-transitoria-tercera:002", "disposicion-transitoria-tercera", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-inquilinato:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .sancion, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_la_camara_nacional_de_acuacultura : ModeloNorma :=
  { slug := "ley-de-la-camara-nacional-de-acuacultura"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 9
    totalUnidadesVigentes := 9
    articulosEjecutables := ["disposicion-transitoria-unica"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-la-camara-nacional-de-acuacultura:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelo_ley_de_la_camara_nacional_de_pesqueria : ModeloNorma :=
  { slug := "ley-de-la-camara-nacional-de-pesqueria"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 8
    totalUnidadesVigentes := 8
    articulosEjecutables := ["art-6"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5"]
    articulosEstructurales := ["disposicion-final-unica", "anexo-objecion-parcial"]
    reglas := [
      ⟨"ley-de-la-camara-nacional-de-pesqueria:art-6:001", "art-6", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-la-camara-nacional-de-pesqueria:art-6:002", "art-6", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩
    ]
  }

def modelo_ley_de_las_camaras_de_la_construccion : ModeloNorma :=
  { slug := "ley-de-las-camaras-de-la-construccion"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 13
    totalUnidadesVigentes := 9
    articulosEjecutables := ["art-2", "art-5", "art-7", "disposicion-transitoria-primera"]
    articulosL4 := ["art-3", "art-8"]
    articulosEstructurales := ["disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-las-camaras-de-la-construccion:art-2:001", "art-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-las-camaras-de-la-construccion:art-5:001", "art-5", .plazo, "general", .dias, none, (some ⟨.le, 8, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-las-camaras-de-la-construccion:art-5:002", "art-5", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-las-camaras-de-la-construccion:art-7:001", "art-7", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-las-camaras-de-la-construccion:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_legalizacion_de_la_tenencia_de_tierras_a_favor_de_los_mora : ModeloNorma :=
  { slug := "ley-de-legalizacion-de-la-tenencia-de-tierras-a-favor-de-los-mora"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 10
    totalUnidadesVigentes := 6
    articulosEjecutables := ["art-2", "art-3", "disposicion-general-cuarta"]
    articulosL4 := ["art-1", "disposicion-general-segunda"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-legalizacion-de-la-tenencia-de-tierras-a-favor-de-los-mora:art-2:001", "art-2", .plazo, "general", .anios, none, (some ⟨.le, 10, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-legalizacion-de-la-tenencia-de-tierras-a-favor-de-los-mora:art-2:002", "art-2", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-legalizacion-de-la-tenencia-de-tierras-a-favor-de-los-mora:art-2:003", "art-2", .plazo, "administracion", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-de-legalizacion-de-la-tenencia-de-tierras-a-favor-de-los-mora:art-3:001", "art-3", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-legalizacion-de-la-tenencia-de-tierras-a-favor-de-los-mora:disposicion-general-cuarta:001", "disposicion-general-cuarta", .plazo, "general", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_legalizacion_de_terrenos_a_favor_de_los_moradores_de_los_p : ModeloNorma :=
  { slug := "ley-de-legalizacion-de-terrenos-a-favor-de-los-moradores-de-los-p"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 8
    totalUnidadesVigentes := 8
    articulosEjecutables := ["art-2", "art-3", "art-4"]
    articulosL4 := ["art-1", "art-5", "art-6", "art-7"]
    articulosEstructurales := ["disposicion-transitoria-unica"]
    reglas := [
      ⟨"ley-de-legalizacion-de-terrenos-a-favor-de-los-moradores-de-los-p:art-2:001", "art-2", .plazo, "general", .anios, (some ⟨.gt, 3, 1⟩), none, false, true, "mayor"⟩,
      ⟨"ley-de-legalizacion-de-terrenos-a-favor-de-los-moradores-de-los-p:art-3:001", "art-3", .umbral, "beneficiario", .centavosUsd, (some ⟨.gt, 1000000, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-de-legalizacion-de-terrenos-a-favor-de-los-moradores-de-los-p:art-3:002", "art-3", .tasa, "general", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "rótulo mínimo"⟩,
      ⟨"ley-de-legalizacion-de-terrenos-a-favor-de-los-moradores-de-los-p:art-4:001", "art-4", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_los_corredores_de_bienes_raices : ModeloNorma :=
  { slug := "ley-de-los-corredores-de-bienes-raices"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 19
    totalUnidadesVigentes := 17
    articulosEjecutables := ["art-3", "art-15"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-5", "art-6", "art-7", "art-8", "art-10", "art-12", "art-13", "art-14", "art-16"]
    articulosEstructurales := ["art-11", "disposicion-transitoria-primera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-los-corredores-de-bienes-raices:art-3:001", "art-3", .plazo, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-los-corredores-de-bienes-raices:art-15:001", "art-15", .sancion, "juez", .otra, (some ⟨.ge, 1, 1⟩), (some ⟨.le, 100, 1⟩), false, false, "rango"⟩
    ]
  }

def modelo_ley_de_propiedad_horizontal : ModeloNorma :=
  { slug := "ley-de-propiedad-horizontal"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 26
    totalUnidadesVigentes := 26
    articulosEjecutables := ["art-5", "art-7", "art-10-innum-1", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-6", "art-8", "art-9", "art-10", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-23-innum-1"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-propiedad-horizontal:art-5:001", "art-5", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-propiedad-horizontal:art-7:001", "art-7", .tasa, "general", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-propiedad-horizontal:art-7:002", "art-7", .tasa, "general", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-propiedad-horizontal:art-7:003", "art-7", .sancion, "juez", .centavosUsd, (some ⟨.ge, 285, 1⟩), (some ⟨.le, 28506, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-propiedad-horizontal:art-10-innum-1:001", "art-10-innum-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-propiedad-horizontal:art-11:001", "art-11", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-propiedad-horizontal:art-12:001", "art-12", .tasa, "general", .puntosBase, (some ⟨.eq, 20000, 3⟩), (some ⟨.eq, 20000, 3⟩), false, false, "exacto"⟩,
      ⟨"ley-de-propiedad-horizontal:art-13:001", "art-13", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-propiedad-horizontal:art-14:001", "art-14", .tasa, "general", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-propiedad-horizontal:art-15:001", "art-15", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-propiedad-horizontal:art-16:001", "art-16", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_de_regimen_de_maquila : ModeloNorma :=
  { slug := "ley-de-regimen-de-maquila"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 61
    totalUnidadesVigentes := 53
    articulosEjecutables := ["art-3", "art-6", "art-7", "art-8", "art-32", "art-33", "art-36", "art-39", "art-40", "art-43", "art-44", "art-47", "art-52", "art-53", "art-55", "art-57", "art-59", "art-60", "art-75", "disposicion-transitoria-unica"]
    articulosL4 := ["art-2", "art-5", "art-9", "art-10", "art-11", "art-12", "art-29", "art-30", "art-31", "art-34", "art-35", "art-37", "art-38", "art-41", "art-42", "art-45", "art-46", "art-48", "art-49", "art-50", "art-51", "art-54", "art-56", "art-58", "art-61", "art-62", "art-69", "art-70", "art-73", "art-74"]
    articulosEstructurales := ["art-1", "art-4", "art-76"]
    reglas := [
      ⟨"ley-de-regimen-de-maquila:art-3:001", "art-3", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-regimen-de-maquila:art-6:001", "art-6", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-regimen-de-maquila:art-7:001", "art-7", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-regimen-de-maquila:art-8:001", "art-8", .plazo, "administracion", .dias, (some ⟨.ge, 30, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-de-regimen-de-maquila:art-32:001", "art-32", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-regimen-de-maquila:art-32:002", "art-32", .plazo, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-regimen-de-maquila:art-33:001", "art-33", .plazo, "general", .meses, none, (some ⟨.lt, 1, 1⟩), false, false, "menor"⟩,
      ⟨"ley-de-regimen-de-maquila:art-36:001", "art-36", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-regimen-de-maquila:art-39:001", "art-39", .plazo, "empleador", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-regimen-de-maquila:art-40:001", "art-40", .plazo, "empleador", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-regimen-de-maquila:art-40:002", "art-40", .plazo, "empleador", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-regimen-de-maquila:art-43:001", "art-43", .plazo, "institucion_financiera", .diasHabiles, none, (some ⟨.le, 2, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-regimen-de-maquila:art-44:001", "art-44", .plazo, "institucion_financiera", .diasHabiles, none, (some ⟨.le, 2, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-regimen-de-maquila:art-47:001", "art-47", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-regimen-de-maquila:art-52:001", "art-52", .prohibicion, "empleador", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-regimen-de-maquila:art-53:001", "art-53", .plazo, "trabajador", .horas, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-de-maquila:art-53:002", "art-53", .plazo, "trabajador", .horas, none, (some ⟨.le, 4, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-regimen-de-maquila:art-53:003", "art-53", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-de-maquila:art-55:001", "art-55", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-regimen-de-maquila:art-57:001", "art-57", .plazo, "general", .horas, (some ⟨.eq, 40, 1⟩), (some ⟨.eq, 40, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-de-maquila:art-59:001", "art-59", .umbral, "general", .anios, none, (some ⟨.lt, 15, 1⟩), false, false, "menor"⟩,
      ⟨"ley-de-regimen-de-maquila:art-60:001", "art-60", .tasa, "empleador", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-de-maquila:art-60:002", "art-60", .plazo, "empleador", .dias, (some ⟨.ge, 15, 1⟩), none, false, false, "como mínimo tras"⟩,
      ⟨"ley-de-regimen-de-maquila:art-60:003", "art-60", .plazo, "empleador", .dias, (some ⟨.ge, 30, 1⟩), none, false, false, "como mínimo tras"⟩,
      ⟨"ley-de-regimen-de-maquila:art-75:001", "art-75", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-regimen-de-maquila:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "trabajador", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_de_registro : ModeloNorma :=
  { slug := "ley-de-registro"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 61
    totalUnidadesVigentes := 52
    articulosEjecutables := ["art-13", "art-15", "art-17", "art-25", "art-27", "art-29", "art-55", "art-56"]
    articulosL4 := ["art-1", "art-2", "art-11", "art-12", "art-14", "art-16", "art-19", "art-20", "art-21", "art-22", "art-23", "art-26", "art-28", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-49-2", "art-50", "art-51", "art-52", "art-53", "art-54", "art-56-innum-1", "art-57"]
    articulosEstructurales := ["art-18", "art-24", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-registro:art-13:001", "art-13", .plazo, "general", .meses, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-registro:art-15:001", "art-15", .sancion, "trabajador", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-registro:art-17:001", "art-17", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-registro:art-25:001", "art-25", .plazo, "general", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-registro:art-25:002", "art-25", .sancion, "juez", .otra, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-registro:art-27:001", "art-27", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-registro:art-29:001", "art-29", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-registro:art-55:001", "art-55", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-registro:art-56:001", "art-56", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_de_ventas_por_sorteo : ModeloNorma :=
  { slug := "ley-de-ventas-por-sorteo"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 16
    totalUnidadesVigentes := 16
    articulosEjecutables := ["art-1", "art-3", "art-4", "art-6", "art-7", "art-10", "art-11"]
    articulosL4 := ["art-2", "art-5", "art-8", "art-9", "art-10-innum-1", "art-12", "art-13", "art-14"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-ventas-por-sorteo:art-1:001", "art-1", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-ventas-por-sorteo:art-3:001", "art-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-ventas-por-sorteo:art-4:001", "art-4", .plazo, "general", .diasHabiles, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-ventas-por-sorteo:art-4:002", "art-4", .plazo, "general", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-ventas-por-sorteo:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-ventas-por-sorteo:art-7:001", "art-7", .plazo, "general", .horas, none, (some ⟨.le, 48, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-ventas-por-sorteo:art-10:001", "art-10", .sancion, "general", .anios, (some ⟨.ge, 1, 1⟩), (some ⟨.le, 3, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-ventas-por-sorteo:art-10:002", "art-10", .sancion, "general", .meses, (some ⟨.ge, 6, 1⟩), (some ⟨.le, 24, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-ventas-por-sorteo:art-10:003", "art-10", .sancion, "general", .centavosUsd, (some ⟨.ge, 10000, 1⟩), (some ⟨.le, 100000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-ventas-por-sorteo:art-10:004", "art-10", .sancion, "general", .anios, (some ⟨.ge, 3, 1⟩), (some ⟨.le, 6, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-ventas-por-sorteo:art-10:005", "art-10", .sancion, "general", .meses, (some ⟨.ge, 3, 1⟩), (some ⟨.le, 12, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-ventas-por-sorteo:art-10:006", "art-10", .sancion, "general", .centavosUsd, (some ⟨.ge, 2000, 1⟩), (some ⟨.le, 10000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-ventas-por-sorteo:art-10:007", "art-10", .sancion, "general", .anios, (some ⟨.ge, 2, 1⟩), (some ⟨.le, 4, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-ventas-por-sorteo:art-10:008", "art-10", .sancion, "general", .centavosUsd, (some ⟨.ge, 500000, 1⟩), (some ⟨.le, 1000000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-ventas-por-sorteo:art-11:001", "art-11", .tasa, "administracion", .puntosBase, none, (some ⟨.le, 5000, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-de-ventas-por-sorteo:art-11:002", "art-11", .tasa, "administracion", .puntosBase, none, (some ⟨.le, 5000, 1⟩), false, false, "no exceder"⟩
    ]
  }

def modelo_ley_del_sistema_ecuatoriano_de_la_calidad : ModeloNorma :=
  { slug := "ley-del-sistema-ecuatoriano-de-la-calidad"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 87
    totalUnidadesVigentes := 81
    articulosEjecutables := ["art-9-innum-1", "art-12-innum-1", "art-14", "art-23", "art-25", "art-26", "art-27", "art-28", "art-29", "art-31", "art-32", "art-34", "art-37", "art-40", "art-41", "art-44", "art-52", "art-53", "art-53-1", "art-53-2", "art-56-3", "art-58", "disposicion-general-sexta", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-cuarta", "disposicion-transitoria-octava"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-7", "art-8", "art-9", "art-12", "art-15", "art-19", "art-20", "art-21", "art-22", "art-24", "art-30", "art-33", "art-35", "art-38", "art-39", "art-42", "art-43", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-53-3", "art-54", "art-55", "art-55-1", "art-56", "art-56-1", "art-56-2", "art-56-4", "art-57", "art-59", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-septima"]
    articulosEstructurales := ["art-6", "art-17", "art-18", "art-36", "art-60", "art-61", "disposicion-transitoria-tercera", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-9-innum-1:001", "art-9-innum-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-12-innum-1:001", "art-12-innum-1", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-14:001", "art-14", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-23:001", "art-23", .plazo, "persona_natural", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-25:001", "art-25", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-26:001", "art-26", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-27:001", "art-27", .plazo, "general", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-28:001", "art-28", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-29:001", "art-29", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-31:001", "art-31", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-32:001", "art-32", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-34:001", "art-34", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-37:001", "art-37", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-40:001", "art-40", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-41:001", "art-41", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-44:001", "art-44", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-52:001", "art-52", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-53:001", "art-53", .sancion, "general", .sbu, none, (some ⟨.le, 1500, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-53:002", "art-53", .sancion, "general", .sbu, none, (some ⟨.le, 4000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-53:003", "art-53", .sancion, "general", .sbu, none, (some ⟨.le, 8000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-53:004", "art-53", .sancion, "general", .sbu, (some ⟨.eq, 15000, 1⟩), (some ⟨.eq, 15000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-53:005", "art-53", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-53:006", "art-53", .sancion, "administracion", .sbu, (some ⟨.eq, 15000, 1⟩), (some ⟨.eq, 15000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-53-1:001", "art-53-1", .sancion, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-53-1:002", "art-53-1", .sancion, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-53-1:003", "art-53-1", .sancion, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-53-1:004", "art-53-1", .sancion, "general", .puntosBase, (some ⟨.eq, 8000, 1⟩), (some ⟨.eq, 8000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-53-2:001", "art-53-2", .sancion, "general", .sbu, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-56-3:001", "art-56-3", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-58:001", "art-58", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-58:002", "art-58", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-58:003", "art-58", .plazo, "general", .horas, (some ⟨.ge, 24, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:art-58:004", "art-58", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:disposicion-general-sexta:001", "disposicion-general-sexta", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "administracion", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-del-sistema-ecuatoriano-de-la-calidad:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_especial_de_reestructuracion_del_programa_de_vivienda_de_inte : ModeloNorma :=
  { slug := "ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 4
    totalUnidadesVigentes := 4
    articulosEjecutables := ["art-1", "art-2"]
    articulosL4 := ["art-3", "art-4"]
    articulosEstructurales := []
    reglas := [
      ⟨"ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte:art-1:001", "art-1", .umbral, "administracion", .otra, (some ⟨.eq, 9000000, 1⟩), (some ⟨.eq, 9000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte:art-1:002", "art-1", .tasa, "administracion", .puntosBase, (some ⟨.eq, 4596, 1⟩), (some ⟨.eq, 4596, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte:art-2:001", "art-2", .plazo, "administracion", .dias, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte:art-2:002", "art-2", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩
    ]
  }

def modelo_ley_organica_de_defensa_del_consumidor : ModeloNorma :=
  { slug := "ley-organica-de-defensa-del-consumidor"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 112
    totalUnidadesVigentes := 98
    articulosEjecutables := ["art-5", "art-6", "art-8", "art-9", "art-11", "art-12", "art-14", "art-15", "art-16", "art-19", "art-21", "art-22", "art-23", "art-25", "art-27", "art-31", "art-32", "art-33", "art-35", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-44", "art-45", "art-46", "art-47", "art-49", "art-51", "art-55", "art-57", "art-58", "art-62", "art-70", "art-71", "art-72", "art-74", "art-75", "art-76", "art-77", "art-79", "art-81", "art-85", "art-86", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-quinta"]
    articulosL4 := ["art-1", "art-3", "art-4", "art-6-1", "art-7", "art-10", "art-13", "art-17", "art-18", "art-20", "art-24", "art-26", "art-28", "art-29", "art-30", "art-34", "art-36", "art-43", "art-48", "art-50", "art-52", "art-53", "art-56", "art-59", "art-60", "art-61", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-73", "art-78", "art-80", "art-87", "art-88", "art-89", "art-90", "art-91", "art-92", "art-93", "art-95"]
    articulosEstructurales := ["art-2", "disposicion-final-primera", "disposicion-final-segunda", "disposicion-final-tercera", "disposicion-transitoria-cuarta"]
    reglas := [
      ⟨"ley-organica-de-defensa-del-consumidor:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-6:001", "art-6", .prohibicion, "persona_natural", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-8:001", "art-8", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-9:001", "art-9", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-11:001", "art-11", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-12:001", "art-12", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-14:001", "art-14", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-15:001", "art-15", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-16:001", "art-16", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-19:001", "art-19", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-21:001", "art-21", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-22:001", "art-22", .plazo, "persona_natural", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-22:002", "art-22", .plazo, "persona_natural", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-23:001", "art-23", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-25:001", "art-25", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-27:001", "art-27", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-31:001", "art-31", .plazo, "general", .meses, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-32:001", "art-32", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-33:001", "art-33", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-35:001", "art-35", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-37:001", "art-37", .plazo, "persona_natural", .dias, (some ⟨.ge, 10, 1⟩), none, false, true, "de anticipación"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-38:001", "art-38", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-39:001", "art-39", .plazo, "persona_natural", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-39:002", "art-39", .plazo, "persona_natural", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-39:003", "art-39", .plazo, "persona_natural", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-39:004", "art-39", .plazo, "persona_natural", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-40:001", "art-40", .plazo, "persona_natural", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-41:001", "art-41", .plazo, "persona_natural", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-41:002", "art-41", .plazo, "persona_natural", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-41:003", "art-41", .plazo, "persona_natural", .dias, (some ⟨.ge, 15, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-42:001", "art-42", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-44:001", "art-44", .plazo, "persona_natural", .dias, (some ⟨.ge, 15, 1⟩), none, false, false, "de anticipación"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-45:001", "art-45", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 15, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-46:001", "art-46", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-47:001", "art-47", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-49:001", "art-49", .prohibicion, "persona_natural", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-51:001", "art-51", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-55:001", "art-55", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-57:001", "art-57", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-58:001", "art-58", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-62:001", "art-62", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-70:001", "art-70", .sancion, "general", .centavosUsd, (some ⟨.ge, 10000, 1⟩), (some ⟨.le, 100000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-70:002", "art-70", .umbral, "trabajador", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 1000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-71:001", "art-71", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-71:002", "art-71", .sancion, "general", .centavosUsd, (some ⟨.ge, 12000, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-72:001", "art-72", .sancion, "general", .centavosUsd, (some ⟨.ge, 100000, 1⟩), (some ⟨.le, 400000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-72:002", "art-72", .tasa, "general", .puntosBase, (some ⟨.ge, 3000, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-74:001", "art-74", .sancion, "general", .centavosUsd, (some ⟨.ge, 100000, 1⟩), (some ⟨.le, 500000, 1⟩), false, true, "rango"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-75:001", "art-75", .sancion, "general", .centavosUsd, (some ⟨.ge, 5000, 1⟩), (some ⟨.le, 50000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-76:001", "art-76", .sancion, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-76:002", "art-76", .sancion, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-77:001", "art-77", .sancion, "general", .centavosUsd, (some ⟨.ge, 100000, 1⟩), (some ⟨.le, 500000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-79:001", "art-79", .sancion, "administracion", .centavosUsd, (some ⟨.ge, 50000, 1⟩), (some ⟨.le, 500000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-81:001", "art-81", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-85:001", "art-85", .plazo, "juez", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-85:002", "art-85", .plazo, "juez", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:art-86:001", "art-86", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .meses, none, (some ⟨.le, 9, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-defensa-del-consumidor:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelo_ley_organica_de_economia_popular_y_solidaria : ModeloNorma :=
  { slug := "ley-organica-de-economia-popular-y-solidaria"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 232
    totalUnidadesVigentes := 196
    articulosEjecutables := ["art-6", "art-10", "art-14", "art-17", "art-18", "art-20-3", "art-20-4", "art-20-6", "art-22", "art-24", "art-27", "art-28", "art-36", "art-37", "art-38", "art-40", "art-41", "art-43", "art-45", "art-49", "art-50", "art-54", "art-56", "art-57", "art-58", "art-62", "art-64-innum-1", "art-66", "art-68", "art-69", "art-120-innum-1", "art-120-innum-2", "art-120-innum-4", "art-130", "art-132", "art-143", "art-148", "art-149", "art-150", "art-152-2", "art-158", "art-167", "art-168", "art-171", "art-172", "art-173", "art-175", "art-177", "art-181", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-sexta", "disposicion-transitoria-decimo-cuarta", "disposicion-transitoria-decimo-septima", "disposicion-transitoria-decimo-octava"]
    articulosL4 := ["art-2", "art-4", "art-5", "art-7", "art-8", "art-9", "art-11", "art-12", "art-13", "art-15", "art-16", "art-18-1", "art-19", "art-20", "art-20-1", "art-20-2", "art-20-5", "art-21", "art-23", "art-25", "art-26", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-39", "art-42", "art-44", "art-46", "art-47", "art-48", "art-51", "art-52", "art-53", "art-55", "art-59", "art-60", "art-61", "art-63", "art-64", "art-65", "art-67", "art-70", "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80", "art-95", "art-106", "art-107", "art-108", "art-120-innum-3", "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-129", "art-131", "art-133", "art-134", "art-135", "art-136", "art-137", "art-138", "art-139", "art-140", "art-141", "art-142", "art-144", "art-145", "art-146", "art-147", "art-147-1", "art-147-2", "art-152", "art-152-1", "art-152-3", "art-153", "art-154", "art-155", "art-156", "art-159", "art-160", "art-161", "art-162", "art-165", "art-166", "art-169", "art-170", "art-174", "art-176", "art-178", "art-179", "art-180", "art-182", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-octava"]
    articulosEstructurales := ["art-1", "art-3", "art-151", "art-157", "art-163", "art-164", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-undecima", "disposicion-transitoria-duodecima", "disposicion-transitoria-decimo-tercera", "disposicion-transitoria-decimo-quinta", "disposicion-transitoria-decimo-sexta", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-10:001", "art-10", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-14:001", "art-14", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, true, "fracción de votos"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-17:001", "art-17", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-18:001", "art-18", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-20-3:001", "art-20-3", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-20-4:001", "art-20-4", .plazo, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-20-4:002", "art-20-4", .plazo, "general", .anios, (some ⟨.gt, 2, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-20-6:001", "art-20-6", .tasa, "administracion", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-22:001", "art-22", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-24:001", "art-24", .tasa, "general", .puntosBase, (some ⟨.ge, 7500, 1⟩), none, false, true, "no menos de"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-27:001", "art-27", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-28:001", "art-28", .tasa, "general", .puntosBase, (some ⟨.ge, 7500, 1⟩), none, false, true, "no menos de"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-36:001", "art-36", .plazo, "general", .dias, (some ⟨.gt, 90, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-37:001", "art-37", .plazo, "general", .dias, (some ⟨.gt, 90, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-38:001", "art-38", .plazo, "general", .anios, none, (some ⟨.le, 4, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-40:001", "art-40", .plazo, "general", .anios, none, (some ⟨.le, 4, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-41:001", "art-41", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-43:001", "art-43", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-45:001", "art-45", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-49:001", "art-49", .tasa, "general", .puntosBase, none, (some ⟨.le, 500, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-49:002", "art-49", .tasa, "general", .puntosBase, none, (some ⟨.le, 1000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-50:001", "art-50", .tasa, "general", .puntosBase, (some ⟨.ge, 3000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-54:001", "art-54", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-54:002", "art-54", .tasa, "general", .puntosBase, (some ⟨.ge, 3000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-54:003", "art-54", .tasa, "general", .puntosBase, (some ⟨.eq, 4000, 1⟩), (some ⟨.eq, 4000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-54:004", "art-54", .tasa, "administracion", .puntosBase, none, (some ⟨.le, 500, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-54:005", "art-54", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-56:001", "art-56", .tasa, "administracion", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, true, "fracción de votos"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-57:001", "art-57", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "mayoria"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-57:002", "art-57", .plazo, "general", .anios, (some ⟨.gt, 2, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-58:001", "art-58", .plazo, "administracion", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-58:002", "art-58", .plazo, "administracion", .meses, (some ⟨.gt, 3, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-62:001", "art-62", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-64-innum-1:001", "art-64-innum-1", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-66:001", "art-66", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-68:001", "art-68", .tasa, "general", .puntosBase, (some ⟨.ge, 2500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-69:001", "art-69", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-69:002", "art-69", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-120-innum-1:001", "art-120-innum-1", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-120-innum-2:001", "art-120-innum-2", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-120-innum-4:001", "art-120-innum-4", .sancion, "institucion_financiera", .sbu, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-120-innum-4:002", "art-120-innum-4", .sancion, "institucion_financiera", .sbu, none, (some ⟨.le, 2000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-120-innum-4:003", "art-120-innum-4", .sancion, "trabajador", .sbu, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-120-innum-4:004", "art-120-innum-4", .plazo, "general", .diasHabiles, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-130:001", "art-130", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-132:001", "art-132", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-143:001", "art-143", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-148:001", "art-148", .plazo, "general", .anios, (some ⟨.gt, 1, 1⟩), none, false, false, "después de"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-149:001", "art-149", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-150:001", "art-150", .plazo, "administracion", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-152-2:001", "art-152-2", .plazo, "administracion", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-158:001", "art-158", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-167:001", "art-167", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-168:001", "art-168", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-171:001", "art-171", .sancion, "general", .sbu, none, (some ⟨.le, 10000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-171:002", "art-171", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-172:001", "art-172", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-173:001", "art-173", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-175:001", "art-175", .plazo, "general", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-175:002", "art-175", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-175:003", "art-175", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-175:004", "art-175", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-177:001", "art-177", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-181:001", "art-181", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-181:002", "art-181", .plazo, "juez", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-181:003", "art-181", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:art-181:004", "art-181", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "más uno"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:disposicion-general-tercera:001", "disposicion-general-tercera", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:disposicion-general-cuarta:001", "disposicion-general-cuarta", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:disposicion-general-quinta:001", "disposicion-general-quinta", .obligacion, "institucion_financiera", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:disposicion-transitoria-sexta:002", "disposicion-transitoria-sexta", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:disposicion-transitoria-decimo-cuarta:001", "disposicion-transitoria-decimo-cuarta", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:disposicion-transitoria-decimo-septima:001", "disposicion-transitoria-decimo-septima", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-economia-popular-y-solidaria:disposicion-transitoria-decimo-octava:001", "disposicion-transitoria-decimo-octava", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_emprendimiento_e_innovacion : ModeloNorma :=
  { slug := "ley-organica-de-emprendimiento-e-innovacion"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 89
    totalUnidadesVigentes := 89
    articulosEjecutables := ["art-3", "art-5", "art-9", "art-10", "art-11", "art-12", "art-12-1", "art-16", "art-17", "art-18", "art-19", "art-21", "art-22", "art-25", "art-27", "art-29", "art-31", "art-35", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-48", "art-50", "art-52", "art-53", "art-55", "art-56", "art-57", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-decima", "disposicion-transitoria-decimo-primera", "disposicion-transitoria-decimo-segunda", "disposicion-transitoria-decimo-tercera", "disposicion-transitoria-decimo-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-4", "art-6", "art-7", "art-8", "art-13", "art-14", "art-15", "art-20", "art-23", "art-23-1", "art-24", "art-26", "art-30", "art-32", "art-33", "art-34", "art-36", "art-46", "art-47", "art-49", "art-51", "art-54", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"]
    articulosEstructurales := ["art-28", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-reformatoria-octava", "disposicion-reformatoria-novena", "disposicion-reformatoria-decima", "disposicion-reformatoria-decimo-primera", "disposicion-transitoria-novena", "disposicion-transitoria-decimo-sexta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-3:001", "art-3", .plazo, "general", .anios, none, (some ⟨.lt, 5, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-5:001", "art-5", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-9:001", "art-9", .umbral, "general", .anios, (some ⟨.ge, 18, 1⟩), (some ⟨.le, 35, 1⟩), false, false, "rango"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-10:001", "art-10", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-11:001", "art-11", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-12:001", "art-12", .plazo, "trabajador", .anios, none, (some ⟨.lt, 5, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-12:002", "art-12", .umbral, "trabajador", .centavosUsd, none, (some ⟨.lt, 100000000, 1⟩), false, false, "menor"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-12-1:001", "art-12-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-16:001", "art-16", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-17:001", "art-17", .umbral, "general", .otra, (some ⟨.eq, 40, 1⟩), (some ⟨.eq, 40, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-18:001", "art-18", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-19:001", "art-19", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-21:001", "art-21", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-22:001", "art-22", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-25:001", "art-25", .plazo, "general", .meses, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-27:001", "art-27", .tasa, "persona_juridica", .puntosBase, none, (some ⟨.le, 4900, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-29:001", "art-29", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-31:001", "art-31", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-35:001", "art-35", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-37:001", "art-37", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-38:001", "art-38", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-39:001", "art-39", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-40:001", "art-40", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-41:001", "art-41", .umbral, "general", .sbu, none, (some ⟨.le, 100000, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-42:001", "art-42", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "no exceder"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-43:001", "art-43", .plazo, "institucion_financiera", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-43:002", "art-43", .plazo, "institucion_financiera", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-44:001", "art-44", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-45:001", "art-45", .obligacion, "empleador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-48:001", "art-48", .tasa, "general", .puntosBase, (some ⟨.gt, 5000, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-48:002", "art-48", .plazo, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "hasta_antes"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-48:003", "art-48", .plazo, "administracion", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "hasta_antes"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-48:004", "art-48", .plazo, "administracion", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "hasta_antes"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-48:005", "art-48", .tasa, "general", .puntosBase, (some ⟨.gt, 5000, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-48:006", "art-48", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-50:001", "art-50", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-52:001", "art-52", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-52:002", "art-52", .tasa, "administracion", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-53:001", "art-53", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-55:001", "art-55", .tasa, "general", .puntosBase, (some ⟨.gt, 5000, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-56:001", "art-56", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-57:001", "art-57", .tasa, "administracion", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:art-57:002", "art-57", .tasa, "administracion", .puntosBase, (some ⟨.gt, 5000, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "general", .diasHabiles, none, (some ⟨.le, 365, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:disposicion-transitoria-octava:002", "disposicion-transitoria-octava", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:disposicion-transitoria-decimo-primera:001", "disposicion-transitoria-decimo-primera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:disposicion-transitoria-decimo-segunda:001", "disposicion-transitoria-decimo-segunda", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:disposicion-transitoria-decimo-tercera:001", "disposicion-transitoria-decimo-tercera", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-emprendimiento-e-innovacion:disposicion-transitoria-decimo-cuarta:001", "disposicion-transitoria-decimo-cuarta", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_empresas_publicas : ModeloNorma :=
  { slug := "ley-organica-de-empresas-publicas"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 85
    totalUnidadesVigentes := 85
    articulosEjecutables := ["art-5", "art-7", "art-8", "art-10", "art-14", "art-15", "art-17", "art-22", "art-23", "art-30", "art-31", "art-34", "art-35", "art-36", "art-39", "art-40", "art-45", "art-47", "art-50", "art-56", "art-58", "disposicion-general-quinta", "disposicion-general-novena", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-decima"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-6", "art-11", "art-12", "art-13", "art-18", "art-19", "art-20", "art-21", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-32", "art-33", "art-37", "art-38", "art-41", "art-42", "art-43", "art-44", "art-46", "art-48", "art-49", "art-51", "art-52", "art-53", "art-54", "art-55", "art-57", "art-59", "art-60", "art-61", "art-62", "art-63", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-sexta", "disposicion-general-octava"]
    articulosEstructurales := ["art-9", "art-16", "disposicion-general-septima", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-final-primera", "disposicion-final-segunda", "disposicion-final-tercera"]
    reglas := [
      ⟨"ley-organica-de-empresas-publicas:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-empresas-publicas:art-7:001", "art-7", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-empresas-publicas:art-8:001", "art-8", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-empresas-publicas:art-10:001", "art-10", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-empresas-publicas:art-14:001", "art-14", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-empresas-publicas:art-15:001", "art-15", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-empresas-publicas:art-17:001", "art-17", .tasa, "general", .puntosBase, (some ⟨.ge, 400, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-organica-de-empresas-publicas:art-22:001", "art-22", .prohibicion, "persona_natural", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-empresas-publicas:art-23:001", "art-23", .umbral, "trabajador", .sbu, none, (some ⟨.le, 700, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-empresas-publicas:art-23:002", "art-23", .umbral, "trabajador", .sbu, none, (some ⟨.le, 21000, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-empresas-publicas:art-30:001", "art-30", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-empresas-publicas:art-31:001", "art-31", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-empresas-publicas:art-34:001", "art-34", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-empresas-publicas:art-35:001", "art-35", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-empresas-publicas:art-36:001", "art-36", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-empresas-publicas:art-39:001", "art-39", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-empresas-publicas:art-40:001", "art-40", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-empresas-publicas:art-45:001", "art-45", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-empresas-publicas:art-47:001", "art-47", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-empresas-publicas:art-50:001", "art-50", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-empresas-publicas:art-56:001", "art-56", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-empresas-publicas:art-58:001", "art-58", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-empresas-publicas:disposicion-general-quinta:001", "disposicion-general-quinta", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-empresas-publicas:disposicion-general-novena:001", "disposicion-general-novena", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-empresas-publicas:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-empresas-publicas:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-empresas-publicas:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-empresas-publicas:disposicion-transitoria-segunda:003", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-empresas-publicas:disposicion-transitoria-segunda:004", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-organica-de-empresas-publicas:disposicion-transitoria-segunda:005", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, none, (some ⟨.le, 360, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-empresas-publicas:disposicion-transitoria-segunda:006", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-empresas-publicas:disposicion-transitoria-segunda:007", "disposicion-transitoria-segunda", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-empresas-publicas:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-empresas-publicas:disposicion-transitoria-tercera:002", "disposicion-transitoria-tercera", .plazo, "administracion", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-empresas-publicas:disposicion-transitoria-tercera:003", "disposicion-transitoria-tercera", .plazo, "militar_policial", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-empresas-publicas:disposicion-transitoria-tercera:004", "disposicion-transitoria-tercera", .plazo, "militar_policial", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-empresas-publicas:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-organica-de-empresas-publicas:disposicion-transitoria-decima:002", "disposicion-transitoria-decima", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-empresas-publicas:disposicion-transitoria-decima:003", "disposicion-transitoria-decima", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 120, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-empresas-publicas:disposicion-transitoria-decima:004", "disposicion-transitoria-decima", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-empresas-publicas:disposicion-transitoria-decima:005", "disposicion-transitoria-decima", .tasa, "general", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_pagos_en_plazos_justos_primero_las_mypes : ModeloNorma :=
  { slug := "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 18
    totalUnidadesVigentes := 18
    articulosEjecutables := ["art-4", "art-12", "disposicion-general-primera", "disposicion-general-tercera", "disposicion-transitoria-unica"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "disposicion-general-segunda", "disposicion-general-cuarta"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-pagos-en-plazos-justos-primero-las-mypes:art-4:001", "art-4", .plazo, "general", .dias, none, (some ⟨.le, 45, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-pagos-en-plazos-justos-primero-las-mypes:art-4:002", "art-4", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-pagos-en-plazos-justos-primero-las-mypes:art-12:001", "art-12", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "igual o menor"⟩,
      ⟨"ley-organica-de-pagos-en-plazos-justos-primero-las-mypes:disposicion-general-primera:001", "disposicion-general-primera", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-pagos-en-plazos-justos-primero-las-mypes:disposicion-general-primera:002", "disposicion-general-primera", .plazo, "general", .dias, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-organica-de-pagos-en-plazos-justos-primero-las-mypes:disposicion-general-primera:003", "disposicion-general-primera", .plazo, "general", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "no mayor"⟩,
      ⟨"ley-organica-de-pagos-en-plazos-justos-primero-las-mypes:disposicion-general-tercera:001", "disposicion-general-tercera", .plazo, "general", .horas, none, (some ⟨.le, 72, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-organica-de-pagos-en-plazos-justos-primero-las-mypes:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_organica_de_regulacion_contra_la_competencia_desleal : ModeloNorma :=
  { slug := "ley-organica-de-regulacion-contra-la-competencia-desleal"
    area := .a3SocietarioMercantilCivil
    totalUnidadesCorpus := 81
    totalUnidadesVigentes := 81
    articulosEjecutables := ["art-3", "art-11", "art-12", "art-14", "art-15", "art-16", "art-20", "art-21", "art-23", "art-24", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-34", "art-37", "art-40", "art-41", "art-42", "art-43", "art-54", "art-56", "art-57", "art-61", "art-63", "art-68", "art-70", "art-73"]
    articulosL4 := ["art-1", "art-2", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-13", "art-17", "art-18", "art-19", "art-22", "art-25", "art-32", "art-33", "art-35", "art-36", "art-38", "art-39", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53", "art-55", "art-58", "art-59", "art-60", "art-62", "art-64", "art-65", "art-66", "art-67", "art-69", "art-71", "art-72", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"]
    articulosEstructurales := ["art-4", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-3:001", "art-3", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-11:001", "art-11", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-12:001", "art-12", .plazo, "administracion", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-14:001", "art-14", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-15:001", "art-15", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-15:002", "art-15", .plazo, "general", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-16:001", "art-16", .plazo, "general", .diasHabiles, none, (some ⟨.le, 60, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-20:001", "art-20", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-20:002", "art-20", .plazo, "general", .diasHabiles, (some ⟨.eq, 150, 1⟩), (some ⟨.eq, 150, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-20:003", "art-20", .plazo, "general", .diasHabiles, (some ⟨.eq, 75, 1⟩), (some ⟨.eq, 75, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-21:001", "art-21", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-23:001", "art-23", .plazo, "general", .diasHabiles, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-24:001", "art-24", .plazo, "general", .diasHabiles, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-26:001", "art-26", .plazo, "general", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-27:001", "art-27", .plazo, "general", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-28:001", "art-28", .plazo, "general", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-29:001", "art-29", .plazo, "general", .diasHabiles, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-30:001", "art-30", .plazo, "general", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-31:001", "art-31", .plazo, "general", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-31:002", "art-31", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-31:003", "art-31", .plazo, "general", .diasHabiles, (some ⟨.eq, 45, 1⟩), (some ⟨.eq, 45, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-34:001", "art-34", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-37:001", "art-37", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-40:001", "art-40", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-41:001", "art-41", .plazo, "juez", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-42:001", "art-42", .plazo, "general", .diasHabiles, none, (some ⟨.le, 45, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-43:001", "art-43", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 120, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-54:001", "art-54", .sancion, "general", .puntosBase, none, (some ⟨.le, 1200, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-56:001", "art-56", .sancion, "general", .puntosBase, none, (some ⟨.le, 1000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-56:002", "art-56", .sancion, "general", .puntosBase, none, (some ⟨.le, 100, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-57:001", "art-57", .sancion, "administracion", .sbu, none, (some ⟨.le, 20000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-61:001", "art-61", .plazo, "general", .anios, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-63:001", "art-63", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-68:001", "art-68", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-70:001", "art-70", .obligacion, "trabajador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-73:001", "art-73", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-organica-de-regulacion-contra-la-competencia-desleal:art-73:002", "art-73", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelosShard04 : List ModeloNorma := [
  modelo_ley_de_concurso_preventivo,
  modelo_ley_de_empresas_unipersonales_de_responsabilidad_limitada,
  modelo_ley_de_facilitacion_de_las_exportaciones_y_del_transporte_acuatic,
  modelo_ley_de_inquilinato,
  modelo_ley_de_la_camara_nacional_de_acuacultura,
  modelo_ley_de_la_camara_nacional_de_pesqueria,
  modelo_ley_de_las_camaras_de_la_construccion,
  modelo_ley_de_legalizacion_de_la_tenencia_de_tierras_a_favor_de_los_mora,
  modelo_ley_de_legalizacion_de_terrenos_a_favor_de_los_moradores_de_los_p,
  modelo_ley_de_los_corredores_de_bienes_raices,
  modelo_ley_de_propiedad_horizontal,
  modelo_ley_de_regimen_de_maquila,
  modelo_ley_de_registro,
  modelo_ley_de_ventas_por_sorteo,
  modelo_ley_del_sistema_ecuatoriano_de_la_calidad,
  modelo_ley_especial_de_reestructuracion_del_programa_de_vivienda_de_inte,
  modelo_ley_organica_de_defensa_del_consumidor,
  modelo_ley_organica_de_economia_popular_y_solidaria,
  modelo_ley_organica_de_emprendimiento_e_innovacion,
  modelo_ley_organica_de_empresas_publicas,
  modelo_ley_organica_de_pagos_en_plazos_justos_primero_las_mypes,
  modelo_ley_organica_de_regulacion_contra_la_competencia_desleal
]

noncomputable def shard04FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_ley_de_concurso_preventivo LeyesEc.Corpus.«ley-de-concurso-preventivo» &&
  modeloFielAlCorpus modelo_ley_de_empresas_unipersonales_de_responsabilidad_limitada LeyesEc.Corpus.«ley-de-empresas-unipersonales-de-responsabilidad-limitada» &&
  modeloFielAlCorpus modelo_ley_de_facilitacion_de_las_exportaciones_y_del_transporte_acuatic LeyesEc.Corpus.«ley-de-facilitacion-de-las-exportaciones-y-del-transporte-acuatic» &&
  modeloFielAlCorpus modelo_ley_de_inquilinato LeyesEc.Corpus.«ley-de-inquilinato» &&
  modeloFielAlCorpus modelo_ley_de_la_camara_nacional_de_acuacultura LeyesEc.Corpus.«ley-de-la-camara-nacional-de-acuacultura» &&
  modeloFielAlCorpus modelo_ley_de_la_camara_nacional_de_pesqueria LeyesEc.Corpus.«ley-de-la-camara-nacional-de-pesqueria» &&
  modeloFielAlCorpus modelo_ley_de_las_camaras_de_la_construccion LeyesEc.Corpus.«ley-de-las-camaras-de-la-construccion» &&
  modeloFielAlCorpus modelo_ley_de_legalizacion_de_la_tenencia_de_tierras_a_favor_de_los_mora LeyesEc.Corpus.«ley-de-legalizacion-de-la-tenencia-de-tierras-a-favor-de-los-mora» &&
  modeloFielAlCorpus modelo_ley_de_legalizacion_de_terrenos_a_favor_de_los_moradores_de_los_p LeyesEc.Corpus.«ley-de-legalizacion-de-terrenos-a-favor-de-los-moradores-de-los-p» &&
  modeloFielAlCorpus modelo_ley_de_los_corredores_de_bienes_raices LeyesEc.Corpus.«ley-de-los-corredores-de-bienes-raices» &&
  modeloFielAlCorpus modelo_ley_de_propiedad_horizontal LeyesEc.Corpus.«ley-de-propiedad-horizontal» &&
  modeloFielAlCorpus modelo_ley_de_regimen_de_maquila LeyesEc.Corpus.«ley-de-regimen-de-maquila» &&
  modeloFielAlCorpus modelo_ley_de_registro LeyesEc.Corpus.«ley-de-registro» &&
  modeloFielAlCorpus modelo_ley_de_ventas_por_sorteo LeyesEc.Corpus.«ley-de-ventas-por-sorteo» &&
  modeloFielAlCorpus modelo_ley_del_sistema_ecuatoriano_de_la_calidad LeyesEc.Corpus.«ley-del-sistema-ecuatoriano-de-la-calidad» &&
  modeloFielAlCorpus modelo_ley_especial_de_reestructuracion_del_programa_de_vivienda_de_inte LeyesEc.Corpus.«ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte» &&
  modeloFielAlCorpus modelo_ley_organica_de_defensa_del_consumidor LeyesEc.Corpus.«ley-organica-de-defensa-del-consumidor» &&
  modeloFielAlCorpus modelo_ley_organica_de_economia_popular_y_solidaria LeyesEc.Corpus.«ley-organica-de-economia-popular-y-solidaria» &&
  modeloFielAlCorpus modelo_ley_organica_de_emprendimiento_e_innovacion LeyesEc.Corpus.«ley-organica-de-emprendimiento-e-innovacion» &&
  modeloFielAlCorpus modelo_ley_organica_de_empresas_publicas LeyesEc.Corpus.«ley-organica-de-empresas-publicas» &&
  modeloFielAlCorpus modelo_ley_organica_de_pagos_en_plazos_justos_primero_las_mypes LeyesEc.Corpus.«ley-organica-de-pagos-en-plazos-justos-primero-las-mypes» &&
  modeloFielAlCorpus modelo_ley_organica_de_regulacion_contra_la_competencia_desleal LeyesEc.Corpus.«ley-organica-de-regulacion-contra-la-competencia-desleal»

theorem shard04_fiel_al_corpus :
    shard04FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A3.Normas04
