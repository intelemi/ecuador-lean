-- Generado por scripts/generar_lean.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Basic

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Corpus
open LeyesEc

/-- Ley de Ejercicio Profesional de los Choferes Profesionales (8 unidades) -/
noncomputable def «ley-de-ejercicio-profesional-de-los-choferes-profesionales» : Norma :=
  { slug := "ley-de-ejercicio-profesional-de-los-choferes-profesionales",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-ejercicio-profesional-de-los-choferes-profesionales» :
    normaValida «ley-de-ejercicio-profesional-de-los-choferes-profesionales» 8 = true := by
  decide +kernel

/-- Ley de Ejercicio Profesional de los Doctores y Profesionales en Química y Farmacia, Bioquímica y Farmacia, Químico en Alimentos, Bioquímico Clínico y Químico del Ecuador (19 unidades) -/
noncomputable def «ley-de-ejercicio-profesional-de-los-doctores-y-profesionales-en-q» : Norma :=
  { slug := "ley-de-ejercicio-profesional-de-los-doctores-y-profesionales-en-q",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "art-8", estado := .vigente },
    { id := "art-9", estado := .vigente },
    { id := "art-10", estado := .vigente },
    { id := "art-11", estado := .vigente },
    { id := "art-12", estado := .vigente },
    { id := "art-13", estado := .vigente },
    { id := "art-14", estado := .vigente },
    { id := "art-15", estado := .vigente },
    { id := "disposicion-general-unica", estado := .vigente },
    { id := "disposicion-transitoria-unica", estado := .vigente },
    { id := "disposicion-derogatoria-unica", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-ejercicio-profesional-de-los-doctores-y-profesionales-en-q» :
    normaValida «ley-de-ejercicio-profesional-de-los-doctores-y-profesionales-en-q» 19 = true := by
  decide +kernel

/-- Ley de Ejercicio Profesional de los Médicos Anestesiólogos (13 unidades) -/
noncomputable def «ley-de-ejercicio-profesional-de-los-medicos-anestesiologos» : Norma :=
  { slug := "ley-de-ejercicio-profesional-de-los-medicos-anestesiologos",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "art-8", estado := .vigente },
    { id := "art-9", estado := .vigente },
    { id := "art-10", estado := .vigente },
    { id := "art-11", estado := .vigente },
    { id := "art-12", estado := .vigente },
    { id := "disposicion-transitoria-unica", estado := .vigente }] }
theorem «valida:ley-de-ejercicio-profesional-de-los-medicos-anestesiologos» :
    normaValida «ley-de-ejercicio-profesional-de-los-medicos-anestesiologos» 13 = true := by
  decide +kernel

