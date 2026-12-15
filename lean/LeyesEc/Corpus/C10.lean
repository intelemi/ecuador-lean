-- Generado por scripts/generar_lean.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Basic

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Corpus
open LeyesEc

/-- Ley de Creación del Cantón Valencia (6 unidades) -/
noncomputable def «ley-de-creacion-del-canton-valencia» : Norma :=
  { slug := "ley-de-creacion-del-canton-valencia",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-creacion-del-canton-valencia» :
    normaValida «ley-de-creacion-del-canton-valencia» 6 = true := by
  decide +kernel

/-- Ley de Creación del Comité de Desarrollo Integral de la Provincia de Bolívar (7 unidades) -/
noncomputable def «ley-de-creacion-del-comite-de-desarrollo-integral-de-la-provincia» : Norma :=
  { slug := "ley-de-creacion-del-comite-de-desarrollo-integral-de-la-provincia",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-creacion-del-comite-de-desarrollo-integral-de-la-provincia» :
    normaValida «ley-de-creacion-del-comite-de-desarrollo-integral-de-la-provincia» 7 = true := by
  decide +kernel

/-- Ley de Creación del Comité Interinstitucional de Lucha Antituberculosa (5 unidades) -/
noncomputable def «ley-de-creacion-del-comite-interinstitucional-de-lucha-antituberc» : Norma :=
  { slug := "ley-de-creacion-del-comite-interinstitucional-de-lucha-antituberc",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente }] }
theorem «valida:ley-de-creacion-del-comite-interinstitucional-de-lucha-antituberc» :
    normaValida «ley-de-creacion-del-comite-interinstitucional-de-lucha-antituberc» 5 = true := by
  decide +kernel

/-- Ley de Creación del Fondo Nacional de Modernización y Ampliación de los Ferrocarriles Ecuatorianos (6 unidades) -/
noncomputable def «ley-de-creacion-del-fondo-nacional-de-modernizacion-y-ampliacion» : Norma :=
  { slug := "ley-de-creacion-del-fondo-nacional-de-modernizacion-y-ampliacion",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente }] }
theorem «valida:ley-de-creacion-del-fondo-nacional-de-modernizacion-y-ampliacion» :
    normaValida «ley-de-creacion-del-fondo-nacional-de-modernizacion-y-ampliacion» 6 = true := by
  decide +kernel

