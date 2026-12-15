-- Generado por scripts/generar_lean.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Basic

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Corpus
open LeyesEc

/-- Ley de Incremento de las Pensiones Jubilares del Instituto Ecuatoriano de Seguridad Social - IESS (11 unidades) -/
noncomputable def «ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato» : Norma :=
  { slug := "ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "disposicion-general-primera", estado := .vigente },
    { id := "disposicion-general-segunda", estado := .vigente },
    { id := "disposicion-general-tercera", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-transitoria-tercera", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato» :
    normaValida «ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato» 11 = true := by
  decide +kernel

/-- Ley de Incremento de Rentas para la Junta de Recursos Hidráulicos de los Cantones Jipijapa, Paján y Puerto López (2 unidades) -/
noncomputable def «ley-de-incremento-de-rentas-para-la-junta-de-recursos-hidraulicos» : Norma :=
  { slug := "ley-de-incremento-de-rentas-para-la-junta-de-recursos-hidraulicos",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-unico", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-incremento-de-rentas-para-la-junta-de-recursos-hidraulicos» :
    normaValida «ley-de-incremento-de-rentas-para-la-junta-de-recursos-hidraulicos» 2 = true := by
  decide +kernel

/-- Ley de Inquilinato (66 unidades) -/
noncomputable def «ley-de-inquilinato» : Norma :=
  { slug := "ley-de-inquilinato",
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
    { id := "art-42", estado := .modulado },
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
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-transitoria-tercera", estado := .vigente },
    { id := "disposicion-transitoria-cuarta", estado := .vigente }] }
theorem «valida:ley-de-inquilinato» :
    normaValida «ley-de-inquilinato» 66 = true := by
  decide +kernel

/-- Ley de Jubilación Especial de los Trabajadores de la Industria del Cemento (7 unidades) -/
noncomputable def «ley-de-jubilacion-especial-de-los-trabajadores-de-la-industria-de» : Norma :=
  { slug := "ley-de-jubilacion-especial-de-los-trabajadores-de-la-industria-de",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .inconstitucional },
    { id := "art-2", estado := .inconstitucional },
    { id := "art-3", estado := .inconstitucional },
    { id := "art-4", estado := .modulado },
    { id := "art-5", estado := .modulado },
    { id := "art-6", estado := .inconstitucional },
    { id := "disposicion-final-unica", estado := .inconstitucional }] }
theorem «valida:ley-de-jubilacion-especial-de-los-trabajadores-de-la-industria-de» :
    normaValida «ley-de-jubilacion-especial-de-los-trabajadores-de-la-industria-de» 7 = true := by
  decide +kernel

/-- Ley de la Biblioteca Ecuatoriana Aurelio Espinosa Pólit (5 unidades) -/
noncomputable def «ley-de-la-biblioteca-ecuatoriana-aurelio-espinosa-polit» : Norma :=
  { slug := "ley-de-la-biblioteca-ecuatoriana-aurelio-espinosa-polit",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente }] }
theorem «valida:ley-de-la-biblioteca-ecuatoriana-aurelio-espinosa-polit» :
    normaValida «ley-de-la-biblioteca-ecuatoriana-aurelio-espinosa-polit» 5 = true := by
  decide +kernel

/-- Ley de la Bienal Internacional de Pintura (4 unidades) -/
noncomputable def «ley-de-la-bienal-internacional-de-pintura» : Norma :=
  { slug := "ley-de-la-bienal-internacional-de-pintura",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente }] }
theorem «valida:ley-de-la-bienal-internacional-de-pintura» :
    normaValida «ley-de-la-bienal-internacional-de-pintura» 4 = true := by
  decide +kernel