/-- Ley de Ejercicio Profesional de los Tecnólogos Médicos (13 unidades) -/
noncomputable def «ley-de-ejercicio-profesional-de-los-tecnologos-medicos» : Norma :=
  { slug := "ley-de-ejercicio-profesional-de-los-tecnologos-medicos",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .inconstitucional },
    { id := "art-7", estado := .vigente },
    { id := "art-8", estado := .vigente },
    { id := "art-9", estado := .vigente },
    { id := "art-10", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-ejercicio-profesional-de-los-tecnologos-medicos» :
    normaValida «ley-de-ejercicio-profesional-de-los-tecnologos-medicos» 13 = true := by
  decide +kernel

/-- Ley de Empresas Unipersonales de Responsabilidad Limitada (72 unidades) -/
noncomputable def «ley-de-empresas-unipersonales-de-responsabilidad-limitada» : Norma :=
  { slug := "ley-de-empresas-unipersonales-de-responsabilidad-limitada",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "art-8", estado := .vigente },
    { id := "art-9", estado := .vigente },
    { id := "art-10", estado := .vigente },
    { id := "art-11", estado := .vigente },
    { id := "art-12", estado := .vigente },
    { id := "art-13", estado := .vigente },
    { id := "art-14", estado := .vigente },
    { id := "art-15", estado := .vigente },
    { id := "art-16", estado := .vigente },
    { id := "art-17", estado := .vigente },
    { id := "art-18", estado := .vigente },
    { id := "art-19", estado := .vigente },
    { id := "art-20", estado := .vigente },
    { id := "art-21", estado := .vigente },
    { id := "art-22", estado := .vigente },
    { id := "art-23", estado := .vigente },
    { id := "art-24", estado := .vigente },
    { id := "art-25", estado := .vigente },
    { id := "art-26", estado := .vigente },
    { id := "art-27", estado := .vigente },
    { id := "art-28", estado := .vigente },
    { id := "art-29", estado := .vigente },
    { id := "art-30", estado := .vigente },
    { id := "art-31", estado := .vigente },
    { id := "art-32", estado := .vigente },
    { id := "art-33", estado := .vigente },
    { id := "art-34", estado := .vigente },
    { id := "art-35", estado := .vigente },
    { id := "art-36", estado := .vigente },
    { id := "art-37", estado := .vigente },
    { id := "art-38", estado := .vigente },
    { id := "art-39", estado := .vigente },
    { id := "art-40", estado := .vigente },
    { id := "art-41", estado := .vigente },
    { id := "art-42", estado := .vigente },
    { id := "art-43", estado := .vigente },
    { id := "art-44", estado := .vigente },
    { id := "art-45", estado := .vigente },
    { id := "art-46", estado := .vigente },
    { id := "art-47", estado := .vigente },
    { id := "art-48", estado := .vigente },
    { id := "art-49", estado := .vigente },
    { id := "art-50", estado := .vigente },
    { id := "art-51", estado := .vigente },
    { id := "art-52", estado := .vigente },
    { id := "art-53", estado := .vigente },
    { id := "art-54", estado := .vigente },
    { id := "art-55", estado := .vigente },
    { id := "art-56", estado := .vigente },
    { id := "art-57", estado := .vigente },
    { id := "art-58", estado := .vigente },
    { id := "art-59", estado := .vigente },
    { id := "art-60", estado := .vigente },
    { id := "art-61", estado := .vigente },
    { id := "art-62", estado := .vigente },
    { id := "art-63", estado := .vigente },
    { id := "art-64", estado := .vigente },
    { id := "art-65", estado := .vigente },
    { id := "art-66", estado := .vigente },
    { id := "art-67", estado := .vigente },
    { id := "art-68", estado := .vigente },
    { id := "disposicion-general-primera", estado := .vigente },
    { id := "disposicion-general-segunda", estado := .vigente },
    { id := "disposicion-transitoria-unica", estado := .derogado },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-empresas-unipersonales-de-responsabilidad-limitada» :
    normaValida «ley-de-empresas-unipersonales-de-responsabilidad-limitada» 72 = true := by
  decide +kernel

/-- Ley de Escalafón para Médicos (20 unidades) -/
noncomputable def «ley-de-escalafon-para-medicos» : Norma :=
  { slug := "ley-de-escalafon-para-medicos",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "art-8", estado := .vigente },
    { id := "art-9", estado := .vigente },
    { id := "art-10", estado := .derogado },
    { id := "art-11", estado := .derogado },
    { id := "art-12", estado := .vigente },
    { id := "art-13", estado := .vigente },
    { id := "art-14", estado := .vigente },
    { id := "art-14-innum-1", estado := .vigente },
    { id := "art-15", estado := .vigente },
    { id := "art-16", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-escalafon-para-medicos» :
    normaValida «ley-de-escalafon-para-medicos» 20 = true := by
  decide +kernel

/-- Ley de Escalafón y Sueldos de los Administradores Profesionales del Ecuador (15 unidades) -/
noncomputable def «ley-de-escalafon-y-sueldos-de-los-administradores-profesionales-d» : Norma :=
  { slug := "ley-de-escalafon-y-sueldos-de-los-administradores-profesionales-d",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "art-8", estado := .vigente },
    { id := "art-9", estado := .vigente },
    { id := "art-10", estado := .vigente },
    { id := "art-11", estado := .vigente },
    { id := "art-12", estado := .vigente },
    { id := "art-13", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente }] }
theorem «valida:ley-de-escalafon-y-sueldos-de-los-administradores-profesionales-d» :
    normaValida «ley-de-escalafon-y-sueldos-de-los-administradores-profesionales-d» 15 = true := by
  decide +kernel

