-- Generado por scripts/generar_lean.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Basic

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Corpus
open LeyesEc

/-- Ley Sustitutiva a la Ley de Creación del Fondo de Vialidad para la Provincia de Loja, FONDVIAL (8 unidades) -/
noncomputable def «ley-sustitutiva-a-la-ley-de-creacion-del-fondo-de-vialidad-para-l» : Norma :=
  { slug := "ley-sustitutiva-a-la-ley-de-creacion-del-fondo-de-vialidad-para-l",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .derogado },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .vigente },
    { id := "art-5", estado := .vigente },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .derogado },
    { id := "disposicion-transitoria-unica", estado := .vigente }] }
theorem «valida:ley-sustitutiva-a-la-ley-de-creacion-del-fondo-de-vialidad-para-l» :
    normaValida «ley-sustitutiva-a-la-ley-de-creacion-del-fondo-de-vialidad-para-l» 8 = true := by
  decide +kernel

/-- Ley Sustitutiva a la Ley de Ejercicio Profesional de los Economistas y Doctores en Ciencias Económicas (16 unidades) -/
noncomputable def «ley-sustitutiva-a-la-ley-de-ejercicio-profesional-de-los-economis» : Norma :=
  { slug := "ley-sustitutiva-a-la-ley-de-ejercicio-profesional-de-los-economis",
    tipo := .leyOrdinaria,
    jerarquia := 4,
    unidades := [
    { id := "art-1", estado := .vigente },
    { id := "art-2", estado := .vigente },
    { id := "art-3", estado := .vigente },
    { id := "art-4", estado := .modulado },
    { id := "art-5", estado := .modulado },
    { id := "art-6", estado := .vigente },
    { id := "art-7", estado := .vigente },
    { id := "art-8", estado := .vigente },
    { id := "art-9", estado := .vigente },
    { id := "art-10", estado := .vigente },
    { id := "art-11", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-transitoria-tercera", estado := .vigente },
    { id := "disposicion-transitoria-cuarta", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-sustitutiva-a-la-ley-de-ejercicio-profesional-de-los-economis» :
    normaValida «ley-sustitutiva-a-la-ley-de-ejercicio-profesional-de-los-economis» 16 = true := by
  decide +kernel

/-- Ley Sustitutiva del Centro de Reconversión Económica del Azuay, Cañar y Morona Santiago -CREA- (22 unidades) -/
noncomputable def «ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c» : Norma :=
  { slug := "ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c",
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
    { id := "disposicion-general-primera", estado := .vigente },
    { id := "disposicion-general-segunda", estado := .vigente },
    { id := "disposicion-general-tercera", estado := .vigente },
    { id := "disposicion-transitoria-primera", estado := .vigente },
    { id := "disposicion-transitoria-segunda", estado := .vigente },
    { id := "disposicion-final-unica", estado := .vigente }] }
theorem «valida:ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c» :
    normaValida «ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c» 22 = true := by
  decide +kernel

noncomputable def estadosC22 : DistEstados :=
  sumarDistEstados [contarEstadosNorma «ley-sustitutiva-a-la-ley-de-creacion-del-fondo-de-vialidad-para-l», contarEstadosNorma «ley-sustitutiva-a-la-ley-de-ejercicio-profesional-de-los-economis», contarEstadosNorma «ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c»]
theorem estados_C22_exacto : estadosC22 = { vigente := 42, derogado := 2, inconstitucional := 0, modulado := 2 } := by
  decide +kernel

end LeyesEc.Corpus