/-- Ley de la Cámara Nacional de Acuacultura (9 unidades) -/
noncomputable def «ley-de-la-camara-nacional-de-acuacultura» : Norma :=
  { slug := "ley-de-la-camara-nacional-de-acuacultura",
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
    { id := "disposicion-transitoria-unica", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-la-camara-nacional-de-acuacultura» :
    normaValida «ley-de-la-camara-nacional-de-acuacultura» 9 = true := by
  decide +kernel

/-- Ley de la Cámara Nacional de Pesquería (8 unidades) -/
noncomputable def «ley-de-la-camara-nacional-de-pesqueria» : Norma :=
  { slug := "ley-de-la-camara-nacional-de-pesqueria",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente },
    { id := "anexo-objecion-parcial", estado := .vigente }] }
theorem «valida:ley-de-la-camara-nacional-de-pesqueria» :
    normaValida «ley-de-la-camara-nacional-de-pesqueria» 8 = true := by
  decide +kernel

/-- Ley de la Cartografía Nacional (36 unidades) -/
noncomputable def «ley-de-la-cartografia-nacional» : Norma :=
  { slug := "ley-de-la-cartografia-nacional",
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
    { id := "art-36", estado := .vigente }] }
theorem «valida:ley-de-la-cartografia-nacional» :
    normaValida «ley-de-la-cartografia-nacional» 36 = true := by
  decide +kernel

/-- Ley de la Comisión de Control Cívico de la Corrupción (26 unidades) -/
noncomputable def «ley-de-la-comision-de-control-civico-de-la-corrupcion» : Norma :=
  { slug := "ley-de-la-comision-de-control-civico-de-la-corrupcion",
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
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-la-comision-de-control-civico-de-la-corrupcion» :
    normaValida «ley-de-la-comision-de-control-civico-de-la-corrupcion» 26 = true := by
  decide +kernel

/-- Ley de las Cámaras de la Construcción (13 unidades) -/
noncomputable def «ley-de-las-camaras-de-la-construccion» : Norma :=
  { slug := "ley-de-las-camaras-de-la-construccion",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .inconstitucional },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .derogado },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .inconstitucional },
    { id := "art-7", estado := .vigente },
    { id := "art-8", estado := .vigente },
    { id := "art-9", estado := .inconstitucional },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-transitoria-tercera", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-las-camaras-de-la-construccion» :
    normaValida «ley-de-las-camaras-de-la-construccion» 13 = true := by
  decide +kernel

/-- Ley de Legalización de la Tenencia de Tierras a Favor de los Moradores y Posesionarios de Predios que se Encuentran dentro de la Circunscripción Territorial de los Cantones Guayaquil, Samborondón y El Triunfo (10 unidades) -/
noncomputable def «ley-de-legalizacion-de-la-tenencia-de-tierras-a-favor-de-los-mora» : Norma :=
  { slug := "ley-de-legalizacion-de-la-tenencia-de-tierras-a-favor-de-los-mora",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .derogado },
    { id := "art-5", estado := .derogado },
    { id := "disposicion-general-primera", estado := .derogado },
    { id := "disposicion-general-segunda", estado := .vigente },
    { id := "disposicion-general-tercera", estado := .derogado },
    { id := "disposicion-general-cuarta", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-legalizacion-de-la-tenencia-de-tierras-a-favor-de-los-mora» :
    normaValida «ley-de-legalizacion-de-la-tenencia-de-tierras-a-favor-de-los-mora» 10 = true := by
  decide +kernel

/-- Ley de Legalización de Terrenos a Favor de los Moradores y Posesionarios de los Predios que se Encuentran Ubicados dentro de la Jurisdicción del Cantón Huaquillas (8 unidades) -/
noncomputable def «ley-de-legalizacion-de-terrenos-a-favor-de-los-moradores-de-los-p» : Norma :=
  { slug := "ley-de-legalizacion-de-terrenos-a-favor-de-los-moradores-de-los-p",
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
    { id := "disposicion-transitoria-unica", estado := .vigente }] }
theorem «valida:ley-de-legalizacion-de-terrenos-a-favor-de-los-moradores-de-los-p» :
    normaValida «ley-de-legalizacion-de-terrenos-a-favor-de-los-moradores-de-los-p» 8 = true := by
  decide +kernel