/-- Ley de Creación del Fondo Nacional para la Nutrición y Protección de la Población Infantil Ecuatoriana (6 unidades) -/
noncomputable def «ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion» : Norma :=
  { slug := "ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion» :
    normaValida «ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion» 6 = true := by
  decide +kernel

/-- Ley de Creación del Impuesto para la Vivienda Rural de Interés Social (5 unidades) -/
noncomputable def «ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so» : Norma :=
  { slug := "ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so» :
    normaValida «ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so» 5 = true := by
  decide +kernel

/-- Ley de Creación del Instituto Ecuatoriano Forestal y de Áreas Naturales y de Vida Silvestre (INEFAN) (21 unidades) -/
noncomputable def «ley-de-creacion-del-instituto-ecuatoriano-forestal-y-de-areas-nat» : Norma :=
  { slug := "ley-de-creacion-del-instituto-ecuatoriano-forestal-y-de-areas-nat",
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
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-transitoria-tercera", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-creacion-del-instituto-ecuatoriano-forestal-y-de-areas-nat» :
    normaValida «ley-de-creacion-del-instituto-ecuatoriano-forestal-y-de-areas-nat» 21 = true := by
  decide +kernel

/-- Ley de Creación del Servicio de Rentas Internas (31 unidades) -/
noncomputable def «ley-de-creacion-del-servicio-de-rentas-internas» : Norma :=
  { slug := "ley-de-creacion-del-servicio-de-rentas-internas",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .inconstitucional },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .inconstitucional },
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
    { id := "art-19", estado := .derogado },
    { id := "art-20", estado := .vigente },
    { id := "art-21", estado := .vigente },
    { id := "art-21-innum-1", estado := .vigente },
    { id := "art-22", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-transitoria-tercera", estado := .vigente },
    { id := "disposicion-transitoria-cuarta", estado := .vigente },
    { id := "disposicion-transitoria-quinta", estado := .vigente },
    { id := "disposicion-transitoria-sexta", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente },
    { id := "disposicion-reformatoria-ley-99-41-transitoria-cuarta", estado := .vigente }] }
theorem «valida:ley-de-creacion-del-servicio-de-rentas-internas» :
    normaValida «ley-de-creacion-del-servicio-de-rentas-internas» 31 = true := by
  decide +kernel

/-- Ley de Cuentas de Menores Beneficiarios del IESS (4 unidades) -/
noncomputable def «ley-de-cuentas-de-menores-beneficiarios-del-iess» : Norma :=
  { slug := "ley-de-cuentas-de-menores-beneficiarios-del-iess",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "disposicion-transitoria-unica", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-cuentas-de-menores-beneficiarios-del-iess» :
    normaValida «ley-de-cuentas-de-menores-beneficiarios-del-iess» 4 = true := by
  decide +kernel

/-- Ley de Defensa contra Incendios (59 unidades) -/
noncomputable def «ley-de-defensa-contra-incendios» : Norma :=
  { slug := "ley-de-defensa-contra-incendios",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .derogado },
    { id := "art-2", estado := .derogado },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .derogado },
    { id := "art-8", estado := .derogado },
    { id := "art-9", estado := .derogado },
    { id := "art-10", estado := .derogado },
    { id := "art-11", estado := .derogado },
    { id := "art-12", estado := .vigente },
    { id := "art-13", estado := .derogado },
    { id := "art-14", estado := .derogado },
    { id := "art-15", estado := .derogado },
    { id := "art-16", estado := .derogado },
    { id := "art-17", estado := .derogado },
    { id := "art-18", estado := .derogado },
    { id := "art-19", estado := .derogado },
    { id := "art-20", estado := .vigente },
    { id := "art-21", estado := .vigente },
    { id := "art-22", estado := .derogado },
    { id := "art-23", estado := .vigente },
    { id := "art-24", estado := .vigente },
    { id := "art-25", estado := .vigente },
    { id := "art-26", estado := .vigente },
    { id := "art-27", estado := .vigente },
    { id := "art-28", estado := .vigente },
    { id := "art-29", estado := .vigente },
    { id := "art-30", estado := .derogado },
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
    { id := "art-51", estado := .derogado },
    { id := "art-52", estado := .derogado },
    { id := "art-53", estado := .vigente },
    { id := "art-54", estado := .vigente },
    { id := "art-55", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-transitoria-tercera", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-defensa-contra-incendios» :
    normaValida «ley-de-defensa-contra-incendios» 59 = true := by
  decide +kernel

/-- Ley de Defensa de los Profesionales en Nutrición y Dietética (14 unidades) -/
noncomputable def «ley-de-defensa-de-los-profesionales-en-nutricion-y-dietetica» : Norma :=
  { slug := "ley-de-defensa-de-los-profesionales-en-nutricion-y-dietetica",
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
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-transitoria-tercera", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-defensa-de-los-profesionales-en-nutricion-y-dietetica» :
    normaValida «ley-de-defensa-de-los-profesionales-en-nutricion-y-dietetica» 14 = true := by
  decide +kernel

/-- Ley de Defensa del Artesano (28 unidades) -/
noncomputable def «ley-de-defensa-del-artesano» : Norma :=
  { slug := "ley-de-defensa-del-artesano",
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
    { id := "art-15", estado := .inconstitucional },
    { id := "art-16", estado := .vigente },
    { id := "art-17", estado := .vigente },
    { id := "art-18", estado := .vigente },
    { id := "art-19", estado := .vigente },
    { id := "art-20", estado := .vigente },
    { id := "art-21", estado := .vigente },
    { id := "art-22", estado := .vigente },
    { id := "art-23", estado := .vigente },
    { id := "art-24", estado := .vigente },
    { id := "disposicion-general-unica", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-transitoria-tercera", estado := .vigente }] }
theorem «valida:ley-de-defensa-del-artesano» :
    normaValida «ley-de-defensa-del-artesano» 28 = true := by
  decide +kernel

/-- Ley de Defensa Profesional de Graduados en Pedagogía (8 unidades) -/
noncomputable def «ley-de-defensa-profesional-de-graduados-en-pedagogia» : Norma :=
  { slug := "ley-de-defensa-profesional-de-graduados-en-pedagogia",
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
theorem «valida:ley-de-defensa-profesional-de-graduados-en-pedagogia» :
    normaValida «ley-de-defensa-profesional-de-graduados-en-pedagogia» 8 = true := by
  decide +kernel

/-- Ley de Defensa Profesional de Médicos Veterinarios (6 unidades) -/
noncomputable def «ley-de-defensa-profesional-de-medicos-veterinarios» : Norma :=
  { slug := "ley-de-defensa-profesional-de-medicos-veterinarios",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-defensa-profesional-de-medicos-veterinarios» :
    normaValida «ley-de-defensa-profesional-de-medicos-veterinarios» 6 = true := by
  decide +kernel

/-- Ley de Defensa Profesional de Odontólogos y Mecánicos Dentales (7 unidades) -/
noncomputable def «ley-de-defensa-profesional-de-odontologos-y-mecanicos-dentales» : Norma :=
  { slug := "ley-de-defensa-profesional-de-odontologos-y-mecanicos-dentales",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-defensa-profesional-de-odontologos-y-mecanicos-dentales» :
    normaValida «ley-de-defensa-profesional-de-odontologos-y-mecanicos-dentales» 7 = true := by
  decide +kernel

/-- Ley de Defensa y Desarrollo del Trabajador Autónomo y del Comerciante Minorista (19 unidades) -/
noncomputable def «ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci» : Norma :=
  { slug := "ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci",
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
    { id := "art-11", estado := .inconstitucional },
    { id := "art-12", estado := .vigente },
    { id := "art-13", estado := .vigente },
    { id := "art-14", estado := .vigente },
    { id := "art-15", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-transitoria-tercera", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci» :
    normaValida «ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci» 19 = true := by
  decide +kernel

/-- Ley de Derechos Consulares (14 unidades) -/
noncomputable def «ley-de-derechos-consulares» : Norma :=
  { slug := "ley-de-derechos-consulares",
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
    { id := "disposicion-derogatoria-unica", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-derechos-consulares» :
    normaValida «ley-de-derechos-consulares» 14 = true := by
  decide +kernel

/-- Ley de Derechos y Amparo al Paciente (18 unidades) -/
noncomputable def «ley-de-derechos-y-amparo-al-paciente» : Norma :=
  { slug := "ley-de-derechos-y-amparo-al-paciente",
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
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-derechos-y-amparo-al-paciente» :
    normaValida «ley-de-derechos-y-amparo-al-paciente» 18 = true := by
  decide +kernel

/-- Ley de Desarrollo de Puerto Bolívar (7 unidades) -/
noncomputable def «ley-de-desarrollo-de-puerto-bolivar» : Norma :=
  { slug := "ley-de-desarrollo-de-puerto-bolivar",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "disposicion-transitoria-unica", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-desarrollo-de-puerto-bolivar» :
    normaValida «ley-de-desarrollo-de-puerto-bolivar» 7 = true := by
  decide +kernel

/-- Ley de Desarrollo del Puerto de Manta (7 unidades) -/
noncomputable def «ley-de-desarrollo-del-puerto-de-manta» : Norma :=
  { slug := "ley-de-desarrollo-del-puerto-de-manta",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .derogado },
    { id := "art-3-innum-1", estado := .derogado },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .derogado },
    { id := "art-6", estado := .vigente }] }
theorem «valida:ley-de-desarrollo-del-puerto-de-manta» :
    normaValida «ley-de-desarrollo-del-puerto-de-manta» 7 = true := by
  decide +kernel

/-- Ley de División Territorial de la República (13 unidades) -/
noncomputable def «ley-de-division-territorial-de-la-republica» : Norma :=
  { slug := "ley-de-division-territorial-de-la-republica",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-11", estado := .vigente },
    { id := "art-12", estado := .vigente },
    { id := "art-13", estado := .vigente },
    { id := "art-14", estado := .vigente },
    { id := "art-15", estado := .vigente },
    { id := "art-16", estado := .vigente },
    { id := "art-17", estado := .vigente },
    { id := "art-20", estado := .vigente },
    { id := "art-21", estado := .vigente },
    { id := "art-22", estado := .vigente },
    { id := "art-23", estado := .vigente },
    { id := "formula-de-expedicion", estado := .vigente }] }
theorem «valida:ley-de-division-territorial-de-la-republica» :
    normaValida «ley-de-division-territorial-de-la-republica» 13 = true := by
  decide +kernel

/-- Ley de Donantes Voluntarios de Sangre (5 unidades) -/
noncomputable def «ley-de-donantes-voluntarios-de-sangre» : Norma :=
  { slug := "ley-de-donantes-voluntarios-de-sangre",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente }] }
theorem «valida:ley-de-donantes-voluntarios-de-sangre» :
    normaValida «ley-de-donantes-voluntarios-de-sangre» 5 = true := by
  decide +kernel

/-- Ley de Ejercicio Profesional de la Ingeniería Civil (15 unidades) -/
noncomputable def «ley-de-ejercicio-profesional-de-la-ingenieria-civil» : Norma :=
  { slug := "ley-de-ejercicio-profesional-de-la-ingenieria-civil",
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
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-ejercicio-profesional-de-la-ingenieria-civil» :
    normaValida «ley-de-ejercicio-profesional-de-la-ingenieria-civil» 15 = true := by
  decide +kernel

/-- Ley de Ejercicio Profesional de las Enfermeras y Enfermeros del Ecuador (20 unidades) -/
noncomputable def «ley-de-ejercicio-profesional-de-las-enfermeras-y-enfermeros-del-e» : Norma :=
  { slug := "ley-de-ejercicio-profesional-de-las-enfermeras-y-enfermeros-del-e",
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
    { id := "disposicion-transitoria-tercera", estado := .vigente },
    { id := "disposicion-transitoria-cuarta", estado := .vigente },
    { id := "disposicion-transitoria-quinta", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-ejercicio-profesional-de-las-enfermeras-y-enfermeros-del-e» :
    normaValida «ley-de-ejercicio-profesional-de-las-enfermeras-y-enfermeros-del-e» 20 = true := by
  decide +kernel

/-- Ley de Ejercicio Profesional de los Artistas Plásticos del Ecuador (11 unidades) -/
noncomputable def «ley-de-ejercicio-profesional-de-los-artistas-plasticos-del-ecuado» : Norma :=
  { slug := "ley-de-ejercicio-profesional-de-los-artistas-plasticos-del-ecuado",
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
    { id := "disposicion-transitoria-unica", estado := .vigente }] }
theorem «valida:ley-de-ejercicio-profesional-de-los-artistas-plasticos-del-ecuado» :
    normaValida «ley-de-ejercicio-profesional-de-los-artistas-plasticos-del-ecuado» 11 = true := by
  decide +kernel

noncomputable def estadosC10 : DistEstados :=
  sumarDistEstados [contarEstadosNorma «ley-de-creacion-del-canton-valencia», contarEstadosNorma «ley-de-creacion-del-comite-de-desarrollo-integral-de-la-provincia», contarEstadosNorma «ley-de-creacion-del-comite-interinstitucional-de-lucha-antituberc», contarEstadosNorma «ley-de-creacion-del-fondo-nacional-de-modernizacion-y-ampliacion», contarEstadosNorma «ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion», contarEstadosNorma «ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so», contarEstadosNorma «ley-de-creacion-del-instituto-ecuatoriano-forestal-y-de-areas-nat», contarEstadosNorma «ley-de-creacion-del-servicio-de-rentas-internas», contarEstadosNorma «ley-de-cuentas-de-menores-beneficiarios-del-iess», contarEstadosNorma «ley-de-defensa-contra-incendios», contarEstadosNorma «ley-de-defensa-de-los-profesionales-en-nutricion-y-dietetica», contarEstadosNorma «ley-de-defensa-del-artesano», contarEstadosNorma «ley-de-defensa-profesional-de-graduados-en-pedagogia», contarEstadosNorma «ley-de-defensa-profesional-de-medicos-veterinarios», contarEstadosNorma «ley-de-defensa-profesional-de-odontologos-y-mecanicos-dentales», contarEstadosNorma «ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci», contarEstadosNorma «ley-de-derechos-consulares», contarEstadosNorma «ley-de-derechos-y-amparo-al-paciente», contarEstadosNorma «ley-de-desarrollo-de-puerto-bolivar», contarEstadosNorma «ley-de-desarrollo-del-puerto-de-manta», contarEstadosNorma «ley-de-division-territorial-de-la-republica», contarEstadosNorma «ley-de-donantes-voluntarios-de-sangre», contarEstadosNorma «ley-de-ejercicio-profesional-de-la-ingenieria-civil», contarEstadosNorma «ley-de-ejercicio-profesional-de-las-enfermeras-y-enfermeros-del-e», contarEstadosNorma «ley-de-ejercicio-profesional-de-los-artistas-plasticos-del-ecuado»]
theorem estados_C10_exacto : estadosC10 = { vigente := 316, derogado := 22, inconstitucional := 4, modulado := 0 } := by
  decide +kernel

end LeyesEc.Corpus
