-- Generado por scripts/generar_lean.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Basic
import LeyesEc.Citas.Alias
import LeyesEc.Corpus.C00
import LeyesEc.Corpus.C01
import LeyesEc.Corpus.C02
import LeyesEc.Corpus.C03
import LeyesEc.Corpus.C04
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C06
import LeyesEc.Corpus.C12
import LeyesEc.Corpus.C13
import LeyesEc.Corpus.C14
import LeyesEc.Corpus.C15
import LeyesEc.Corpus.C16
import LeyesEc.Corpus.C17
import LeyesEc.Corpus.C18
import LeyesEc.Corpus.C19
import LeyesEc.Corpus.C20
import LeyesEc.Corpus.C21

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Citas
open LeyesEc LeyesEc.Corpus

noncomputable def «r:ley-de-seguridad-social-de-las-fuerzas-armadas→ley-de-seguridad-social-de-las-fuerzas-armadas·imp» : List RefU := [
  { sitio := "disposicion-transitoria-decima-cuarta", unidad := "art-23", pu := 22 },
  { sitio := "disposicion-transitoria-decima-cuarta", unidad := "art-24", pu := 23 },
  { sitio := "disposicion-transitoria-decima-cuarta", unidad := "art-25", pu := 24 },
  { sitio := "disposicion-transitoria-decima-cuarta", unidad := "art-26", pu := 25 },
  { sitio := "disposicion-transitoria-decima-cuarta", unidad := "art-28", pu := 27 },
  { sitio := "disposicion-transitoria-decima-cuarta", unidad := "art-29", pu := 28 },
  { sitio := "disposicion-transitoria-decima-sexta", unidad := "art-41", pu := 40 },
  { sitio := "disposicion-transitoria-decima-septima", unidad := "art-60", pu := 59 },
  { sitio := "art-113-2-innum-4", unidad := "disposicion-transitoria-vigesima-segunda", pu := 140 }]
noncomputable def «e:ley-de-seguridad-social-de-las-fuerzas-armadas→ley-de-seguridad-social-de-las-fuerzas-armadas·imp» : List (String × String × Falla) := []
theorem «citas:ley-de-seguridad-social-de-las-fuerzas-armadas→ley-de-seguridad-social-de-las-fuerzas-armadas·imp» :
    fallasGrupo «ley-de-seguridad-social-de-las-fuerzas-armadas» «r:ley-de-seguridad-social-de-las-fuerzas-armadas→ley-de-seguridad-social-de-las-fuerzas-armadas·imp» = «e:ley-de-seguridad-social-de-las-fuerzas-armadas→ley-de-seguridad-social-de-las-fuerzas-armadas·imp» := by
  decide +kernel

noncomputable def «r:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→codigo-tributario» : List RefU := [
  { sitio := "art-96", unidad := "art-150", pu := 184 },
  { sitio := "art-96", unidad := "art-151", pu := 185 },
  { sitio := "art-96", unidad := "art-159", pu := 193 }]
noncomputable def «e:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→codigo-tributario» : List (String × String × Falla) := []
theorem «citas:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→codigo-tributario» :
    fallasGrupo «codigo-tributario» «r:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→codigo-tributario» = «e:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→codigo-tributario» := by
  decide +kernel