/-- Ley de Escalafón y Sueldos de los Arquitectos del Ecuador (25 unidades) -/
noncomputable def «ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador» : Norma :=
  { slug := "ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "art-8", estado := .vigente },
    { id := "art-9", estado := .vigente },
    { id := "art-10", estado := .vigente },
    { id := "art-11", estado := .vigente },
    { id := "art-12", estado := .vigente },
    { id := "art-13", estado := .vigente },
    { id := "art-14", estado := .vigente },
    { id := "art-15", estado := .vigente },
    { id := "art-16", estado := .vigente },
    { id := "art-16-innum-1", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-transitoria-tercera", estado := .vigente },
    { id := "disposicion-transitoria-cuarta", estado := .vigente },
    { id := "disposicion-transitoria-quinta", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente },
    { id := "ley-81--disposicion-transitoria-primera", estado := .vigente },
    { id := "ley-81--disposicion-transitoria-segunda", estado := .vigente }] }
theorem «valida:ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador» :
    normaValida «ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador» 25 = true := by
  decide +kernel

/-- Ley de Escalafón y Sueldos de los Economistas y Doctores en Ciencias Económicas del Ecuador (17 unidades) -/
noncomputable def «ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc» : Norma :=
  { slug := "ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "art-8", estado := .vigente },
    { id := "art-9", estado := .vigente },
    { id := "art-10", estado := .vigente },
    { id := "art-11", estado := .vigente },
    { id := "art-12", estado := .vigente },
    { id := "art-13", estado := .vigente },
    { id := "art-14", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-transitoria-tercera", estado := .vigente }] }
theorem «valida:ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc» :
    normaValida «ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc» 17 = true := by
  decide +kernel

/-- Ley de Escalafón y Sueldos de los Ingenieros Civiles del Ecuador (24 unidades) -/
noncomputable def «ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador» : Norma :=
  { slug := "ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "art-8", estado := .vigente },
    { id := "art-9", estado := .vigente },
    { id := "art-10", estado := .vigente },
    { id := "art-11", estado := .vigente },
    { id := "art-12", estado := .vigente },
    { id := "art-13", estado := .vigente },
    { id := "art-14", estado := .vigente },
    { id := "art-15", estado := .vigente },
    { id := "art-15-innum-1", estado := .vigente },
    { id := "art-16", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-transitoria-tercera", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente },
    { id := "disposicion-transitoria-primera-2", estado := .vigente },
    { id := "disposicion-transitoria-segunda-2", estado := .vigente },
    { id := "disposicion-final-unica-2", estado := .vigente }] }
theorem «valida:ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador» :
    normaValida «ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador» 24 = true := by
  decide +kernel

/-- Ley de Escalafón y Sueldos de los Ingenieros en Geología, Minas y Petróleos (18 unidades) -/
noncomputable def «ley-de-escalafon-y-sueldos-de-los-ingenieros-en-geologia-minas-y» : Norma :=
  { slug := "ley-de-escalafon-y-sueldos-de-los-ingenieros-en-geologia-minas-y",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "art-8", estado := .vigente },
    { id := "art-9", estado := .vigente },
    { id := "art-10", estado := .vigente },
    { id := "art-11", estado := .vigente },
    { id := "art-12", estado := .vigente },
    { id := "art-13", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-transitoria-tercera", estado := .vigente },
    { id := "disposicion-transitoria-cuarta", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-escalafon-y-sueldos-de-los-ingenieros-en-geologia-minas-y» :
    normaValida «ley-de-escalafon-y-sueldos-de-los-ingenieros-en-geologia-minas-y» 18 = true := by
  decide +kernel

/-- Ley de Escalafón y Sueldos de los Ingenieros Químicos del Ecuador (16 unidades) -/
noncomputable def «ley-de-escalafon-y-sueldos-de-los-ingenieros-quimicos-del-ecuador» : Norma :=
  { slug := "ley-de-escalafon-y-sueldos-de-los-ingenieros-quimicos-del-ecuador",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "art-8", estado := .vigente },
    { id := "art-9", estado := .vigente },
    { id := "art-10", estado := .vigente },
    { id := "art-11", estado := .vigente },
    { id := "art-12", estado := .vigente },
    { id := "art-13", estado := .vigente },
    { id := "art-14", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente }] }
theorem «valida:ley-de-escalafon-y-sueldos-de-los-ingenieros-quimicos-del-ecuador» :
    normaValida «ley-de-escalafon-y-sueldos-de-los-ingenieros-quimicos-del-ecuador» 16 = true := by
  decide +kernel

/-- Ley de Escalafón y Sueldos del Periodista Profesional (16 unidades) -/
noncomputable def «ley-de-escalafon-y-sueldos-del-periodista-profesional» : Norma :=
  { slug := "ley-de-escalafon-y-sueldos-del-periodista-profesional",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "art-8", estado := .vigente },
    { id := "art-9", estado := .vigente },
    { id := "art-10", estado := .vigente },
    { id := "art-11", estado := .vigente },
    { id := "art-12", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-transitoria-tercera", estado := .vigente },
    { id := "disposicion-transitoria-cuarta", estado := .vigente }] }
theorem «valida:ley-de-escalafon-y-sueldos-del-periodista-profesional» :
    normaValida «ley-de-escalafon-y-sueldos-del-periodista-profesional» 16 = true := by
  decide +kernel

/-- Ley de Extensión del Seguro Social Campesino (19 unidades) -/
noncomputable def «ley-de-extension-del-seguro-social-campesino» : Norma :=
  { slug := "ley-de-extension-del-seguro-social-campesino",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "art-8", estado := .vigente },
    { id := "art-9", estado := .vigente },
    { id := "art-10", estado := .vigente },
    { id := "art-11", estado := .vigente },
    { id := "art-12", estado := .inconstitucional },
    { id := "art-13", estado := .vigente },
    { id := "art-14", estado := .vigente },
    { id := "art-15", estado := .vigente },
    { id := "art-16", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-transitoria-tercera", estado := .vigente }] }
theorem «valida:ley-de-extension-del-seguro-social-campesino» :
    normaValida «ley-de-extension-del-seguro-social-campesino» 19 = true := by
  decide +kernel

/-- Ley de Facilitación de las Exportaciones y del Transporte Acuático (29 unidades) -/
noncomputable def «ley-de-facilitacion-de-las-exportaciones-y-del-transporte-acuatic» : Norma :=
  { slug := "ley-de-facilitacion-de-las-exportaciones-y-del-transporte-acuatic",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "art-8", estado := .vigente },
    { id := "art-9", estado := .vigente },
    { id := "art-10", estado := .vigente },
    { id := "art-11", estado := .vigente },
    { id := "art-12", estado := .vigente },
    { id := "art-13", estado := .vigente },
    { id := "art-14", estado := .vigente },
    { id := "art-15", estado := .vigente },
    { id := "art-16", estado := .vigente },
    { id := "art-17", estado := .vigente },
    { id := "art-18", estado := .vigente },
    { id := "art-19", estado := .vigente },
    { id := "art-20", estado := .vigente },
    { id := "art-21", estado := .vigente },
    { id := "art-22", estado := .vigente },
    { id := "art-23", estado := .vigente },
    { id := "art-24", estado := .vigente },
    { id := "art-25", estado := .vigente },
    { id := "art-26", estado := .vigente },
    { id := "art-27", estado := .vigente },
    { id := "disposicion-transitoria-unica", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-facilitacion-de-las-exportaciones-y-del-transporte-acuatic» :
    normaValida «ley-de-facilitacion-de-las-exportaciones-y-del-transporte-acuatic» 29 = true := by
  decide +kernel

/-- Ley de Financiamiento de las Centrales Sindicales (3 unidades) -/
noncomputable def «ley-de-financiamiento-de-las-centrales-sindicales» : Norma :=
  { slug := "ley-de-financiamiento-de-las-centrales-sindicales",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente }] }
theorem «valida:ley-de-financiamiento-de-las-centrales-sindicales» :
    normaValida «ley-de-financiamiento-de-las-centrales-sindicales» 3 = true := by
  decide +kernel

/-- Ley de Fomento, Apoyo y Protección a la Lactancia Materna (15 unidades) -/
noncomputable def «ley-de-fomento-apoyo-y-proteccion-a-la-lactancia-materna» : Norma :=
  { slug := "ley-de-fomento-apoyo-y-proteccion-a-la-lactancia-materna",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "art-8", estado := .vigente },
    { id := "art-9", estado := .vigente },
    { id := "art-10", estado := .vigente },
    { id := "art-11", estado := .vigente },
    { id := "art-12", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-fomento-apoyo-y-proteccion-a-la-lactancia-materna» :
    normaValida «ley-de-fomento-apoyo-y-proteccion-a-la-lactancia-materna» 15 = true := by
  decide +kernel

/-- Ley de Fomento de Energías No Convencionales (8 unidades) -/
noncomputable def «ley-de-fomento-de-energias-no-convencionales» : Norma :=
  { slug := "ley-de-fomento-de-energias-no-convencionales",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .derogado },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "art-8", estado := .vigente }] }