/-- Ley de los Administradores Profesionales del Ecuador (13 unidades) -/
noncomputable def «ley-de-los-administradores-profesionales-del-ecuador» : Norma :=
  { slug := "ley-de-los-administradores-profesionales-del-ecuador",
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
    { id := "disposicion-transitoria-unica", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-los-administradores-profesionales-del-ecuador» :
    normaValida «ley-de-los-administradores-profesionales-del-ecuador» 13 = true := by
  decide +kernel

/-- Ley de los Corredores de Bienes Raíces (19 unidades) -/
noncomputable def «ley-de-los-corredores-de-bienes-raices» : Norma :=
  { slug := "ley-de-los-corredores-de-bienes-raices",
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
    { id := "art-9", estado := .derogado },
    { id := "art-10", estado := .vigente },
    { id := "art-11", estado := .vigente },
    { id := "art-12", estado := .vigente },
    { id := "art-13", estado := .vigente },
    { id := "art-14", estado := .vigente },
    { id := "art-15", estado := .vigente },
    { id := "art-16", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .derogado },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-los-corredores-de-bienes-raices» :
    normaValida «ley-de-los-corredores-de-bienes-raices» 19 = true := by
  decide +kernel

/-- Ley de Maternidad Gratuita y Atención a la Infancia (14 unidades) -/
noncomputable def «ley-de-maternidad-gratuita-y-atencion-a-la-infancia» : Norma :=
  { slug := "ley-de-maternidad-gratuita-y-atencion-a-la-infancia",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .derogado },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "art-8", estado := .vigente },
    { id := "art-9", estado := .vigente },
    { id := "art-10", estado := .vigente },
    { id := "art-11", estado := .vigente },
    { id := "art-12", estado := .vigente },
    { id := "disposicion-derogatoria-unica", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-maternidad-gratuita-y-atencion-a-la-infancia» :
    normaValida «ley-de-maternidad-gratuita-y-atencion-a-la-infancia» 14 = true := by
  decide +kernel

/-- Ley de Minería (197 unidades) -/
noncomputable def «ley-de-mineria» : Norma :=
  { slug := "ley-de-mineria",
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
    { id := "art-57-innum-1", estado := .vigente },
    { id := "art-58", estado := .vigente },
    { id := "art-59", estado := .vigente },
    { id := "art-60", estado := .vigente },
    { id := "art-61", estado := .vigente },
    { id := "art-62", estado := .vigente },
    { id := "art-63", estado := .vigente },
    { id := "art-64", estado := .vigente },
    { id := "art-65", estado := .vigente },
    { id := "art-66", estado := .vigente },
    { id := "art-66-1", estado := .vigente },
    { id := "art-66-2", estado := .vigente },
    { id := "art-66-3", estado := .vigente },
    { id := "art-67", estado := .vigente },
    { id := "art-68", estado := .vigente },
    { id := "art-69", estado := .vigente },
    { id := "art-70", estado := .vigente },
    { id := "art-71", estado := .vigente },
    { id := "art-72", estado := .vigente },
    { id := "art-73", estado := .vigente },
    { id := "art-74", estado := .vigente },
    { id := "art-75", estado := .vigente },
    { id := "art-76", estado := .vigente },
    { id := "art-77", estado := .vigente },
    { id := "art-78", estado := .vigente },
    { id := "art-79", estado := .vigente },
    { id := "art-80", estado := .vigente },
    { id := "art-81", estado := .vigente },
    { id := "art-82", estado := .vigente },
    { id := "art-83", estado := .vigente },
    { id := "art-84", estado := .vigente },
    { id := "art-85", estado := .vigente },
    { id := "art-86", estado := .vigente },
    { id := "art-86-innum-1", estado := .vigente },
    { id := "art-87", estado := .vigente },
    { id := "art-88", estado := .vigente },
    { id := "art-89", estado := .vigente },
    { id := "art-90", estado := .vigente },
    { id := "art-91", estado := .vigente },
    { id := "art-92", estado := .vigente },
    { id := "art-93", estado := .vigente },
    { id := "art-94", estado := .vigente },
    { id := "art-95", estado := .vigente },
    { id := "art-96", estado := .vigente },
    { id := "art-97", estado := .vigente },
    { id := "art-98", estado := .vigente },
    { id := "art-99", estado := .vigente },
    { id := "art-100", estado := .vigente },
    { id := "art-101", estado := .vigente },
    { id := "art-102", estado := .vigente },
    { id := "art-103", estado := .vigente },
    { id := "art-104", estado := .vigente },
    { id := "art-105", estado := .vigente },
    { id := "art-106", estado := .vigente },
    { id := "art-107", estado := .vigente },
    { id := "art-108", estado := .vigente },
    { id := "art-109", estado := .vigente },
    { id := "art-110", estado := .vigente },
    { id := "art-111", estado := .vigente },
    { id := "art-112", estado := .vigente },
    { id := "art-113", estado := .vigente },
    { id := "art-114", estado := .vigente },
    { id := "art-115", estado := .vigente },
    { id := "art-116", estado := .vigente },
    { id := "art-117", estado := .vigente },
    { id := "art-117-innum-1", estado := .vigente },
    { id := "art-118", estado := .vigente },
    { id := "art-119", estado := .vigente },
    { id := "art-120", estado := .vigente },
    { id := "art-121", estado := .vigente },
    { id := "art-122", estado := .vigente },
    { id := "art-123", estado := .vigente },
    { id := "art-124", estado := .vigente },
    { id := "art-125", estado := .vigente },
    { id := "art-126", estado := .vigente },
    { id := "art-127", estado := .vigente },
    { id := "art-127-innum-1", estado := .vigente },
    { id := "art-128", estado := .vigente },
    { id := "art-129", estado := .vigente },
    { id := "art-130", estado := .vigente },
    { id := "art-130-innum-1", estado := .vigente },
    { id := "art-130-innum-2", estado := .vigente },
    { id := "art-131", estado := .vigente },
    { id := "art-132", estado := .vigente },
    { id := "art-133", estado := .vigente },
    { id := "art-133-innum-1", estado := .vigente },
    { id := "art-133-innum-2", estado := .vigente },
    { id := "art-133-innum-3", estado := .vigente },
    { id := "art-133-innum-4", estado := .vigente },
    { id := "art-134", estado := .vigente },
    { id := "art-134-innum-1", estado := .vigente },
    { id := "art-134-innum-2", estado := .vigente },
    { id := "art-135", estado := .vigente },
    { id := "art-136", estado := .vigente },
    { id := "art-137", estado := .vigente },
    { id := "art-138", estado := .vigente },
    { id := "art-138-innum-1", estado := .vigente },
    { id := "art-138-innum-2", estado := .vigente },
    { id := "art-139", estado := .vigente },
    { id := "art-140", estado := .vigente },
    { id := "art-141", estado := .vigente },
    { id := "art-142", estado := .vigente },
    { id := "art-143", estado := .vigente },
    { id := "art-144", estado := .vigente },
    { id := "art-145", estado := .vigente },
    { id := "art-146", estado := .vigente },
    { id := "art-147", estado := .vigente },
    { id := "art-148", estado := .vigente },
    { id := "art-149", estado := .vigente },
    { id := "art-150", estado := .vigente },
    { id := "art-151", estado := .vigente },
    { id := "art-152", estado := .vigente },
    { id := "art-153", estado := .vigente },
    { id := "art-154", estado := .vigente },
    { id := "art-155", estado := .vigente },
    { id := "art-156", estado := .vigente },
    { id := "art-157", estado := .vigente },
    { id := "art-158", estado := .vigente },
    { id := "disposicion-general-primera", estado := .vigente },
    { id := "disposicion-general-segunda", estado := .vigente },
    { id := "disposicion-general-tercera", estado := .vigente },
    { id := "disposicion-general-cuarta", estado := .vigente },
    { id := "disposicion-general-quinta", estado := .vigente },
    { id := "disposicion-general-sexta", estado := .vigente },
    { id := "disposicion-general-septima", estado := .derogado },
    { id := "disposicion-general-octava", estado := .vigente },
    { id := "disposicion-general-novena", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-transitoria-tercera", estado := .vigente },
    { id := "disposicion-transitoria-cuarta", estado := .derogado },
    { id := "disposicion-transitoria-quinta", estado := .vigente },
    { id := "disposicion-transitoria-sexta", estado := .vigente },
    { id := "disposicion-transitoria-septima", estado := .vigente },
    { id := "disposicion-transitoria-octava", estado := .vigente },
    { id := "disposicion-transitoria-octava-2", estado := .vigente },
    { id := "disposicion-transitoria-novena", estado := .vigente },
    { id := "disposicion-transitoria-decima", estado := .vigente },
    { id := "disposicion-final-primera", estado := .vigente },
    { id := "disposicion-final-segunda", estado := .vigente }] }
theorem «valida:ley-de-mineria» :
    normaValida «ley-de-mineria» 197 = true := by
  decide +kernel

/-- Ley de Organización y Régimen de las Comunas (27 unidades) -/
noncomputable def «ley-de-organizacion-y-regimen-de-las-comunas» : Norma :=
  { slug := "ley-de-organizacion-y-regimen-de-las-comunas",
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
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-organizacion-y-regimen-de-las-comunas» :
    normaValida «ley-de-organizacion-y-regimen-de-las-comunas» 27 = true := by
  decide +kernel

/-- Ley de Pasantías en el Sector Empresarial (11 unidades) -/
noncomputable def «ley-de-pasantias-en-el-sector-empresarial» : Norma :=
  { slug := "ley-de-pasantias-en-el-sector-empresarial",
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
    { id := "art-7-1", estado := .vigente },
    { id := "art-8", estado := .vigente },
    { id := "art-9", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-pasantias-en-el-sector-empresarial» :
    normaValida «ley-de-pasantias-en-el-sector-empresarial» 11 = true := by
  decide +kernel

/-- Ley de Prevención, Protección y Atención Integral de las Personas que Padecen Diabetes (23 unidades) -/
noncomputable def «ley-de-prevencion-proteccion-y-atencion-integral-de-las-personas» : Norma :=
  { slug := "ley-de-prevencion-proteccion-y-atencion-integral-de-las-personas",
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
    { id := "disposicion-general-primera", estado := .vigente },
    { id := "disposicion-general-segunda", estado := .vigente },
    { id := "disposicion-transitoria-unica", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-prevencion-proteccion-y-atencion-integral-de-las-personas» :
    normaValida «ley-de-prevencion-proteccion-y-atencion-integral-de-las-personas» 23 = true := by
  decide +kernel

/-- Ley de Producción, Importación, Comercialización y Expendio de Medicamentos Genéricos de Uso Humano (32 unidades) -/
noncomputable def «ley-de-produccion-importacion-comercializacion-y-expendio-de-me» : Norma :=
  { slug := "ley-de-produccion-importacion-comercializacion-y-expendio-de-me",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .derogado },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .derogado },
    { id := "art-8", estado := .derogado },
    { id := "art-9", estado := .derogado },
    { id := "art-10", estado := .derogado },
    { id := "art-11", estado := .derogado },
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
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-transitoria-tercera", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-produccion-importacion-comercializacion-y-expendio-de-me» :
    normaValida «ley-de-produccion-importacion-comercializacion-y-expendio-de-me» 32 = true := by
  decide +kernel

/-- Ley de Promoción y Auspicio de los Encuentros sobre Literatura Ecuatoriana (4 unidades) -/
noncomputable def «ley-de-promocion-y-auspicio-de-los-encuentros-sobre-literatura-ec» : Norma :=
  { slug := "ley-de-promocion-y-auspicio-de-los-encuentros-sobre-literatura-ec",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-promocion-y-auspicio-de-los-encuentros-sobre-literatura-ec» :
    normaValida «ley-de-promocion-y-auspicio-de-los-encuentros-sobre-literatura-ec» 4 = true := by
  decide +kernel

/-- Ley de Propiedad Horizontal (26 unidades) -/
noncomputable def «ley-de-propiedad-horizontal» : Norma :=
  { slug := "ley-de-propiedad-horizontal",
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
    { id := "art-10-innum-1", estado := .vigente },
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
    { id := "art-23-innum-1", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-de-propiedad-horizontal» :
    normaValida «ley-de-propiedad-horizontal» 26 = true := by
  decide +kernel

/-- Ley de Protección e Inmunidad de la Comisión de la Verdad (8 unidades) -/
noncomputable def «ley-de-proteccion-e-inmunidad-de-la-comision-de-la-verdad» : Norma :=
  { slug := "ley-de-proteccion-e-inmunidad-de-la-comision-de-la-verdad",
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
theorem «valida:ley-de-proteccion-e-inmunidad-de-la-comision-de-la-verdad» :
    normaValida «ley-de-proteccion-e-inmunidad-de-la-comision-de-la-verdad» 8 = true := by
  decide +kernel

/-- Ley de Protección y Conservación del Camino del Inca (7 unidades) -/
noncomputable def «ley-de-proteccion-y-conservacion-del-camino-del-inca» : Norma :=
  { slug := "ley-de-proteccion-y-conservacion-del-camino-del-inca",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente }] }
theorem «valida:ley-de-proteccion-y-conservacion-del-camino-del-inca» :
    normaValida «ley-de-proteccion-y-conservacion-del-camino-del-inca» 7 = true := by
  decide +kernel

noncomputable def estadosC12 : DistEstados :=
  sumarDistEstados [contarEstadosNorma «ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato», contarEstadosNorma «ley-de-incremento-de-rentas-para-la-junta-de-recursos-hidraulicos», contarEstadosNorma «ley-de-inquilinato», contarEstadosNorma «ley-de-jubilacion-especial-de-los-trabajadores-de-la-industria-de», contarEstadosNorma «ley-de-la-biblioteca-ecuatoriana-aurelio-espinosa-polit», contarEstadosNorma «ley-de-la-bienal-internacional-de-pintura», contarEstadosNorma «ley-de-la-camara-nacional-de-acuacultura», contarEstadosNorma «ley-de-la-camara-nacional-de-pesqueria», contarEstadosNorma «ley-de-la-cartografia-nacional», contarEstadosNorma «ley-de-la-comision-de-control-civico-de-la-corrupcion», contarEstadosNorma «ley-de-las-camaras-de-la-construccion», contarEstadosNorma «ley-de-legalizacion-de-la-tenencia-de-tierras-a-favor-de-los-mora», contarEstadosNorma «ley-de-legalizacion-de-terrenos-a-favor-de-los-moradores-de-los-p», contarEstadosNorma «ley-de-los-administradores-profesionales-del-ecuador», contarEstadosNorma «ley-de-los-corredores-de-bienes-raices», contarEstadosNorma «ley-de-maternidad-gratuita-y-atencion-a-la-infancia», contarEstadosNorma «ley-de-mineria», contarEstadosNorma «ley-de-organizacion-y-regimen-de-las-comunas», contarEstadosNorma «ley-de-pasantias-en-el-sector-empresarial», contarEstadosNorma «ley-de-prevencion-proteccion-y-atencion-integral-de-las-personas», contarEstadosNorma «ley-de-produccion-importacion-comercializacion-y-expendio-de-me», contarEstadosNorma «ley-de-promocion-y-auspicio-de-los-encuentros-sobre-literatura-ec», contarEstadosNorma «ley-de-propiedad-horizontal», contarEstadosNorma «ley-de-proteccion-e-inmunidad-de-la-comision-de-la-verdad», contarEstadosNorma «ley-de-proteccion-y-conservacion-del-camino-del-inca»]
theorem estados_C12_exacto : estadosC12 = { vigente := 559, derogado := 16, inconstitucional := 8, modulado := 3 } := by
  decide +kernel

end LeyesEc.Corpus