noncomputable def «r:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→ley-de-seguridad-social-de-las-fuerzas-armadas» : List RefU := [
  { sitio := "art-78", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→ley-de-seguridad-social-de-las-fuerzas-armadas» : List (String × String × Falla) := []
theorem «citas:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→ley-de-seguridad-social-de-las-fuerzas-armadas» :
    fallasGrupo «ley-de-seguridad-social-de-las-fuerzas-armadas» «r:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→ley-de-seguridad-social-de-las-fuerzas-armadas» = «e:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→ley-de-seguridad-social-de-las-fuerzas-armadas» := by
  decide +kernel

noncomputable def «r:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion» : List RefU := [
  { sitio := "art-68", unidad := "art-18", pu := 17 },
  { sitio := "art-54", unidad := "art-49", pu := 48 },
  { sitio := "art-99", unidad := "art-75", pu := 74 }]
noncomputable def «e:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion» : List (String × String × Falla) := []
theorem «citas:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion» :
    fallasGrupo «ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion» «r:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion» = «e:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion» := by
  decide +kernel

noncomputable def «r:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion·imp» : List RefU := [
  { sitio := "art-19", unidad := "art-18", pu := 17 }]
noncomputable def «e:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion·imp» : List (String × String × Falla) := []
theorem «citas:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion·imp» :
    fallasGrupo «ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion» «r:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion·imp» = «e:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion·imp» := by
  decide +kernel

noncomputable def «r:ley-de-situacion-militar-y-ascenso→ley-de-situacion-militar-y-ascenso·imp» : List RefU := [
  { sitio := "art-10", unidad := "art-8", pu := 7 },
  { sitio := "art-32", unidad := "art-22", pu := 21 },
  { sitio := "art-32", unidad := "art-23", pu := 22 },
  { sitio := "art-38", unidad := "art-29", pu := 28 },
  { sitio := "art-76", unidad := "art-29", pu := 28 },
  { sitio := "art-40", unidad := "art-36", pu := 35 },
  { sitio := "art-42", unidad := "art-36", pu := 35 },
  { sitio := "art-40", unidad := "art-37", pu := 36 },
  { sitio := "art-45", unidad := "art-46", pu := 45 },
  { sitio := "art-75", unidad := "art-78", pu := 77 },
  { sitio := "art-75", unidad := "art-79", pu := 78 }]
noncomputable def «e:ley-de-situacion-militar-y-ascenso→ley-de-situacion-militar-y-ascenso·imp» : List (String × String × Falla) := []
theorem «citas:ley-de-situacion-militar-y-ascenso→ley-de-situacion-militar-y-ascenso·imp» :
    fallasGrupo «ley-de-situacion-militar-y-ascenso» «r:ley-de-situacion-militar-y-ascenso→ley-de-situacion-militar-y-ascenso·imp» = «e:ley-de-situacion-militar-y-ascenso→ley-de-situacion-militar-y-ascenso·imp» := by
  decide +kernel

noncomputable def «r:ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional→ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional·imp» : List RefU := [
  { sitio := "art-28", unidad := "art-19", pu := 18 },
  { sitio := "art-28", unidad := "art-20", pu := 19 },
  { sitio := "art-33", unidad := "art-25", pu := 24 },
  { sitio := "art-35", unidad := "art-31", pu := 30 },
  { sitio := "art-35", unidad := "art-32", pu := 31 },
  { sitio := "art-42", unidad := "art-64", pu := 63 }]
noncomputable def «e:ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional→ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional·imp» : List (String × String × Falla) := []
theorem «citas:ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional→ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional·imp» :
    fallasGrupo «ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional» «r:ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional→ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional·imp» = «e:ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional→ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional·imp» := by
  decide +kernel

noncomputable def «r:ley-de-turismo→codigo-tributario» : List RefU := [
  { sitio := "art-35", unidad := "", pu := 0 },
  { sitio := "art-59", unidad := "art-2", pu := 1 }]
noncomputable def «e:ley-de-turismo→codigo-tributario» : List (String × String × Falla) := []
theorem «citas:ley-de-turismo→codigo-tributario» :
    fallasGrupo «codigo-tributario» «r:ley-de-turismo→codigo-tributario» = «e:ley-de-turismo→codigo-tributario» := by
  decide +kernel

noncomputable def «r:ley-de-turismo→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-15", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-turismo→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-de-turismo→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-de-turismo→constitucion-de-la-republica-del-ecuador» = «e:ley-de-turismo→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-de-turismo→ley-de-arbitraje-y-mediacion» : List RefU := [
  { sitio := "art-47", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-turismo→ley-de-arbitraje-y-mediacion» : List (String × String × Falla) := []
theorem «citas:ley-de-turismo→ley-de-arbitraje-y-mediacion» :
    fallasGrupo «ley-de-arbitraje-y-mediacion» «r:ley-de-turismo→ley-de-arbitraje-y-mediacion» = «e:ley-de-turismo→ley-de-arbitraje-y-mediacion» := by
  decide +kernel

noncomputable def «r:ley-de-turismo→ley-de-regimen-tributario-interno» : List RefU := [
  { sitio := "art-31", unidad := "", pu := 0 },
  { sitio := "art-29", unidad := "art-13", pu := 32 }]
noncomputable def «e:ley-de-turismo→ley-de-regimen-tributario-interno» : List (String × String × Falla) := []
theorem «citas:ley-de-turismo→ley-de-regimen-tributario-interno» :
    fallasGrupo «ley-de-regimen-tributario-interno» «r:ley-de-turismo→ley-de-regimen-tributario-interno» = «e:ley-de-turismo→ley-de-regimen-tributario-interno» := by
  decide +kernel

noncomputable def «r:ley-de-turismo→ley-de-turismo» : List RefU := [
  { sitio := "art-23", unidad := "art-21", pu := 21 },
  { sitio := "art-23", unidad := "art-23", pu := 23 }]
noncomputable def «e:ley-de-turismo→ley-de-turismo» : List (String × String × Falla) := []
theorem «citas:ley-de-turismo→ley-de-turismo» :
    fallasGrupo «ley-de-turismo» «r:ley-de-turismo→ley-de-turismo» = «e:ley-de-turismo→ley-de-turismo» := by
  decide +kernel

noncomputable def «r:ley-de-turismo→ley-organica-de-defensa-del-consumidor» : List RefU := [
  { sitio := "art-42", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-turismo→ley-organica-de-defensa-del-consumidor» : List (String × String × Falla) := []
theorem «citas:ley-de-turismo→ley-organica-de-defensa-del-consumidor» :
    fallasGrupo «ley-organica-de-defensa-del-consumidor» «r:ley-de-turismo→ley-organica-de-defensa-del-consumidor» = «e:ley-de-turismo→ley-organica-de-defensa-del-consumidor» := by
  decide +kernel

noncomputable def «r:ley-de-ventas-por-sorteo→ley-de-ventas-por-sorteo·imp» : List RefU := [
  { sitio := "art-3", unidad := "art-1", pu := 0 }]
noncomputable def «e:ley-de-ventas-por-sorteo→ley-de-ventas-por-sorteo·imp» : List (String × String × Falla) := []
theorem «citas:ley-de-ventas-por-sorteo→ley-de-ventas-por-sorteo·imp» :
    fallasGrupo «ley-de-ventas-por-sorteo» «r:ley-de-ventas-por-sorteo→ley-de-ventas-por-sorteo·imp» = «e:ley-de-ventas-por-sorteo→ley-de-ventas-por-sorteo·imp» := by
  decide +kernel

noncomputable def «r:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→codigo-organico-monetario-y-financiero» : List RefU := [
  { sitio := "art-12", unidad := "", pu := 0 },
  { sitio := "art-12", unidad := "", pu := 0 },
  { sitio := "art-4", unidad := "", pu := 0 },
  { sitio := "disposicion-general-primera", unidad := "", pu := 0 }]
noncomputable def «e:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→codigo-organico-monetario-y-financiero» : List (String × String × Falla) := []
theorem «citas:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→codigo-organico-monetario-y-financiero» :
    fallasGrupo «codigo-organico-monetario-y-financiero» «r:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→codigo-organico-monetario-y-financiero» = «e:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→codigo-organico-monetario-y-financiero» := by
  decide +kernel

noncomputable def «r:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-de-seguridad-social» : List RefU := [
  { sitio := "disposicion-general-primera", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-novena", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-segunda", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-decima-primera", unidad := "art-220", pu := 245 }]
noncomputable def «e:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-de-seguridad-social» : List (String × String × Falla) := []
theorem «citas:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-de-seguridad-social» :
    fallasGrupo «ley-de-seguridad-social» «r:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-de-seguridad-social» = «e:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-de-seguridad-social» := by
  decide +kernel

noncomputable def «r:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social» : List RefU := [
  { sitio := "art-18", unidad := "art-4", pu := 3 },
  { sitio := "disposicion-transitoria-tercera", unidad := "art-8", pu := 9 },
  { sitio := "disposicion-transitoria-sexta", unidad := "art-15", pu := 16 }]
noncomputable def «e:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social» : List (String × String × Falla) := []
theorem «citas:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social» :
    fallasGrupo «ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social» «r:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social» = «e:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social» := by
  decide +kernel

noncomputable def «r:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social·imp» : List RefU := [
  { sitio := "art-10", unidad := "art-232", pu := 70 }]
noncomputable def «e:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social·imp» : List (String × String × Falla) := [
  ("art-10", "art-232", .inexistente)]
theorem «citas:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social·imp» :
    fallasGrupo «ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social» «r:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social·imp» = «e:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social·imp» := by
  decide +kernel

noncomputable def «r:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-organica-de-participacion-ciudadana» : List RefU := [
  { sitio := "disposicion-transitoria-decima-primera", unidad := "", pu := 0 }]
noncomputable def «e:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-organica-de-participacion-ciudadana» : List (String × String × Falla) := []
theorem «citas:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-organica-de-participacion-ciudadana» :
    fallasGrupo «ley-organica-de-participacion-ciudadana» «r:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-organica-de-participacion-ciudadana» = «e:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-organica-de-participacion-ciudadana» := by
  decide +kernel

noncomputable def «r:ley-del-futbolista-profesional→codigo-del-trabajo» : List RefU := [
  { sitio := "art-27", unidad := "", pu := 0 }]
noncomputable def «e:ley-del-futbolista-profesional→codigo-del-trabajo» : List (String × String × Falla) := []
theorem «citas:ley-del-futbolista-profesional→codigo-del-trabajo» :
    fallasGrupo «codigo-del-trabajo» «r:ley-del-futbolista-profesional→codigo-del-trabajo» = «e:ley-del-futbolista-profesional→codigo-del-trabajo» := by
  decide +kernel

noncomputable def «r:ley-del-futbolista-profesional→ley-del-futbolista-profesional» : List RefU := [
  { sitio := "art-39", unidad := "art-1", pu := 0 },
  { sitio := "art-15", unidad := "art-13", pu := 12 }]
noncomputable def «e:ley-del-futbolista-profesional→ley-del-futbolista-profesional» : List (String × String × Falla) := []
theorem «citas:ley-del-futbolista-profesional→ley-del-futbolista-profesional» :
    fallasGrupo «ley-del-futbolista-profesional» «r:ley-del-futbolista-profesional→ley-del-futbolista-profesional» = «e:ley-del-futbolista-profesional→ley-del-futbolista-profesional» := by
  decide +kernel

noncomputable def «r:ley-del-instituto-oceanografico-de-la-armada→ley-del-instituto-oceanografico-de-la-armada» : List RefU := [
  { sitio := "art-10", unidad := "art-2", pu := 1 }]
noncomputable def «e:ley-del-instituto-oceanografico-de-la-armada→ley-del-instituto-oceanografico-de-la-armada» : List (String × String × Falla) := []
theorem «citas:ley-del-instituto-oceanografico-de-la-armada→ley-del-instituto-oceanografico-de-la-armada» :
    fallasGrupo «ley-del-instituto-oceanografico-de-la-armada» «r:ley-del-instituto-oceanografico-de-la-armada→ley-del-instituto-oceanografico-de-la-armada» = «e:ley-del-instituto-oceanografico-de-la-armada→ley-del-instituto-oceanografico-de-la-armada» := by
  decide +kernel

noncomputable def «r:ley-del-registro-unico-de-contribuyentes→codigo-tributario» : List RefU := [
  { sitio := "art-17", unidad := "", pu := 0 },
  { sitio := "art-22", unidad := "", pu := 0 },
  { sitio := "art-9", unidad := "art-27", pu := 27 },
  { sitio := "art-21", unidad := "art-345", pu := 371 },
  { sitio := "art-19", unidad := "art-349", pu := 375 },
  { sitio := "art-20", unidad := "art-355", pu := 380 }]
noncomputable def «e:ley-del-registro-unico-de-contribuyentes→codigo-tributario» : List (String × String × Falla) := [
  ("art-21", "art-345", .derogado)]
theorem «citas:ley-del-registro-unico-de-contribuyentes→codigo-tributario» :
    fallasGrupo «codigo-tributario» «r:ley-del-registro-unico-de-contribuyentes→codigo-tributario» = «e:ley-del-registro-unico-de-contribuyentes→codigo-tributario» := by
  decide +kernel

noncomputable def «r:ley-del-registro-unico-de-contribuyentes→ley-del-registro-unico-de-contribuyentes» : List RefU := [
  { sitio := "art-10", unidad := "art-5", pu := 4 },
  { sitio := "art-13", unidad := "art-7", pu := 6 },
  { sitio := "art-25", unidad := "art-7", pu := 6 },
  { sitio := "art-12", unidad := "art-10", pu := 9 },
  { sitio := "art-19", unidad := "art-10", pu := 9 },
  { sitio := "art-23", unidad := "art-10", pu := 9 }]
noncomputable def «e:ley-del-registro-unico-de-contribuyentes→ley-del-registro-unico-de-contribuyentes» : List (String × String × Falla) := []
theorem «citas:ley-del-registro-unico-de-contribuyentes→ley-del-registro-unico-de-contribuyentes» :
    fallasGrupo «ley-del-registro-unico-de-contribuyentes» «r:ley-del-registro-unico-de-contribuyentes→ley-del-registro-unico-de-contribuyentes» = «e:ley-del-registro-unico-de-contribuyentes→ley-del-registro-unico-de-contribuyentes» := by
  decide +kernel

noncomputable def «r:ley-del-registro-unico-de-contribuyentes→ley-notarial» : List RefU := [
  { sitio := "art-13", unidad := "", pu := 0 }]
noncomputable def «e:ley-del-registro-unico-de-contribuyentes→ley-notarial» : List (String × String × Falla) := []
theorem «citas:ley-del-registro-unico-de-contribuyentes→ley-notarial» :
    fallasGrupo «ley-notarial» «r:ley-del-registro-unico-de-contribuyentes→ley-notarial» = «e:ley-del-registro-unico-de-contribuyentes→ley-notarial» := by
  decide +kernel

noncomputable def «r:ley-del-registro-unico-de-contribuyentes→ley-para-la-reforma-de-las-finanzas-publicas» : List RefU := [
  { sitio := "art-19", unidad := "disposicion-general-septima", pu := 66 }]
noncomputable def «e:ley-del-registro-unico-de-contribuyentes→ley-para-la-reforma-de-las-finanzas-publicas» : List (String × String × Falla) := []
theorem «citas:ley-del-registro-unico-de-contribuyentes→ley-para-la-reforma-de-las-finanzas-publicas» :
    fallasGrupo «ley-para-la-reforma-de-las-finanzas-publicas» «r:ley-del-registro-unico-de-contribuyentes→ley-para-la-reforma-de-las-finanzas-publicas» = «e:ley-del-registro-unico-de-contribuyentes→ley-para-la-reforma-de-las-finanzas-publicas» := by
  decide +kernel

noncomputable def «r:ley-del-servicio-de-cesantia-de-la-policia-nacional→codigo-civil» : List RefU := [
  { sitio := "art-50", unidad := "", pu := 0 }]
noncomputable def «e:ley-del-servicio-de-cesantia-de-la-policia-nacional→codigo-civil» : List (String × String × Falla) := []
theorem «citas:ley-del-servicio-de-cesantia-de-la-policia-nacional→codigo-civil» :
    fallasGrupo «codigo-civil» «r:ley-del-servicio-de-cesantia-de-la-policia-nacional→codigo-civil» = «e:ley-del-servicio-de-cesantia-de-la-policia-nacional→codigo-civil» := by
  decide +kernel

noncomputable def «r:ley-del-sistema-ecuatoriano-de-la-calidad→codigo-organico-administrativo» : List RefU := [
  { sitio := "art-56-1", unidad := "", pu := 0 }]
noncomputable def «e:ley-del-sistema-ecuatoriano-de-la-calidad→codigo-organico-administrativo» : List (String × String × Falla) := []
theorem «citas:ley-del-sistema-ecuatoriano-de-la-calidad→codigo-organico-administrativo» :
    fallasGrupo «codigo-organico-administrativo» «r:ley-del-sistema-ecuatoriano-de-la-calidad→codigo-organico-administrativo» = «e:ley-del-sistema-ecuatoriano-de-la-calidad→codigo-organico-administrativo» := by
  decide +kernel

noncomputable def «r:ley-del-sistema-ecuatoriano-de-la-calidad→ley-del-sistema-ecuatoriano-de-la-calidad·imp» : List RefU := [
  { sitio := "art-55", unidad := "art-53", pu := 54 }]
noncomputable def «e:ley-del-sistema-ecuatoriano-de-la-calidad→ley-del-sistema-ecuatoriano-de-la-calidad·imp» : List (String × String × Falla) := []
theorem «citas:ley-del-sistema-ecuatoriano-de-la-calidad→ley-del-sistema-ecuatoriano-de-la-calidad·imp» :
    fallasGrupo «ley-del-sistema-ecuatoriano-de-la-calidad» «r:ley-del-sistema-ecuatoriano-de-la-calidad→ley-del-sistema-ecuatoriano-de-la-calidad·imp» = «e:ley-del-sistema-ecuatoriano-de-la-calidad→ley-del-sistema-ecuatoriano-de-la-calidad·imp» := by
  decide +kernel

noncomputable def «r:ley-del-sistema-nacional-de-archivos→ley-del-sistema-nacional-de-archivos» : List RefU := [
  { sitio := "art-5", unidad := "art-1", pu := 0 },
  { sitio := "art-9", unidad := "art-5", pu := 4 },
  { sitio := "art-1", unidad := "art-9", pu := 8 }]
noncomputable def «e:ley-del-sistema-nacional-de-archivos→ley-del-sistema-nacional-de-archivos» : List (String × String × Falla) := []
theorem «citas:ley-del-sistema-nacional-de-archivos→ley-del-sistema-nacional-de-archivos» :
    fallasGrupo «ley-del-sistema-nacional-de-archivos» «r:ley-del-sistema-nacional-de-archivos→ley-del-sistema-nacional-de-archivos» = «e:ley-del-sistema-nacional-de-archivos→ley-del-sistema-nacional-de-archivos» := by
  decide +kernel

noncomputable def «r:ley-del-sistema-nacional-de-archivos→ley-del-sistema-nacional-de-archivos·imp» : List RefU := [
  { sitio := "art-16", unidad := "art-15", pu := 14 }]
noncomputable def «e:ley-del-sistema-nacional-de-archivos→ley-del-sistema-nacional-de-archivos·imp» : List (String × String × Falla) := []
theorem «citas:ley-del-sistema-nacional-de-archivos→ley-del-sistema-nacional-de-archivos·imp» :
    fallasGrupo «ley-del-sistema-nacional-de-archivos» «r:ley-del-sistema-nacional-de-archivos→ley-del-sistema-nacional-de-archivos·imp» = «e:ley-del-sistema-nacional-de-archivos→ley-del-sistema-nacional-de-archivos·imp» := by
  decide +kernel

noncomputable def «r:ley-del-sistema-nacional-de-registro-de-datos-publicos→codigo-del-trabajo» : List RefU := [
  { sitio := "disposicion-transitoria-primera", unidad := "", pu := 0 }]
noncomputable def «e:ley-del-sistema-nacional-de-registro-de-datos-publicos→codigo-del-trabajo» : List (String × String × Falla) := []
theorem «citas:ley-del-sistema-nacional-de-registro-de-datos-publicos→codigo-del-trabajo» :
    fallasGrupo «codigo-del-trabajo» «r:ley-del-sistema-nacional-de-registro-de-datos-publicos→codigo-del-trabajo» = «e:ley-del-sistema-nacional-de-registro-de-datos-publicos→codigo-del-trabajo» := by
  decide +kernel

noncomputable def «r:ley-del-sistema-nacional-de-registro-de-datos-publicos→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-13", unidad := "", pu := 0 },
  { sitio := "art-19", unidad := "", pu := 0 },
  { sitio := "art-3", unidad := "", pu := 0 }]
noncomputable def «e:ley-del-sistema-nacional-de-registro-de-datos-publicos→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-del-sistema-nacional-de-registro-de-datos-publicos→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-del-sistema-nacional-de-registro-de-datos-publicos→constitucion-de-la-republica-del-ecuador» = «e:ley-del-sistema-nacional-de-registro-de-datos-publicos→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-del-sistema-nacional-de-registro-de-datos-publicos→ley-de-registro» : List RefU := [
  { sitio := "disposicion-general-primera", unidad := "", pu := 0 }]
noncomputable def «e:ley-del-sistema-nacional-de-registro-de-datos-publicos→ley-de-registro» : List (String × String × Falla) := []
theorem «citas:ley-del-sistema-nacional-de-registro-de-datos-publicos→ley-de-registro» :
    fallasGrupo «ley-de-registro» «r:ley-del-sistema-nacional-de-registro-de-datos-publicos→ley-de-registro» = «e:ley-del-sistema-nacional-de-registro-de-datos-publicos→ley-de-registro» := by
  decide +kernel

noncomputable def «r:ley-del-sistema-nacional-de-registro-de-datos-publicos→ley-organica-de-proteccion-de-datos-personales» : List RefU := [
  { sitio := "art-31", unidad := "", pu := 0 },
  { sitio := "art-6", unidad := "", pu := 0 }]
noncomputable def «e:ley-del-sistema-nacional-de-registro-de-datos-publicos→ley-organica-de-proteccion-de-datos-personales» : List (String × String × Falla) := []
theorem «citas:ley-del-sistema-nacional-de-registro-de-datos-publicos→ley-organica-de-proteccion-de-datos-personales» :
    fallasGrupo «ley-organica-de-proteccion-de-datos-personales» «r:ley-del-sistema-nacional-de-registro-de-datos-publicos→ley-organica-de-proteccion-de-datos-personales» = «e:ley-del-sistema-nacional-de-registro-de-datos-publicos→ley-organica-de-proteccion-de-datos-personales» := by
  decide +kernel

noncomputable def «r:ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu→ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu·imp» : List RefU := [
  { sitio := "art-5", unidad := "art-1", pu := 0 }]
noncomputable def «e:ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu→ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu·imp» : List (String × String × Falla) := []
theorem «citas:ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu→ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu·imp» :
    fallasGrupo «ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu» «r:ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu→ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu·imp» = «e:ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu→ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu·imp» := by
  decide +kernel

noncomputable def «r:ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie→codigo-civil» : List RefU := [
  { sitio := "art-5", unidad := "", pu := 0 }]
noncomputable def «e:ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie→codigo-civil» : List (String × String × Falla) := []
theorem «citas:ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie→codigo-civil» :
    fallasGrupo «codigo-civil» «r:ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie→codigo-civil» = «e:ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie→codigo-civil» := by
  decide +kernel

noncomputable def «r:ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie→ley-de-seguridad-social-de-las-fuerzas-armadas» : List RefU := [
  { sitio := "art-11", unidad := "", pu := 0 },
  { sitio := "art-13", unidad := "", pu := 0 }]
noncomputable def «e:ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie→ley-de-seguridad-social-de-las-fuerzas-armadas» : List (String × String × Falla) := []
theorem «citas:ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie→ley-de-seguridad-social-de-las-fuerzas-armadas» :
    fallasGrupo «ley-de-seguridad-social-de-las-fuerzas-armadas» «r:ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie→ley-de-seguridad-social-de-las-fuerzas-armadas» = «e:ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie→ley-de-seguridad-social-de-las-fuerzas-armadas» := by
  decide +kernel

noncomputable def «r:ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie→ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie» : List RefU := [
  { sitio := "art-11", unidad := "art-6", pu := 5 },
  { sitio := "art-11", unidad := "art-6", pu := 5 }]
noncomputable def «e:ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie→ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie» : List (String × String × Falla) := []
theorem «citas:ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie→ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie» :
    fallasGrupo «ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie» «r:ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie→ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie» = «e:ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie→ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie» := by
  decide +kernel

noncomputable def «r:ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte→ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte» : List RefU := [
  { sitio := "art-2", unidad := "art-1", pu := 0 }]
noncomputable def «e:ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte→ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte» : List (String × String × Falla) := []
theorem «citas:ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte→ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte» :
    fallasGrupo «ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte» «r:ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte→ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte» = «e:ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte→ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte» := by
  decide +kernel

noncomputable def «r:ley-especial-el-estado-ecuatoriano-asume-deudas-internas-y-extern→codigo-del-trabajo» : List RefU := [
  { sitio := "art-3", unidad := "", pu := 0 }]
noncomputable def «e:ley-especial-el-estado-ecuatoriano-asume-deudas-internas-y-extern→codigo-del-trabajo» : List (String × String × Falla) := []
theorem «citas:ley-especial-el-estado-ecuatoriano-asume-deudas-internas-y-extern→codigo-del-trabajo» :
    fallasGrupo «codigo-del-trabajo» «r:ley-especial-el-estado-ecuatoriano-asume-deudas-internas-y-extern→codigo-del-trabajo» = «e:ley-especial-el-estado-ecuatoriano-asume-deudas-internas-y-extern→codigo-del-trabajo» := by
  decide +kernel

noncomputable def «r:ley-especial-en-favor-de-los-damnificados-por-el-fenomeno-del-nin→ley-especial-en-favor-de-los-damnificados-por-el-fenomeno-del-nin» : List RefU := [
  { sitio := "art-3", unidad := "art-1", pu := 0 }]
noncomputable def «e:ley-especial-en-favor-de-los-damnificados-por-el-fenomeno-del-nin→ley-especial-en-favor-de-los-damnificados-por-el-fenomeno-del-nin» : List (String × String × Falla) := []
theorem «citas:ley-especial-en-favor-de-los-damnificados-por-el-fenomeno-del-nin→ley-especial-en-favor-de-los-damnificados-por-el-fenomeno-del-nin» :
    fallasGrupo «ley-especial-en-favor-de-los-damnificados-por-el-fenomeno-del-nin» «r:ley-especial-en-favor-de-los-damnificados-por-el-fenomeno-del-nin→ley-especial-en-favor-de-los-damnificados-por-el-fenomeno-del-nin» = «e:ley-especial-en-favor-de-los-damnificados-por-el-fenomeno-del-nin→ley-especial-en-favor-de-los-damnificados-por-el-fenomeno-del-nin» := by
  decide +kernel

noncomputable def «r:ley-general-de-los-servicios-postales→codigo-organico-integral-penal» : List RefU := [
  { sitio := "art-32", unidad := "", pu := 0 }]
noncomputable def «e:ley-general-de-los-servicios-postales→codigo-organico-integral-penal» : List (String × String × Falla) := []
theorem «citas:ley-general-de-los-servicios-postales→codigo-organico-integral-penal» :
    fallasGrupo «codigo-organico-integral-penal» «r:ley-general-de-los-servicios-postales→codigo-organico-integral-penal» = «e:ley-general-de-los-servicios-postales→codigo-organico-integral-penal» := by
  decide +kernel

noncomputable def «r:ley-general-de-los-servicios-postales→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-25", unidad := "", pu := 0 },
  { sitio := "art-3", unidad := "", pu := 0 },
  { sitio := "art-31", unidad := "", pu := 0 },
  { sitio := "art-5", unidad := "", pu := 0 }]
noncomputable def «e:ley-general-de-los-servicios-postales→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-general-de-los-servicios-postales→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-general-de-los-servicios-postales→constitucion-de-la-republica-del-ecuador» = «e:ley-general-de-los-servicios-postales→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-general-de-los-servicios-postales→ley-general-de-los-servicios-postales·imp» : List RefU := [
  { sitio := "art-48", unidad := "art-41", pu := 40 },
  { sitio := "art-48", unidad := "art-42", pu := 41 }]
noncomputable def «e:ley-general-de-los-servicios-postales→ley-general-de-los-servicios-postales·imp» : List (String × String × Falla) := []
theorem «citas:ley-general-de-los-servicios-postales→ley-general-de-los-servicios-postales·imp» :
    fallasGrupo «ley-general-de-los-servicios-postales» «r:ley-general-de-los-servicios-postales→ley-general-de-los-servicios-postales·imp» = «e:ley-general-de-los-servicios-postales→ley-general-de-los-servicios-postales·imp» := by
  decide +kernel

noncomputable def «r:ley-general-de-los-servicios-postales→ley-organica-del-servicio-publico» : List RefU := [
  { sitio := "disposicion-general-segunda", unidad := "", pu := 0 }]
noncomputable def «e:ley-general-de-los-servicios-postales→ley-organica-del-servicio-publico» : List (String × String × Falla) := []
theorem «citas:ley-general-de-los-servicios-postales→ley-organica-del-servicio-publico» :
    fallasGrupo «ley-organica-del-servicio-publico» «r:ley-general-de-los-servicios-postales→ley-organica-del-servicio-publico» = «e:ley-general-de-los-servicios-postales→ley-organica-del-servicio-publico» := by
  decide +kernel

noncomputable def «r:ley-notarial→codigo-civil» : List RefU := [
  { sitio := "disposiciones-de-la-ley-reformatoria-a-l--art-18", unidad := "art-851", pu := 854 },
  { sitio := "disposiciones-de-la-ley-reformatoria-a-l--art-18", unidad := "art-1417", pu := 1420 }]
noncomputable def «e:ley-notarial→codigo-civil» : List (String × String × Falla) := []
theorem «citas:ley-notarial→codigo-civil» :
    fallasGrupo «codigo-civil» «r:ley-notarial→codigo-civil» = «e:ley-notarial→codigo-civil» := by
  decide +kernel

noncomputable def «r:ley-notarial→codigo-organico-de-la-funcion-judicial» : List RefU := [
  { sitio := "art-3", unidad := "", pu := 0 },
  { sitio := "art-3", unidad := "", pu := 0 }]
noncomputable def «e:ley-notarial→codigo-organico-de-la-funcion-judicial» : List (String × String × Falla) := []
theorem «citas:ley-notarial→codigo-organico-de-la-funcion-judicial» :
    fallasGrupo «codigo-organico-de-la-funcion-judicial» «r:ley-notarial→codigo-organico-de-la-funcion-judicial» = «e:ley-notarial→codigo-organico-de-la-funcion-judicial» := by
  decide +kernel

noncomputable def «r:ley-notarial→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» : List RefU := [
  { sitio := "art-43-innum-1", unidad := "", pu := 0 },
  { sitio := "art-43-innum-1", unidad := "", pu := 0 }]
noncomputable def «e:ley-notarial→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» : List (String × String × Falla) := []
theorem «citas:ley-notarial→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» :
    fallasGrupo «ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» «r:ley-notarial→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» = «e:ley-notarial→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» := by
  decide +kernel

noncomputable def «r:ley-notarial→ley-notarial» : List RefU := [
  { sitio := "disposicion-general-primera-2", unidad := "art-18", pu := 18 },
  { sitio := "disposicion-transitoria-primera-2", unidad := "art-18", pu := 18 },
  { sitio := "art-18-1", unidad := "art-27", pu := 31 },
  { sitio := "art-18-1", unidad := "art-27", pu := 31 },
  { sitio := "art-28", unidad := "art-27", pu := 31 }]
noncomputable def «e:ley-notarial→ley-notarial» : List (String × String × Falla) := [
  ("disposicion-general-primera-2", "art-18", .inconstitucional),
  ("disposicion-transitoria-primera-2", "art-18", .inconstitucional)]
theorem «citas:ley-notarial→ley-notarial» :
    fallasGrupo «ley-notarial» «r:ley-notarial→ley-notarial» = «e:ley-notarial→ley-notarial» := by
  decide +kernel

noncomputable def «r:ley-notarial→ley-notarial·imp» : List RefU := [
  { sitio := "art-49-innum-2", unidad := "art-9", pu := 9 },
  { sitio := "art-44", unidad := "art-20", pu := 24 },
  { sitio := "art-45", unidad := "art-20", pu := 24 },
  { sitio := "art-46", unidad := "art-25", pu := 29 },
  { sitio := "art-33", unidad := "art-29", pu := 33 },
  { sitio := "art-34", unidad := "art-48", pu := 53 }]
noncomputable def «e:ley-notarial→ley-notarial·imp» : List (String × String × Falla) := [
  ("art-49-innum-2", "art-9", .derogado)]
theorem «citas:ley-notarial→ley-notarial·imp» :
    fallasGrupo «ley-notarial» «r:ley-notarial→ley-notarial·imp» = «e:ley-notarial→ley-notarial·imp» := by
  decide +kernel

noncomputable def «r:ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes→codigo-organico-integral-penal» : List RefU := [
  { sitio := "art-31-1", unidad := "", pu := 0 },
  { sitio := "art-31-1", unidad := "", pu := 0 },
  { sitio := "art-33", unidad := "", pu := 0 },
  { sitio := "art-5", unidad := "", pu := 0 },
  { sitio := "art-5", unidad := "", pu := 0 },
  { sitio := "art-5", unidad := "", pu := 0 },
  { sitio := "art-5", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes→codigo-organico-integral-penal» : List (String × String × Falla) := []
theorem «citas:ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes→codigo-organico-integral-penal» :
    fallasGrupo «codigo-organico-integral-penal» «r:ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes→codigo-organico-integral-penal» = «e:ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes→codigo-organico-integral-penal» := by
  decide +kernel

noncomputable def «r:ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-1", unidad := "", pu := 0 },
  { sitio := "art-14", unidad := "", pu := 0 },
  { sitio := "art-23", unidad := "", pu := 0 },
  { sitio := "art-28", unidad := "", pu := 0 },
  { sitio := "art-32", unidad := "", pu := 0 },
  { sitio := "art-33", unidad := "", pu := 0 },
  { sitio := "art-4", unidad := "", pu := 0 },
  { sitio := "art-5", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes→constitucion-de-la-republica-del-ecuador» = «e:ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes→ley-organica-de-extincion-de-dominio» : List RefU := [
  { sitio := "art-31-1", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes→ley-organica-de-extincion-de-dominio» : List (String × String × Falla) := []
theorem «citas:ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes→ley-organica-de-extincion-de-dominio» :
    fallasGrupo «ley-organica-de-extincion-de-dominio» «r:ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes→ley-organica-de-extincion-de-dominio» = «e:ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes→ley-organica-de-extincion-de-dominio» := by
  decide +kernel

noncomputable def «r:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero→codigo-organico-integral-penal» : List RefU := [
  { sitio := "art-20", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero→codigo-organico-integral-penal» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero→codigo-organico-integral-penal» :
    fallasGrupo «codigo-organico-integral-penal» «r:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero→codigo-organico-integral-penal» = «e:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero→codigo-organico-integral-penal» := by
  decide +kernel

noncomputable def «r:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-2", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero→constitucion-de-la-republica-del-ecuador» = «e:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero→ley-organica-de-educacion-intercultural» : List RefU := [
  { sitio := "disposicion-transitoria-decima-primera", unidad := "art-6", pu := 5 }]
noncomputable def «e:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero→ley-organica-de-educacion-intercultural» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero→ley-organica-de-educacion-intercultural» :
    fallasGrupo «ley-organica-de-educacion-intercultural» «r:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero→ley-organica-de-educacion-intercultural» = «e:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero→ley-organica-de-educacion-intercultural» := by
  decide +kernel

noncomputable def «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→codigo-organico-de-la-funcion-judicial» : List RefU := [
  { sitio := "art-3", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→codigo-organico-de-la-funcion-judicial» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→codigo-organico-de-la-funcion-judicial» :
    fallasGrupo «codigo-organico-de-la-funcion-judicial» «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→codigo-organico-de-la-funcion-judicial» = «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→codigo-organico-de-la-funcion-judicial» := by
  decide +kernel

noncomputable def «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→codigo-organico-integral-penal» : List RefU := [
  { sitio := "art-21", unidad := "", pu := 0 },
  { sitio := "art-22", unidad := "", pu := 0 },
  { sitio := "art-3", unidad := "", pu := 0 },
  { sitio := "art-6", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→codigo-organico-integral-penal» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→codigo-organico-integral-penal» :
    fallasGrupo «codigo-organico-integral-penal» «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→codigo-organico-integral-penal» = «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→codigo-organico-integral-penal» := by
  decide +kernel

noncomputable def «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-2", unidad := "", pu := 0 },
  { sitio := "art-3", unidad := "", pu := 0 },
  { sitio := "art-5", unidad := "", pu := 0 },
  { sitio := "art-54", unidad := "", pu := 0 },
  { sitio := "art-54", unidad := "", pu := 0 },
  { sitio := "disposicion-general-segunda", unidad := "art-131", pu := 130 }]
noncomputable def «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→constitucion-de-la-republica-del-ecuador» = «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex·imp» : List RefU := [
  { sitio := "disposicion-transitoria-sexta", unidad := "art-56", pu := 55 }]
noncomputable def «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex·imp» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex·imp» :
    fallasGrupo «ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex» «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex·imp» = «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex·imp» := by
  decide +kernel

noncomputable def «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-comunicacion» : List RefU := [
  { sitio := "art-57", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-comunicacion» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-comunicacion» :
    fallasGrupo «ley-organica-de-comunicacion» «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-comunicacion» = «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-comunicacion» := by
  decide +kernel

noncomputable def «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-la-funcion-legislativa» : List RefU := [
  { sitio := "disposicion-general-segunda", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-la-funcion-legislativa» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-la-funcion-legislativa» :
    fallasGrupo «ley-organica-de-la-funcion-legislativa» «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-la-funcion-legislativa» = «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-la-funcion-legislativa» := by
  decide +kernel

noncomputable def «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-movilidad-humana» : List RefU := [
  { sitio := "art-43", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-movilidad-humana» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-movilidad-humana» :
    fallasGrupo «ley-organica-de-movilidad-humana» «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-movilidad-humana» = «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-movilidad-humana» := by
  decide +kernel

noncomputable def «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-participacion-ciudadana» : List RefU := [
  { sitio := "art-15", unidad := "", pu := 0 },
  { sitio := "disposicion-general-tercera", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-participacion-ciudadana» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-participacion-ciudadana» :
    fallasGrupo «ley-organica-de-participacion-ciudadana» «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-participacion-ciudadana» = «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-participacion-ciudadana» := by
  decide +kernel

noncomputable def «r:ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "disposicion-transitoria-decima", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable→constitucion-de-la-republica-del-ecuador» = «e:ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-organica-de-alimentacion-escolar→codigo-organico-administrativo» : List RefU := [
  { sitio := "art-24", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-alimentacion-escolar→codigo-organico-administrativo» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-alimentacion-escolar→codigo-organico-administrativo» :
    fallasGrupo «codigo-organico-administrativo» «r:ley-organica-de-alimentacion-escolar→codigo-organico-administrativo» = «e:ley-organica-de-alimentacion-escolar→codigo-organico-administrativo» := by
  decide +kernel

noncomputable def «r:ley-organica-de-alimentacion-escolar→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-14", unidad := "", pu := 0 },
  { sitio := "art-15", unidad := "", pu := 0 },
  { sitio := "art-18", unidad := "", pu := 0 },
  { sitio := "disposicion-general-segunda", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-alimentacion-escolar→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-alimentacion-escolar→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-organica-de-alimentacion-escolar→constitucion-de-la-republica-del-ecuador» = «e:ley-organica-de-alimentacion-escolar→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-organica-de-alimentacion-escolar→ley-organica-de-alimentacion-escolar» : List RefU := [
  { sitio := "art-14", unidad := "art-6", pu := 5 },
  { sitio := "disposicion-general-tercera", unidad := "art-12", pu := 11 },
  { sitio := "disposicion-transitoria-octava", unidad := "art-17", pu := 16 },
  { sitio := "disposicion-transitoria-sexta", unidad := "art-21", pu := 20 }]
noncomputable def «e:ley-organica-de-alimentacion-escolar→ley-organica-de-alimentacion-escolar» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-alimentacion-escolar→ley-organica-de-alimentacion-escolar» :
    fallasGrupo «ley-organica-de-alimentacion-escolar» «r:ley-organica-de-alimentacion-escolar→ley-organica-de-alimentacion-escolar» = «e:ley-organica-de-alimentacion-escolar→ley-organica-de-alimentacion-escolar» := by
  decide +kernel

noncomputable def «r:ley-organica-de-alimentacion-escolar→ley-organica-de-participacion-ciudadana» : List RefU := [
  { sitio := "art-18", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-alimentacion-escolar→ley-organica-de-participacion-ciudadana» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-alimentacion-escolar→ley-organica-de-participacion-ciudadana» :
    fallasGrupo «ley-organica-de-participacion-ciudadana» «r:ley-organica-de-alimentacion-escolar→ley-organica-de-participacion-ciudadana» = «e:ley-organica-de-alimentacion-escolar→ley-organica-de-participacion-ciudadana» := by
  decide +kernel

noncomputable def «r:ley-organica-de-alimentacion-escolar→ley-organica-del-servicio-publico» : List RefU := [
  { sitio := "art-24", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-alimentacion-escolar→ley-organica-del-servicio-publico» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-alimentacion-escolar→ley-organica-del-servicio-publico» :
    fallasGrupo «ley-organica-del-servicio-publico» «r:ley-organica-de-alimentacion-escolar→ley-organica-del-servicio-publico» = «e:ley-organica-de-alimentacion-escolar→ley-organica-del-servicio-publico» := by
  decide +kernel

noncomputable def «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-civil» : List RefU := [
  { sitio := "art-29", unidad := "", pu := 0 },
  { sitio := "art-27", unidad := "art-2362", pu := 2365 }]
noncomputable def «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-civil» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-civil» :
    fallasGrupo «codigo-civil» «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-civil» = «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-civil» := by
  decide +kernel

noncomputable def «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-del-trabajo» : List RefU := [
  { sitio := "art-19", unidad := "", pu := 0 },
  { sitio := "art-19", unidad := "art-55", pu := 68 }]
noncomputable def «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-del-trabajo» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-del-trabajo» :
    fallasGrupo «codigo-del-trabajo» «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-del-trabajo» = «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-del-trabajo» := by
  decide +kernel

noncomputable def «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-organico-general-de-procesos» : List RefU := [
  { sitio := "art-26", unidad := "", pu := 0 },
  { sitio := "art-31", unidad := "", pu := 0 },
  { sitio := "art-32", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-organico-general-de-procesos» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-organico-general-de-procesos» :
    fallasGrupo «codigo-organico-general-de-procesos» «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-organico-general-de-procesos» = «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-organico-general-de-procesos» := by
  decide +kernel

noncomputable def «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-organico-monetario-y-financiero» : List RefU := [
  { sitio := "art-10", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-organico-monetario-y-financiero» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-organico-monetario-y-financiero» :
    fallasGrupo «codigo-organico-monetario-y-financiero» «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-organico-monetario-y-financiero» = «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-organico-monetario-y-financiero» := by
  decide +kernel

noncomputable def «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-tributario» : List RefU := [
  { sitio := "disposicion-general-tercera", unidad := "art-22", pu := 22 }]
noncomputable def «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-tributario» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-tributario» :
    fallasGrupo «codigo-tributario» «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-tributario» = «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-tributario» := by
  decide +kernel

noncomputable def «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-34", unidad := "", pu := 0 },
  { sitio := "art-34", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→constitucion-de-la-republica-del-ecuador» = «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-concurso-preventivo» : List RefU := [
  { sitio := "art-26", unidad := "", pu := 0 },
  { sitio := "art-32", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-concurso-preventivo» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-concurso-preventivo» :
    fallasGrupo «ley-de-concurso-preventivo» «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-concurso-preventivo» = «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-concurso-preventivo» := by
  decide +kernel

noncomputable def «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-inquilinato» : List RefU := [
  { sitio := "art-4", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-inquilinato» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-inquilinato» :
    fallasGrupo «ley-de-inquilinato» «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-inquilinato» = «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-inquilinato» := by
  decide +kernel

noncomputable def «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-regimen-tributario-interno» : List RefU := [
  { sitio := "art-20", unidad := "art-37", pu := 74 },
  { sitio := "art-26", unidad := "art-98", pu := 201 }]
noncomputable def «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-regimen-tributario-interno» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-regimen-tributario-interno» :
    fallasGrupo «ley-de-regimen-tributario-interno» «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-regimen-tributario-interno» = «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-regimen-tributario-interno» := by
  decide +kernel

noncomputable def «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-seguridad-social» : List RefU := [
  { sitio := "art-23", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-seguridad-social» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-seguridad-social» :
    fallasGrupo «ley-de-seguridad-social» «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-seguridad-social» = «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-seguridad-social» := by
  decide +kernel

noncomputable def «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-de-educacion-intercultural» : List RefU := [
  { sitio := "disposicion-transitoria-vigesima-primera", unidad := "disposicion-transitoria-decima-cuarta", pu := 280 }]
noncomputable def «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-de-educacion-intercultural» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-de-educacion-intercultural» :
    fallasGrupo «ley-organica-de-educacion-intercultural» «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-de-educacion-intercultural» = «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-de-educacion-intercultural» := by
  decide +kernel

noncomputable def «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-de-educacion-superior» : List RefU := [
  { sitio := "art-3", unidad := "art-77", pu := 82 },
  { sitio := "art-3", unidad := "art-134", pu := 154 }]
noncomputable def «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-de-educacion-superior» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-de-educacion-superior» :
    fallasGrupo «ley-organica-de-educacion-superior» «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-de-educacion-superior» = «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-de-educacion-superior» := by
  decide +kernel

noncomputable def «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-de-simplificacion-y-progresividad-tributaria» : List RefU := [
  { sitio := "disposicion-transitoria-tercera", unidad := "disposicion-transitoria-primera", pu := 71 }]
noncomputable def «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-de-simplificacion-y-progresividad-tributaria» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-de-simplificacion-y-progresividad-tributaria» :
    fallasGrupo «ley-organica-de-simplificacion-y-progresividad-tributaria» «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-de-simplificacion-y-progresividad-tributaria» = «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-de-simplificacion-y-progresividad-tributaria» := by
  decide +kernel

noncomputable def «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-para-el-fomento-productivo-atraccion-de-inversiones» : List RefU := [
  { sitio := "disposicion-transitoria-segunda", unidad := "art-2", pu := 1 }]
noncomputable def «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-para-el-fomento-productivo-atraccion-de-inversiones» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-para-el-fomento-productivo-atraccion-de-inversiones» :
    fallasGrupo «ley-organica-para-el-fomento-productivo-atraccion-de-inversiones» «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-para-el-fomento-productivo-atraccion-de-inversiones» = «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-para-el-fomento-productivo-atraccion-de-inversiones» := by
  decide +kernel

noncomputable def «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-que-regula-a-las-companias-que-financien-servicios-d» : List RefU := [
  { sitio := "art-7", unidad := "art-31", pu := 30 }]
noncomputable def «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-que-regula-a-las-companias-que-financien-servicios-d» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-que-regula-a-las-companias-que-financien-servicios-d» :
    fallasGrupo «ley-organica-que-regula-a-las-companias-que-financien-servicios-d» «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-que-regula-a-las-companias-que-financien-servicios-d» = «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-que-regula-a-las-companias-que-financien-servicios-d» := by
  decide +kernel

noncomputable def «r:ley-organica-de-aviacion-civil→codigo-civil» : List RefU := [
  { sitio := "art-22", unidad := "", pu := 0 },
  { sitio := "art-52", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-aviacion-civil→codigo-civil» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-aviacion-civil→codigo-civil» :
    fallasGrupo «codigo-civil» «r:ley-organica-de-aviacion-civil→codigo-civil» = «e:ley-organica-de-aviacion-civil→codigo-civil» := by
  decide +kernel

noncomputable def «r:ley-organica-de-aviacion-civil→codigo-organico-administrativo» : List RefU := [
  { sitio := "art-159", unidad := "", pu := 0 },
  { sitio := "art-177", unidad := "", pu := 0 },
  { sitio := "art-183", unidad := "", pu := 0 },
  { sitio := "art-186", unidad := "", pu := 0 },
  { sitio := "art-188", unidad := "", pu := 0 },
  { sitio := "art-3", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-aviacion-civil→codigo-organico-administrativo» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-aviacion-civil→codigo-organico-administrativo» :
    fallasGrupo «codigo-organico-administrativo» «r:ley-organica-de-aviacion-civil→codigo-organico-administrativo» = «e:ley-organica-de-aviacion-civil→codigo-organico-administrativo» := by
  decide +kernel

noncomputable def «r:ley-organica-de-aviacion-civil→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» : List RefU := [
  { sitio := "disposicion-general-tercera", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-aviacion-civil→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-aviacion-civil→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» :
    fallasGrupo «codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» «r:ley-organica-de-aviacion-civil→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» = «e:ley-organica-de-aviacion-civil→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» := by
  decide +kernel

noncomputable def «r:ley-organica-de-aviacion-civil→codigo-organico-general-de-procesos» : List RefU := [
  { sitio := "art-188", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-aviacion-civil→codigo-organico-general-de-procesos» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-aviacion-civil→codigo-organico-general-de-procesos» :
    fallasGrupo «codigo-organico-general-de-procesos» «r:ley-organica-de-aviacion-civil→codigo-organico-general-de-procesos» = «e:ley-organica-de-aviacion-civil→codigo-organico-general-de-procesos» := by
  decide +kernel

noncomputable def «r:ley-organica-de-aviacion-civil→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-118", unidad := "", pu := 0 },
  { sitio := "art-152", unidad := "", pu := 0 },
  { sitio := "art-154", unidad := "", pu := 0 },
  { sitio := "art-155", unidad := "", pu := 0 },
  { sitio := "art-183", unidad := "", pu := 0 },
  { sitio := "art-188", unidad := "", pu := 0 },
  { sitio := "art-4", unidad := "", pu := 0 },
  { sitio := "art-8", unidad := "", pu := 0 },
  { sitio := "disposicion-general-tercera", unidad := "art-260", pu := 259 },
  { sitio := "disposicion-general-tercera", unidad := "art-261", pu := 260 }]
noncomputable def «e:ley-organica-de-aviacion-civil→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-aviacion-civil→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-organica-de-aviacion-civil→constitucion-de-la-republica-del-ecuador» = «e:ley-organica-de-aviacion-civil→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-organica-de-aviacion-civil→ley-organica-de-aviacion-civil» : List RefU := [
  { sitio := "art-24", unidad := "art-8", pu := 7 },
  { sitio := "art-23", unidad := "art-24", pu := 23 },
  { sitio := "art-164", unidad := "art-63", pu := 62 },
  { sitio := "art-95", unidad := "art-92", pu := 91 },
  { sitio := "art-95", unidad := "art-113", pu := 112 },
  { sitio := "art-170", unidad := "art-171", pu := 170 }]
noncomputable def «e:ley-organica-de-aviacion-civil→ley-organica-de-aviacion-civil» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-aviacion-civil→ley-organica-de-aviacion-civil» :
    fallasGrupo «ley-organica-de-aviacion-civil» «r:ley-organica-de-aviacion-civil→ley-organica-de-aviacion-civil» = «e:ley-organica-de-aviacion-civil→ley-organica-de-aviacion-civil» := by
  decide +kernel

noncomputable def «r:ley-organica-de-aviacion-civil→ley-organica-de-aviacion-civil·imp» : List RefU := [
  { sitio := "disposicion-general-tercera", unidad := "disposicion-transitoria-sexta", pu := 226 }]
noncomputable def «e:ley-organica-de-aviacion-civil→ley-organica-de-aviacion-civil·imp» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-aviacion-civil→ley-organica-de-aviacion-civil·imp» :
    fallasGrupo «ley-organica-de-aviacion-civil» «r:ley-organica-de-aviacion-civil→ley-organica-de-aviacion-civil·imp» = «e:ley-organica-de-aviacion-civil→ley-organica-de-aviacion-civil·imp» := by
  decide +kernel

noncomputable def «r:ley-organica-de-aviacion-civil→ley-organica-de-empresas-publicas» : List RefU := [
  { sitio := "art-155", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-aviacion-civil→ley-organica-de-empresas-publicas» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-aviacion-civil→ley-organica-de-empresas-publicas» :
    fallasGrupo «ley-organica-de-empresas-publicas» «r:ley-organica-de-aviacion-civil→ley-organica-de-empresas-publicas» = «e:ley-organica-de-aviacion-civil→ley-organica-de-empresas-publicas» := by
  decide +kernel

noncomputable def «r:ley-organica-de-aviacion-civil→ley-organica-de-regimen-especial-de-la-provincia-de-galapagos» : List RefU := [
  { sitio := "art-92", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-aviacion-civil→ley-organica-de-regimen-especial-de-la-provincia-de-galapagos» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-aviacion-civil→ley-organica-de-regimen-especial-de-la-provincia-de-galapagos» :
    fallasGrupo «ley-organica-de-regimen-especial-de-la-provincia-de-galapagos» «r:ley-organica-de-aviacion-civil→ley-organica-de-regimen-especial-de-la-provincia-de-galapagos» = «e:ley-organica-de-aviacion-civil→ley-organica-de-regimen-especial-de-la-provincia-de-galapagos» := by
  decide +kernel

noncomputable def «r:ley-organica-de-aviacion-civil→ley-organica-de-transparencia-y-acceso-a-la-informacion-publica» : List RefU := [
  { sitio := "art-10", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-aviacion-civil→ley-organica-de-transparencia-y-acceso-a-la-informacion-publica» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-aviacion-civil→ley-organica-de-transparencia-y-acceso-a-la-informacion-publica» :
    fallasGrupo «ley-organica-de-transparencia-y-acceso-a-la-informacion-publica» «r:ley-organica-de-aviacion-civil→ley-organica-de-transparencia-y-acceso-a-la-informacion-publica» = «e:ley-organica-de-aviacion-civil→ley-organica-de-transparencia-y-acceso-a-la-informacion-publica» := by
  decide +kernel

noncomputable def «r:ley-organica-de-aviacion-civil→ley-organica-para-control-del-espacio-aereo-nacional» : List RefU := [
  { sitio := "art-71", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-aviacion-civil→ley-organica-para-control-del-espacio-aereo-nacional» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-aviacion-civil→ley-organica-para-control-del-espacio-aereo-nacional» :
    fallasGrupo «ley-organica-para-control-del-espacio-aereo-nacional» «r:ley-organica-de-aviacion-civil→ley-organica-para-control-del-espacio-aereo-nacional» = «e:ley-organica-de-aviacion-civil→ley-organica-para-control-del-espacio-aereo-nacional» := by
  decide +kernel

noncomputable def «r:ley-organica-de-carrera-sanitaria→codigo-del-trabajo» : List RefU := [
  { sitio := "art-6", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-carrera-sanitaria→codigo-del-trabajo» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-carrera-sanitaria→codigo-del-trabajo» :
    fallasGrupo «codigo-del-trabajo» «r:ley-organica-de-carrera-sanitaria→codigo-del-trabajo» = «e:ley-organica-de-carrera-sanitaria→codigo-del-trabajo» := by
  decide +kernel

noncomputable def «r:ley-organica-de-carrera-sanitaria→codigo-organico-administrativo» : List RefU := [
  { sitio := "disposicion-general-segunda", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-carrera-sanitaria→codigo-organico-administrativo» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-carrera-sanitaria→codigo-organico-administrativo» :
    fallasGrupo «codigo-organico-administrativo» «r:ley-organica-de-carrera-sanitaria→codigo-organico-administrativo» = «e:ley-organica-de-carrera-sanitaria→codigo-organico-administrativo» := by
  decide +kernel

noncomputable def «r:ley-organica-de-carrera-sanitaria→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-7", unidad := "", pu := 0 },
  { sitio := "art-7", unidad := "", pu := 0 },
  { sitio := "art-8", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-carrera-sanitaria→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-carrera-sanitaria→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-organica-de-carrera-sanitaria→constitucion-de-la-republica-del-ecuador» = «e:ley-organica-de-carrera-sanitaria→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-organica-de-carrera-sanitaria→ley-organica-de-carrera-sanitaria» : List RefU := [
  { sitio := "disposicion-general-novena", unidad := "art-2", pu := 1 },
  { sitio := "disposicion-transitoria-sexta", unidad := "art-10", pu := 9 }]
noncomputable def «e:ley-organica-de-carrera-sanitaria→ley-organica-de-carrera-sanitaria» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-carrera-sanitaria→ley-organica-de-carrera-sanitaria» :
    fallasGrupo «ley-organica-de-carrera-sanitaria» «r:ley-organica-de-carrera-sanitaria→ley-organica-de-carrera-sanitaria» = «e:ley-organica-de-carrera-sanitaria→ley-organica-de-carrera-sanitaria» := by
  decide +kernel

noncomputable def «r:ley-organica-de-carrera-sanitaria→ley-organica-de-salud» : List RefU := [
  { sitio := "disposicion-general-segunda", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-carrera-sanitaria→ley-organica-de-salud» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-carrera-sanitaria→ley-organica-de-salud» :
    fallasGrupo «ley-organica-de-salud» «r:ley-organica-de-carrera-sanitaria→ley-organica-de-salud» = «e:ley-organica-de-carrera-sanitaria→ley-organica-de-salud» := by
  decide +kernel

noncomputable def «r:ley-organica-de-carrera-sanitaria→ley-organica-del-servicio-publico» : List RefU := [
  { sitio := "art-10", unidad := "", pu := 0 },
  { sitio := "art-11", unidad := "", pu := 0 },
  { sitio := "art-35", unidad := "", pu := 0 },
  { sitio := "art-7", unidad := "", pu := 0 },
  { sitio := "art-7", unidad := "", pu := 0 },
  { sitio := "disposicion-general-segunda", unidad := "", pu := 0 },
  { sitio := "art-6", unidad := "art-83", pu := 118 }]
noncomputable def «e:ley-organica-de-carrera-sanitaria→ley-organica-del-servicio-publico» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-carrera-sanitaria→ley-organica-del-servicio-publico» :
    fallasGrupo «ley-organica-del-servicio-publico» «r:ley-organica-de-carrera-sanitaria→ley-organica-del-servicio-publico» = «e:ley-organica-de-carrera-sanitaria→ley-organica-del-servicio-publico» := by
  decide +kernel

noncomputable def «r:ley-organica-de-competitividad-energetica→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "disposicion-general-tercera", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-competitividad-energetica→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-competitividad-energetica→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-organica-de-competitividad-energetica→constitucion-de-la-republica-del-ecuador» = «e:ley-organica-de-competitividad-energetica→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-organica-de-competitividad-energetica→ley-organica-del-servicio-publico-de-energia-electrica» : List RefU := [
  { sitio := "disposicion-general-cuarta", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-competitividad-energetica→ley-organica-del-servicio-publico-de-energia-electrica» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-competitividad-energetica→ley-organica-del-servicio-publico-de-energia-electrica» :
    fallasGrupo «ley-organica-del-servicio-publico-de-energia-electrica» «r:ley-organica-de-competitividad-energetica→ley-organica-del-servicio-publico-de-energia-electrica» = «e:ley-organica-de-competitividad-energetica→ley-organica-del-servicio-publico-de-energia-electrica» := by
  decide +kernel

noncomputable def «r:ley-organica-de-competitividad-energetica→ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete» : List RefU := [
  { sitio := "disposicion-transitoria-tercera", unidad := "art-159", pu := 5 }]
noncomputable def «e:ley-organica-de-competitividad-energetica→ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-competitividad-energetica→ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete» :
    fallasGrupo «ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete» «r:ley-organica-de-competitividad-energetica→ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete» = «e:ley-organica-de-competitividad-energetica→ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete» := by
  decide +kernel

noncomputable def «r:ley-organica-de-comunicacion→codigo-de-la-ninez-y-adolescencia» : List RefU := [
  { sitio := "art-15", unidad := "", pu := 0 },
  { sitio := "art-9-1", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-comunicacion→codigo-de-la-ninez-y-adolescencia» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-comunicacion→codigo-de-la-ninez-y-adolescencia» :
    fallasGrupo «codigo-de-la-ninez-y-adolescencia» «r:ley-organica-de-comunicacion→codigo-de-la-ninez-y-adolescencia» = «e:ley-organica-de-comunicacion→codigo-de-la-ninez-y-adolescencia» := by
  decide +kernel

noncomputable def «r:ley-organica-de-comunicacion→codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion» : List RefU := [
  { sitio := "art-92", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-comunicacion→codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-comunicacion→codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion» :
    fallasGrupo «codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion» «r:ley-organica-de-comunicacion→codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion» = «e:ley-organica-de-comunicacion→codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion» := by
  decide +kernel

noncomputable def «r:ley-organica-de-comunicacion→codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico» : List RefU := [
  { sitio := "art-74", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-comunicacion→codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-comunicacion→codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico» :
    fallasGrupo «codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico» «r:ley-organica-de-comunicacion→codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico» = «e:ley-organica-de-comunicacion→codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico» := by
  decide +kernel

noncomputable def «r:ley-organica-de-comunicacion→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-1", unidad := "", pu := 0 },
  { sitio := "art-15", unidad := "", pu := 0 },
  { sitio := "art-19", unidad := "", pu := 0 },
  { sitio := "art-2", unidad := "", pu := 0 },
  { sitio := "art-42", unidad := "", pu := 0 },
  { sitio := "art-44", unidad := "", pu := 0 },
  { sitio := "art-46", unidad := "", pu := 0 },
  { sitio := "art-46", unidad := "", pu := 0 },
  { sitio := "art-49", unidad := "", pu := 0 },
  { sitio := "art-50", unidad := "", pu := 0 },
  { sitio := "art-62", unidad := "", pu := 0 },
  { sitio := "art-63", unidad := "", pu := 0 },
  { sitio := "art-71", unidad := "", pu := 0 },
  { sitio := "art-71", unidad := "", pu := 0 },
  { sitio := "art-74", unidad := "", pu := 0 },
  { sitio := "art-75", unidad := "", pu := 0 },
  { sitio := "art-77", unidad := "", pu := 0 },
  { sitio := "art-8", unidad := "", pu := 0 },
  { sitio := "art-9-1", unidad := "", pu := 0 },
  { sitio := "art-91-2", unidad := "", pu := 0 },
  { sitio := "art-94", unidad := "", pu := 0 },
  { sitio := "disposicion-general-segunda", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-tercera-2", unidad := "", pu := 0 },
  { sitio := "art-77", unidad := "art-164", pu := 163 },
  { sitio := "art-77", unidad := "art-166", pu := 165 },
  { sitio := "disposicion-transitoria-decima-novena", unidad := "art-225", pu := 224 },
  { sitio := "art-9-1", unidad := "art-417", pu := 416 },
  { sitio := "art-9-1", unidad := "art-424", pu := 423 }]
noncomputable def «e:ley-organica-de-comunicacion→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-comunicacion→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-organica-de-comunicacion→constitucion-de-la-republica-del-ecuador» = «e:ley-organica-de-comunicacion→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-organica-de-comunicacion→ley-de-companias» : List RefU := [
  { sitio := "disposicion-transitoria-decima-octava", unidad := "art-367", pu := 557 },
  { sitio := "disposicion-transitoria-decima-octava", unidad := "art-406", pu := 601 },
  { sitio := "disposicion-transitoria-decima-octava", unidad := "art-407", pu := 602 },
  { sitio := "disposicion-transitoria-decima-octava", unidad := "art-408", pu := 603 },
  { sitio := "disposicion-transitoria-decima-octava", unidad := "art-409", pu := 604 },
  { sitio := "disposicion-transitoria-decima-octava", unidad := "art-410", pu := 605 }]
noncomputable def «e:ley-organica-de-comunicacion→ley-de-companias» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-comunicacion→ley-de-companias» :
    fallasGrupo «ley-de-companias» «r:ley-organica-de-comunicacion→ley-de-companias» = «e:ley-organica-de-comunicacion→ley-de-companias» := by
  decide +kernel

noncomputable def «r:ley-organica-de-comunicacion→ley-organica-de-comunicacion» : List RefU := [
  { sitio := "disposicion-transitoria-decima-octava", unidad := "art-6", pu := 5 },
  { sitio := "disposicion-transitoria-decima-sexta", unidad := "art-42", pu := 44 },
  { sitio := "art-63", unidad := "art-61", pu := 66 },
  { sitio := "disposicion-transitoria-decima-cuarta", unidad := "art-105", pu := 121 },
  { sitio := "disposicion-transitoria-octava-2", unidad := "art-106", pu := 122 }]
noncomputable def «e:ley-organica-de-comunicacion→ley-organica-de-comunicacion» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-comunicacion→ley-organica-de-comunicacion» :
    fallasGrupo «ley-organica-de-comunicacion» «r:ley-organica-de-comunicacion→ley-organica-de-comunicacion» = «e:ley-organica-de-comunicacion→ley-organica-de-comunicacion» := by
  decide +kernel

noncomputable def «r:ley-organica-de-comunicacion→ley-organica-de-comunicacion·imp» : List RefU := [
  { sitio := "art-9-innum-1", unidad := "art-4", pu := 3 },
  { sitio := "disposicion-transitoria-sexta", unidad := "art-102", pu := 118 }]
noncomputable def «e:ley-organica-de-comunicacion→ley-organica-de-comunicacion·imp» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-comunicacion→ley-organica-de-comunicacion·imp» :
    fallasGrupo «ley-organica-de-comunicacion» «r:ley-organica-de-comunicacion→ley-organica-de-comunicacion·imp» = «e:ley-organica-de-comunicacion→ley-organica-de-comunicacion·imp» := by
  decide +kernel

noncomputable def «r:ley-organica-de-comunicacion→ley-organica-de-defensa-del-consumidor» : List RefU := [
  { sitio := "art-69", unidad := "", pu := 0 },
  { sitio := "disposicion-general-tercera", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-comunicacion→ley-organica-de-defensa-del-consumidor» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-comunicacion→ley-organica-de-defensa-del-consumidor» :
    fallasGrupo «ley-organica-de-defensa-del-consumidor» «r:ley-organica-de-comunicacion→ley-organica-de-defensa-del-consumidor» = «e:ley-organica-de-comunicacion→ley-organica-de-defensa-del-consumidor» := by
  decide +kernel

noncomputable def «r:ley-organica-de-comunicacion→ley-organica-de-empresas-publicas» : List RefU := [
  { sitio := "art-78", unidad := "", pu := 0 },
  { sitio := "art-79", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-comunicacion→ley-organica-de-empresas-publicas» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-comunicacion→ley-organica-de-empresas-publicas» :
    fallasGrupo «ley-organica-de-empresas-publicas» «r:ley-organica-de-comunicacion→ley-organica-de-empresas-publicas» = «e:ley-organica-de-comunicacion→ley-organica-de-empresas-publicas» := by
  decide +kernel

noncomputable def «r:ley-organica-de-comunicacion→ley-organica-de-participacion-ciudadana» : List RefU := [
  { sitio := "disposicion-general-tercera", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-comunicacion→ley-organica-de-participacion-ciudadana» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-comunicacion→ley-organica-de-participacion-ciudadana» :
    fallasGrupo «ley-organica-de-participacion-ciudadana» «r:ley-organica-de-comunicacion→ley-organica-de-participacion-ciudadana» = «e:ley-organica-de-comunicacion→ley-organica-de-participacion-ciudadana» := by
  decide +kernel

noncomputable def «r:ley-organica-de-comunicacion→ley-organica-de-regulacion-y-control-del-poder-de-mercado» : List RefU := [
  { sitio := "art-69", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-comunicacion→ley-organica-de-regulacion-y-control-del-poder-de-mercado» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-comunicacion→ley-organica-de-regulacion-y-control-del-poder-de-mercado» :
    fallasGrupo «ley-organica-de-regulacion-y-control-del-poder-de-mercado» «r:ley-organica-de-comunicacion→ley-organica-de-regulacion-y-control-del-poder-de-mercado» = «e:ley-organica-de-comunicacion→ley-organica-de-regulacion-y-control-del-poder-de-mercado» := by
  decide +kernel

noncomputable def «r:ley-organica-de-comunicacion→ley-organica-de-telecomunicaciones» : List RefU := [
  { sitio := "art-109", unidad := "", pu := 0 },
  { sitio := "art-110", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-comunicacion→ley-organica-de-telecomunicaciones» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-comunicacion→ley-organica-de-telecomunicaciones» :
    fallasGrupo «ley-organica-de-telecomunicaciones» «r:ley-organica-de-comunicacion→ley-organica-de-telecomunicaciones» = «e:ley-organica-de-comunicacion→ley-organica-de-telecomunicaciones» := by
  decide +kernel

noncomputable def «r:ley-organica-de-comunicacion→ley-organica-del-servicio-publico» : List RefU := [
  { sitio := "art-50", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-comunicacion→ley-organica-del-servicio-publico» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-comunicacion→ley-organica-del-servicio-publico» :
    fallasGrupo «ley-organica-del-servicio-publico» «r:ley-organica-de-comunicacion→ley-organica-del-servicio-publico» = «e:ley-organica-de-comunicacion→ley-organica-del-servicio-publico» := by
  decide +kernel

noncomputable def «r:ley-organica-de-comunicacion→ley-organica-del-sistema-nacional-de-contratacion-publica» : List RefU := [
  { sitio := "art-86", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-comunicacion→ley-organica-del-sistema-nacional-de-contratacion-publica» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-comunicacion→ley-organica-del-sistema-nacional-de-contratacion-publica» :
    fallasGrupo «ley-organica-del-sistema-nacional-de-contratacion-publica» «r:ley-organica-de-comunicacion→ley-organica-del-sistema-nacional-de-contratacion-publica» = «e:ley-organica-de-comunicacion→ley-organica-del-sistema-nacional-de-contratacion-publica» := by
  decide +kernel

noncomputable def «r:ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional→codigo-organico-de-la-funcion-judicial» : List RefU := [
  { sitio := "art-26", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional→codigo-organico-de-la-funcion-judicial» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional→codigo-organico-de-la-funcion-judicial» :
    fallasGrupo «codigo-organico-de-la-funcion-judicial» «r:ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional→codigo-organico-de-la-funcion-judicial» = «e:ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional→codigo-organico-de-la-funcion-judicial» := by
  decide +kernel

noncomputable def «r:ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional→ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional» : List RefU := [
  { sitio := "art-15", unidad := "art-11", pu := 10 }]
noncomputable def «e:ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional→ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional→ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional» :
    fallasGrupo «ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional» «r:ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional→ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional» = «e:ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional→ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional» := by
  decide +kernel

noncomputable def «r:ley-organica-de-cuidados-paliativos→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "disposicion-general-segunda", unidad := "", pu := 0 },
  { sitio := "disposicion-general-primera", unidad := "disposicion-transitoria-vigesimosegunda", pu := 464 }]
noncomputable def «e:ley-organica-de-cuidados-paliativos→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-cuidados-paliativos→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-organica-de-cuidados-paliativos→constitucion-de-la-republica-del-ecuador» = «e:ley-organica-de-cuidados-paliativos→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-organica-de-cuidados-paliativos→ley-organica-de-cuidados-paliativos·imp» : List RefU := [
  { sitio := "disposicion-transitoria-quinta", unidad := "disposicion-transitoria-tercera", pu := 24 }]
noncomputable def «e:ley-organica-de-cuidados-paliativos→ley-organica-de-cuidados-paliativos·imp» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-cuidados-paliativos→ley-organica-de-cuidados-paliativos·imp» :
    fallasGrupo «ley-organica-de-cuidados-paliativos» «r:ley-organica-de-cuidados-paliativos→ley-organica-de-cuidados-paliativos·imp» = «e:ley-organica-de-cuidados-paliativos→ley-organica-de-cuidados-paliativos·imp» := by
  decide +kernel

noncomputable def «r:ley-organica-de-cultura→codigo-organico-de-la-produccion-comercio-e-inversiones» : List RefU := [
  { sitio := "art-118", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-cultura→codigo-organico-de-la-produccion-comercio-e-inversiones» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-cultura→codigo-organico-de-la-produccion-comercio-e-inversiones» :
    fallasGrupo «codigo-organico-de-la-produccion-comercio-e-inversiones» «r:ley-organica-de-cultura→codigo-organico-de-la-produccion-comercio-e-inversiones» = «e:ley-organica-de-cultura→codigo-organico-de-la-produccion-comercio-e-inversiones» := by
  decide +kernel

noncomputable def «r:ley-organica-de-cultura→codigo-organico-de-planificacion-y-finanzas-publicas» : List RefU := [
  { sitio := "art-110", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-cultura→codigo-organico-de-planificacion-y-finanzas-publicas» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-cultura→codigo-organico-de-planificacion-y-finanzas-publicas» :
    fallasGrupo «codigo-organico-de-planificacion-y-finanzas-publicas» «r:ley-organica-de-cultura→codigo-organico-de-planificacion-y-finanzas-publicas» = «e:ley-organica-de-cultura→codigo-organico-de-planificacion-y-finanzas-publicas» := by
  decide +kernel

noncomputable def «r:ley-organica-de-cultura→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-111", unidad := "", pu := 0 },
  { sitio := "art-160", unidad := "", pu := 0 },
  { sitio := "art-25", unidad := "", pu := 0 },
  { sitio := "art-4", unidad := "", pu := 0 },
  { sitio := "art-4", unidad := "", pu := 0 },
  { sitio := "art-5", unidad := "", pu := 0 },
  { sitio := "art-82", unidad := "", pu := 0 },
  { sitio := "art-96", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-cultura→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-cultura→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-organica-de-cultura→constitucion-de-la-republica-del-ecuador» = «e:ley-organica-de-cultura→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-organica-de-cultura→ley-de-regimen-tributario-interno» : List RefU := [
  { sitio := "art-114", unidad := "", pu := 0 },
  { sitio := "art-118", unidad := "art-10", pu := 25 }]
noncomputable def «e:ley-organica-de-cultura→ley-de-regimen-tributario-interno» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-cultura→ley-de-regimen-tributario-interno» :
    fallasGrupo «ley-de-regimen-tributario-interno» «r:ley-organica-de-cultura→ley-de-regimen-tributario-interno» = «e:ley-organica-de-cultura→ley-de-regimen-tributario-interno» := by
  decide +kernel

noncomputable def «r:ley-organica-de-cultura→ley-organica-de-comunicacion» : List RefU := [
  { sitio := "art-111", unidad := "", pu := 0 },
  { sitio := "art-134", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-vigesima-segunda", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-cultura→ley-organica-de-comunicacion» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-cultura→ley-organica-de-comunicacion» :
    fallasGrupo «ley-organica-de-comunicacion» «r:ley-organica-de-cultura→ley-organica-de-comunicacion» = «e:ley-organica-de-cultura→ley-organica-de-comunicacion» := by
  decide +kernel

noncomputable def «r:ley-organica-de-cultura→ley-organica-de-cultura·imp» : List RefU := [
  { sitio := "art-118", unidad := "art-124", pu := 124 }]
noncomputable def «e:ley-organica-de-cultura→ley-organica-de-cultura·imp» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-cultura→ley-organica-de-cultura·imp» :
    fallasGrupo «ley-organica-de-cultura» «r:ley-organica-de-cultura→ley-organica-de-cultura·imp» = «e:ley-organica-de-cultura→ley-organica-de-cultura·imp» := by
  decide +kernel

noncomputable def «r:ley-organica-de-cultura→ley-organica-de-participacion-ciudadana» : List RefU := [
  { sitio := "art-27", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-cultura→ley-organica-de-participacion-ciudadana» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-cultura→ley-organica-de-participacion-ciudadana» :
    fallasGrupo «ley-organica-de-participacion-ciudadana» «r:ley-organica-de-cultura→ley-organica-de-participacion-ciudadana» = «e:ley-organica-de-cultura→ley-organica-de-participacion-ciudadana» := by
  decide +kernel

noncomputable def «r:ley-organica-de-defensa-del-consumidor→codigo-del-trabajo» : List RefU := [
  { sitio := "art-33", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-defensa-del-consumidor→codigo-del-trabajo» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-defensa-del-consumidor→codigo-del-trabajo» :
    fallasGrupo «codigo-del-trabajo» «r:ley-organica-de-defensa-del-consumidor→codigo-del-trabajo» = «e:ley-organica-de-defensa-del-consumidor→codigo-del-trabajo» := by
  decide +kernel

noncomputable def «r:ley-organica-de-defensa-del-consumidor→codigo-organico-monetario-y-financiero» : List RefU := [
  { sitio := "art-70", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-defensa-del-consumidor→codigo-organico-monetario-y-financiero» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-defensa-del-consumidor→codigo-organico-monetario-y-financiero» :
    fallasGrupo «codigo-organico-monetario-y-financiero» «r:ley-organica-de-defensa-del-consumidor→codigo-organico-monetario-y-financiero» = «e:ley-organica-de-defensa-del-consumidor→codigo-organico-monetario-y-financiero» := by
  decide +kernel

noncomputable def «r:ley-organica-de-defensa-del-consumidor→ley-organica-de-defensa-del-consumidor» : List RefU := [
  { sitio := "art-72", unidad := "art-7", pu := 7 },
  { sitio := "disposicion-transitoria-segunda", unidad := "art-14", pu := 14 },
  { sitio := "disposicion-transitoria-segunda", unidad := "art-15", pu := 15 },
  { sitio := "disposicion-transitoria-segunda", unidad := "art-16", pu := 16 },
  { sitio := "art-73", unidad := "art-23", pu := 23 },
  { sitio := "art-74", unidad := "art-58", pu := 58 }]
noncomputable def «e:ley-organica-de-defensa-del-consumidor→ley-organica-de-defensa-del-consumidor» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-defensa-del-consumidor→ley-organica-de-defensa-del-consumidor» :
    fallasGrupo «ley-organica-de-defensa-del-consumidor» «r:ley-organica-de-defensa-del-consumidor→ley-organica-de-defensa-del-consumidor» = «e:ley-organica-de-defensa-del-consumidor→ley-organica-de-defensa-del-consumidor» := by
  decide +kernel

noncomputable def «r:ley-organica-de-defensa-del-consumidor→ley-organica-de-telecomunicaciones» : List RefU := [
  { sitio := "art-70", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-defensa-del-consumidor→ley-organica-de-telecomunicaciones» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-defensa-del-consumidor→ley-organica-de-telecomunicaciones» :
    fallasGrupo «ley-organica-de-telecomunicaciones» «r:ley-organica-de-defensa-del-consumidor→ley-organica-de-telecomunicaciones» = «e:ley-organica-de-defensa-del-consumidor→ley-organica-de-telecomunicaciones» := by
  decide +kernel

noncomputable def «r:ley-organica-de-desarrollo-fronterizo→codigo-organico-de-la-produccion-comercio-e-inversiones» : List RefU := [
  { sitio := "art-41", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-desarrollo-fronterizo→codigo-organico-de-la-produccion-comercio-e-inversiones» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-desarrollo-fronterizo→codigo-organico-de-la-produccion-comercio-e-inversiones» :
    fallasGrupo «codigo-organico-de-la-produccion-comercio-e-inversiones» «r:ley-organica-de-desarrollo-fronterizo→codigo-organico-de-la-produccion-comercio-e-inversiones» = «e:ley-organica-de-desarrollo-fronterizo→codigo-organico-de-la-produccion-comercio-e-inversiones» := by
  decide +kernel

noncomputable def «r:ley-organica-de-desarrollo-fronterizo→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» : List RefU := [
  { sitio := "art-6", unidad := "art-193", pu := 205 }]
noncomputable def «e:ley-organica-de-desarrollo-fronterizo→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-desarrollo-fronterizo→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» :
    fallasGrupo «codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» «r:ley-organica-de-desarrollo-fronterizo→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» = «e:ley-organica-de-desarrollo-fronterizo→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» := by
  decide +kernel

noncomputable def «r:ley-organica-de-desarrollo-fronterizo→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-14", unidad := "", pu := 0 },
  { sitio := "art-28", unidad := "", pu := 0 },
  { sitio := "art-28", unidad := "", pu := 0 },
  { sitio := "art-33", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-desarrollo-fronterizo→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-desarrollo-fronterizo→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-organica-de-desarrollo-fronterizo→constitucion-de-la-republica-del-ecuador» = «e:ley-organica-de-desarrollo-fronterizo→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-organica-de-desarrollo-fronterizo→ley-organica-de-desarrollo-fronterizo» : List RefU := [
  { sitio := "art-46", unidad := "art-32", pu := 31 }]
noncomputable def «e:ley-organica-de-desarrollo-fronterizo→ley-organica-de-desarrollo-fronterizo» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-desarrollo-fronterizo→ley-organica-de-desarrollo-fronterizo» :
    fallasGrupo «ley-organica-de-desarrollo-fronterizo» «r:ley-organica-de-desarrollo-fronterizo→ley-organica-de-desarrollo-fronterizo» = «e:ley-organica-de-desarrollo-fronterizo→ley-organica-de-desarrollo-fronterizo» := by
  decide +kernel

noncomputable def «r:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-1", unidad := "", pu := 0 },
  { sitio := "art-13", unidad := "", pu := 0 },
  { sitio := "art-4", unidad := "", pu := 0 },
  { sitio := "art-5", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→constitucion-de-la-republica-del-ecuador» = «e:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas» : List RefU := [
  { sitio := "art-41", unidad := "art-29", pu := 28 },
  { sitio := "disposicion-transitoria-tercera", unidad := "art-30", pu := 29 },
  { sitio := "art-80", unidad := "disposicion-general-tercera", pu := 87 }]
noncomputable def «e:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas» :
    fallasGrupo «ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas» «r:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas» = «e:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas» := by
  decide +kernel

noncomputable def «r:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas·imp» : List RefU := [
  { sitio := "disposicion-transitoria-cuarta", unidad := "art-29", pu := 28 }]
noncomputable def «e:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas·imp» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas·imp» :
    fallasGrupo «ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas» «r:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas·imp» = «e:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas·imp» := by
  decide +kernel

noncomputable def «r:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→ley-organica-de-educacion-superior» : List RefU := [
  { sitio := "art-23", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→ley-organica-de-educacion-superior» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→ley-organica-de-educacion-superior» :
    fallasGrupo «ley-organica-de-educacion-superior» «r:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→ley-organica-de-educacion-superior» = «e:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→ley-organica-de-educacion-superior» := by
  decide +kernel

noncomputable def «r:ley-organica-de-economia-circular-inclusiva→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» : List RefU := [
  { sitio := "art-47", unidad := "art-169", pu := 181 }]
noncomputable def «e:ley-organica-de-economia-circular-inclusiva→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-economia-circular-inclusiva→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» :
    fallasGrupo «codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» «r:ley-organica-de-economia-circular-inclusiva→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» = «e:ley-organica-de-economia-circular-inclusiva→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» := by
  decide +kernel

noncomputable def «r:ley-organica-de-economia-circular-inclusiva→codigo-organico-del-ambiente» : List RefU := [
  { sitio := "art-35", unidad := "", pu := 0 },
  { sitio := "art-36", unidad := "", pu := 0 },
  { sitio := "art-37", unidad := "", pu := 0 },
  { sitio := "art-39", unidad := "", pu := 0 },
  { sitio := "art-53", unidad := "", pu := 0 },
  { sitio := "art-6", unidad := "art-12", pu := 11 },
  { sitio := "art-19", unidad := "art-233", pu := 258 }]
noncomputable def «e:ley-organica-de-economia-circular-inclusiva→codigo-organico-del-ambiente» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-economia-circular-inclusiva→codigo-organico-del-ambiente» :
    fallasGrupo «codigo-organico-del-ambiente» «r:ley-organica-de-economia-circular-inclusiva→codigo-organico-del-ambiente» = «e:ley-organica-de-economia-circular-inclusiva→codigo-organico-del-ambiente» := by
  decide +kernel

noncomputable def «r:ley-organica-de-economia-circular-inclusiva→ley-organica-de-economia-circular-inclusiva» : List RefU := [
  { sitio := "art-19", unidad := "art-25", pu := 24 },
  { sitio := "art-9", unidad := "art-28", pu := 27 },
  { sitio := "art-53", unidad := "art-53", pu := 52 }]
noncomputable def «e:ley-organica-de-economia-circular-inclusiva→ley-organica-de-economia-circular-inclusiva» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-economia-circular-inclusiva→ley-organica-de-economia-circular-inclusiva» :
    fallasGrupo «ley-organica-de-economia-circular-inclusiva» «r:ley-organica-de-economia-circular-inclusiva→ley-organica-de-economia-circular-inclusiva» = «e:ley-organica-de-economia-circular-inclusiva→ley-organica-de-economia-circular-inclusiva» := by
  decide +kernel

noncomputable def «r:ley-organica-de-economia-circular-inclusiva→ley-organica-de-economia-popular-y-solidaria» : List RefU := [
  { sitio := "art-40", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-economia-circular-inclusiva→ley-organica-de-economia-popular-y-solidaria» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-economia-circular-inclusiva→ley-organica-de-economia-popular-y-solidaria» :
    fallasGrupo «ley-organica-de-economia-popular-y-solidaria» «r:ley-organica-de-economia-circular-inclusiva→ley-organica-de-economia-popular-y-solidaria» = «e:ley-organica-de-economia-circular-inclusiva→ley-organica-de-economia-popular-y-solidaria» := by
  decide +kernel

noncomputable def «r:ley-organica-de-economia-circular-inclusiva→ley-organica-del-sistema-nacional-de-contratacion-publica» : List RefU := [
  { sitio := "art-13", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-economia-circular-inclusiva→ley-organica-del-sistema-nacional-de-contratacion-publica» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-economia-circular-inclusiva→ley-organica-del-sistema-nacional-de-contratacion-publica» :
    fallasGrupo «ley-organica-del-sistema-nacional-de-contratacion-publica» «r:ley-organica-de-economia-circular-inclusiva→ley-organica-del-sistema-nacional-de-contratacion-publica» = «e:ley-organica-de-economia-circular-inclusiva→ley-organica-del-sistema-nacional-de-contratacion-publica» := by
  decide +kernel

noncomputable def «r:ley-organica-de-economia-popular-y-solidaria→codigo-civil» : List RefU := [
  { sitio := "art-31", unidad := "", pu := 0 },
  { sitio := "art-46", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-economia-popular-y-solidaria→codigo-civil» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-economia-popular-y-solidaria→codigo-civil» :
    fallasGrupo «codigo-civil» «r:ley-organica-de-economia-popular-y-solidaria→codigo-civil» = «e:ley-organica-de-economia-popular-y-solidaria→codigo-civil» := by
  decide +kernel

noncomputable def «r:ley-organica-de-economia-popular-y-solidaria→codigo-organico-administrativo» : List RefU := [
  { sitio := "art-180", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-economia-popular-y-solidaria→codigo-organico-administrativo» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-economia-popular-y-solidaria→codigo-organico-administrativo» :
    fallasGrupo «codigo-organico-administrativo» «r:ley-organica-de-economia-popular-y-solidaria→codigo-organico-administrativo» = «e:ley-organica-de-economia-popular-y-solidaria→codigo-organico-administrativo» := by
  decide +kernel

noncomputable def «r:ley-organica-de-economia-popular-y-solidaria→codigo-organico-de-la-produccion-comercio-e-inversiones» : List RefU := [
  { sitio := "art-128", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-economia-popular-y-solidaria→codigo-organico-de-la-produccion-comercio-e-inversiones» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-economia-popular-y-solidaria→codigo-organico-de-la-produccion-comercio-e-inversiones» :
    fallasGrupo «codigo-organico-de-la-produccion-comercio-e-inversiones» «r:ley-organica-de-economia-popular-y-solidaria→codigo-organico-de-la-produccion-comercio-e-inversiones» = «e:ley-organica-de-economia-popular-y-solidaria→codigo-organico-de-la-produccion-comercio-e-inversiones» := by
  decide +kernel

noncomputable def «r:ley-organica-de-economia-popular-y-solidaria→codigo-organico-monetario-y-financiero» : List RefU := [
  { sitio := "art-144", unidad := "", pu := 0 },
  { sitio := "art-159", unidad := "", pu := 0 },
  { sitio := "art-54", unidad := "", pu := 0 },
  { sitio := "art-95", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-economia-popular-y-solidaria→codigo-organico-monetario-y-financiero» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-economia-popular-y-solidaria→codigo-organico-monetario-y-financiero» :
    fallasGrupo «codigo-organico-monetario-y-financiero» «r:ley-organica-de-economia-popular-y-solidaria→codigo-organico-monetario-y-financiero» = «e:ley-organica-de-economia-popular-y-solidaria→codigo-organico-monetario-y-financiero» := by
  decide +kernel

noncomputable def «r:ley-organica-de-economia-popular-y-solidaria→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-120-innum-1", unidad := "", pu := 0 },
  { sitio := "art-141", unidad := "", pu := 0 },
  { sitio := "art-154", unidad := "", pu := 0 },
  { sitio := "art-173", unidad := "", pu := 0 },
  { sitio := "art-2", unidad := "", pu := 0 },
  { sitio := "disposicion-general-cuarta", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-economia-popular-y-solidaria→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-economia-popular-y-solidaria→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-organica-de-economia-popular-y-solidaria→constitucion-de-la-republica-del-ecuador» = «e:ley-organica-de-economia-popular-y-solidaria→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-organica-de-economia-popular-y-solidaria→ley-organica-de-economia-popular-y-solidaria» : List RefU := [
  { sitio := "art-170", unidad := "art-85", pu := 92 },
  { sitio := "art-172", unidad := "art-167", pu := 183 }]
noncomputable def «e:ley-organica-de-economia-popular-y-solidaria→ley-organica-de-economia-popular-y-solidaria» : List (String × String × Falla) := [
  ("art-170", "art-85", .derogado)]
theorem «citas:ley-organica-de-economia-popular-y-solidaria→ley-organica-de-economia-popular-y-solidaria» :
    fallasGrupo «ley-organica-de-economia-popular-y-solidaria» «r:ley-organica-de-economia-popular-y-solidaria→ley-organica-de-economia-popular-y-solidaria» = «e:ley-organica-de-economia-popular-y-solidaria→ley-organica-de-economia-popular-y-solidaria» := by
  decide +kernel

noncomputable def «r:ley-organica-de-economia-popular-y-solidaria→ley-organica-de-economia-popular-y-solidaria·imp» : List RefU := [
  { sitio := "disposicion-transitoria-decimo-octava", unidad := "art-49", pu := 55 },
  { sitio := "art-172", unidad := "art-168", pu := 184 },
  { sitio := "art-172", unidad := "art-169", pu := 185 },
  { sitio := "art-172", unidad := "art-170", pu := 186 }]
noncomputable def «e:ley-organica-de-economia-popular-y-solidaria→ley-organica-de-economia-popular-y-solidaria·imp» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-economia-popular-y-solidaria→ley-organica-de-economia-popular-y-solidaria·imp» :
    fallasGrupo «ley-organica-de-economia-popular-y-solidaria» «r:ley-organica-de-economia-popular-y-solidaria→ley-organica-de-economia-popular-y-solidaria·imp» = «e:ley-organica-de-economia-popular-y-solidaria→ley-organica-de-economia-popular-y-solidaria·imp» := by
  decide +kernel

noncomputable def «r:ley-organica-de-economia-popular-y-solidaria→ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera» : List RefU := [
  { sitio := "art-128", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-economia-popular-y-solidaria→ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-economia-popular-y-solidaria→ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera» :
    fallasGrupo «ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera» «r:ley-organica-de-economia-popular-y-solidaria→ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera» = «e:ley-organica-de-economia-popular-y-solidaria→ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera» := by
  decide +kernel

noncomputable def «r:ley-organica-de-economia-popular-y-solidaria→ley-organica-del-servicio-publico» : List RefU := [
  { sitio := "art-148", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-septima", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-economia-popular-y-solidaria→ley-organica-del-servicio-publico» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-economia-popular-y-solidaria→ley-organica-del-servicio-publico» :
    fallasGrupo «ley-organica-del-servicio-publico» «r:ley-organica-de-economia-popular-y-solidaria→ley-organica-del-servicio-publico» = «e:ley-organica-de-economia-popular-y-solidaria→ley-organica-del-servicio-publico» := by
  decide +kernel

noncomputable def «r:ley-organica-de-economia-popular-y-solidaria→ley-organica-del-sistema-nacional-de-contratacion-publica» : List RefU := [
  { sitio := "disposicion-transitoria-undecima", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-economia-popular-y-solidaria→ley-organica-del-sistema-nacional-de-contratacion-publica» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-economia-popular-y-solidaria→ley-organica-del-sistema-nacional-de-contratacion-publica» :
    fallasGrupo «ley-organica-del-sistema-nacional-de-contratacion-publica» «r:ley-organica-de-economia-popular-y-solidaria→ley-organica-del-sistema-nacional-de-contratacion-publica» = «e:ley-organica-de-economia-popular-y-solidaria→ley-organica-del-sistema-nacional-de-contratacion-publica» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-financiera→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-4", unidad := "", pu := 0 },
  { sitio := "art-5", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-educacion-financiera→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-financiera→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-organica-de-educacion-financiera→constitucion-de-la-republica-del-ecuador» = «e:ley-organica-de-educacion-financiera→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-intercultural→codigo-del-trabajo» : List RefU := [
  { sitio := "art-104", unidad := "", pu := 0 },
  { sitio := "art-165", unidad := "", pu := 0 },
  { sitio := "art-203", unidad := "", pu := 0 },
  { sitio := "art-220", unidad := "", pu := 0 },
  { sitio := "disposicion-general-vigesima-tercera", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-educacion-intercultural→codigo-del-trabajo» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-intercultural→codigo-del-trabajo» :
    fallasGrupo «codigo-del-trabajo» «r:ley-organica-de-educacion-intercultural→codigo-del-trabajo» = «e:ley-organica-de-educacion-intercultural→codigo-del-trabajo» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-intercultural→codigo-organico-administrativo» : List RefU := [
  { sitio := "art-127", unidad := "", pu := 0 },
  { sitio := "art-213", unidad := "", pu := 0 },
  { sitio := "art-220", unidad := "", pu := 0 },
  { sitio := "art-226", unidad := "", pu := 0 },
  { sitio := "art-227", unidad := "", pu := 0 },
  { sitio := "art-3", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-educacion-intercultural→codigo-organico-administrativo» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-intercultural→codigo-organico-administrativo» :
    fallasGrupo «codigo-organico-administrativo» «r:ley-organica-de-educacion-intercultural→codigo-organico-administrativo» = «e:ley-organica-de-educacion-intercultural→codigo-organico-administrativo» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-intercultural→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» : List RefU := [
  { sitio := "art-103", unidad := "", pu := 0 },
  { sitio := "art-48", unidad := "", pu := 0 },
  { sitio := "disposicion-general-sexta", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-decima-novena", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-educacion-intercultural→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-intercultural→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» :
    fallasGrupo «codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» «r:ley-organica-de-educacion-intercultural→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» = «e:ley-organica-de-educacion-intercultural→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-intercultural→codigo-organico-de-planificacion-y-finanzas-publicas» : List RefU := [
  { sitio := "art-86", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-septuagesima-primera", unidad := "art-107", pu := 124 }]
noncomputable def «e:ley-organica-de-educacion-intercultural→codigo-organico-de-planificacion-y-finanzas-publicas» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-intercultural→codigo-organico-de-planificacion-y-finanzas-publicas» :
    fallasGrupo «codigo-organico-de-planificacion-y-finanzas-publicas» «r:ley-organica-de-educacion-intercultural→codigo-organico-de-planificacion-y-finanzas-publicas» = «e:ley-organica-de-educacion-intercultural→codigo-organico-de-planificacion-y-finanzas-publicas» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-intercultural→codigo-organico-integral-penal» : List RefU := [
  { sitio := "art-218", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-educacion-intercultural→codigo-organico-integral-penal» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-intercultural→codigo-organico-integral-penal» :
    fallasGrupo «codigo-organico-integral-penal» «r:ley-organica-de-educacion-intercultural→codigo-organico-integral-penal» = «e:ley-organica-de-educacion-intercultural→codigo-organico-integral-penal» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-intercultural→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-10", unidad := "", pu := 0 },
  { sitio := "art-103", unidad := "", pu := 0 },
  { sitio := "art-103", unidad := "", pu := 0 },
  { sitio := "art-108", unidad := "", pu := 0 },
  { sitio := "art-12", unidad := "", pu := 0 },
  { sitio := "art-123", unidad := "", pu := 0 },
  { sitio := "art-14", unidad := "", pu := 0 },
  { sitio := "art-145", unidad := "", pu := 0 },
  { sitio := "art-146", unidad := "", pu := 0 },
  { sitio := "art-15", unidad := "", pu := 0 },
  { sitio := "art-150", unidad := "", pu := 0 },
  { sitio := "art-153", unidad := "", pu := 0 },
  { sitio := "art-16", unidad := "", pu := 0 },
  { sitio := "art-17", unidad := "", pu := 0 },
  { sitio := "art-17", unidad := "", pu := 0 },
  { sitio := "art-176", unidad := "", pu := 0 },
  { sitio := "art-18", unidad := "", pu := 0 },
  { sitio := "art-18", unidad := "", pu := 0 },
  { sitio := "art-18", unidad := "", pu := 0 },
  { sitio := "art-18", unidad := "", pu := 0 },
  { sitio := "art-2", unidad := "", pu := 0 },
  { sitio := "art-20", unidad := "", pu := 0 },
  { sitio := "art-20", unidad := "", pu := 0 },
  { sitio := "art-201", unidad := "", pu := 0 },
  { sitio := "art-219", unidad := "", pu := 0 },
  { sitio := "art-223", unidad := "", pu := 0 },
  { sitio := "art-227", unidad := "", pu := 0 },
  { sitio := "art-24", unidad := "", pu := 0 },
  { sitio := "art-26", unidad := "", pu := 0 },
  { sitio := "art-26", unidad := "", pu := 0 },
  { sitio := "art-29", unidad := "", pu := 0 },
  { sitio := "art-29", unidad := "", pu := 0 },
  { sitio := "art-29", unidad := "", pu := 0 },
  { sitio := "art-29", unidad := "", pu := 0 },
  { sitio := "art-29", unidad := "", pu := 0 },
  { sitio := "art-29", unidad := "", pu := 0 },
  { sitio := "art-3", unidad := "", pu := 0 },
  { sitio := "art-30", unidad := "", pu := 0 },
  { sitio := "art-38", unidad := "", pu := 0 },
  { sitio := "art-39", unidad := "", pu := 0 },
  { sitio := "art-4", unidad := "", pu := 0 },
  { sitio := "art-48", unidad := "", pu := 0 },
  { sitio := "art-6", unidad := "", pu := 0 },
  { sitio := "art-7", unidad := "", pu := 0 },
  { sitio := "art-82", unidad := "", pu := 0 },
  { sitio := "disposicion-general-decima-septima", unidad := "", pu := 0 },
  { sitio := "disposicion-general-quinta", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-cuadragesima-tercera", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-decima-segunda", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-novena", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-sexta", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-trigesima-tercera", unidad := "art-225", pu := 224 },
  { sitio := "disposicion-general-segunda", unidad := "art-278", pu := 277 },
  { sitio := "disposicion-general-primera", unidad := "art-326", pu := 325 },
  { sitio := "art-144", unidad := "disposicion-transitoria-vigesima", pu := 462 }]
noncomputable def «e:ley-organica-de-educacion-intercultural→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-intercultural→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-organica-de-educacion-intercultural→constitucion-de-la-republica-del-ecuador» = «e:ley-organica-de-educacion-intercultural→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-intercultural→ley-de-seguridad-social» : List RefU := [
  { sitio := "art-17", unidad := "", pu := 0 },
  { sitio := "art-17", unidad := "", pu := 0 },
  { sitio := "art-17", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-cuadragesima-tercera", unidad := "art-2", pu := 2 },
  { sitio := "disposicion-transitoria-cuadragesima-tercera", unidad := "art-89", pu := 95 },
  { sitio := "disposicion-transitoria-cuadragesima-tercera", unidad := "art-90", pu := 96 },
  { sitio := "disposicion-transitoria-cuadragesima-tercera", unidad := "art-91", pu := 97 }]
noncomputable def «e:ley-organica-de-educacion-intercultural→ley-de-seguridad-social» : List (String × String × Falla) := [
  ("disposicion-transitoria-cuadragesima-tercera", "art-2", .inconstitucional)]
theorem «citas:ley-organica-de-educacion-intercultural→ley-de-seguridad-social» :
    fallasGrupo «ley-de-seguridad-social» «r:ley-organica-de-educacion-intercultural→ley-de-seguridad-social» = «e:ley-organica-de-educacion-intercultural→ley-de-seguridad-social» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-intercultural→ley-organica-de-cultura» : List RefU := [
  { sitio := "art-29", unidad := "", pu := 0 },
  { sitio := "art-48", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-educacion-intercultural→ley-organica-de-cultura» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-intercultural→ley-organica-de-cultura» :
    fallasGrupo «ley-organica-de-cultura» «r:ley-organica-de-educacion-intercultural→ley-organica-de-cultura» = «e:ley-organica-de-educacion-intercultural→ley-organica-de-cultura» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-intercultural→ley-organica-de-desarrollo-fronterizo» : List RefU := [
  { sitio := "disposicion-general-trigesima-primera", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-educacion-intercultural→ley-organica-de-desarrollo-fronterizo» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-intercultural→ley-organica-de-desarrollo-fronterizo» :
    fallasGrupo «ley-organica-de-desarrollo-fronterizo» «r:ley-organica-de-educacion-intercultural→ley-organica-de-desarrollo-fronterizo» = «e:ley-organica-de-educacion-intercultural→ley-organica-de-desarrollo-fronterizo» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-intercultural→ley-organica-de-educacion-intercultural» : List RefU := [
  { sitio := "disposicion-general-decima-septima", unidad := "art-27", pu := 27 },
  { sitio := "disposicion-transitoria-novena", unidad := "art-82", pu := 82 },
  { sitio := "disposicion-transitoria-septuagesima", unidad := "art-186", pu := 187 },
  { sitio := "art-213", unidad := "art-208", pu := 209 },
  { sitio := "art-213", unidad := "art-209", pu := 210 },
  { sitio := "art-212", unidad := "art-211", pu := 212 },
  { sitio := "art-212", unidad := "art-211", pu := 212 },
  { sitio := "art-212", unidad := "art-211", pu := 212 },
  { sitio := "disposicion-transitoria-vigesima-tercera", unidad := "disposicion-transitoria-cuarta", pu := 270 },
  { sitio := "disposicion-transitoria-cuarta", unidad := "disposicion-transitoria-vigesima-tercera", pu := 289 }]
noncomputable def «e:ley-organica-de-educacion-intercultural→ley-organica-de-educacion-intercultural» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-intercultural→ley-organica-de-educacion-intercultural» :
    fallasGrupo «ley-organica-de-educacion-intercultural» «r:ley-organica-de-educacion-intercultural→ley-organica-de-educacion-intercultural» = «e:ley-organica-de-educacion-intercultural→ley-organica-de-educacion-intercultural» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-intercultural→ley-organica-de-educacion-intercultural·imp» : List RefU := [
  { sitio := "art-4", unidad := "art-2", pu := 1 },
  { sitio := "disposicion-transitoria-sexagesima-octava", unidad := "art-27", pu := 27 },
  { sitio := "disposicion-transitoria-sexagesima-octava", unidad := "art-71", pu := 71 },
  { sitio := "art-173", unidad := "art-171", pu := 172 }]
noncomputable def «e:ley-organica-de-educacion-intercultural→ley-organica-de-educacion-intercultural·imp» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-intercultural→ley-organica-de-educacion-intercultural·imp» :
    fallasGrupo «ley-organica-de-educacion-intercultural» «r:ley-organica-de-educacion-intercultural→ley-organica-de-educacion-intercultural·imp» = «e:ley-organica-de-educacion-intercultural→ley-organica-de-educacion-intercultural·imp» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-intercultural→ley-organica-de-educacion-superior» : List RefU := [
  { sitio := "art-144", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-educacion-intercultural→ley-organica-de-educacion-superior» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-intercultural→ley-organica-de-educacion-superior» :
    fallasGrupo «ley-organica-de-educacion-superior» «r:ley-organica-de-educacion-intercultural→ley-organica-de-educacion-superior» = «e:ley-organica-de-educacion-intercultural→ley-organica-de-educacion-superior» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-intercultural→ley-organica-de-la-funcion-legislativa» : List RefU := [
  { sitio := "disposicion-final-unica", unidad := "art-31", pu := 32 }]
noncomputable def «e:ley-organica-de-educacion-intercultural→ley-organica-de-la-funcion-legislativa» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-intercultural→ley-organica-de-la-funcion-legislativa» :
    fallasGrupo «ley-organica-de-la-funcion-legislativa» «r:ley-organica-de-educacion-intercultural→ley-organica-de-la-funcion-legislativa» = «e:ley-organica-de-educacion-intercultural→ley-organica-de-la-funcion-legislativa» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-intercultural→ley-organica-del-servicio-publico» : List RefU := [
  { sitio := "art-104", unidad := "", pu := 0 },
  { sitio := "art-166", unidad := "", pu := 0 },
  { sitio := "art-167", unidad := "", pu := 0 },
  { sitio := "art-173", unidad := "", pu := 0 },
  { sitio := "disposicion-general-decima", unidad := "", pu := 0 },
  { sitio := "disposicion-general-novena", unidad := "", pu := 0 },
  { sitio := "disposicion-general-vigesima-tercera", unidad := "", pu := 0 },
  { sitio := "art-165", unidad := "art-5", pu := 7 },
  { sitio := "disposicion-general-novena", unidad := "art-81", pu := 116 },
  { sitio := "disposicion-transitoria-quinta", unidad := "art-113", pu := 148 },
  { sitio := "disposicion-general-novena", unidad := "art-129", pu := 164 }]
noncomputable def «e:ley-organica-de-educacion-intercultural→ley-organica-del-servicio-publico» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-intercultural→ley-organica-del-servicio-publico» :
    fallasGrupo «ley-organica-del-servicio-publico» «r:ley-organica-de-educacion-intercultural→ley-organica-del-servicio-publico» = «e:ley-organica-de-educacion-intercultural→ley-organica-del-servicio-publico» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-intercultural→ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica» : List RefU := [
  { sitio := "disposicion-general-trigesima-primera", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-educacion-intercultural→ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-intercultural→ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica» :
    fallasGrupo «ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica» «r:ley-organica-de-educacion-intercultural→ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica» = «e:ley-organica-de-educacion-intercultural→ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-superior→codigo-del-trabajo» : List RefU := [
  { sitio := "art-207", unidad := "", pu := 0 },
  { sitio := "art-6", unidad := "", pu := 0 },
  { sitio := "art-70", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-educacion-superior→codigo-del-trabajo» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-superior→codigo-del-trabajo» :
    fallasGrupo «codigo-del-trabajo» «r:ley-organica-de-educacion-superior→codigo-del-trabajo» = «e:ley-organica-de-educacion-superior→codigo-del-trabajo» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-superior→codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion» : List RefU := [
  { sitio := "art-148", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-educacion-superior→codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-superior→codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion» :
    fallasGrupo «codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion» «r:ley-organica-de-educacion-superior→codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion» = «e:ley-organica-de-educacion-superior→codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-superior→codigo-organico-de-la-funcion-judicial» : List RefU := [
  { sitio := "art-87", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-educacion-superior→codigo-organico-de-la-funcion-judicial» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-superior→codigo-organico-de-la-funcion-judicial» :
    fallasGrupo «codigo-organico-de-la-funcion-judicial» «r:ley-organica-de-educacion-superior→codigo-organico-de-la-funcion-judicial» = «e:ley-organica-de-educacion-superior→codigo-organico-de-la-funcion-judicial» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-superior→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-1", unidad := "", pu := 0 },
  { sitio := "art-110", unidad := "", pu := 0 },
  { sitio := "art-124-1", unidad := "", pu := 0 },
  { sitio := "art-13", unidad := "", pu := 0 },
  { sitio := "art-146", unidad := "", pu := 0 },
  { sitio := "art-147", unidad := "", pu := 0 },
  { sitio := "art-15", unidad := "", pu := 0 },
  { sitio := "art-161", unidad := "", pu := 0 },
  { sitio := "art-165", unidad := "", pu := 0 },
  { sitio := "art-169", unidad := "", pu := 0 },
  { sitio := "art-169", unidad := "", pu := 0 },
  { sitio := "art-169", unidad := "", pu := 0 },
  { sitio := "art-169", unidad := "", pu := 0 },
  { sitio := "art-17", unidad := "", pu := 0 },
  { sitio := "art-175", unidad := "", pu := 0 },
  { sitio := "art-175", unidad := "", pu := 0 },
  { sitio := "art-177", unidad := "", pu := 0 },
  { sitio := "art-177", unidad := "", pu := 0 },
  { sitio := "art-18", unidad := "", pu := 0 },
  { sitio := "art-19", unidad := "", pu := 0 },
  { sitio := "art-197", unidad := "", pu := 0 },
  { sitio := "art-199", unidad := "", pu := 0 },
  { sitio := "art-20", unidad := "", pu := 0 },
  { sitio := "art-20", unidad := "", pu := 0 },
  { sitio := "art-203", unidad := "", pu := 0 },
  { sitio := "art-211", unidad := "", pu := 0 },
  { sitio := "art-23", unidad := "", pu := 0 },
  { sitio := "art-3", unidad := "", pu := 0 },
  { sitio := "art-30", unidad := "", pu := 0 },
  { sitio := "art-34", unidad := "", pu := 0 },
  { sitio := "art-4", unidad := "", pu := 0 },
  { sitio := "art-47-2", unidad := "", pu := 0 },
  { sitio := "art-47-2", unidad := "", pu := 0 },
  { sitio := "art-5", unidad := "", pu := 0 },
  { sitio := "art-50", unidad := "", pu := 0 },
  { sitio := "art-56", unidad := "", pu := 0 },
  { sitio := "art-6", unidad := "", pu := 0 },
  { sitio := "art-6-1", unidad := "", pu := 0 },
  { sitio := "art-6-1", unidad := "", pu := 0 },
  { sitio := "art-8", unidad := "", pu := 0 },
  { sitio := "art-91", unidad := "", pu := 0 },
  { sitio := "art-92", unidad := "", pu := 0 },
  { sitio := "art-94", unidad := "", pu := 0 },
  { sitio := "disposicion-general-segunda", unidad := "", pu := 0 },
  { sitio := "disposicion-general-septima-2", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-primera", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-regimen-cuarta", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-vigesima-novena", unidad := "", pu := 0 },
  { sitio := "disposicion-general-quinta-2", unidad := "art-57", pu := 56 },
  { sitio := "disposicion-general-decima", unidad := "art-344", pu := 343 },
  { sitio := "disposicion-general-octava", unidad := "disposicion-transitoria-vigesima", pu := 462 },
  { sitio := "disposicion-transitoria-decima-quinta", unidad := "disposicion-transitoria-vigesima", pu := 462 },
  { sitio := "disposicion-transitoria-primera", unidad := "disposicion-transitoria-vigesima", pu := 462 }]
noncomputable def «e:ley-organica-de-educacion-superior→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-superior→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-organica-de-educacion-superior→constitucion-de-la-republica-del-ecuador» = «e:ley-organica-de-educacion-superior→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-superior→ley-organica-de-educacion-superior» : List RefU := [
  { sitio := "art-24", unidad := "art-20", pu := 20 },
  { sitio := "disposicion-general-decima-segunda-2", unidad := "art-24", pu := 25 },
  { sitio := "disposicion-general-decima-segunda-2", unidad := "art-24", pu := 25 },
  { sitio := "disposicion-general-septima", unidad := "art-24", pu := 25 },
  { sitio := "disposicion-transitoria-vigesima-octava-2", unidad := "art-24", pu := 25 },
  { sitio := "art-28", unidad := "art-26", pu := 27 },
  { sitio := "disposicion-general-decima-segunda-2", unidad := "art-30", pu := 31 },
  { sitio := "disposicion-general-decima-segunda-2", unidad := "art-30", pu := 31 },
  { sitio := "disposicion-transitoria-vigesima-novena", unidad := "art-30", pu := 31 },
  { sitio := "disposicion-transitoria-vigesima-octava-2", unidad := "art-30", pu := 31 },
  { sitio := "disposicion-transitoria-decima-cuarta-2", unidad := "art-70", pu := 75 },
  { sitio := "disposicion-transitoria-decima-cuarta-2", unidad := "art-70", pu := 75 },
  { sitio := "art-95", unidad := "art-93", pu := 98 },
  { sitio := "disposicion-transitoria-vigesima-septima", unidad := "art-104", pu := 110 },
  { sitio := "art-177", unidad := "art-121", pu := 140 },
  { sitio := "disposicion-transitoria-decima-primera", unidad := "art-121", pu := 140 },
  { sitio := "art-89", unidad := "art-161", pu := 182 },
  { sitio := "art-176", unidad := "art-171", pu := 192 },
  { sitio := "art-197", unidad := "art-204", pu := 225 },
  { sitio := "disposicion-transitoria-octava", unidad := "disposicion-transitoria-primera", pu := 271 },
  { sitio := "disposicion-transitoria-decima-sexta", unidad := "disposicion-transitoria-decima-quinta", pu := 285 },
  { sitio := "disposicion-general-quinta-2", unidad := "disposicion-reformatoria-6", pu := 326 }]
noncomputable def «e:ley-organica-de-educacion-superior→ley-organica-de-educacion-superior» : List (String × String × Falla) := [
  ("disposicion-general-quinta-2", "disposicion-reformatoria-6", .inexistente)]
theorem «citas:ley-organica-de-educacion-superior→ley-organica-de-educacion-superior» :
    fallasGrupo «ley-organica-de-educacion-superior» «r:ley-organica-de-educacion-superior→ley-organica-de-educacion-superior» = «e:ley-organica-de-educacion-superior→ley-organica-de-educacion-superior» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-superior→ley-organica-de-educacion-superior·imp» : List RefU := [
  { sitio := "disposicion-transitoria-vigesima-octava", unidad := "art-39", pu := 40 },
  { sitio := "disposicion-transitoria-vigesima-sexta", unidad := "art-42", pu := 43 },
  { sitio := "disposicion-transitoria-vigesima-octava", unidad := "art-161", pu := 182 }]
noncomputable def «e:ley-organica-de-educacion-superior→ley-organica-de-educacion-superior·imp» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-superior→ley-organica-de-educacion-superior·imp» :
    fallasGrupo «ley-organica-de-educacion-superior» «r:ley-organica-de-educacion-superior→ley-organica-de-educacion-superior·imp» = «e:ley-organica-de-educacion-superior→ley-organica-de-educacion-superior·imp» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-superior→ley-organica-de-gestion-de-la-identidad-y-datos-civiles» : List RefU := [
  { sitio := "disposicion-general-decima-octava", unidad := "art-94", pu := 104 }]
noncomputable def «e:ley-organica-de-educacion-superior→ley-organica-de-gestion-de-la-identidad-y-datos-civiles» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-superior→ley-organica-de-gestion-de-la-identidad-y-datos-civiles» :
    fallasGrupo «ley-organica-de-gestion-de-la-identidad-y-datos-civiles» «r:ley-organica-de-educacion-superior→ley-organica-de-gestion-de-la-identidad-y-datos-civiles» = «e:ley-organica-de-educacion-superior→ley-organica-de-gestion-de-la-identidad-y-datos-civiles» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-superior→ley-organica-de-la-contraloria-general-del-estado» : List RefU := [
  { sitio := "art-52", unidad := "art-46", pu := 50 },
  { sitio := "art-52", unidad := "art-48", pu := 52 }]
noncomputable def «e:ley-organica-de-educacion-superior→ley-organica-de-la-contraloria-general-del-estado» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-superior→ley-organica-de-la-contraloria-general-del-estado» :
    fallasGrupo «ley-organica-de-la-contraloria-general-del-estado» «r:ley-organica-de-educacion-superior→ley-organica-de-la-contraloria-general-del-estado» = «e:ley-organica-de-educacion-superior→ley-organica-de-la-contraloria-general-del-estado» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-superior→ley-organica-del-servicio-publico» : List RefU := [
  { sitio := "art-207", unidad := "", pu := 0 },
  { sitio := "art-6", unidad := "", pu := 0 },
  { sitio := "art-70", unidad := "", pu := 0 },
  { sitio := "art-52", unidad := "art-47", pu := 53 },
  { sitio := "art-70", unidad := "disposicion-general-primera", pu := 172 }]
noncomputable def «e:ley-organica-de-educacion-superior→ley-organica-del-servicio-publico» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-superior→ley-organica-del-servicio-publico» :
    fallasGrupo «ley-organica-del-servicio-publico» «r:ley-organica-de-educacion-superior→ley-organica-del-servicio-publico» = «e:ley-organica-de-educacion-superior→ley-organica-del-servicio-publico» := by
  decide +kernel

noncomputable def «r:ley-organica-de-educacion-superior→ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po» : List RefU := [
  { sitio := "art-20", unidad := "", pu := 0 },
  { sitio := "disposicion-general-novena", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-educacion-superior→ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-educacion-superior→ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po» :
    fallasGrupo «ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po» «r:ley-organica-de-educacion-superior→ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po» = «e:ley-organica-de-educacion-superior→ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po» := by
  decide +kernel

noncomputable def «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-del-trabajo» : List RefU := [
  { sitio := "titulo-iv-zonas-francas--art-50-9", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-del-trabajo» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-del-trabajo» :
    fallasGrupo «codigo-del-trabajo» «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-del-trabajo» = «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-del-trabajo» := by
  decide +kernel

noncomputable def «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-administrativo» : List RefU := [
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-23", unidad := "", pu := 0 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-28", unidad := "", pu := 0 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-43", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-administrativo» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-administrativo» :
    fallasGrupo «codigo-organico-administrativo» «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-administrativo» = «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-administrativo» := by
  decide +kernel

noncomputable def «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-de-la-produccion-comercio-e-inversiones» : List RefU := [
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-46", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-de-la-produccion-comercio-e-inversiones» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-de-la-produccion-comercio-e-inversiones» :
    fallasGrupo «codigo-organico-de-la-produccion-comercio-e-inversiones» «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-de-la-produccion-comercio-e-inversiones» = «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-de-la-produccion-comercio-e-inversiones» := by
  decide +kernel

noncomputable def «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» : List RefU := [
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-10", unidad := "", pu := 0 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-28", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» :
    fallasGrupo «codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» = «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» := by
  decide +kernel

noncomputable def «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-de-planificacion-y-finanzas-publicas» : List RefU := [
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-21", unidad := "", pu := 0 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-29", unidad := "", pu := 0 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-32", unidad := "", pu := 0 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-49", unidad := "", pu := 0 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-19", unidad := "art-123", pu := 142 }]
noncomputable def «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-de-planificacion-y-finanzas-publicas» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-de-planificacion-y-finanzas-publicas» :
    fallasGrupo «codigo-organico-de-planificacion-y-finanzas-publicas» «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-de-planificacion-y-finanzas-publicas» = «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-de-planificacion-y-finanzas-publicas» := by
  decide +kernel

noncomputable def «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-monetario-y-financiero» : List RefU := [
  { sitio := "titulo-iv-zonas-francas--art-50-8", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-decima-tercera", unidad := "disposicion-transitoria-quincuagesima-segunda", pu := 699 }]
noncomputable def «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-monetario-y-financiero» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-monetario-y-financiero» :
    fallasGrupo «codigo-organico-monetario-y-financiero» «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-monetario-y-financiero» = «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-monetario-y-financiero» := by
  decide +kernel

noncomputable def «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-tributario» : List RefU := [
  { sitio := "disposicion-general-segunda", unidad := "", pu := 0 },
  { sitio := "disposicion-general-segunda", unidad := "art-55", pu := 64 }]
noncomputable def «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-tributario» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-tributario» :
    fallasGrupo «codigo-tributario» «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-tributario» = «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-tributario» := by
  decide +kernel

noncomputable def «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-1", unidad := "", pu := 0 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-21", unidad := "", pu := 0 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-24", unidad := "", pu := 0 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-29", unidad := "", pu := 0 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-29", unidad := "", pu := 0 },
  { sitio := "titulo-iv-zonas-francas--art-35", unidad := "", pu := 0 },
  { sitio := "titulo-iv-zonas-francas--art-50-28", unidad := "", pu := 0 },
  { sitio := "titulo-iv-zonas-francas--art-50-9", unidad := "", pu := 0 },
  { sitio := "titulo-iv-zonas-francas--art-50-9", unidad := "", pu := 0 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-9", unidad := "art-147", pu := 146 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-1", unidad := "art-225", pu := 224 }]
noncomputable def «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→constitucion-de-la-republica-del-ecuador» = «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-de-companias» : List RefU := [
  { sitio := "titulo-iv-zonas-francas--art-48", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-de-companias» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-de-companias» :
    fallasGrupo «ley-de-companias» «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-de-companias» = «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-de-companias» := by
  decide +kernel

noncomputable def «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-de-regimen-tributario-interno» : List RefU := [
  { sitio := "titulo-iv-zonas-francas--art-50-5", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-de-regimen-tributario-interno» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-de-regimen-tributario-interno» :
    fallasGrupo «ley-de-regimen-tributario-interno» «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-de-regimen-tributario-interno» = «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-de-regimen-tributario-interno» := by
  decide +kernel

noncomputable def «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-eficiencia-economica-y-generacion-de-empleo» : List RefU := [
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-5", unidad := "libro-ii-creacion-del-regimen-para-la-at--art-7", pu := 106 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-13", unidad := "libro-ii-creacion-del-regimen-para-la-at--art-32", pu := 131 }]
noncomputable def «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-eficiencia-economica-y-generacion-de-empleo» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-eficiencia-economica-y-generacion-de-empleo» :
    fallasGrupo «ley-organica-de-eficiencia-economica-y-generacion-de-empleo» «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-eficiencia-economica-y-generacion-de-empleo» = «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-eficiencia-economica-y-generacion-de-empleo» := by
  decide +kernel

noncomputable def «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-eficiencia-economica-y-generacion-de-empleo·imp» : List RefU := [
  { sitio := "disposicion-transitoria-tercera", unidad := "disposicion-general-segunda", pu := 156 },
  { sitio := "disposicion-transitoria-segunda", unidad := "disposicion-transitoria-primera", pu := 165 },
  { sitio := "disposicion-transitoria-tercera", unidad := "disposicion-transitoria-primera", pu := 165 }]
noncomputable def «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-eficiencia-economica-y-generacion-de-empleo·imp» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-eficiencia-economica-y-generacion-de-empleo·imp» :
    fallasGrupo «ley-organica-de-eficiencia-economica-y-generacion-de-empleo» «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-eficiencia-economica-y-generacion-de-empleo·imp» = «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-eficiencia-economica-y-generacion-de-empleo·imp» := by
  decide +kernel

noncomputable def «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-empresas-publicas» : List RefU := [
  { sitio := "disposicion-transitoria-segunda", unidad := "", pu := 0 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-1", unidad := "", pu := 0 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-1", unidad := "", pu := 0 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-2", unidad := "art-35", pu := 34 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-2", unidad := "art-36", pu := 35 }]
noncomputable def «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-empresas-publicas» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-empresas-publicas» :
    fallasGrupo «ley-organica-de-empresas-publicas» «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-empresas-publicas» = «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-empresas-publicas» := by
  decide +kernel

noncomputable def «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-transparencia-y-acceso-a-la-informacion-publica» : List RefU := [
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-26", unidad := "", pu := 0 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-4", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-transparencia-y-acceso-a-la-informacion-publica» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-transparencia-y-acceso-a-la-informacion-publica» :
    fallasGrupo «ley-organica-de-transparencia-y-acceso-a-la-informacion-publica» «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-transparencia-y-acceso-a-la-informacion-publica» = «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-transparencia-y-acceso-a-la-informacion-publica» := by
  decide +kernel

noncomputable def «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-vivienda-de-interes-social» : List RefU := [
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-55", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-vivienda-de-interes-social» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-vivienda-de-interes-social» :
    fallasGrupo «ley-organica-de-vivienda-de-interes-social» «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-vivienda-de-interes-social» = «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-vivienda-de-interes-social» := by
  decide +kernel

noncomputable def «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-del-sistema-nacional-de-contratacion-publica» : List RefU := [
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-2", unidad := "", pu := 0 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-23", unidad := "", pu := 0 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-38", unidad := "", pu := 0 },
  { sitio := "libro-ii-creacion-del-regimen-para-la-at--art-43", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-del-sistema-nacional-de-contratacion-publica» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-del-sistema-nacional-de-contratacion-publica» :
    fallasGrupo «ley-organica-del-sistema-nacional-de-contratacion-publica» «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-del-sistema-nacional-de-contratacion-publica» = «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-del-sistema-nacional-de-contratacion-publica» := by
  decide +kernel

noncomputable def «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal» : List RefU := [
  { sitio := "disposicion-transitoria-sexta", unidad := "art-154", pu := 153 }]
noncomputable def «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal» :
    fallasGrupo «ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal» «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal» = «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal» := by
  decide +kernel

noncomputable def «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-para-el-fomento-productivo-atraccion-de-inversiones» : List RefU := [
  { sitio := "disposicion-general-tercera", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-para-el-fomento-productivo-atraccion-de-inversiones» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-para-el-fomento-productivo-atraccion-de-inversiones» :
    fallasGrupo «ley-organica-para-el-fomento-productivo-atraccion-de-inversiones» «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-para-el-fomento-productivo-atraccion-de-inversiones» = «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-para-el-fomento-productivo-atraccion-de-inversiones» := by
  decide +kernel

noncomputable def «r:ley-organica-de-eficiencia-energetica→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-3", unidad := "", pu := 0 },
  { sitio := "art-7", unidad := "art-100", pu := 99 }]
noncomputable def «e:ley-organica-de-eficiencia-energetica→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-eficiencia-energetica→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-organica-de-eficiencia-energetica→constitucion-de-la-republica-del-ecuador» = «e:ley-organica-de-eficiencia-energetica→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-organica-de-eficiencia-energetica→ley-organica-de-eficiencia-energetica·imp» : List RefU := [
  { sitio := "disposicion-transitoria-primera", unidad := "art-13", pu := 12 },
  { sitio := "disposicion-transitoria-primera", unidad := "art-14", pu := 13 },
  { sitio := "disposicion-transitoria-primera", unidad := "art-15", pu := 15 },
  { sitio := "disposicion-transitoria-primera", unidad := "art-16", pu := 16 }]
noncomputable def «e:ley-organica-de-eficiencia-energetica→ley-organica-de-eficiencia-energetica·imp» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-eficiencia-energetica→ley-organica-de-eficiencia-energetica·imp» :
    fallasGrupo «ley-organica-de-eficiencia-energetica» «r:ley-organica-de-eficiencia-energetica→ley-organica-de-eficiencia-energetica·imp» = «e:ley-organica-de-eficiencia-energetica→ley-organica-de-eficiencia-energetica·imp» := by
  decide +kernel

noncomputable def «r:ley-organica-de-eficiencia-energetica→ley-organica-del-servicio-publico-de-energia-electrica» : List RefU := [
  { sitio := "art-10", unidad := "art-13", pu := 12 },
  { sitio := "art-10", unidad := "art-13", pu := 12 }]
noncomputable def «e:ley-organica-de-eficiencia-energetica→ley-organica-del-servicio-publico-de-energia-electrica» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-eficiencia-energetica→ley-organica-del-servicio-publico-de-energia-electrica» :
    fallasGrupo «ley-organica-del-servicio-publico-de-energia-electrica» «r:ley-organica-de-eficiencia-energetica→ley-organica-del-servicio-publico-de-energia-electrica» = «e:ley-organica-de-eficiencia-energetica→ley-organica-del-servicio-publico-de-energia-electrica» := by
  decide +kernel

noncomputable def «r:ley-organica-de-emprendimiento-e-innovacion→codigo-del-trabajo» : List RefU := [
  { sitio := "art-45", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-emprendimiento-e-innovacion→codigo-del-trabajo» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-emprendimiento-e-innovacion→codigo-del-trabajo» :
    fallasGrupo «codigo-del-trabajo» «r:ley-organica-de-emprendimiento-e-innovacion→codigo-del-trabajo» = «e:ley-organica-de-emprendimiento-e-innovacion→codigo-del-trabajo» := by
  decide +kernel

noncomputable def «r:ley-organica-de-emprendimiento-e-innovacion→codigo-organico-administrativo» : List RefU := [
  { sitio := "art-57", unidad := "", pu := 0 }]
noncomputable def «e:ley-organica-de-emprendimiento-e-innovacion→codigo-organico-administrativo» : List (String × String × Falla) := []
theorem «citas:ley-organica-de-emprendimiento-e-innovacion→codigo-organico-administrativo» :
    fallasGrupo «codigo-organico-administrativo» «r:ley-organica-de-emprendimiento-e-innovacion→codigo-organico-administrativo» = «e:ley-organica-de-emprendimiento-e-innovacion→codigo-organico-administrativo» := by
  decide +kernel

noncomputable def resumenS005 : ResumenCitas :=
  sumarResumenCitas [
    resumenGrupo true «r:ley-de-seguridad-social-de-las-fuerzas-armadas→ley-de-seguridad-social-de-las-fuerzas-armadas·imp».length «e:ley-de-seguridad-social-de-las-fuerzas-armadas→ley-de-seguridad-social-de-las-fuerzas-armadas·imp»,
    resumenGrupo false «r:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→codigo-tributario».length «e:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→codigo-tributario»,
    resumenGrupo false «r:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→ley-de-seguridad-social-de-las-fuerzas-armadas».length «e:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→ley-de-seguridad-social-de-las-fuerzas-armadas»,
    resumenGrupo true «r:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion».length «e:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion»,
    resumenGrupo true «r:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion·imp».length «e:ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion→ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion·imp»,
    resumenGrupo true «r:ley-de-situacion-militar-y-ascenso→ley-de-situacion-militar-y-ascenso·imp».length «e:ley-de-situacion-militar-y-ascenso→ley-de-situacion-militar-y-ascenso·imp»,
    resumenGrupo true «r:ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional→ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional·imp».length «e:ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional→ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional·imp»,
    resumenGrupo false «r:ley-de-turismo→codigo-tributario».length «e:ley-de-turismo→codigo-tributario»,
    resumenGrupo false «r:ley-de-turismo→constitucion-de-la-republica-del-ecuador».length «e:ley-de-turismo→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo false «r:ley-de-turismo→ley-de-arbitraje-y-mediacion».length «e:ley-de-turismo→ley-de-arbitraje-y-mediacion»,
    resumenGrupo false «r:ley-de-turismo→ley-de-regimen-tributario-interno».length «e:ley-de-turismo→ley-de-regimen-tributario-interno»,
    resumenGrupo true «r:ley-de-turismo→ley-de-turismo».length «e:ley-de-turismo→ley-de-turismo»,
    resumenGrupo false «r:ley-de-turismo→ley-organica-de-defensa-del-consumidor».length «e:ley-de-turismo→ley-organica-de-defensa-del-consumidor»,
    resumenGrupo true «r:ley-de-ventas-por-sorteo→ley-de-ventas-por-sorteo·imp».length «e:ley-de-ventas-por-sorteo→ley-de-ventas-por-sorteo·imp»,
    resumenGrupo false «r:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→codigo-organico-monetario-y-financiero».length «e:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→codigo-organico-monetario-y-financiero»,
    resumenGrupo false «r:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-de-seguridad-social».length «e:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-de-seguridad-social»,
    resumenGrupo true «r:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social».length «e:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social»,
    resumenGrupo true «r:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social·imp».length «e:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social·imp»,
    resumenGrupo false «r:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-organica-de-participacion-ciudadana».length «e:ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social→ley-organica-de-participacion-ciudadana»,
    resumenGrupo false «r:ley-del-futbolista-profesional→codigo-del-trabajo».length «e:ley-del-futbolista-profesional→codigo-del-trabajo»,
    resumenGrupo true «r:ley-del-futbolista-profesional→ley-del-futbolista-profesional».length «e:ley-del-futbolista-profesional→ley-del-futbolista-profesional»,
    resumenGrupo true «r:ley-del-instituto-oceanografico-de-la-armada→ley-del-instituto-oceanografico-de-la-armada».length «e:ley-del-instituto-oceanografico-de-la-armada→ley-del-instituto-oceanografico-de-la-armada»,
    resumenGrupo false «r:ley-del-registro-unico-de-contribuyentes→codigo-tributario».length «e:ley-del-registro-unico-de-contribuyentes→codigo-tributario»,
    resumenGrupo true «r:ley-del-registro-unico-de-contribuyentes→ley-del-registro-unico-de-contribuyentes».length «e:ley-del-registro-unico-de-contribuyentes→ley-del-registro-unico-de-contribuyentes»,
    resumenGrupo false «r:ley-del-registro-unico-de-contribuyentes→ley-notarial».length «e:ley-del-registro-unico-de-contribuyentes→ley-notarial»,
    resumenGrupo false «r:ley-del-registro-unico-de-contribuyentes→ley-para-la-reforma-de-las-finanzas-publicas».length «e:ley-del-registro-unico-de-contribuyentes→ley-para-la-reforma-de-las-finanzas-publicas»,
    resumenGrupo false «r:ley-del-servicio-de-cesantia-de-la-policia-nacional→codigo-civil».length «e:ley-del-servicio-de-cesantia-de-la-policia-nacional→codigo-civil»,
    resumenGrupo false «r:ley-del-sistema-ecuatoriano-de-la-calidad→codigo-organico-administrativo».length «e:ley-del-sistema-ecuatoriano-de-la-calidad→codigo-organico-administrativo»,
    resumenGrupo true «r:ley-del-sistema-ecuatoriano-de-la-calidad→ley-del-sistema-ecuatoriano-de-la-calidad·imp».length «e:ley-del-sistema-ecuatoriano-de-la-calidad→ley-del-sistema-ecuatoriano-de-la-calidad·imp»,
    resumenGrupo true «r:ley-del-sistema-nacional-de-archivos→ley-del-sistema-nacional-de-archivos».length «e:ley-del-sistema-nacional-de-archivos→ley-del-sistema-nacional-de-archivos»,
    resumenGrupo true «r:ley-del-sistema-nacional-de-archivos→ley-del-sistema-nacional-de-archivos·imp».length «e:ley-del-sistema-nacional-de-archivos→ley-del-sistema-nacional-de-archivos·imp»,
    resumenGrupo false «r:ley-del-sistema-nacional-de-registro-de-datos-publicos→codigo-del-trabajo».length «e:ley-del-sistema-nacional-de-registro-de-datos-publicos→codigo-del-trabajo»,
    resumenGrupo false «r:ley-del-sistema-nacional-de-registro-de-datos-publicos→constitucion-de-la-republica-del-ecuador».length «e:ley-del-sistema-nacional-de-registro-de-datos-publicos→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo false «r:ley-del-sistema-nacional-de-registro-de-datos-publicos→ley-de-registro».length «e:ley-del-sistema-nacional-de-registro-de-datos-publicos→ley-de-registro»,
    resumenGrupo false «r:ley-del-sistema-nacional-de-registro-de-datos-publicos→ley-organica-de-proteccion-de-datos-personales».length «e:ley-del-sistema-nacional-de-registro-de-datos-publicos→ley-organica-de-proteccion-de-datos-personales»,
    resumenGrupo true «r:ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu→ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu·imp».length «e:ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu→ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu·imp»,
    resumenGrupo false «r:ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie→codigo-civil».length «e:ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie→codigo-civil»,
    resumenGrupo false «r:ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie→ley-de-seguridad-social-de-las-fuerzas-armadas».length «e:ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie→ley-de-seguridad-social-de-las-fuerzas-armadas»,
    resumenGrupo true «r:ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie→ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie».length «e:ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie→ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie»,
    resumenGrupo true «r:ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte→ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte».length «e:ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte→ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte»,
    resumenGrupo false «r:ley-especial-el-estado-ecuatoriano-asume-deudas-internas-y-extern→codigo-del-trabajo».length «e:ley-especial-el-estado-ecuatoriano-asume-deudas-internas-y-extern→codigo-del-trabajo»,
    resumenGrupo true «r:ley-especial-en-favor-de-los-damnificados-por-el-fenomeno-del-nin→ley-especial-en-favor-de-los-damnificados-por-el-fenomeno-del-nin».length «e:ley-especial-en-favor-de-los-damnificados-por-el-fenomeno-del-nin→ley-especial-en-favor-de-los-damnificados-por-el-fenomeno-del-nin»,
    resumenGrupo false «r:ley-general-de-los-servicios-postales→codigo-organico-integral-penal».length «e:ley-general-de-los-servicios-postales→codigo-organico-integral-penal»,
    resumenGrupo false «r:ley-general-de-los-servicios-postales→constitucion-de-la-republica-del-ecuador».length «e:ley-general-de-los-servicios-postales→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo true «r:ley-general-de-los-servicios-postales→ley-general-de-los-servicios-postales·imp».length «e:ley-general-de-los-servicios-postales→ley-general-de-los-servicios-postales·imp»,
    resumenGrupo false «r:ley-general-de-los-servicios-postales→ley-organica-del-servicio-publico».length «e:ley-general-de-los-servicios-postales→ley-organica-del-servicio-publico»,
    resumenGrupo false «r:ley-notarial→codigo-civil».length «e:ley-notarial→codigo-civil»,
    resumenGrupo false «r:ley-notarial→codigo-organico-de-la-funcion-judicial».length «e:ley-notarial→codigo-organico-de-la-funcion-judicial»,
    resumenGrupo false «r:ley-notarial→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos».length «e:ley-notarial→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos»,
    resumenGrupo true «r:ley-notarial→ley-notarial».length «e:ley-notarial→ley-notarial»,
    resumenGrupo true «r:ley-notarial→ley-notarial·imp».length «e:ley-notarial→ley-notarial·imp»,
    resumenGrupo false «r:ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes→codigo-organico-integral-penal».length «e:ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes→codigo-organico-integral-penal»,
    resumenGrupo false «r:ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes→constitucion-de-la-republica-del-ecuador».length «e:ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo false «r:ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes→ley-organica-de-extincion-de-dominio».length «e:ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes→ley-organica-de-extincion-de-dominio»,
    resumenGrupo false «r:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero→codigo-organico-integral-penal».length «e:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero→codigo-organico-integral-penal»,
    resumenGrupo false «r:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero→constitucion-de-la-republica-del-ecuador».length «e:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo false «r:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero→ley-organica-de-educacion-intercultural».length «e:ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero→ley-organica-de-educacion-intercultural»,
    resumenGrupo false «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→codigo-organico-de-la-funcion-judicial».length «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→codigo-organico-de-la-funcion-judicial»,
    resumenGrupo false «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→codigo-organico-integral-penal».length «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→codigo-organico-integral-penal»,
    resumenGrupo false «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→constitucion-de-la-republica-del-ecuador».length «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo true «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex·imp».length «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex·imp»,
    resumenGrupo false «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-comunicacion».length «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-comunicacion»,
    resumenGrupo false «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-la-funcion-legislativa».length «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-la-funcion-legislativa»,
    resumenGrupo false «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-movilidad-humana».length «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-movilidad-humana»,
    resumenGrupo false «r:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-participacion-ciudadana».length «e:ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex→ley-organica-de-participacion-ciudadana»,
    resumenGrupo false «r:ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable→constitucion-de-la-republica-del-ecuador».length «e:ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo false «r:ley-organica-de-alimentacion-escolar→codigo-organico-administrativo».length «e:ley-organica-de-alimentacion-escolar→codigo-organico-administrativo»,
    resumenGrupo false «r:ley-organica-de-alimentacion-escolar→constitucion-de-la-republica-del-ecuador».length «e:ley-organica-de-alimentacion-escolar→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo true «r:ley-organica-de-alimentacion-escolar→ley-organica-de-alimentacion-escolar».length «e:ley-organica-de-alimentacion-escolar→ley-organica-de-alimentacion-escolar»,
    resumenGrupo false «r:ley-organica-de-alimentacion-escolar→ley-organica-de-participacion-ciudadana».length «e:ley-organica-de-alimentacion-escolar→ley-organica-de-participacion-ciudadana»,
    resumenGrupo false «r:ley-organica-de-alimentacion-escolar→ley-organica-del-servicio-publico».length «e:ley-organica-de-alimentacion-escolar→ley-organica-del-servicio-publico»,
    resumenGrupo false «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-civil».length «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-civil»,
    resumenGrupo false «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-del-trabajo».length «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-del-trabajo»,
    resumenGrupo false «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-organico-general-de-procesos».length «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-organico-general-de-procesos»,
    resumenGrupo false «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-organico-monetario-y-financiero».length «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-organico-monetario-y-financiero»,
    resumenGrupo false «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-tributario».length «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→codigo-tributario»,
    resumenGrupo false «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→constitucion-de-la-republica-del-ecuador».length «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo false «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-concurso-preventivo».length «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-concurso-preventivo»,
    resumenGrupo false «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-inquilinato».length «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-inquilinato»,
    resumenGrupo false «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-regimen-tributario-interno».length «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-regimen-tributario-interno»,
    resumenGrupo false «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-seguridad-social».length «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-de-seguridad-social»,
    resumenGrupo false «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-de-educacion-intercultural».length «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-de-educacion-intercultural»,
    resumenGrupo false «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-de-educacion-superior».length «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-de-educacion-superior»,
    resumenGrupo false «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-de-simplificacion-y-progresividad-tributaria».length «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-de-simplificacion-y-progresividad-tributaria»,
    resumenGrupo false «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-para-el-fomento-productivo-atraccion-de-inversiones».length «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-para-el-fomento-productivo-atraccion-de-inversiones»,
    resumenGrupo false «r:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-que-regula-a-las-companias-que-financien-servicios-d».length «e:ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar→ley-organica-que-regula-a-las-companias-que-financien-servicios-d»,
    resumenGrupo false «r:ley-organica-de-aviacion-civil→codigo-civil».length «e:ley-organica-de-aviacion-civil→codigo-civil»,
    resumenGrupo false «r:ley-organica-de-aviacion-civil→codigo-organico-administrativo».length «e:ley-organica-de-aviacion-civil→codigo-organico-administrativo»,
    resumenGrupo false «r:ley-organica-de-aviacion-civil→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion».length «e:ley-organica-de-aviacion-civil→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion»,
    resumenGrupo false «r:ley-organica-de-aviacion-civil→codigo-organico-general-de-procesos».length «e:ley-organica-de-aviacion-civil→codigo-organico-general-de-procesos»,
    resumenGrupo false «r:ley-organica-de-aviacion-civil→constitucion-de-la-republica-del-ecuador».length «e:ley-organica-de-aviacion-civil→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo true «r:ley-organica-de-aviacion-civil→ley-organica-de-aviacion-civil».length «e:ley-organica-de-aviacion-civil→ley-organica-de-aviacion-civil»,
    resumenGrupo true «r:ley-organica-de-aviacion-civil→ley-organica-de-aviacion-civil·imp».length «e:ley-organica-de-aviacion-civil→ley-organica-de-aviacion-civil·imp»,
    resumenGrupo false «r:ley-organica-de-aviacion-civil→ley-organica-de-empresas-publicas».length «e:ley-organica-de-aviacion-civil→ley-organica-de-empresas-publicas»,
    resumenGrupo false «r:ley-organica-de-aviacion-civil→ley-organica-de-regimen-especial-de-la-provincia-de-galapagos».length «e:ley-organica-de-aviacion-civil→ley-organica-de-regimen-especial-de-la-provincia-de-galapagos»,
    resumenGrupo false «r:ley-organica-de-aviacion-civil→ley-organica-de-transparencia-y-acceso-a-la-informacion-publica».length «e:ley-organica-de-aviacion-civil→ley-organica-de-transparencia-y-acceso-a-la-informacion-publica»,
    resumenGrupo false «r:ley-organica-de-aviacion-civil→ley-organica-para-control-del-espacio-aereo-nacional».length «e:ley-organica-de-aviacion-civil→ley-organica-para-control-del-espacio-aereo-nacional»,
    resumenGrupo false «r:ley-organica-de-carrera-sanitaria→codigo-del-trabajo».length «e:ley-organica-de-carrera-sanitaria→codigo-del-trabajo»,
    resumenGrupo false «r:ley-organica-de-carrera-sanitaria→codigo-organico-administrativo».length «e:ley-organica-de-carrera-sanitaria→codigo-organico-administrativo»,
    resumenGrupo false «r:ley-organica-de-carrera-sanitaria→constitucion-de-la-republica-del-ecuador».length «e:ley-organica-de-carrera-sanitaria→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo true «r:ley-organica-de-carrera-sanitaria→ley-organica-de-carrera-sanitaria».length «e:ley-organica-de-carrera-sanitaria→ley-organica-de-carrera-sanitaria»,
    resumenGrupo false «r:ley-organica-de-carrera-sanitaria→ley-organica-de-salud».length «e:ley-organica-de-carrera-sanitaria→ley-organica-de-salud»,
    resumenGrupo false «r:ley-organica-de-carrera-sanitaria→ley-organica-del-servicio-publico».length «e:ley-organica-de-carrera-sanitaria→ley-organica-del-servicio-publico»,
    resumenGrupo false «r:ley-organica-de-competitividad-energetica→constitucion-de-la-republica-del-ecuador».length «e:ley-organica-de-competitividad-energetica→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo false «r:ley-organica-de-competitividad-energetica→ley-organica-del-servicio-publico-de-energia-electrica».length «e:ley-organica-de-competitividad-energetica→ley-organica-del-servicio-publico-de-energia-electrica»,
    resumenGrupo false «r:ley-organica-de-competitividad-energetica→ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete».length «e:ley-organica-de-competitividad-energetica→ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete»,
    resumenGrupo false «r:ley-organica-de-comunicacion→codigo-de-la-ninez-y-adolescencia».length «e:ley-organica-de-comunicacion→codigo-de-la-ninez-y-adolescencia»,
    resumenGrupo false «r:ley-organica-de-comunicacion→codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion».length «e:ley-organica-de-comunicacion→codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion»,
    resumenGrupo false «r:ley-organica-de-comunicacion→codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico».length «e:ley-organica-de-comunicacion→codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico»,
    resumenGrupo false «r:ley-organica-de-comunicacion→constitucion-de-la-republica-del-ecuador».length «e:ley-organica-de-comunicacion→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo false «r:ley-organica-de-comunicacion→ley-de-companias».length «e:ley-organica-de-comunicacion→ley-de-companias»,
    resumenGrupo true «r:ley-organica-de-comunicacion→ley-organica-de-comunicacion».length «e:ley-organica-de-comunicacion→ley-organica-de-comunicacion»,
    resumenGrupo true «r:ley-organica-de-comunicacion→ley-organica-de-comunicacion·imp».length «e:ley-organica-de-comunicacion→ley-organica-de-comunicacion·imp»,
    resumenGrupo false «r:ley-organica-de-comunicacion→ley-organica-de-defensa-del-consumidor».length «e:ley-organica-de-comunicacion→ley-organica-de-defensa-del-consumidor»,
    resumenGrupo false «r:ley-organica-de-comunicacion→ley-organica-de-empresas-publicas».length «e:ley-organica-de-comunicacion→ley-organica-de-empresas-publicas»,
    resumenGrupo false «r:ley-organica-de-comunicacion→ley-organica-de-participacion-ciudadana».length «e:ley-organica-de-comunicacion→ley-organica-de-participacion-ciudadana»,
    resumenGrupo false «r:ley-organica-de-comunicacion→ley-organica-de-regulacion-y-control-del-poder-de-mercado».length «e:ley-organica-de-comunicacion→ley-organica-de-regulacion-y-control-del-poder-de-mercado»,
    resumenGrupo false «r:ley-organica-de-comunicacion→ley-organica-de-telecomunicaciones».length «e:ley-organica-de-comunicacion→ley-organica-de-telecomunicaciones»,
    resumenGrupo false «r:ley-organica-de-comunicacion→ley-organica-del-servicio-publico».length «e:ley-organica-de-comunicacion→ley-organica-del-servicio-publico»,
    resumenGrupo false «r:ley-organica-de-comunicacion→ley-organica-del-sistema-nacional-de-contratacion-publica».length «e:ley-organica-de-comunicacion→ley-organica-del-sistema-nacional-de-contratacion-publica»,
    resumenGrupo false «r:ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional→codigo-organico-de-la-funcion-judicial».length «e:ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional→codigo-organico-de-la-funcion-judicial»,
    resumenGrupo true «r:ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional→ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional».length «e:ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional→ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional»,
    resumenGrupo false «r:ley-organica-de-cuidados-paliativos→constitucion-de-la-republica-del-ecuador».length «e:ley-organica-de-cuidados-paliativos→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo true «r:ley-organica-de-cuidados-paliativos→ley-organica-de-cuidados-paliativos·imp».length «e:ley-organica-de-cuidados-paliativos→ley-organica-de-cuidados-paliativos·imp»,
    resumenGrupo false «r:ley-organica-de-cultura→codigo-organico-de-la-produccion-comercio-e-inversiones».length «e:ley-organica-de-cultura→codigo-organico-de-la-produccion-comercio-e-inversiones»,
    resumenGrupo false «r:ley-organica-de-cultura→codigo-organico-de-planificacion-y-finanzas-publicas».length «e:ley-organica-de-cultura→codigo-organico-de-planificacion-y-finanzas-publicas»,
    resumenGrupo false «r:ley-organica-de-cultura→constitucion-de-la-republica-del-ecuador».length «e:ley-organica-de-cultura→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo false «r:ley-organica-de-cultura→ley-de-regimen-tributario-interno».length «e:ley-organica-de-cultura→ley-de-regimen-tributario-interno»,
    resumenGrupo false «r:ley-organica-de-cultura→ley-organica-de-comunicacion».length «e:ley-organica-de-cultura→ley-organica-de-comunicacion»,
    resumenGrupo true «r:ley-organica-de-cultura→ley-organica-de-cultura·imp».length «e:ley-organica-de-cultura→ley-organica-de-cultura·imp»,
    resumenGrupo false «r:ley-organica-de-cultura→ley-organica-de-participacion-ciudadana».length «e:ley-organica-de-cultura→ley-organica-de-participacion-ciudadana»,
    resumenGrupo false «r:ley-organica-de-defensa-del-consumidor→codigo-del-trabajo».length «e:ley-organica-de-defensa-del-consumidor→codigo-del-trabajo»,
    resumenGrupo false «r:ley-organica-de-defensa-del-consumidor→codigo-organico-monetario-y-financiero».length «e:ley-organica-de-defensa-del-consumidor→codigo-organico-monetario-y-financiero»,
    resumenGrupo true «r:ley-organica-de-defensa-del-consumidor→ley-organica-de-defensa-del-consumidor».length «e:ley-organica-de-defensa-del-consumidor→ley-organica-de-defensa-del-consumidor»,
    resumenGrupo false «r:ley-organica-de-defensa-del-consumidor→ley-organica-de-telecomunicaciones».length «e:ley-organica-de-defensa-del-consumidor→ley-organica-de-telecomunicaciones»,
    resumenGrupo false «r:ley-organica-de-desarrollo-fronterizo→codigo-organico-de-la-produccion-comercio-e-inversiones».length «e:ley-organica-de-desarrollo-fronterizo→codigo-organico-de-la-produccion-comercio-e-inversiones»,
    resumenGrupo false «r:ley-organica-de-desarrollo-fronterizo→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion».length «e:ley-organica-de-desarrollo-fronterizo→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion»,
    resumenGrupo false «r:ley-organica-de-desarrollo-fronterizo→constitucion-de-la-republica-del-ecuador».length «e:ley-organica-de-desarrollo-fronterizo→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo true «r:ley-organica-de-desarrollo-fronterizo→ley-organica-de-desarrollo-fronterizo».length «e:ley-organica-de-desarrollo-fronterizo→ley-organica-de-desarrollo-fronterizo»,
    resumenGrupo false «r:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→constitucion-de-la-republica-del-ecuador».length «e:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo true «r:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas».length «e:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas»,
    resumenGrupo true «r:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas·imp».length «e:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas·imp»,
    resumenGrupo false «r:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→ley-organica-de-educacion-superior».length «e:ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas→ley-organica-de-educacion-superior»,
    resumenGrupo false «r:ley-organica-de-economia-circular-inclusiva→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion».length «e:ley-organica-de-economia-circular-inclusiva→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion»,
    resumenGrupo false «r:ley-organica-de-economia-circular-inclusiva→codigo-organico-del-ambiente».length «e:ley-organica-de-economia-circular-inclusiva→codigo-organico-del-ambiente»,
    resumenGrupo true «r:ley-organica-de-economia-circular-inclusiva→ley-organica-de-economia-circular-inclusiva».length «e:ley-organica-de-economia-circular-inclusiva→ley-organica-de-economia-circular-inclusiva»,
    resumenGrupo false «r:ley-organica-de-economia-circular-inclusiva→ley-organica-de-economia-popular-y-solidaria».length «e:ley-organica-de-economia-circular-inclusiva→ley-organica-de-economia-popular-y-solidaria»,
    resumenGrupo false «r:ley-organica-de-economia-circular-inclusiva→ley-organica-del-sistema-nacional-de-contratacion-publica».length «e:ley-organica-de-economia-circular-inclusiva→ley-organica-del-sistema-nacional-de-contratacion-publica»,
    resumenGrupo false «r:ley-organica-de-economia-popular-y-solidaria→codigo-civil».length «e:ley-organica-de-economia-popular-y-solidaria→codigo-civil»,
    resumenGrupo false «r:ley-organica-de-economia-popular-y-solidaria→codigo-organico-administrativo».length «e:ley-organica-de-economia-popular-y-solidaria→codigo-organico-administrativo»,
    resumenGrupo false «r:ley-organica-de-economia-popular-y-solidaria→codigo-organico-de-la-produccion-comercio-e-inversiones».length «e:ley-organica-de-economia-popular-y-solidaria→codigo-organico-de-la-produccion-comercio-e-inversiones»,
    resumenGrupo false «r:ley-organica-de-economia-popular-y-solidaria→codigo-organico-monetario-y-financiero».length «e:ley-organica-de-economia-popular-y-solidaria→codigo-organico-monetario-y-financiero»,
    resumenGrupo false «r:ley-organica-de-economia-popular-y-solidaria→constitucion-de-la-republica-del-ecuador».length «e:ley-organica-de-economia-popular-y-solidaria→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo true «r:ley-organica-de-economia-popular-y-solidaria→ley-organica-de-economia-popular-y-solidaria».length «e:ley-organica-de-economia-popular-y-solidaria→ley-organica-de-economia-popular-y-solidaria»,
    resumenGrupo true «r:ley-organica-de-economia-popular-y-solidaria→ley-organica-de-economia-popular-y-solidaria·imp».length «e:ley-organica-de-economia-popular-y-solidaria→ley-organica-de-economia-popular-y-solidaria·imp»,
    resumenGrupo false «r:ley-organica-de-economia-popular-y-solidaria→ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera».length «e:ley-organica-de-economia-popular-y-solidaria→ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera»,
    resumenGrupo false «r:ley-organica-de-economia-popular-y-solidaria→ley-organica-del-servicio-publico».length «e:ley-organica-de-economia-popular-y-solidaria→ley-organica-del-servicio-publico»,
    resumenGrupo false «r:ley-organica-de-economia-popular-y-solidaria→ley-organica-del-sistema-nacional-de-contratacion-publica».length «e:ley-organica-de-economia-popular-y-solidaria→ley-organica-del-sistema-nacional-de-contratacion-publica»,
    resumenGrupo false «r:ley-organica-de-educacion-financiera→constitucion-de-la-republica-del-ecuador».length «e:ley-organica-de-educacion-financiera→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo false «r:ley-organica-de-educacion-intercultural→codigo-del-trabajo».length «e:ley-organica-de-educacion-intercultural→codigo-del-trabajo»,
    resumenGrupo false «r:ley-organica-de-educacion-intercultural→codigo-organico-administrativo».length «e:ley-organica-de-educacion-intercultural→codigo-organico-administrativo»,
    resumenGrupo false «r:ley-organica-de-educacion-intercultural→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion».length «e:ley-organica-de-educacion-intercultural→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion»,
    resumenGrupo false «r:ley-organica-de-educacion-intercultural→codigo-organico-de-planificacion-y-finanzas-publicas».length «e:ley-organica-de-educacion-intercultural→codigo-organico-de-planificacion-y-finanzas-publicas»,
    resumenGrupo false «r:ley-organica-de-educacion-intercultural→codigo-organico-integral-penal».length «e:ley-organica-de-educacion-intercultural→codigo-organico-integral-penal»,
    resumenGrupo false «r:ley-organica-de-educacion-intercultural→constitucion-de-la-republica-del-ecuador».length «e:ley-organica-de-educacion-intercultural→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo false «r:ley-organica-de-educacion-intercultural→ley-de-seguridad-social».length «e:ley-organica-de-educacion-intercultural→ley-de-seguridad-social»,
    resumenGrupo false «r:ley-organica-de-educacion-intercultural→ley-organica-de-cultura».length «e:ley-organica-de-educacion-intercultural→ley-organica-de-cultura»,
    resumenGrupo false «r:ley-organica-de-educacion-intercultural→ley-organica-de-desarrollo-fronterizo».length «e:ley-organica-de-educacion-intercultural→ley-organica-de-desarrollo-fronterizo»,
    resumenGrupo true «r:ley-organica-de-educacion-intercultural→ley-organica-de-educacion-intercultural».length «e:ley-organica-de-educacion-intercultural→ley-organica-de-educacion-intercultural»,
    resumenGrupo true «r:ley-organica-de-educacion-intercultural→ley-organica-de-educacion-intercultural·imp».length «e:ley-organica-de-educacion-intercultural→ley-organica-de-educacion-intercultural·imp»,
    resumenGrupo false «r:ley-organica-de-educacion-intercultural→ley-organica-de-educacion-superior».length «e:ley-organica-de-educacion-intercultural→ley-organica-de-educacion-superior»,
    resumenGrupo false «r:ley-organica-de-educacion-intercultural→ley-organica-de-la-funcion-legislativa».length «e:ley-organica-de-educacion-intercultural→ley-organica-de-la-funcion-legislativa»,
    resumenGrupo false «r:ley-organica-de-educacion-intercultural→ley-organica-del-servicio-publico».length «e:ley-organica-de-educacion-intercultural→ley-organica-del-servicio-publico»,
    resumenGrupo false «r:ley-organica-de-educacion-intercultural→ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica».length «e:ley-organica-de-educacion-intercultural→ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica»,
    resumenGrupo false «r:ley-organica-de-educacion-superior→codigo-del-trabajo».length «e:ley-organica-de-educacion-superior→codigo-del-trabajo»,
    resumenGrupo false «r:ley-organica-de-educacion-superior→codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion».length «e:ley-organica-de-educacion-superior→codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion»,
    resumenGrupo false «r:ley-organica-de-educacion-superior→codigo-organico-de-la-funcion-judicial».length «e:ley-organica-de-educacion-superior→codigo-organico-de-la-funcion-judicial»,
    resumenGrupo false «r:ley-organica-de-educacion-superior→constitucion-de-la-republica-del-ecuador».length «e:ley-organica-de-educacion-superior→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo true «r:ley-organica-de-educacion-superior→ley-organica-de-educacion-superior».length «e:ley-organica-de-educacion-superior→ley-organica-de-educacion-superior»,
    resumenGrupo true «r:ley-organica-de-educacion-superior→ley-organica-de-educacion-superior·imp».length «e:ley-organica-de-educacion-superior→ley-organica-de-educacion-superior·imp»,
    resumenGrupo false «r:ley-organica-de-educacion-superior→ley-organica-de-gestion-de-la-identidad-y-datos-civiles».length «e:ley-organica-de-educacion-superior→ley-organica-de-gestion-de-la-identidad-y-datos-civiles»,
    resumenGrupo false «r:ley-organica-de-educacion-superior→ley-organica-de-la-contraloria-general-del-estado».length «e:ley-organica-de-educacion-superior→ley-organica-de-la-contraloria-general-del-estado»,
    resumenGrupo false «r:ley-organica-de-educacion-superior→ley-organica-del-servicio-publico».length «e:ley-organica-de-educacion-superior→ley-organica-del-servicio-publico»,
    resumenGrupo false «r:ley-organica-de-educacion-superior→ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po».length «e:ley-organica-de-educacion-superior→ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po»,
    resumenGrupo false «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-del-trabajo».length «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-del-trabajo»,
    resumenGrupo false «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-administrativo».length «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-administrativo»,
    resumenGrupo false «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-de-la-produccion-comercio-e-inversiones».length «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-de-la-produccion-comercio-e-inversiones»,
    resumenGrupo false «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion».length «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion»,
    resumenGrupo false «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-de-planificacion-y-finanzas-publicas».length «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-de-planificacion-y-finanzas-publicas»,
    resumenGrupo false «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-monetario-y-financiero».length «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-organico-monetario-y-financiero»,
    resumenGrupo false «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-tributario».length «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→codigo-tributario»,
    resumenGrupo false «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→constitucion-de-la-republica-del-ecuador».length «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo false «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-de-companias».length «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-de-companias»,
    resumenGrupo false «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-de-regimen-tributario-interno».length «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-de-regimen-tributario-interno»,
    resumenGrupo true «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-eficiencia-economica-y-generacion-de-empleo».length «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-eficiencia-economica-y-generacion-de-empleo»,
    resumenGrupo true «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-eficiencia-economica-y-generacion-de-empleo·imp».length «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-eficiencia-economica-y-generacion-de-empleo·imp»,
    resumenGrupo false «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-empresas-publicas».length «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-empresas-publicas»,
    resumenGrupo false «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-transparencia-y-acceso-a-la-informacion-publica».length «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-transparencia-y-acceso-a-la-informacion-publica»,
    resumenGrupo false «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-vivienda-de-interes-social».length «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-de-vivienda-de-interes-social»,
    resumenGrupo false «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-del-sistema-nacional-de-contratacion-publica».length «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-del-sistema-nacional-de-contratacion-publica»,
    resumenGrupo false «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal».length «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal»,
    resumenGrupo false «r:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-para-el-fomento-productivo-atraccion-de-inversiones».length «e:ley-organica-de-eficiencia-economica-y-generacion-de-empleo→ley-organica-para-el-fomento-productivo-atraccion-de-inversiones»,
    resumenGrupo false «r:ley-organica-de-eficiencia-energetica→constitucion-de-la-republica-del-ecuador».length «e:ley-organica-de-eficiencia-energetica→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo true «r:ley-organica-de-eficiencia-energetica→ley-organica-de-eficiencia-energetica·imp».length «e:ley-organica-de-eficiencia-energetica→ley-organica-de-eficiencia-energetica·imp»,
    resumenGrupo false «r:ley-organica-de-eficiencia-energetica→ley-organica-del-servicio-publico-de-energia-electrica».length «e:ley-organica-de-eficiencia-energetica→ley-organica-del-servicio-publico-de-energia-electrica»,
    resumenGrupo false «r:ley-organica-de-emprendimiento-e-innovacion→codigo-del-trabajo».length «e:ley-organica-de-emprendimiento-e-innovacion→codigo-del-trabajo»,
    resumenGrupo false «r:ley-organica-de-emprendimiento-e-innovacion→codigo-organico-administrativo».length «e:ley-organica-de-emprendimiento-e-innovacion→codigo-organico-administrativo»]
theorem resumen_S005_exacto : resumenS005 = { totalRefs := 646, internas := 161, externas := 485, validas := 638, inexistentes := 2, derogadas := 3, inconstitucionales := 3, erroresPosicion := 0, normasFuera := 0 } := by
  decide +kernel

end LeyesEc.Citas