theorem «valida:ley-de-fomento-de-energias-no-convencionales» :
    normaValida «ley-de-fomento-de-energias-no-convencionales» 8 = true := by
  decide +kernel

/-- Ley de Fomento del Libro (23 unidades) -/
noncomputable def «ley-de-fomento-del-libro» : Norma :=
  { slug := "ley-de-fomento-del-libro",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .derogado },
    { id := "art-2", estado := .derogado },
    { id := "art-3", estado := .derogado },
    { id := "art-4", estado := .derogado },
    { id := "art-5", estado := .derogado },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "art-8", estado := .vigente },
    { id := "art-9", estado := .vigente },
    { id := "art-10", estado := .vigente },
    { id := "art-11", estado := .vigente },
    { id := "art-12", estado := .vigente },
    { id := "art-13", estado := .derogado },
    { id := "art-14", estado := .derogado },
    { id := "art-15", estado := .vigente },
    { id := "art-16", estado := .derogado },
    { id := "art-17", estado := .vigente },
    { id := "art-18", estado := .derogado },
    { id := "art-19", estado := .vigente },
    { id := "art-20", estado := .derogado },
    { id := "art-21", estado := .derogado },
    { id := "art-22", estado := .derogado },
    { id := "disposicion-final-unica", estado := .derogado }] }
theorem «valida:ley-de-fomento-del-libro» :
    normaValida «ley-de-fomento-del-libro» 23 = true := by
  decide +kernel

/-- Ley de Forestación y Reforestación de la Provincia de Loja (8 unidades) -/
noncomputable def «ley-de-forestacion-y-reforestacion-de-la-provincia-de-loja» : Norma :=
  { slug := "ley-de-forestacion-y-reforestacion-de-la-provincia-de-loja",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-forestacion-y-reforestacion-de-la-provincia-de-loja» :
    normaValida «ley-de-forestacion-y-reforestacion-de-la-provincia-de-loja» 8 = true := by
  decide +kernel

/-- Ley de Fortalecimiento y Desarrollo del Transporte Acuático y Actividades Conexas (13 unidades) -/
noncomputable def «ley-de-fortalecimiento-y-desarrollo-del-transporte-acuatico-y-act» : Norma :=
  { slug := "ley-de-fortalecimiento-y-desarrollo-del-transporte-acuatico-y-act",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "art-8", estado := .vigente },
    { id := "art-9", estado := .vigente },
    { id := "art-10", estado := .vigente },
    { id := "art-11", estado := .vigente },
    { id := "art-12", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-fortalecimiento-y-desarrollo-del-transporte-acuatico-y-act» :
    normaValida «ley-de-fortalecimiento-y-desarrollo-del-transporte-acuatico-y-act» 13 = true := by
  decide +kernel

/-- Ley de Fortalecimiento y Sostenibilidad Crediticia (9 unidades) -/
noncomputable def «ley-de-fortalecimiento-y-sostenibilidad-crediticia» : Norma :=
  { slug := "ley-de-fortalecimiento-y-sostenibilidad-crediticia",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "disposicion-reformatoria-primera", estado := .vigente },
    { id := "disposicion-reformatoria-segunda", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-derogatoria-unica", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-fortalecimiento-y-sostenibilidad-crediticia» :
    normaValida «ley-de-fortalecimiento-y-sostenibilidad-crediticia» 9 = true := by
  decide +kernel

/-- Ley de Gracia (8 unidades) -/
noncomputable def «ley-de-gracia» : Norma :=
  { slug := "ley-de-gracia",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-gracia» :
    normaValida «ley-de-gracia» 8 = true := by
  decide +kernel

/-- Ley de Hidrocarburos (128 unidades) -/
noncomputable def «ley-de-hidrocarburos» : Norma :=
  { slug := "ley-de-hidrocarburos",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-1-a", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .derogado },
    { id := "art-8", estado := .derogado },
    { id := "art-9", estado := .vigente },
    { id := "art-10", estado := .vigente },
    { id := "art-11", estado := .vigente },
    { id := "art-12", estado := .vigente },
    { id := "art-6-a", estado := .vigente },
    { id := "art-12-a", estado := .vigente },
    { id := "art-6-a-innum-1", estado := .vigente },
    { id := "art-13", estado := .vigente },
    { id := "art-14", estado := .vigente },
    { id := "art-15", estado := .vigente },
    { id := "art-16", estado := .vigente },
    { id := "art-17", estado := .vigente },
    { id := "art-18", estado := .vigente },
    { id := "art-18-a", estado := .inconstitucional },
    { id := "art-18-b", estado := .inconstitucional },
    { id := "art-18-c", estado := .inconstitucional },
    { id := "art-19", estado := .vigente },
    { id := "art-20", estado := .vigente },
    { id := "art-21", estado := .vigente },
    { id := "art-22", estado := .vigente },
    { id := "art-23", estado := .vigente },
    { id := "art-24", estado := .vigente },
    { id := "art-25", estado := .vigente },
    { id := "art-26", estado := .vigente },
    { id := "art-27", estado := .vigente },
    { id := "art-28", estado := .vigente },
    { id := "art-29", estado := .vigente },
    { id := "art-30", estado := .vigente },
    { id := "art-31", estado := .vigente },
    { id := "art-31-a", estado := .vigente },
    { id := "art-32", estado := .vigente },
    { id := "art-33", estado := .vigente },
    { id := "art-34", estado := .vigente },
    { id := "art-35", estado := .vigente },
    { id := "art-36", estado := .vigente },
    { id := "art-37", estado := .vigente },
    { id := "art-38", estado := .derogado },
    { id := "art-39", estado := .vigente },
    { id := "art-40", estado := .vigente },
    { id := "art-41", estado := .vigente },
    { id := "art-42", estado := .derogado },
    { id := "art-43", estado := .derogado },
    { id := "art-44", estado := .vigente },
    { id := "art-45", estado := .vigente },
    { id := "art-46", estado := .vigente },
    { id := "art-47", estado := .vigente },
    { id := "art-48", estado := .vigente },
    { id := "art-49", estado := .vigente },
    { id := "art-50", estado := .vigente },
    { id := "art-51", estado := .vigente },
    { id := "art-52", estado := .vigente },
    { id := "art-53", estado := .vigente },
    { id := "art-54", estado := .vigente },
    { id := "art-55", estado := .vigente },
    { id := "art-55-innum-1", estado := .vigente },
    { id := "art-56", estado := .vigente },
    { id := "art-57", estado := .vigente },
    { id := "art-58", estado := .derogado },
    { id := "art-59", estado := .vigente },
    { id := "art-60", estado := .vigente },
    { id := "art-61", estado := .vigente },
    { id := "art-62", estado := .vigente },
    { id := "art-63", estado := .derogado },
    { id := "art-64", estado := .vigente },
    { id := "art-64-innum-1", estado := .vigente },
    { id := "art-65", estado := .vigente },
    { id := "art-66", estado := .vigente },
    { id := "art-67", estado := .vigente },
    { id := "art-68", estado := .vigente },
    { id := "art-69", estado := .vigente },
    { id := "art-70", estado := .vigente },
    { id := "art-71", estado := .vigente },
    { id := "art-72", estado := .vigente },
    { id := "art-73", estado := .derogado },
    { id := "art-74", estado := .vigente },
    { id := "art-75", estado := .vigente },
    { id := "art-76", estado := .vigente },
    { id := "art-77", estado := .modulado },
    { id := "art-78", estado := .inconstitucional },
    { id := "art-78-innum-1", estado := .vigente },
    { id := "art-78-innum-2", estado := .vigente },
    { id := "art-78-innum-3", estado := .vigente },
    { id := "art-78-innum-4", estado := .vigente },
    { id := "art-78-innum-5", estado := .vigente },
    { id := "art-78-innum-6", estado := .vigente },
    { id := "art-79", estado := .vigente },
    { id := "art-80", estado := .vigente },
    { id := "art-81", estado := .derogado },
    { id := "art-82", estado := .vigente },
    { id := "art-83", estado := .vigente },
    { id := "art-84", estado := .vigente },
    { id := "art-85", estado := .vigente },
    { id := "art-86", estado := .vigente },
    { id := "art-87", estado := .vigente },
    { id := "art-87-a", estado := .vigente },
    { id := "art-88", estado := .vigente },
    { id := "art-89", estado := .vigente },
    { id := "art-90", estado := .vigente },
    { id := "art-91", estado := .vigente },
    { id := "art-92", estado := .derogado },
    { id := "art-93", estado := .vigente },
    { id := "art-93-a", estado := .vigente },
    { id := "art-93-b", estado := .vigente },
    { id := "art-93-c", estado := .vigente },
    { id := "art-93-d", estado := .vigente },
    { id := "art-93-innum-1", estado := .inconstitucional },
    { id := "art-93-innum-2", estado := .vigente },
    { id := "art-93-innum-3", estado := .vigente },
    { id := "art-93-innum-4", estado := .vigente },
    { id := "art-94", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-transitoria-tercera", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente },
    { id := "disposicion-general-tercera", estado := .vigente },
    { id := "disposicion-general-cuarta", estado := .vigente },
    { id := "disposicion-general-quinta", estado := .vigente },
    { id := "disposicion-general-sexta", estado := .vigente },
    { id := "disposicion-general-septima", estado := .vigente }] }
theorem «valida:ley-de-hidrocarburos» :
    normaValida «ley-de-hidrocarburos» 128 = true := by
  decide +kernel

/-- Ley de Incentivos Tributarios por la Conservación de las Áreas Históricas de Quito (5 unidades) -/
noncomputable def «ley-de-incentivos-tributarios-por-la-conservacion-de-las-areas-hi» : Norma :=
  { slug := "ley-de-incentivos-tributarios-por-la-conservacion-de-las-areas-hi",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente }] }
theorem «valida:ley-de-incentivos-tributarios-por-la-conservacion-de-las-areas-hi» :
    normaValida «ley-de-incentivos-tributarios-por-la-conservacion-de-las-areas-hi» 5 = true := by
  decide +kernel

noncomputable def estadosC11 : DistEstados :=
  sumarDistEstados [contarEstadosNorma «ley-de-ejercicio-profesional-de-los-choferes-profesionales», contarEstadosNorma «ley-de-ejercicio-profesional-de-los-doctores-y-profesionales-en-q», contarEstadosNorma «ley-de-ejercicio-profesional-de-los-medicos-anestesiologos», contarEstadosNorma «ley-de-ejercicio-profesional-de-los-tecnologos-medicos», contarEstadosNorma «ley-de-empresas-unipersonales-de-responsabilidad-limitada», contarEstadosNorma «ley-de-escalafon-para-medicos», contarEstadosNorma «ley-de-escalafon-y-sueldos-de-los-administradores-profesionales-d», contarEstadosNorma «ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador», contarEstadosNorma «ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc», contarEstadosNorma «ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador», contarEstadosNorma «ley-de-escalafon-y-sueldos-de-los-ingenieros-en-geologia-minas-y», contarEstadosNorma «ley-de-escalafon-y-sueldos-de-los-ingenieros-quimicos-del-ecuador», contarEstadosNorma «ley-de-escalafon-y-sueldos-del-periodista-profesional», contarEstadosNorma «ley-de-extension-del-seguro-social-campesino», contarEstadosNorma «ley-de-facilitacion-de-las-exportaciones-y-del-transporte-acuatic», contarEstadosNorma «ley-de-financiamiento-de-las-centrales-sindicales», contarEstadosNorma «ley-de-fomento-apoyo-y-proteccion-a-la-lactancia-materna», contarEstadosNorma «ley-de-fomento-de-energias-no-convencionales», contarEstadosNorma «ley-de-fomento-del-libro», contarEstadosNorma «ley-de-forestacion-y-reforestacion-de-la-provincia-de-loja», contarEstadosNorma «ley-de-fortalecimiento-y-desarrollo-del-transporte-acuatico-y-act», contarEstadosNorma «ley-de-fortalecimiento-y-sostenibilidad-crediticia», contarEstadosNorma «ley-de-gracia», contarEstadosNorma «ley-de-hidrocarburos», contarEstadosNorma «ley-de-incentivos-tributarios-por-la-conservacion-de-las-areas-hi»]
theorem estados_C11_exacto : estadosC11 = { vigente := 509, derogado := 27, inconstitucional := 7, modulado := 1 } := by
  decide +kernel

end LeyesEc.Corpus
