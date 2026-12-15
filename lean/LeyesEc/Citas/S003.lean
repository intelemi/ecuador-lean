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
import LeyesEc.Corpus.C20

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Citas
open LeyesEc LeyesEc.Corpus

noncomputable def «r:codigo-organico-monetario-y-financiero→codigo-organico-monetario-y-financiero·imp» : List RefU := [
  { sitio := "art-90", unidad := "art-8", pu := 8 },
  { sitio := "art-255", unidad := "art-14", pu := 14 },
  { sitio := "art-394", unidad := "art-14", pu := 14 },
  { sitio := "art-118", unidad := "art-27", pu := 31 },
  { sitio := "art-135", unidad := "art-27", pu := 31 },
  { sitio := "art-53-1", unidad := "art-27", pu := 31 },
  { sitio := "art-261", unidad := "art-40", pu := 49 },
  { sitio := "art-261", unidad := "art-41", pu := 50 },
  { sitio := "disposicion-transitoria-quincuagesima-segunda", unidad := "art-56", pu := 76 },
  { sitio := "art-74", unidad := "art-62", pu := 86 },
  { sitio := "art-74", unidad := "art-71", pu := 95 },
  { sitio := "art-78", unidad := "art-73", pu := 97 },
  { sitio := "art-296", unidad := "art-80", pu := 104 },
  { sitio := "art-100", unidad := "art-94", pu := 118 },
  { sitio := "art-100", unidad := "art-94", pu := 118 },
  { sitio := "art-97", unidad := "art-94", pu := 118 },
  { sitio := "art-127", unidad := "art-118", pu := 146 },
  { sitio := "art-383", unidad := "art-144", pu := 173 },
  { sitio := "disposicion-transitoria-novena", unidad := "art-144", pu := 173 },
  { sitio := "disposicion-transitoria-octava", unidad := "art-149", pu := 178 },
  { sitio := "disposicion-transitoria-octava", unidad := "art-149", pu := 178 },
  { sitio := "art-404", unidad := "art-168", pu := 212 },
  { sitio := "art-256", unidad := "art-169", pu := 213 },
  { sitio := "art-181", unidad := "art-185", pu := 229 },
  { sitio := "art-333", unidad := "art-190", pu := 234 },
  { sitio := "art-284", unidad := "art-192", pu := 237 },
  { sitio := "art-289", unidad := "art-192", pu := 237 },
  { sitio := "art-303", unidad := "art-192", pu := 237 },
  { sitio := "art-215", unidad := "art-194", pu := 239 },
  { sitio := "art-383", unidad := "art-194", pu := 239 },
  { sitio := "art-415", unidad := "art-194", pu := 239 },
  { sitio := "art-465", unidad := "art-194", pu := 239 },
  { sitio := "art-470", unidad := "art-194", pu := 239 },
  { sitio := "art-212", unidad := "art-210", pu := 257 },
  { sitio := "art-213", unidad := "art-210", pu := 257 },
  { sitio := "art-424", unidad := "art-215", pu := 262 },
  { sitio := "disposicion-transitoria-decima-primera", unidad := "art-221", pu := 268 },
  { sitio := "disposicion-transitoria-decima-primera", unidad := "art-222", pu := 269 },
  { sitio := "disposicion-transitoria-decima-primera", unidad := "art-224", pu := 271 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-final-unica", unidad := "art-237", pu := 284 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-final-unica", unidad := "art-238", pu := 285 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-final-unica", unidad := "art-239", pu := 286 },
  { sitio := "art-261", unidad := "art-244", pu := 291 },
  { sitio := "art-275", unidad := "art-254", pu := 302 },
  { sitio := "art-275", unidad := "art-254", pu := 302 },
  { sitio := "art-261", unidad := "art-255", pu := 303 },
  { sitio := "art-262", unidad := "art-255", pu := 303 },
  { sitio := "art-279", unidad := "art-255", pu := 303 },
  { sitio := "art-424", unidad := "art-255", pu := 303 },
  { sitio := "art-261", unidad := "art-256", pu := 304 },
  { sitio := "art-412", unidad := "art-258", pu := 306 },
  { sitio := "art-413", unidad := "art-258", pu := 306 },
  { sitio := "art-271", unidad := "art-259", pu := 307 },
  { sitio := "art-123", unidad := "art-264", pu := 313 },
  { sitio := "art-268", unidad := "art-276", pu := 325 },
  { sitio := "art-114", unidad := "art-277", pu := 326 },
  { sitio := "art-261", unidad := "art-292", pu := 341 },
  { sitio := "art-297", unidad := "art-292", pu := 341 },
  { sitio := "art-303", unidad := "art-292", pu := 341 },
  { sitio := "art-313", unidad := "art-292", pu := 341 },
  { sitio := "art-303", unidad := "art-296", pu := 345 },
  { sitio := "art-238", unidad := "art-305", pu := 354 },
  { sitio := "art-312", unidad := "art-306", pu := 355 },
  { sitio := "art-128", unidad := "art-315", pu := 364 },
  { sitio := "art-312", unidad := "art-315", pu := 364 },
  { sitio := "art-313", unidad := "art-315", pu := 364 },
  { sitio := "art-325", unidad := "art-315", pu := 364 },
  { sitio := "disposicion-transitoria-decima-cuarta", unidad := "art-328", pu := 377 },
  { sitio := "disposicion-transitoria-decima-cuarta", unidad := "art-330", pu := 379 },
  { sitio := "art-338", unidad := "art-335", pu := 384 },
  { sitio := "disposicion-transitoria-decima-quinta", unidad := "art-354", pu := 403 },
  { sitio := "art-393", unidad := "art-391", pu := 441 },
  { sitio := "art-394", unidad := "art-391", pu := 441 },
  { sitio := "art-303", unidad := "art-412", pu := 462 },
  { sitio := "art-413", unidad := "art-412", pu := 462 },
  { sitio := "art-441", unidad := "art-412", pu := 462 },
  { sitio := "art-399", unidad := "art-443", pu := 500 },
  { sitio := "art-457", unidad := "art-443", pu := 500 },
  { sitio := "art-466", unidad := "art-449", pu := 507 },
  { sitio := "art-215", unidad := "art-450", pu := 508 },
  { sitio := "art-472", unidad := "art-450", pu := 508 },
  { sitio := "art-489", unidad := "art-485", pu := 543 },
  { sitio := "art-515", unidad := "art-493", pu := 551 },
  { sitio := "art-517", unidad := "art-493", pu := 551 },
  { sitio := "art-516", unidad := "art-497", pu := 555 },
  { sitio := "art-492", unidad := "art-517", pu := 575 },
  { sitio := "disposicion-transitoria-trigesima", unidad := "disposicion-transitoria-tercera", pu := 650 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--art-208", unidad := "libro-ii-ley-de-mercado-de-valores-codif--art-1", pu := 706 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--art-91", unidad := "libro-ii-ley-de-mercado-de-valores-codif--art-88", pu := 823 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--art-91", unidad := "libro-ii-ley-de-mercado-de-valores-codif--art-89", pu := 824 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-decima-primera", unidad := "libro-ii-ley-de-mercado-de-valores-codif--art-177", pu := 916 },
  { sitio := "libro-iii-ley-general-de-seguros-codific--art-26", unidad := "libro-iii-ley-general-de-seguros-codific--art-25", pu := 1054 },
  { sitio := "libro-iii-ley-general-de-seguros-codific--art-60", unidad := "libro-iii-ley-general-de-seguros-codific--art-62", pu := 1095 }]
noncomputable def «e:codigo-organico-monetario-y-financiero→codigo-organico-monetario-y-financiero·imp» : List (String × String × Falla) := [
  ("art-78", "art-73", .derogado),
  ("art-284", "art-192", .derogado),
  ("art-289", "art-192", .derogado),
  ("art-303", "art-192", .derogado),
  ("art-114", "art-277", .derogado)]
theorem «citas:codigo-organico-monetario-y-financiero→codigo-organico-monetario-y-financiero·imp» :
    fallasGrupo «codigo-organico-monetario-y-financiero» «r:codigo-organico-monetario-y-financiero→codigo-organico-monetario-y-financiero·imp» = «e:codigo-organico-monetario-y-financiero→codigo-organico-monetario-y-financiero·imp» := by
  decide +kernel

noncomputable def «r:codigo-organico-monetario-y-financiero→codigo-tributario» : List RefU := [
  { sitio := "disposicion-general-tercera", unidad := "", pu := 0 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--art-135", unidad := "", pu := 0 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-decima-sexta", unidad := "art-11", pu := 10 }]
noncomputable def «e:codigo-organico-monetario-y-financiero→codigo-tributario» : List (String × String × Falla) := []
theorem «citas:codigo-organico-monetario-y-financiero→codigo-tributario» :
    fallasGrupo «codigo-tributario» «r:codigo-organico-monetario-y-financiero→codigo-tributario» = «e:codigo-organico-monetario-y-financiero→codigo-tributario» := by
  decide +kernel

noncomputable def «r:codigo-organico-monetario-y-financiero→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-1-innum-1", unidad := "", pu := 0 },
  { sitio := "art-14", unidad := "", pu := 0 },
  { sitio := "art-14", unidad := "", pu := 0 },
  { sitio := "art-155", unidad := "", pu := 0 },
  { sitio := "art-240", unidad := "", pu := 0 },
  { sitio := "art-26", unidad := "", pu := 0 },
  { sitio := "art-26", unidad := "", pu := 0 },
  { sitio := "art-27-1", unidad := "", pu := 0 },
  { sitio := "art-59", unidad := "", pu := 0 },
  { sitio := "art-6-innum-1", unidad := "", pu := 0 },
  { sitio := "art-68", unidad := "", pu := 0 },
  { sitio := "art-74", unidad := "", pu := 0 },
  { sitio := "art-9", unidad := "", pu := 0 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--art-10", unidad := "", pu := 0 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--art-37", unidad := "", pu := 0 },
  { sitio := "disposicion-general-novena", unidad := "art-11", pu := 10 },
  { sitio := "art-315", unidad := "art-35", pu := 34 },
  { sitio := "art-257", unidad := "art-113", pu := 112 },
  { sitio := "art-8", unidad := "art-153", pu := 152 },
  { sitio := "art-8", unidad := "art-153", pu := 152 },
  { sitio := "art-5", unidad := "art-284", pu := 283 },
  { sitio := "art-18", unidad := "art-290", pu := 289 },
  { sitio := "art-5", unidad := "art-302", pu := 301 },
  { sitio := "art-27", unidad := "art-303", pu := 302 },
  { sitio := "art-18", unidad := "art-309", pu := 308 }]
noncomputable def «e:codigo-organico-monetario-y-financiero→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:codigo-organico-monetario-y-financiero→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:codigo-organico-monetario-y-financiero→constitucion-de-la-republica-del-ecuador» = «e:codigo-organico-monetario-y-financiero→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:codigo-organico-monetario-y-financiero→ley-de-arbitraje-y-mediacion» : List RefU := [
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--art-124", unidad := "", pu := 0 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--art-164", unidad := "", pu := 0 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima-tercera", unidad := "", pu := 0 }]
noncomputable def «e:codigo-organico-monetario-y-financiero→ley-de-arbitraje-y-mediacion» : List (String × String × Falla) := []
theorem «citas:codigo-organico-monetario-y-financiero→ley-de-arbitraje-y-mediacion» :
    fallasGrupo «ley-de-arbitraje-y-mediacion» «r:codigo-organico-monetario-y-financiero→ley-de-arbitraje-y-mediacion» = «e:codigo-organico-monetario-y-financiero→ley-de-arbitraje-y-mediacion» := by
  decide +kernel

noncomputable def «r:codigo-organico-monetario-y-financiero→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» : List RefU := [
  { sitio := "art-242", unidad := "", pu := 0 }]
noncomputable def «e:codigo-organico-monetario-y-financiero→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» : List (String × String × Falla) := []
theorem «citas:codigo-organico-monetario-y-financiero→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» :
    fallasGrupo «ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» «r:codigo-organico-monetario-y-financiero→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» = «e:codigo-organico-monetario-y-financiero→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» := by
  decide +kernel

noncomputable def «r:codigo-organico-monetario-y-financiero→ley-de-companias» : List RefU := [
  { sitio := "art-232", unidad := "", pu := 0 },
  { sitio := "art-434", unidad := "", pu := 0 },
  { sitio := "art-439-2", unidad := "", pu := 0 },
  { sitio := "art-53-innum-1", unidad := "", pu := 0 },
  { sitio := "art-73-2", unidad := "", pu := 0 },
  { sitio := "art-78", unidad := "", pu := 0 },
  { sitio := "art-8-2", unidad := "", pu := 0 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--art-10", unidad := "", pu := 0 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--art-108", unidad := "", pu := 0 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--art-115", unidad := "", pu := 0 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--art-171", unidad := "", pu := 0 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--art-172", unidad := "", pu := 0 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--art-184", unidad := "", pu := 0 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--art-32", unidad := "", pu := 0 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--art-51", unidad := "", pu := 0 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--art-51", unidad := "", pu := 0 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--art-51", unidad := "", pu := 0 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima-cuarta", unidad := "", pu := 0 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-decima-segunda", unidad := "", pu := 0 },
  { sitio := "libro-iii-ley-general-de-seguros-codific--art-71", unidad := "", pu := 0 },
  { sitio := "libro-iii-ley-general-de-seguros-codific--art-9", unidad := "", pu := 0 },
  { sitio := "art-222-innum-8", unidad := "art-17", pu := 16 },
  { sitio := "art-222-innum-8", unidad := "art-17", pu := 16 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--art-81", unidad := "art-188", pu := 211 }]
noncomputable def «e:codigo-organico-monetario-y-financiero→ley-de-companias» : List (String × String × Falla) := []
theorem «citas:codigo-organico-monetario-y-financiero→ley-de-companias» :
    fallasGrupo «ley-de-companias» «r:codigo-organico-monetario-y-financiero→ley-de-companias» = «e:codigo-organico-monetario-y-financiero→ley-de-companias» := by
  decide +kernel

noncomputable def «r:codigo-organico-monetario-y-financiero→ley-de-maternidad-gratuita-y-atencion-a-la-infancia» : List RefU := [
  { sitio := "disposicion-transitoria-segunda", unidad := "", pu := 0 }]
noncomputable def «e:codigo-organico-monetario-y-financiero→ley-de-maternidad-gratuita-y-atencion-a-la-infancia» : List (String × String × Falla) := []
theorem «citas:codigo-organico-monetario-y-financiero→ley-de-maternidad-gratuita-y-atencion-a-la-infancia» :
    fallasGrupo «ley-de-maternidad-gratuita-y-atencion-a-la-infancia» «r:codigo-organico-monetario-y-financiero→ley-de-maternidad-gratuita-y-atencion-a-la-infancia» = «e:codigo-organico-monetario-y-financiero→ley-de-maternidad-gratuita-y-atencion-a-la-infancia» := by
  decide +kernel

noncomputable def «r:codigo-organico-monetario-y-financiero→ley-de-regimen-tributario-interno» : List RefU := [
  { sitio := "art-464", unidad := "", pu := 0 },
  { sitio := "libro-iii-ley-general-de-seguros-codific--art-21", unidad := "", pu := 0 },
  { sitio := "art-36-3", unidad := "art-55", pu := 115 },
  { sitio := "libro-ii-ley-de-mercado-de-valores-codif--art-219", unidad := "art-98", pu := 201 }]
noncomputable def «e:codigo-organico-monetario-y-financiero→ley-de-regimen-tributario-interno» : List (String × String × Falla) := []
theorem «citas:codigo-organico-monetario-y-financiero→ley-de-regimen-tributario-interno» :
    fallasGrupo «ley-de-regimen-tributario-interno» «r:codigo-organico-monetario-y-financiero→ley-de-regimen-tributario-interno» = «e:codigo-organico-monetario-y-financiero→ley-de-regimen-tributario-interno» := by
  decide +kernel

noncomputable def «r:codigo-organico-monetario-y-financiero→ley-de-seguridad-social» : List RefU := [
  { sitio := "disposicion-transitoria-vigesima", unidad := "", pu := 0 }]
noncomputable def «e:codigo-organico-monetario-y-financiero→ley-de-seguridad-social» : List (String × String × Falla) := []
theorem «citas:codigo-organico-monetario-y-financiero→ley-de-seguridad-social» :
    fallasGrupo «ley-de-seguridad-social» «r:codigo-organico-monetario-y-financiero→ley-de-seguridad-social» = «e:codigo-organico-monetario-y-financiero→ley-de-seguridad-social» := by
  decide +kernel

noncomputable def «r:codigo-organico-monetario-y-financiero→ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social» : List RefU := [
  { sitio := "disposicion-transitoria-vigesima-primera", unidad := "", pu := 0 }]
noncomputable def «e:codigo-organico-monetario-y-financiero→ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social» : List (String × String × Falla) := []
theorem «citas:codigo-organico-monetario-y-financiero→ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social» :
    fallasGrupo «ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social» «r:codigo-organico-monetario-y-financiero→ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social» = «e:codigo-organico-monetario-y-financiero→ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social» := by
  decide +kernel

noncomputable def «r:codigo-organico-monetario-y-financiero→ley-organica-de-defensa-del-consumidor» : List RefU := [
  { sitio := "disposicion-transitoria-trigesima", unidad := "", pu := 0 },
  { sitio := "libro-iii-ley-general-de-seguros-codific--art-25", unidad := "", pu := 0 },
  { sitio := "libro-iii-ley-general-de-seguros-codific--art-42", unidad := "", pu := 0 }]
noncomputable def «e:codigo-organico-monetario-y-financiero→ley-organica-de-defensa-del-consumidor» : List (String × String × Falla) := []
theorem «citas:codigo-organico-monetario-y-financiero→ley-organica-de-defensa-del-consumidor» :
    fallasGrupo «ley-organica-de-defensa-del-consumidor» «r:codigo-organico-monetario-y-financiero→ley-organica-de-defensa-del-consumidor» = «e:codigo-organico-monetario-y-financiero→ley-organica-de-defensa-del-consumidor» := by
  decide +kernel

noncomputable def «r:codigo-organico-monetario-y-financiero→ley-organica-de-economia-popular-y-solidaria» : List RefU := [
  { sitio := "art-163", unidad := "", pu := 0 },
  { sitio := "art-168", unidad := "", pu := 0 },
  { sitio := "art-261", unidad := "", pu := 0 },
  { sitio := "art-387", unidad := "", pu := 0 },
  { sitio := "art-442", unidad := "", pu := 0 },
  { sitio := "art-445", unidad := "", pu := 0 },
  { sitio := "art-446", unidad := "", pu := 0 },
  { sitio := "art-446", unidad := "", pu := 0 },
  { sitio := "art-457", unidad := "", pu := 0 },
  { sitio := "art-457", unidad := "", pu := 0 },
  { sitio := "art-457", unidad := "", pu := 0 },
  { sitio := "art-461", unidad := "", pu := 0 },
  { sitio := "art-469", unidad := "", pu := 0 },
  { sitio := "art-473", unidad := "", pu := 0 },
  { sitio := "art-74", unidad := "", pu := 0 },
  { sitio := "art-74", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-decima-cuarta", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-quincuagesima-quinta", unidad := "", pu := 0 }]
noncomputable def «e:codigo-organico-monetario-y-financiero→ley-organica-de-economia-popular-y-solidaria» : List (String × String × Falla) := []
theorem «citas:codigo-organico-monetario-y-financiero→ley-organica-de-economia-popular-y-solidaria» :
    fallasGrupo «ley-organica-de-economia-popular-y-solidaria» «r:codigo-organico-monetario-y-financiero→ley-organica-de-economia-popular-y-solidaria» = «e:codigo-organico-monetario-y-financiero→ley-organica-de-economia-popular-y-solidaria» := by
  decide +kernel

noncomputable def «r:codigo-organico-monetario-y-financiero→ley-organica-de-empresas-publicas» : List RefU := [
  { sitio := "art-159-innum-1", unidad := "", pu := 0 }]
noncomputable def «e:codigo-organico-monetario-y-financiero→ley-organica-de-empresas-publicas» : List (String × String × Falla) := []
theorem «citas:codigo-organico-monetario-y-financiero→ley-organica-de-empresas-publicas» :
    fallasGrupo «ley-organica-de-empresas-publicas» «r:codigo-organico-monetario-y-financiero→ley-organica-de-empresas-publicas» = «e:codigo-organico-monetario-y-financiero→ley-organica-de-empresas-publicas» := by
  decide +kernel

noncomputable def «r:codigo-organico-monetario-y-financiero→ley-organica-de-la-funcion-legislativa» : List RefU := [
  { sitio := "art-16", unidad := "", pu := 0 }]
noncomputable def «e:codigo-organico-monetario-y-financiero→ley-organica-de-la-funcion-legislativa» : List (String × String × Falla) := []
theorem «citas:codigo-organico-monetario-y-financiero→ley-organica-de-la-funcion-legislativa» :
    fallasGrupo «ley-organica-de-la-funcion-legislativa» «r:codigo-organico-monetario-y-financiero→ley-organica-de-la-funcion-legislativa» = «e:codigo-organico-monetario-y-financiero→ley-organica-de-la-funcion-legislativa» := by
  decide +kernel

noncomputable def «r:codigo-organico-monetario-y-financiero→ley-organica-de-proteccion-de-datos-personales» : List RefU := [
  { sitio := "art-255", unidad := "", pu := 0 }]
noncomputable def «e:codigo-organico-monetario-y-financiero→ley-organica-de-proteccion-de-datos-personales» : List (String × String × Falla) := []
theorem «citas:codigo-organico-monetario-y-financiero→ley-organica-de-proteccion-de-datos-personales» :
    fallasGrupo «ley-organica-de-proteccion-de-datos-personales» «r:codigo-organico-monetario-y-financiero→ley-organica-de-proteccion-de-datos-personales» = «e:codigo-organico-monetario-y-financiero→ley-organica-de-proteccion-de-datos-personales» := by
  decide +kernel

noncomputable def «r:codigo-organico-monetario-y-financiero→ley-organica-del-servicio-publico» : List RefU := [
  { sitio := "art-14", unidad := "", pu := 0 },
  { sitio := "art-22", unidad := "", pu := 0 },
  { sitio := "art-259", unidad := "", pu := 0 },
  { sitio := "art-271", unidad := "", pu := 0 },
  { sitio := "art-371", unidad := "", pu := 0 },
  { sitio := "art-380", unidad := "", pu := 0 },
  { sitio := "art-51", unidad := "", pu := 0 },
  { sitio := "art-57-2", unidad := "", pu := 0 },
  { sitio := "art-64", unidad := "", pu := 0 },
  { sitio := "art-65", unidad := "", pu := 0 },
  { sitio := "art-75", unidad := "", pu := 0 },
  { sitio := "art-82", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-decima-septima", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-trigesima-primera", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-vigesima", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-vigesima", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-vigesima", unidad := "", pu := 0 },
  { sitio := "disposicion-transitoria-vigesima-segunda", unidad := "", pu := 0 }]
noncomputable def «e:codigo-organico-monetario-y-financiero→ley-organica-del-servicio-publico» : List (String × String × Falla) := []
theorem «citas:codigo-organico-monetario-y-financiero→ley-organica-del-servicio-publico» :
    fallasGrupo «ley-organica-del-servicio-publico» «r:codigo-organico-monetario-y-financiero→ley-organica-del-servicio-publico» = «e:codigo-organico-monetario-y-financiero→ley-organica-del-servicio-publico» := by
  decide +kernel

noncomputable def «r:codigo-organico-monetario-y-financiero→ley-organica-del-sistema-nacional-de-contratacion-publica» : List RefU := [
  { sitio := "art-149", unidad := "", pu := 0 },
  { sitio := "art-37", unidad := "", pu := 0 },
  { sitio := "libro-iii-ley-general-de-seguros-codific--art-42", unidad := "art-1", pu := 0 },
  { sitio := "libro-iii-ley-general-de-seguros-codific--art-42", unidad := "art-1", pu := 0 }]
noncomputable def «e:codigo-organico-monetario-y-financiero→ley-organica-del-sistema-nacional-de-contratacion-publica» : List (String × String × Falla) := []
theorem «citas:codigo-organico-monetario-y-financiero→ley-organica-del-sistema-nacional-de-contratacion-publica» :
    fallasGrupo «ley-organica-del-sistema-nacional-de-contratacion-publica» «r:codigo-organico-monetario-y-financiero→ley-organica-del-sistema-nacional-de-contratacion-publica» = «e:codigo-organico-monetario-y-financiero→ley-organica-del-sistema-nacional-de-contratacion-publica» := by
  decide +kernel

noncomputable def «r:codigo-tributario→codigo-civil» : List RefU := [
  { sitio := "art-167", unidad := "art-1634", pu := 1637 },
  { sitio := "art-57", unidad := "art-2374", pu := 2377 }]
noncomputable def «e:codigo-tributario→codigo-civil» : List (String × String × Falla) := []
theorem «citas:codigo-tributario→codigo-civil» :
    fallasGrupo «codigo-civil» «r:codigo-tributario→codigo-civil» = «e:codigo-tributario→codigo-civil» := by
  decide +kernel

noncomputable def «r:codigo-tributario→codigo-organico-administrativo» : List RefU := [
  { sitio := "art-74", unidad := "", pu := 0 }]
noncomputable def «e:codigo-tributario→codigo-organico-administrativo» : List (String × String × Falla) := []
theorem «citas:codigo-tributario→codigo-organico-administrativo» :
    fallasGrupo «codigo-organico-administrativo» «r:codigo-tributario→codigo-organico-administrativo» = «e:codigo-tributario→codigo-organico-administrativo» := by
  decide +kernel

noncomputable def «r:codigo-tributario→codigo-organico-general-de-procesos» : List RefU := [
  { sitio := "art-123", unidad := "", pu := 0 },
  { sitio := "art-143", unidad := "", pu := 0 },
  { sitio := "art-158", unidad := "", pu := 0 },
  { sitio := "art-214", unidad := "", pu := 0 },
  { sitio := "art-222-a", unidad := "", pu := 0 },
  { sitio := "art-26", unidad := "", pu := 0 },
  { sitio := "art-290", unidad := "", pu := 0 },
  { sitio := "art-298", unidad := "", pu := 0 },
  { sitio := "art-309", unidad := "", pu := 0 },
  { sitio := "art-56-12", unidad := "", pu := 0 },
  { sitio := "art-56-13", unidad := "", pu := 0 },
  { sitio := "art-56-14", unidad := "", pu := 0 },
  { sitio := "art-56-16", unidad := "", pu := 0 }]
noncomputable def «e:codigo-tributario→codigo-organico-general-de-procesos» : List (String × String × Falla) := []
theorem «citas:codigo-tributario→codigo-organico-general-de-procesos» :
    fallasGrupo «codigo-organico-general-de-procesos» «r:codigo-tributario→codigo-organico-general-de-procesos» = «e:codigo-tributario→codigo-organico-general-de-procesos» := by
  decide +kernel

noncomputable def «r:codigo-tributario→codigo-organico-monetario-y-financiero» : List RefU := [
  { sitio := "art-35", unidad := "", pu := 0 },
  { sitio := "art-35", unidad := "", pu := 0 }]
noncomputable def «e:codigo-tributario→codigo-organico-monetario-y-financiero» : List (String × String × Falla) := []
theorem «citas:codigo-tributario→codigo-organico-monetario-y-financiero» :
    fallasGrupo «codigo-organico-monetario-y-financiero» «r:codigo-tributario→codigo-organico-monetario-y-financiero» = «e:codigo-tributario→codigo-organico-monetario-y-financiero» := by
  decide +kernel

noncomputable def «r:codigo-tributario→codigo-tributario» : List RefU := [
  { sitio := "art-94", unidad := "art-19", pu := 19 },
  { sitio := "art-193", unidad := "art-21", pu := 21 },
  { sitio := "art-98", unidad := "art-24", pu := 24 },
  { sitio := "art-39", unidad := "art-26", pu := 26 },
  { sitio := "art-98", unidad := "art-27", pu := 27 },
  { sitio := "art-212", unidad := "art-37", pu := 44 },
  { sitio := "art-290", unidad := "art-49", pu := 56 },
  { sitio := "art-290", unidad := "art-50", pu := 58 },
  { sitio := "art-152", unidad := "art-51", pu := 59 },
  { sitio := "art-152", unidad := "art-52", pu := 60 },
  { sitio := "art-109", unidad := "art-59", pu := 85 },
  { sitio := "art-111", unidad := "art-60", pu := 86 },
  { sitio := "art-109", unidad := "art-61", pu := 87 },
  { sitio := "art-109", unidad := "art-62", pu := 88 },
  { sitio := "art-115", unidad := "art-64", pu := 90 },
  { sitio := "art-140", unidad := "art-64", pu := 90 },
  { sitio := "art-306", unidad := "art-64", pu := 90 },
  { sitio := "art-140", unidad := "art-65", pu := 91 },
  { sitio := "art-306", unidad := "art-65", pu := 91 },
  { sitio := "art-140", unidad := "art-66", pu := 92 },
  { sitio := "art-306", unidad := "art-66", pu := 92 },
  { sitio := "art-90", unidad := "art-68", pu := 94 },
  { sitio := "art-120", unidad := "art-78", pu := 105 },
  { sitio := "art-120", unidad := "art-79", pu := 106 },
  { sitio := "art-301", unidad := "art-80", pu := 107 },
  { sitio := "art-91-1", unidad := "art-94", pu := 124 },
  { sitio := "art-62", unidad := "art-107", pu := 137 },
  { sitio := "art-307", unidad := "art-115", pu := 147 },
  { sitio := "art-136", unidad := "art-119", pu := 151 },
  { sitio := "art-143-innum-1", unidad := "art-119", pu := 151 },
  { sitio := "art-152", unidad := "art-119", pu := 151 },
  { sitio := "art-56-6", unidad := "art-119", pu := 151 },
  { sitio := "art-132", unidad := "art-127", pu := 159 },
  { sitio := "art-132", unidad := "art-129", pu := 161 },
  { sitio := "art-147", unidad := "art-134", pu := 166 },
  { sitio := "art-145", unidad := "art-143", pu := 175 },
  { sitio := "disposicion-transitoria-unica", unidad := "art-147", pu := 180 },
  { sitio := "art-165", unidad := "art-160", pu := 194 },
  { sitio := "art-154", unidad := "art-164", pu := 198 },
  { sitio := "art-211", unidad := "art-175", pu := 209 },
  { sitio := "art-211", unidad := "art-176", pu := 210 },
  { sitio := "art-298", unidad := "art-176", pu := 210 },
  { sitio := "art-288", unidad := "art-179", pu := 213 },
  { sitio := "art-207", unidad := "art-184", pu := 218 },
  { sitio := "art-298", unidad := "art-191", pu := 225 },
  { sitio := "art-207", unidad := "art-204", pu := 238 },
  { sitio := "art-197", unidad := "art-206", pu := 240 },
  { sitio := "art-298", unidad := "art-209", pu := 243 },
  { sitio := "art-287", unidad := "art-230", pu := 258 },
  { sitio := "art-287", unidad := "art-231", pu := 259 },
  { sitio := "art-287", unidad := "art-232", pu := 260 },
  { sitio := "art-288", unidad := "art-270", pu := 299 }]
noncomputable def «e:codigo-tributario→codigo-tributario» : List (String × String × Falla) := [
  ("art-287", "art-230", .derogado),
  ("art-287", "art-231", .derogado),
  ("art-287", "art-232", .derogado),
  ("art-288", "art-270", .derogado)]
theorem «citas:codigo-tributario→codigo-tributario» :
    fallasGrupo «codigo-tributario» «r:codigo-tributario→codigo-tributario» = «e:codigo-tributario→codigo-tributario» := by
  decide +kernel

noncomputable def «r:codigo-tributario→codigo-tributario·imp» : List RefU := [
  { sitio := "art-305", unidad := "art-26", pu := 26 },
  { sitio := "art-203", unidad := "art-47", pu := 54 },
  { sitio := "art-211", unidad := "art-47", pu := 54 },
  { sitio := "art-211", unidad := "art-48", pu := 55 },
  { sitio := "art-56-7", unidad := "art-56-6", pu := 72 },
  { sitio := "art-172", unidad := "art-57", pu := 83 },
  { sitio := "art-174", unidad := "art-58", pu := 84 },
  { sitio := "art-157", unidad := "art-64", pu := 90 },
  { sitio := "art-157", unidad := "art-65", pu := 91 },
  { sitio := "art-157", unidad := "art-66", pu := 92 },
  { sitio := "art-133", unidad := "art-81", pu := 108 },
  { sitio := "art-137", unidad := "art-81", pu := 108 },
  { sitio := "art-184", unidad := "art-111", pu := 141 },
  { sitio := "art-136", unidad := "art-120", pu := 152 },
  { sitio := "art-132", unidad := "art-131", pu := 163 },
  { sitio := "art-104", unidad := "art-132", pu := 164 },
  { sitio := "art-137", unidad := "art-135", pu := 167 },
  { sitio := "art-145", unidad := "art-143", pu := 175 },
  { sitio := "art-157", unidad := "art-149", pu := 183 },
  { sitio := "art-157", unidad := "art-150", pu := 184 },
  { sitio := "art-155", unidad := "art-153", pu := 187 },
  { sitio := "art-162", unidad := "art-157", pu := 191 },
  { sitio := "art-157", unidad := "art-160", pu := 194 },
  { sitio := "art-193", unidad := "art-161", pu := 195 },
  { sitio := "art-211", unidad := "art-162", pu := 196 },
  { sitio := "art-193", unidad := "art-173", pu := 207 },
  { sitio := "art-286", unidad := "art-177", pu := 211 },
  { sitio := "art-202", unidad := "art-184", pu := 218 },
  { sitio := "art-204", unidad := "art-184", pu := 218 },
  { sitio := "art-207", unidad := "art-191", pu := 225 },
  { sitio := "art-208", unidad := "art-191", pu := 225 },
  { sitio := "art-202", unidad := "art-209", pu := 243 },
  { sitio := "art-279", unidad := "art-214", pu := 247 },
  { sitio := "art-302", unidad := "art-216", pu := 248 },
  { sitio := "art-307", unidad := "art-221", pu := 251 },
  { sitio := "art-306", unidad := "art-229", pu := 257 },
  { sitio := "art-56", unidad := "art-247", pu := 276 },
  { sitio := "art-176", unidad := "art-248", pu := 277 },
  { sitio := "art-308", unidad := "art-278", pu := 307 },
  { sitio := "art-295", unidad := "art-290", pu := 319 },
  { sitio := "art-279", unidad := "art-215", pu := 392 }]
noncomputable def «e:codigo-tributario→codigo-tributario·imp» : List (String × String × Falla) := [
  ("art-307", "art-221", .derogado),
  ("art-306", "art-229", .derogado),
  ("art-56", "art-247", .derogado),
  ("art-176", "art-248", .derogado),
  ("art-308", "art-278", .derogado),
  ("art-279", "art-215", .inexistente)]
theorem «citas:codigo-tributario→codigo-tributario·imp» :
    fallasGrupo «codigo-tributario» «r:codigo-tributario→codigo-tributario·imp» = «e:codigo-tributario→codigo-tributario·imp» := by
  decide +kernel

noncomputable def «r:codigo-tributario→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-30-2", unidad := "", pu := 0 }]
noncomputable def «e:codigo-tributario→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:codigo-tributario→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:codigo-tributario→constitucion-de-la-republica-del-ecuador» = «e:codigo-tributario→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:codigo-tributario→ley-de-arbitraje-y-mediacion» : List RefU := [
  { sitio := "art-56-8", unidad := "", pu := 0 },
  { sitio := "art-56-8", unidad := "", pu := 0 }]
noncomputable def «e:codigo-tributario→ley-de-arbitraje-y-mediacion» : List (String × String × Falla) := []
theorem «citas:codigo-tributario→ley-de-arbitraje-y-mediacion» :
    fallasGrupo «ley-de-arbitraje-y-mediacion» «r:codigo-tributario→ley-de-arbitraje-y-mediacion» = «e:codigo-tributario→ley-de-arbitraje-y-mediacion» := by
  decide +kernel

noncomputable def «r:codigo-tributario→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» : List RefU := [
  { sitio := "art-107", unidad := "art-56", pu := 58 }]
noncomputable def «e:codigo-tributario→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» : List (String × String × Falla) := []
theorem «citas:codigo-tributario→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» :
    fallasGrupo «ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» «r:codigo-tributario→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» = «e:codigo-tributario→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» := by
  decide +kernel

noncomputable def «r:codigo-tributario→ley-de-regimen-tributario-interno» : List RefU := [
  { sitio := "art-92", unidad := "art-24", pu := 49 },
  { sitio := "art-92", unidad := "art-25", pu := 50 }]
noncomputable def «e:codigo-tributario→ley-de-regimen-tributario-interno» : List (String × String × Falla) := []
theorem «citas:codigo-tributario→ley-de-regimen-tributario-interno» :
    fallasGrupo «ley-de-regimen-tributario-interno» «r:codigo-tributario→ley-de-regimen-tributario-interno» = «e:codigo-tributario→ley-de-regimen-tributario-interno» := by
  decide +kernel

noncomputable def «r:codigo-tributario→ley-notarial» : List RefU := [
  { sitio := "art-143", unidad := "art-47", pu := 52 },
  { sitio := "art-143", unidad := "art-48", pu := 53 }]
noncomputable def «e:codigo-tributario→ley-notarial» : List (String × String × Falla) := []
theorem «citas:codigo-tributario→ley-notarial» :
    fallasGrupo «ley-notarial» «r:codigo-tributario→ley-notarial» = «e:codigo-tributario→ley-notarial» := by
  decide +kernel

noncomputable def «r:codigo-tributario→ley-organica-de-empresas-publicas» : List RefU := [
  { sitio := "art-35", unidad := "", pu := 0 }]
noncomputable def «e:codigo-tributario→ley-organica-de-empresas-publicas» : List (String × String × Falla) := []
theorem «citas:codigo-tributario→ley-organica-de-empresas-publicas» :
    fallasGrupo «ley-organica-de-empresas-publicas» «r:codigo-tributario→ley-organica-de-empresas-publicas» = «e:codigo-tributario→ley-organica-de-empresas-publicas» := by
  decide +kernel

noncomputable def «r:codigo-tributario→ley-organica-del-servicio-publico» : List RefU := [
  { sitio := "art-103", unidad := "", pu := 0 },
  { sitio := "art-30-1", unidad := "", pu := 0 }]
noncomputable def «e:codigo-tributario→ley-organica-del-servicio-publico» : List (String × String × Falla) := []
theorem «citas:codigo-tributario→ley-organica-del-servicio-publico» :
    fallasGrupo «ley-organica-del-servicio-publico» «r:codigo-tributario→ley-organica-del-servicio-publico» = «e:codigo-tributario→ley-organica-del-servicio-publico» := by
  decide +kernel

noncomputable def «r:constitucion-de-la-republica-del-ecuador→codigo-del-trabajo» : List RefU := [
  { sitio := "art-229", unidad := "", pu := 0 },
  { sitio := "art-326", unidad := "", pu := 0 }]
noncomputable def «e:constitucion-de-la-republica-del-ecuador→codigo-del-trabajo» : List (String × String × Falla) := []
theorem «citas:constitucion-de-la-republica-del-ecuador→codigo-del-trabajo» :
    fallasGrupo «codigo-del-trabajo» «r:constitucion-de-la-republica-del-ecuador→codigo-del-trabajo» = «e:constitucion-de-la-republica-del-ecuador→codigo-del-trabajo» := by
  decide +kernel

noncomputable def «r:constitucion-de-la-republica-del-ecuador→codigo-organico-de-la-funcion-judicial» : List RefU := [
  { sitio := "regimen-de-transicion--art-20", unidad := "", pu := 0 }]
noncomputable def «e:constitucion-de-la-republica-del-ecuador→codigo-organico-de-la-funcion-judicial» : List (String × String × Falla) := []
theorem «citas:constitucion-de-la-republica-del-ecuador→codigo-organico-de-la-funcion-judicial» :
    fallasGrupo «codigo-organico-de-la-funcion-judicial» «r:constitucion-de-la-republica-del-ecuador→codigo-organico-de-la-funcion-judicial» = «e:constitucion-de-la-republica-del-ecuador→codigo-organico-de-la-funcion-judicial» := by
  decide +kernel

noncomputable def «r:constitucion-de-la-republica-del-ecuador→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "regimen-de-transicion--art-20", unidad := "art-179", pu := 178 }]
noncomputable def «e:constitucion-de-la-republica-del-ecuador→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:constitucion-de-la-republica-del-ecuador→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:constitucion-de-la-republica-del-ecuador→constitucion-de-la-republica-del-ecuador» = «e:constitucion-de-la-republica-del-ecuador→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:constitucion-de-la-republica-del-ecuador→constitucion-de-la-republica-del-ecuador·imp» : List RefU := [
  { sitio := "disposicion-general-primera", unidad := "art-2", pu := 1 },
  { sitio := "disposicion-general-primera", unidad := "art-4", pu := 3 },
  { sitio := "disposicion-general-primera", unidad := "disposicion-transitoria-segunda", pu := 445 }]
noncomputable def «e:constitucion-de-la-republica-del-ecuador→constitucion-de-la-republica-del-ecuador·imp» : List (String × String × Falla) := []
theorem «citas:constitucion-de-la-republica-del-ecuador→constitucion-de-la-republica-del-ecuador·imp» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:constitucion-de-la-republica-del-ecuador→constitucion-de-la-republica-del-ecuador·imp» = «e:constitucion-de-la-republica-del-ecuador→constitucion-de-la-republica-del-ecuador·imp» := by
  decide +kernel

noncomputable def «r:decreto-ley-de-urgencia-economica-de-creacion-del-impuesto-redimi→codigo-tributario» : List RefU := [
  { sitio := "art-11", unidad := "", pu := 0 },
  { sitio := "art-12", unidad := "", pu := 0 }]
noncomputable def «e:decreto-ley-de-urgencia-economica-de-creacion-del-impuesto-redimi→codigo-tributario» : List (String × String × Falla) := []
theorem «citas:decreto-ley-de-urgencia-economica-de-creacion-del-impuesto-redimi→codigo-tributario» :
    fallasGrupo «codigo-tributario» «r:decreto-ley-de-urgencia-economica-de-creacion-del-impuesto-redimi→codigo-tributario» = «e:decreto-ley-de-urgencia-economica-de-creacion-del-impuesto-redimi→codigo-tributario» := by
  decide +kernel

noncomputable def «r:ley-constitutiva-de-la-direccion-de-industria-aeronautica-de-la-f→ley-de-companias» : List RefU := [
  { sitio := "art-7", unidad := "", pu := 0 }]
noncomputable def «e:ley-constitutiva-de-la-direccion-de-industria-aeronautica-de-la-f→ley-de-companias» : List (String × String × Falla) := []
theorem «citas:ley-constitutiva-de-la-direccion-de-industria-aeronautica-de-la-f→ley-de-companias» :
    fallasGrupo «ley-de-companias» «r:ley-constitutiva-de-la-direccion-de-industria-aeronautica-de-la-f→ley-de-companias» = «e:ley-constitutiva-de-la-direccion-de-industria-aeronautica-de-la-f→ley-de-companias» := by
  decide +kernel

noncomputable def «r:ley-de-amparo-laboral-de-la-mujer→ley-de-amparo-laboral-de-la-mujer» : List RefU := [
  { sitio := "art-5", unidad := "art-1", pu := 0 }]
noncomputable def «e:ley-de-amparo-laboral-de-la-mujer→ley-de-amparo-laboral-de-la-mujer» : List (String × String × Falla) := []
theorem «citas:ley-de-amparo-laboral-de-la-mujer→ley-de-amparo-laboral-de-la-mujer» :
    fallasGrupo «ley-de-amparo-laboral-de-la-mujer» «r:ley-de-amparo-laboral-de-la-mujer→ley-de-amparo-laboral-de-la-mujer» = «e:ley-de-amparo-laboral-de-la-mujer→ley-de-amparo-laboral-de-la-mujer» := by
  decide +kernel

noncomputable def «r:ley-de-aprovisionamiento-y-utilizacion-de-sangre-y-sus-derivados→ley-organica-de-salud» : List RefU := [
  { sitio := "art-2", unidad := "art-79", pu := 83 }]
noncomputable def «e:ley-de-aprovisionamiento-y-utilizacion-de-sangre-y-sus-derivados→ley-organica-de-salud» : List (String × String × Falla) := []
theorem «citas:ley-de-aprovisionamiento-y-utilizacion-de-sangre-y-sus-derivados→ley-organica-de-salud» :
    fallasGrupo «ley-organica-de-salud» «r:ley-de-aprovisionamiento-y-utilizacion-de-sangre-y-sus-derivados→ley-organica-de-salud» = «e:ley-de-aprovisionamiento-y-utilizacion-de-sangre-y-sus-derivados→ley-organica-de-salud» := by
  decide +kernel

noncomputable def «r:ley-de-arbitraje-y-mediacion→codigo-civil» : List RefU := [
  { sitio := "art-37", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-arbitraje-y-mediacion→codigo-civil» : List (String × String × Falla) := []
theorem «citas:ley-de-arbitraje-y-mediacion→codigo-civil» :
    fallasGrupo «codigo-civil» «r:ley-de-arbitraje-y-mediacion→codigo-civil» = «e:ley-de-arbitraje-y-mediacion→codigo-civil» := by
  decide +kernel

noncomputable def «r:ley-de-arbitraje-y-mediacion→codigo-de-la-ninez-y-adolescencia» : List RefU := [
  { sitio := "art-47", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-arbitraje-y-mediacion→codigo-de-la-ninez-y-adolescencia» : List (String × String × Falla) := []
theorem «citas:ley-de-arbitraje-y-mediacion→codigo-de-la-ninez-y-adolescencia» :
    fallasGrupo «codigo-de-la-ninez-y-adolescencia» «r:ley-de-arbitraje-y-mediacion→codigo-de-la-ninez-y-adolescencia» = «e:ley-de-arbitraje-y-mediacion→codigo-de-la-ninez-y-adolescencia» := by
  decide +kernel

noncomputable def «r:ley-de-arbitraje-y-mediacion→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-42", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-arbitraje-y-mediacion→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-de-arbitraje-y-mediacion→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-de-arbitraje-y-mediacion→constitucion-de-la-republica-del-ecuador» = «e:ley-de-arbitraje-y-mediacion→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-de-arbitraje-y-mediacion→ley-de-arbitraje-y-mediacion» : List RefU := [
  { sitio := "art-28", unidad := "art-26", pu := 25 }]
noncomputable def «e:ley-de-arbitraje-y-mediacion→ley-de-arbitraje-y-mediacion» : List (String × String × Falla) := []
theorem «citas:ley-de-arbitraje-y-mediacion→ley-de-arbitraje-y-mediacion» :
    fallasGrupo «ley-de-arbitraje-y-mediacion» «r:ley-de-arbitraje-y-mediacion→ley-de-arbitraje-y-mediacion» = «e:ley-de-arbitraje-y-mediacion→ley-de-arbitraje-y-mediacion» := by
  decide +kernel

noncomputable def «r:ley-de-arbitraje-y-mediacion→ley-de-arbitraje-y-mediacion·imp» : List RefU := [
  { sitio := "art-20", unidad := "art-16", pu := 15 },
  { sitio := "art-20", unidad := "art-16", pu := 15 },
  { sitio := "art-21", unidad := "art-16", pu := 15 },
  { sitio := "art-11", unidad := "art-17", pu := 16 },
  { sitio := "art-18", unidad := "art-40", pu := 39 }]
noncomputable def «e:ley-de-arbitraje-y-mediacion→ley-de-arbitraje-y-mediacion·imp» : List (String × String × Falla) := []
theorem «citas:ley-de-arbitraje-y-mediacion→ley-de-arbitraje-y-mediacion·imp» :
    fallasGrupo «ley-de-arbitraje-y-mediacion» «r:ley-de-arbitraje-y-mediacion→ley-de-arbitraje-y-mediacion·imp» = «e:ley-de-arbitraje-y-mediacion→ley-de-arbitraje-y-mediacion·imp» := by
  decide +kernel

noncomputable def «r:ley-de-armas-municiones-explosivos-y-materiales-relacionados→codigo-organico-de-la-produccion-comercio-e-inversiones» : List RefU := [
  { sitio := "art-39", unidad := "art-50", pu := 61 },
  { sitio := "art-39", unidad := "art-50-10", pu := 71 }]
noncomputable def «e:ley-de-armas-municiones-explosivos-y-materiales-relacionados→codigo-organico-de-la-produccion-comercio-e-inversiones» : List (String × String × Falla) := []
theorem «citas:ley-de-armas-municiones-explosivos-y-materiales-relacionados→codigo-organico-de-la-produccion-comercio-e-inversiones» :
    fallasGrupo «codigo-organico-de-la-produccion-comercio-e-inversiones» «r:ley-de-armas-municiones-explosivos-y-materiales-relacionados→codigo-organico-de-la-produccion-comercio-e-inversiones» = «e:ley-de-armas-municiones-explosivos-y-materiales-relacionados→codigo-organico-de-la-produccion-comercio-e-inversiones» := by
  decide +kernel

noncomputable def «r:ley-de-armas-municiones-explosivos-y-materiales-relacionados→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» : List RefU := [
  { sitio := "art-30", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-armas-municiones-explosivos-y-materiales-relacionados→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» : List (String × String × Falla) := []
theorem «citas:ley-de-armas-municiones-explosivos-y-materiales-relacionados→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» :
    fallasGrupo «codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» «r:ley-de-armas-municiones-explosivos-y-materiales-relacionados→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» = «e:ley-de-armas-municiones-explosivos-y-materiales-relacionados→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» := by
  decide +kernel

noncomputable def «r:ley-de-armas-municiones-explosivos-y-materiales-relacionados→codigo-organico-integral-penal» : List RefU := [
  { sitio := "art-5", unidad := "", pu := 0 },
  { sitio := "art-5", unidad := "", pu := 0 },
  { sitio := "art-77", unidad := "", pu := 0 },
  { sitio := "art-77", unidad := "", pu := 0 },
  { sitio := "art-78", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-armas-municiones-explosivos-y-materiales-relacionados→codigo-organico-integral-penal» : List (String × String × Falla) := []
theorem «citas:ley-de-armas-municiones-explosivos-y-materiales-relacionados→codigo-organico-integral-penal» :
    fallasGrupo «codigo-organico-integral-penal» «r:ley-de-armas-municiones-explosivos-y-materiales-relacionados→codigo-organico-integral-penal» = «e:ley-de-armas-municiones-explosivos-y-materiales-relacionados→codigo-organico-integral-penal» := by
  decide +kernel

noncomputable def «r:ley-de-armas-municiones-explosivos-y-materiales-relacionados→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-4", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-armas-municiones-explosivos-y-materiales-relacionados→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-de-armas-municiones-explosivos-y-materiales-relacionados→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-de-armas-municiones-explosivos-y-materiales-relacionados→constitucion-de-la-republica-del-ecuador» = «e:ley-de-armas-municiones-explosivos-y-materiales-relacionados→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-de-armas-municiones-explosivos-y-materiales-relacionados→ley-organica-de-la-defensa-nacional» : List RefU := [
  { sitio := "art-9", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-armas-municiones-explosivos-y-materiales-relacionados→ley-organica-de-la-defensa-nacional» : List (String × String × Falla) := []
theorem «citas:ley-de-armas-municiones-explosivos-y-materiales-relacionados→ley-organica-de-la-defensa-nacional» :
    fallasGrupo «ley-organica-de-la-defensa-nacional» «r:ley-de-armas-municiones-explosivos-y-materiales-relacionados→ley-organica-de-la-defensa-nacional» = «e:ley-de-armas-municiones-explosivos-y-materiales-relacionados→ley-organica-de-la-defensa-nacional» := by
  decide +kernel

noncomputable def «r:ley-de-camaras-de-comercio→codigo-de-comercio» : List RefU := [
  { sitio := "art-22", unidad := "", pu := 0 },
  { sitio := "art-31", unidad := "", pu := 0 },
  { sitio := "art-8", unidad := "art-3", pu := 2 }]
noncomputable def «e:ley-de-camaras-de-comercio→codigo-de-comercio» : List (String × String × Falla) := []
theorem «citas:ley-de-camaras-de-comercio→codigo-de-comercio» :
    fallasGrupo «codigo-de-comercio» «r:ley-de-camaras-de-comercio→codigo-de-comercio» = «e:ley-de-camaras-de-comercio→codigo-de-comercio» := by
  decide +kernel

noncomputable def «r:ley-de-camaras-de-comercio→ley-de-camaras-de-comercio» : List RefU := [
  { sitio := "disposicion-transitoria-cuarta", unidad := "art-1", pu := 0 }]
noncomputable def «e:ley-de-camaras-de-comercio→ley-de-camaras-de-comercio» : List (String × String × Falla) := []
theorem «citas:ley-de-camaras-de-comercio→ley-de-camaras-de-comercio» :
    fallasGrupo «ley-de-camaras-de-comercio» «r:ley-de-camaras-de-comercio→ley-de-camaras-de-comercio» = «e:ley-de-camaras-de-comercio→ley-de-camaras-de-comercio» := by
  decide +kernel

noncomputable def «r:ley-de-camaras-de-mineria-del-ecuador→ley-de-camaras-de-mineria-del-ecuador·imp» : List RefU := [
  { sitio := "art-5", unidad := "art-2", pu := 1 }]
noncomputable def «e:ley-de-camaras-de-mineria-del-ecuador→ley-de-camaras-de-mineria-del-ecuador·imp» : List (String × String × Falla) := [
  ("art-5", "art-2", .inconstitucional)]
theorem «citas:ley-de-camaras-de-mineria-del-ecuador→ley-de-camaras-de-mineria-del-ecuador·imp» :
    fallasGrupo «ley-de-camaras-de-mineria-del-ecuador» «r:ley-de-camaras-de-mineria-del-ecuador→ley-de-camaras-de-mineria-del-ecuador·imp» = «e:ley-de-camaras-de-mineria-del-ecuador→ley-de-camaras-de-mineria-del-ecuador·imp» := by
  decide +kernel

noncomputable def «r:ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "disposicion-transitoria-segunda", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional→constitucion-de-la-republica-del-ecuador» = «e:ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional→ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional» : List RefU := [
  { sitio := "art-1", unidad := "art-6", pu := 5 }]
noncomputable def «e:ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional→ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional» : List (String × String × Falla) := [
  ("art-1", "art-6", .inconstitucional)]
theorem «citas:ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional→ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional» :
    fallasGrupo «ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional» «r:ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional→ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional» = «e:ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional→ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional» := by
  decide +kernel

noncomputable def «r:ley-de-centros-agricolas-camaras-de-agricultura-y-asociaciones-de-productores→codigo-civil» : List RefU := [
  { sitio := "art-1", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-centros-agricolas-camaras-de-agricultura-y-asociaciones-de-productores→codigo-civil» : List (String × String × Falla) := []
theorem «citas:ley-de-centros-agricolas-camaras-de-agricultura-y-asociaciones-de-productores→codigo-civil» :
    fallasGrupo «codigo-civil» «r:ley-de-centros-agricolas-camaras-de-agricultura-y-asociaciones-de-productores→codigo-civil» = «e:ley-de-centros-agricolas-camaras-de-agricultura-y-asociaciones-de-productores→codigo-civil» := by
  decide +kernel

noncomputable def «r:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-12-2", unidad := "art-225", pu := 224 }]
noncomputable def «e:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→constitucion-de-la-republica-del-ecuador» = «e:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» : List RefU := [
  { sitio := "art-32", unidad := "art-9", pu := 8 },
  { sitio := "art-24", unidad := "art-19", pu := 21 },
  { sitio := "art-7", unidad := "art-29", pu := 31 }]
noncomputable def «e:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» : List (String × String × Falla) := [
  ("art-32", "art-9", .derogado)]
theorem «citas:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» :
    fallasGrupo «ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» «r:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» = «e:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» := by
  decide +kernel

noncomputable def «r:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos·imp» : List RefU := [
  { sitio := "disposicion-transitoria-segunda", unidad := "art-57", pu := 72 }]
noncomputable def «e:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos·imp» : List (String × String × Falla) := [
  ("disposicion-transitoria-segunda", "art-57", .inexistente)]
theorem «citas:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos·imp» :
    fallasGrupo «ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» «r:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos·imp» = «e:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos·imp» := by
  decide +kernel

noncomputable def «r:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→ley-organica-de-defensa-del-consumidor» : List RefU := [
  { sitio := "art-31", unidad := "", pu := 0 },
  { sitio := "art-34", unidad := "", pu := 0 },
  { sitio := "art-47", unidad := "", pu := 0 },
  { sitio := "art-50", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→ley-organica-de-defensa-del-consumidor» : List (String × String × Falla) := []
theorem «citas:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→ley-organica-de-defensa-del-consumidor» :
    fallasGrupo «ley-organica-de-defensa-del-consumidor» «r:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→ley-organica-de-defensa-del-consumidor» = «e:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→ley-organica-de-defensa-del-consumidor» := by
  decide +kernel

noncomputable def «r:ley-de-companias→codigo-civil» : List RefU := [
  { sitio := "art-1", unidad := "", pu := 0 },
  { sitio := "art-10", unidad := "", pu := 0 },
  { sitio := "art-188", unidad := "", pu := 0 },
  { sitio := "art-216-7", unidad := "", pu := 0 },
  { sitio := "art-261-2", unidad := "", pu := 0 },
  { sitio := "art-262-3", unidad := "", pu := 0 },
  { sitio := "art-262-5", unidad := "", pu := 0 },
  { sitio := "art-317-innum-80", unidad := "", pu := 0 },
  { sitio := "art-367", unidad := "", pu := 0 },
  { sitio := "art-386", unidad := "", pu := 0 },
  { sitio := "art-395", unidad := "", pu := 0 },
  { sitio := "art-395", unidad := "", pu := 0 },
  { sitio := "art-406", unidad := "", pu := 0 },
  { sitio := "art-406", unidad := "", pu := 0 },
  { sitio := "art-414", unidad := "", pu := 0 },
  { sitio := "art-414-24", unidad := "", pu := 0 },
  { sitio := "art-207", unidad := "art-11", pu := 10 },
  { sitio := "art-9", unidad := "art-494", pu := 497 },
  { sitio := "art-406", unidad := "art-568", pu := 571 },
  { sitio := "art-317-innum-64", unidad := "art-1358", pu := 1361 },
  { sitio := "art-414-19", unidad := "art-1358", pu := 1361 },
  { sitio := "art-235", unidad := "art-1561", pu := 1564 },
  { sitio := "art-29-1", unidad := "art-2019", pu := 2022 },
  { sitio := "art-395", unidad := "art-2374", pu := 2377 },
  { sitio := "art-450", unidad := "art-2398", pu := 2401 }]
noncomputable def «e:ley-de-companias→codigo-civil» : List (String × String × Falla) := []
theorem «citas:ley-de-companias→codigo-civil» :
    fallasGrupo «codigo-civil» «r:ley-de-companias→codigo-civil» = «e:ley-de-companias→codigo-civil» := by
  decide +kernel

noncomputable def «r:ley-de-companias→codigo-de-comercio» : List RefU := [
  { sitio := "art-1", unidad := "", pu := 0 },
  { sitio := "art-10", unidad := "", pu := 0 },
  { sitio := "art-132", unidad := "", pu := 0 },
  { sitio := "art-258", unidad := "", pu := 0 },
  { sitio := "art-263", unidad := "", pu := 0 },
  { sitio := "art-317-innum-80", unidad := "", pu := 0 },
  { sitio := "art-343", unidad := "", pu := 0 },
  { sitio := "art-414-17", unidad := "", pu := 0 },
  { sitio := "art-414-17", unidad := "", pu := 0 },
  { sitio := "art-414-17", unidad := "", pu := 0 },
  { sitio := "art-42", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-companias→codigo-de-comercio» : List (String × String × Falla) := []
theorem «citas:ley-de-companias→codigo-de-comercio» :
    fallasGrupo «codigo-de-comercio» «r:ley-de-companias→codigo-de-comercio» = «e:ley-de-companias→codigo-de-comercio» := by
  decide +kernel

noncomputable def «r:ley-de-companias→codigo-del-trabajo» : List RefU := [
  { sitio := "art-386", unidad := "art-36", pu := 42 },
  { sitio := "art-229", unidad := "art-95", pu := 108 }]
noncomputable def «e:ley-de-companias→codigo-del-trabajo» : List (String × String × Falla) := []
theorem «citas:ley-de-companias→codigo-del-trabajo» :
    fallasGrupo «codigo-del-trabajo» «r:ley-de-companias→codigo-del-trabajo» = «e:ley-de-companias→codigo-del-trabajo» := by
  decide +kernel

noncomputable def «r:ley-de-companias→codigo-organico-administrativo» : List RefU := [
  { sitio := "art-216-6", unidad := "", pu := 0 },
  { sitio := "art-317-innum-45", unidad := "", pu := 0 },
  { sitio := "art-317-innum-9", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-companias→codigo-organico-administrativo» : List (String × String × Falla) := []
theorem «citas:ley-de-companias→codigo-organico-administrativo» :
    fallasGrupo «codigo-organico-administrativo» «r:ley-de-companias→codigo-organico-administrativo» = «e:ley-de-companias→codigo-organico-administrativo» := by
  decide +kernel

noncomputable def «r:ley-de-companias→codigo-organico-general-de-procesos» : List RefU := [
  { sitio := "art-216-6", unidad := "", pu := 0 },
  { sitio := "art-249-1", unidad := "", pu := 0 },
  { sitio := "art-249-3", unidad := "", pu := 0 },
  { sitio := "art-31", unidad := "", pu := 0 },
  { sitio := "art-31", unidad := "", pu := 0 },
  { sitio := "art-403", unidad := "", pu := 0 },
  { sitio := "art-412", unidad := "", pu := 0 },
  { sitio := "art-429-15", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-companias→codigo-organico-general-de-procesos» : List (String × String × Falla) := []
theorem «citas:ley-de-companias→codigo-organico-general-de-procesos» :
    fallasGrupo «codigo-organico-general-de-procesos» «r:ley-de-companias→codigo-organico-general-de-procesos» = «e:ley-de-companias→codigo-organico-general-de-procesos» := by
  decide +kernel

noncomputable def «r:ley-de-companias→codigo-organico-integral-penal» : List RefU := [
  { sitio := "art-272-14", unidad := "", pu := 0 },
  { sitio := "art-388", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-companias→codigo-organico-integral-penal» : List (String × String × Falla) := []
theorem «citas:ley-de-companias→codigo-organico-integral-penal» :
    fallasGrupo «codigo-organico-integral-penal» «r:ley-de-companias→codigo-organico-integral-penal» = «e:ley-de-companias→codigo-organico-integral-penal» := by
  decide +kernel

noncomputable def «r:ley-de-companias→codigo-organico-monetario-y-financiero» : List RefU := [
  { sitio := "art-155", unidad := "", pu := 0 },
  { sitio := "art-185", unidad := "", pu := 0 },
  { sitio := "art-20-innum-1", unidad := "", pu := 0 },
  { sitio := "art-354", unidad := "", pu := 0 },
  { sitio := "art-358", unidad := "", pu := 0 },
  { sitio := "art-431", unidad := "", pu := 0 },
  { sitio := "art-432", unidad := "", pu := 0 },
  { sitio := "art-456", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-companias→codigo-organico-monetario-y-financiero» : List (String × String × Falla) := []
theorem «citas:ley-de-companias→codigo-organico-monetario-y-financiero» :
    fallasGrupo «codigo-organico-monetario-y-financiero» «r:ley-de-companias→codigo-organico-monetario-y-financiero» = «e:ley-de-companias→codigo-organico-monetario-y-financiero» := by
  decide +kernel

noncomputable def «r:ley-de-companias→codigo-tributario» : List RefU := [
  { sitio := "art-382-c", unidad := "", pu := 0 },
  { sitio := "art-414-5", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-companias→codigo-tributario» : List (String × String × Falla) := []
theorem «citas:ley-de-companias→codigo-tributario» :
    fallasGrupo «codigo-tributario» «r:ley-de-companias→codigo-tributario» = «e:ley-de-companias→codigo-tributario» := by
  decide +kernel

noncomputable def «r:ley-de-companias→constitucion-de-la-republica-del-ecuador» : List RefU := [
  { sitio := "art-3", unidad := "", pu := 0 },
  { sitio := "art-3", unidad := "", pu := 0 },
  { sitio := "art-329-innum-12", unidad := "", pu := 0 },
  { sitio := "art-436", unidad := "", pu := 0 },
  { sitio := "art-458", unidad := "", pu := 0 },
  { sitio := "disposicion-general-octava", unidad := "art-225", pu := 224 }]
noncomputable def «e:ley-de-companias→constitucion-de-la-republica-del-ecuador» : List (String × String × Falla) := []
theorem «citas:ley-de-companias→constitucion-de-la-republica-del-ecuador» :
    fallasGrupo «constitucion-de-la-republica-del-ecuador» «r:ley-de-companias→constitucion-de-la-republica-del-ecuador» = «e:ley-de-companias→constitucion-de-la-republica-del-ecuador» := by
  decide +kernel

noncomputable def «r:ley-de-companias→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» : List RefU := [
  { sitio := "art-317-innum-77", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-companias→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» : List (String × String × Falla) := []
theorem «citas:ley-de-companias→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» :
    fallasGrupo «ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» «r:ley-de-companias→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» = «e:ley-de-companias→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos» := by
  decide +kernel

noncomputable def «r:ley-de-companias→ley-de-companias» : List RefU := [
  { sitio := "art-329-innum-4", unidad := "art-3", pu := 2 },
  { sitio := "art-8", unidad := "art-6", pu := 5 },
  { sitio := "art-25", unidad := "art-15", pu := 14 },
  { sitio := "art-317-innum-78", unidad := "art-15", pu := 14 },
  { sitio := "art-31", unidad := "art-17", pu := 16 },
  { sitio := "art-317-innum-75", unidad := "art-17", pu := 16 },
  { sitio := "art-353", unidad := "art-17", pu := 16 },
  { sitio := "art-440", unidad := "art-17", pu := 16 },
  { sitio := "art-441", unidad := "art-17", pu := 16 },
  { sitio := "art-443", unidad := "art-17", pu := 16 },
  { sitio := "art-317-innum-75", unidad := "art-17-a", pu := 17 },
  { sitio := "art-317-innum-75", unidad := "art-17-b", pu := 18 },
  { sitio := "art-131", unidad := "art-20", pu := 21 },
  { sitio := "art-20", unidad := "art-20", pu := 21 },
  { sitio := "art-236", unidad := "art-20", pu := 21 },
  { sitio := "art-263", unidad := "art-20", pu := 21 },
  { sitio := "art-300", unidad := "art-20", pu := 21 },
  { sitio := "art-317-innum-59", unidad := "art-20", pu := 21 },
  { sitio := "art-317-innum-67", unidad := "art-20", pu := 21 },
  { sitio := "art-324", unidad := "art-20", pu := 21 },
  { sitio := "art-377", unidad := "art-20", pu := 21 },
  { sitio := "art-438", unidad := "art-20", pu := 21 },
  { sitio := "art-443", unidad := "art-20", pu := 21 },
  { sitio := "art-20", unidad := "art-23", pu := 25 },
  { sitio := "art-300", unidad := "art-23", pu := 25 },
  { sitio := "art-324", unidad := "art-23", pu := 25 },
  { sitio := "art-443", unidad := "art-23", pu := 25 },
  { sitio := "art-160", unidad := "art-33", pu := 38 },
  { sitio := "art-17", unidad := "art-33", pu := 38 },
  { sitio := "art-371", unidad := "art-33", pu := 38 },
  { sitio := "art-419", unidad := "art-33", pu := 38 },
  { sitio := "art-56", unidad := "art-54", pu := 59 },
  { sitio := "art-115", unidad := "art-82", pu := 87 },
  { sitio := "art-118", unidad := "art-82", pu := 87 },
  { sitio := "art-221-innum-1", unidad := "art-82", pu := 87 },
  { sitio := "art-317-innum-69", unidad := "art-82", pu := 87 },
  { sitio := "art-115", unidad := "art-83", pu := 88 },
  { sitio := "art-221-innum-1", unidad := "art-83", pu := 88 },
  { sitio := "art-137", unidad := "art-103", pu := 108 },
  { sitio := "art-92", unidad := "art-113", pu := 122 },
  { sitio := "art-131", unidad := "art-115", pu := 125 },
  { sitio := "art-131", unidad := "art-115", pu := 125 },
  { sitio := "art-133", unidad := "art-124", pu := 134 },
  { sitio := "art-133", unidad := "art-125", pu := 135 },
  { sitio := "art-262-6", unidad := "art-125", pu := 135 },
  { sitio := "art-256", unidad := "art-126", pu := 136 },
  { sitio := "art-133", unidad := "art-128", pu := 138 },
  { sitio := "art-133", unidad := "art-131", pu := 141 },
  { sitio := "art-150", unidad := "art-147", pu := 161 },
  { sitio := "art-181", unidad := "art-175", pu := 192 },
  { sitio := "art-333-1", unidad := "art-192", pu := 216 },
  { sitio := "art-199", unidad := "art-199-2", pu := 225 },
  { sitio := "art-298", unidad := "art-209", pu := 236 },
  { sitio := "art-317-innum-68", unidad := "art-211", pu := 238 },
  { sitio := "art-284", unidad := "art-213", pu := 240 },
  { sitio := "art-216-7", unidad := "art-215", pu := 242 },
  { sitio := "art-216-7", unidad := "art-215", pu := 242 },
  { sitio := "art-249", unidad := "art-215", pu := 242 },
  { sitio := "art-248", unidad := "art-215-1", pu := 243 },
  { sitio := "art-216-7", unidad := "art-216-1", pu := 245 },
  { sitio := "art-167", unidad := "art-218", pu := 253 },
  { sitio := "art-115", unidad := "art-219", pu := 254 },
  { sitio := "art-199-1", unidad := "art-219", pu := 254 },
  { sitio := "art-207", unidad := "art-221", pu := 256 },
  { sitio := "art-263", unidad := "art-221", pu := 256 },
  { sitio := "art-263", unidad := "art-221", pu := 256 },
  { sitio := "art-119", unidad := "art-238", pu := 274 },
  { sitio := "art-262-1", unidad := "art-243", pu := 280 },
  { sitio := "art-215", unidad := "art-249", pu := 286 },
  { sitio := "art-272-3", unidad := "art-249-1", pu := 287 },
  { sitio := "art-269", unidad := "art-260", pu := 300 },
  { sitio := "art-262-1", unidad := "art-261", pu := 301 },
  { sitio := "art-262-3", unidad := "art-261", pu := 301 },
  { sitio := "art-272-1", unidad := "art-261", pu := 301 },
  { sitio := "art-272-11", unidad := "art-261", pu := 301 },
  { sitio := "art-272-11", unidad := "art-261", pu := 301 },
  { sitio := "art-317-innum-50", unidad := "art-261", pu := 301 },
  { sitio := "art-326", unidad := "art-261", pu := 301 },
  { sitio := "art-429-14", unidad := "art-261", pu := 301 },
  { sitio := "art-429-14", unidad := "art-261", pu := 301 },
  { sitio := "art-262-2", unidad := "art-262-1", pu := 306 },
  { sitio := "art-272-1", unidad := "art-262-4", pu := 309 },
  { sitio := "art-317-innum-50", unidad := "art-262-5", pu := 310 },
  { sitio := "art-261", unidad := "art-262-6", pu := 311 },
  { sitio := "art-272-1", unidad := "art-262-6", pu := 311 },
  { sitio := "art-262-3", unidad := "art-262-8", pu := 313 },
  { sitio := "art-262-5", unidad := "art-262-8", pu := 313 },
  { sitio := "art-285", unidad := "art-265", pu := 316 },
  { sitio := "art-133", unidad := "art-269", pu := 320 },
  { sitio := "art-329-innum-20", unidad := "art-272", pu := 327 },
  { sitio := "art-249", unidad := "art-272-12", pu := 339 },
  { sitio := "art-180", unidad := "art-297", pu := 357 },
  { sitio := "art-193", unidad := "art-297", pu := 357 },
  { sitio := "art-354", unidad := "art-325", pu := 468 },
  { sitio := "art-329-innum-22", unidad := "art-333", pu := 500 },
  { sitio := "art-329-innum-7", unidad := "art-333", pu := 500 },
  { sitio := "art-79", unidad := "art-333", pu := 500 },
  { sitio := "art-333-1", unidad := "art-334", pu := 502 },
  { sitio := "art-376", unidad := "art-337", pu := 505 },
  { sitio := "art-199-2", unidad := "art-352", pu := 533 },
  { sitio := "art-414-22", unidad := "art-362", pu := 552 },
  { sitio := "art-386", unidad := "art-364", pu := 554 },
  { sitio := "art-394", unidad := "art-367", pu := 557 },
  { sitio := "art-445", unidad := "art-369", pu := 559 },
  { sitio := "art-357", unidad := "art-377", pu := 567 },
  { sitio := "art-380", unidad := "art-377", pu := 567 },
  { sitio := "art-457-innum-1", unidad := "art-377", pu := 567 },
  { sitio := "art-394", unidad := "art-380", pu := 569 },
  { sitio := "art-364", unidad := "art-382", pu := 571 },
  { sitio := "art-364", unidad := "art-385", pu := 579 },
  { sitio := "art-414-23", unidad := "art-414-22", pu := 631 },
  { sitio := "art-419", unidad := "art-415", pu := 639 },
  { sitio := "art-419", unidad := "art-415", pu := 639 },
  { sitio := "art-429-7", unidad := "art-429", pu := 657 },
  { sitio := "art-433", unidad := "art-431", pu := 674 },
  { sitio := "art-354", unidad := "art-432", pu := 675 },
  { sitio := "art-440", unidad := "art-438", pu := 682 },
  { sitio := "art-263", unidad := "art-440", pu := 684 },
  { sitio := "art-440", unidad := "art-442", pu := 686 },
  { sitio := "art-20", unidad := "art-445", pu := 689 },
  { sitio := "art-92", unidad := "art-445", pu := 689 },
  { sitio := "art-414", unidad := "art-450", pu := 694 },
  { sitio := "art-14", unidad := "art-457", pu := 700 },
  { sitio := "art-18", unidad := "art-457", pu := 700 },
  { sitio := "art-90", unidad := "art-457", pu := 700 }]
noncomputable def «e:ley-de-companias→ley-de-companias» : List (String × String × Falla) := []
theorem «citas:ley-de-companias→ley-de-companias» :
    fallasGrupo «ley-de-companias» «r:ley-de-companias→ley-de-companias» = «e:ley-de-companias→ley-de-companias» := by
  decide +kernel

noncomputable def «r:ley-de-companias→ley-de-companias·imp» : List RefU := [
  { sitio := "art-443", unidad := "art-15", pu := 14 },
  { sitio := "art-432", unidad := "art-17", pu := 16 },
  { sitio := "art-27", unidad := "art-20", pu := 21 },
  { sitio := "art-444", unidad := "art-20", pu := 21 },
  { sitio := "art-444", unidad := "art-20", pu := 21 },
  { sitio := "art-27", unidad := "art-23", pu := 25 },
  { sitio := "art-444", unidad := "art-23", pu := 25 },
  { sitio := "art-444", unidad := "art-23", pu := 25 },
  { sitio := "art-55", unidad := "art-49", pu := 54 },
  { sitio := "art-71", unidad := "art-55", pu := 60 },
  { sitio := "art-71", unidad := "art-56", pu := 61 },
  { sitio := "art-71", unidad := "art-57", pu := 62 },
  { sitio := "art-307", unidad := "art-82", pu := 87 },
  { sitio := "art-307", unidad := "art-83", pu := 88 },
  { sitio := "art-89", unidad := "art-87", pu := 92 },
  { sitio := "art-90", unidad := "art-87", pu := 92 },
  { sitio := "art-90", unidad := "art-88", pu := 93 },
  { sitio := "art-115", unidad := "art-118", pu := 128 },
  { sitio := "art-114", unidad := "art-124", pu := 134 },
  { sitio := "art-221-innum-1", unidad := "art-145", pu := 157 },
  { sitio := "art-159", unidad := "art-147", pu := 161 },
  { sitio := "art-158", unidad := "art-150", pu := 164 },
  { sitio := "art-159", unidad := "art-151", pu := 165 },
  { sitio := "art-159", unidad := "art-153", pu := 166 },
  { sitio := "art-159", unidad := "art-155", pu := 168 },
  { sitio := "art-159", unidad := "art-156", pu := 169 },
  { sitio := "art-232", unidad := "art-156", pu := 169 },
  { sitio := "art-232", unidad := "art-157", pu := 170 },
  { sitio := "art-159", unidad := "art-162", pu := 175 },
  { sitio := "art-175", unidad := "art-181", pu := 198 },
  { sitio := "art-224", unidad := "art-197", pu := 222 },
  { sitio := "art-247", unidad := "art-212", pu := 239 },
  { sitio := "art-120", unidad := "art-213", pu := 240 },
  { sitio := "art-247", unidad := "art-213", pu := 240 },
  { sitio := "art-247", unidad := "art-221", pu := 256 },
  { sitio := "art-307", unidad := "art-221", pu := 256 },
  { sitio := "art-234", unidad := "art-231", pu := 267 },
  { sitio := "art-247", unidad := "art-233", pu := 269 },
  { sitio := "art-247", unidad := "art-236", pu := 272 },
  { sitio := "art-247", unidad := "art-237", pu := 273 },
  { sitio := "art-247", unidad := "art-238", pu := 274 },
  { sitio := "art-247", unidad := "art-238", pu := 274 },
  { sitio := "art-247", unidad := "art-238-1", pu := 275 },
  { sitio := "art-247", unidad := "art-240", pu := 277 },
  { sitio := "art-247", unidad := "art-243", pu := 280 },
  { sitio := "art-114", unidad := "art-249", pu := 286 },
  { sitio := "art-114", unidad := "art-250", pu := 290 },
  { sitio := "art-130", unidad := "art-261", pu := 301 },
  { sitio := "art-127", unidad := "art-264", pu := 315 },
  { sitio := "art-127", unidad := "art-265", pu := 316 },
  { sitio := "art-285", unidad := "art-272", pu := 327 },
  { sitio := "art-307", unidad := "art-305", pu := 366 },
  { sitio := "art-310", unidad := "art-308", pu := 369 },
  { sitio := "art-342", unidad := "art-340", pu := 508 },
  { sitio := "art-6", unidad := "art-415", pu := 639 },
  { sitio := "art-432", unidad := "art-431", pu := 674 },
  { sitio := "art-456", unidad := "art-431", pu := 674 },
  { sitio := "art-355", unidad := "art-442", pu := 686 },
  { sitio := "art-144", unidad := "art-445", pu := 689 },
  { sitio := "art-25", unidad := "art-457", pu := 700 },
  { sitio := "art-325", unidad := "art-457", pu := 700 }]
noncomputable def «e:ley-de-companias→ley-de-companias·imp» : List (String × String × Falla) := []
theorem «citas:ley-de-companias→ley-de-companias·imp» :
    fallasGrupo «ley-de-companias» «r:ley-de-companias→ley-de-companias·imp» = «e:ley-de-companias→ley-de-companias·imp» := by
  decide +kernel

noncomputable def «r:ley-de-companias→ley-de-concurso-preventivo» : List RefU := [
  { sitio := "art-360", unidad := "art-1", pu := 0 }]
noncomputable def «e:ley-de-companias→ley-de-concurso-preventivo» : List (String × String × Falla) := []
theorem «citas:ley-de-companias→ley-de-concurso-preventivo» :
    fallasGrupo «ley-de-concurso-preventivo» «r:ley-de-companias→ley-de-concurso-preventivo» = «e:ley-de-companias→ley-de-concurso-preventivo» := by
  decide +kernel

noncomputable def «r:ley-de-companias→ley-de-regimen-tributario-interno» : List RefU := [
  { sitio := "art-315", unidad := "", pu := 0 },
  { sitio := "art-382-b", unidad := "", pu := 0 },
  { sitio := "art-382-d", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-companias→ley-de-regimen-tributario-interno» : List (String × String × Falla) := []
theorem «citas:ley-de-companias→ley-de-regimen-tributario-interno» :
    fallasGrupo «ley-de-regimen-tributario-interno» «r:ley-de-companias→ley-de-regimen-tributario-interno» = «e:ley-de-companias→ley-de-regimen-tributario-interno» := by
  decide +kernel

noncomputable def «r:ley-de-companias→ley-organica-de-empresas-publicas» : List RefU := [
  { sitio := "art-300-innum-1", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-companias→ley-organica-de-empresas-publicas» : List (String × String × Falla) := []
theorem «citas:ley-de-companias→ley-organica-de-empresas-publicas» :
    fallasGrupo «ley-organica-de-empresas-publicas» «r:ley-de-companias→ley-organica-de-empresas-publicas» = «e:ley-de-companias→ley-organica-de-empresas-publicas» := by
  decide +kernel

noncomputable def «r:ley-de-companias→ley-organica-de-regulacion-y-control-del-poder-de-mercado» : List RefU := [
  { sitio := "art-439", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-companias→ley-organica-de-regulacion-y-control-del-poder-de-mercado» : List (String × String × Falla) := []
theorem «citas:ley-de-companias→ley-organica-de-regulacion-y-control-del-poder-de-mercado» :
    fallasGrupo «ley-organica-de-regulacion-y-control-del-poder-de-mercado» «r:ley-de-companias→ley-organica-de-regulacion-y-control-del-poder-de-mercado» = «e:ley-de-companias→ley-organica-de-regulacion-y-control-del-poder-de-mercado» := by
  decide +kernel

noncomputable def «r:ley-de-companias→ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion» : List RefU := [
  { sitio := "art-143", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-companias→ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion» : List (String × String × Falla) := []
theorem «citas:ley-de-companias→ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion» :
    fallasGrupo «ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion» «r:ley-de-companias→ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion» = «e:ley-de-companias→ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion» := by
  decide +kernel

noncomputable def «r:ley-de-companias→ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini» : List RefU := [
  { sitio := "disposicion-transitoria-sexta", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-companias→ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini» : List (String × String × Falla) := []
theorem «citas:ley-de-companias→ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini» :
    fallasGrupo «ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini» «r:ley-de-companias→ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini» = «e:ley-de-companias→ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini» := by
  decide +kernel

noncomputable def «r:ley-de-concurso-preventivo→codigo-tributario» : List RefU := [
  { sitio := "art-20", unidad := "", pu := 0 }]
noncomputable def «e:ley-de-concurso-preventivo→codigo-tributario» : List (String × String × Falla) := []
theorem «citas:ley-de-concurso-preventivo→codigo-tributario» :
    fallasGrupo «codigo-tributario» «r:ley-de-concurso-preventivo→codigo-tributario» = «e:ley-de-concurso-preventivo→codigo-tributario» := by
  decide +kernel

noncomputable def «r:ley-de-concurso-preventivo→ley-de-companias» : List RefU := [
  { sitio := "art-38", unidad := "", pu := 0 },
  { sitio := "art-13", unidad := "art-17", pu := 16 }]
noncomputable def «e:ley-de-concurso-preventivo→ley-de-companias» : List (String × String × Falla) := []
theorem «citas:ley-de-concurso-preventivo→ley-de-companias» :
    fallasGrupo «ley-de-companias» «r:ley-de-concurso-preventivo→ley-de-companias» = «e:ley-de-concurso-preventivo→ley-de-companias» := by
  decide +kernel

noncomputable def «r:ley-de-concurso-preventivo→ley-de-concurso-preventivo» : List RefU := [
  { sitio := "art-7", unidad := "art-4", pu := 3 },
  { sitio := "art-10", unidad := "art-8", pu := 7 },
  { sitio := "art-13", unidad := "art-8", pu := 7 },
  { sitio := "art-9", unidad := "art-8", pu := 7 },
  { sitio := "art-14", unidad := "art-12", pu := 11 },
  { sitio := "art-28", unidad := "art-12", pu := 11 },
  { sitio := "art-41", unidad := "art-33", pu := 32 },
  { sitio := "art-43", unidad := "art-40", pu := 39 }]
noncomputable def «e:ley-de-concurso-preventivo→ley-de-concurso-preventivo» : List (String × String × Falla) := []
theorem «citas:ley-de-concurso-preventivo→ley-de-concurso-preventivo» :
    fallasGrupo «ley-de-concurso-preventivo» «r:ley-de-concurso-preventivo→ley-de-concurso-preventivo» = «e:ley-de-concurso-preventivo→ley-de-concurso-preventivo» := by
  decide +kernel

noncomputable def «r:ley-de-concurso-preventivo→ley-de-concurso-preventivo·imp» : List RefU := [
  { sitio := "art-29", unidad := "art-16", pu := 15 },
  { sitio := "art-29", unidad := "art-18", pu := 17 }]
noncomputable def «e:ley-de-concurso-preventivo→ley-de-concurso-preventivo·imp» : List (String × String × Falla) := []
theorem «citas:ley-de-concurso-preventivo→ley-de-concurso-preventivo·imp» :
    fallasGrupo «ley-de-concurso-preventivo» «r:ley-de-concurso-preventivo→ley-de-concurso-preventivo·imp» = «e:ley-de-concurso-preventivo→ley-de-concurso-preventivo·imp» := by
  decide +kernel

noncomputable def «r:ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob→codigo-tributario» : List RefU := [
  { sitio := "art-3", unidad := "art-54", pu := 63 }]
noncomputable def «e:ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob→codigo-tributario» : List (String × String × Falla) := []
theorem «citas:ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob→codigo-tributario» :
    fallasGrupo «codigo-tributario» «r:ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob→codigo-tributario» = «e:ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob→codigo-tributario» := by
  decide +kernel

noncomputable def resumenS003 : ResumenCitas :=
  sumarResumenCitas [
    resumenGrupo true «r:codigo-organico-monetario-y-financiero→codigo-organico-monetario-y-financiero·imp».length «e:codigo-organico-monetario-y-financiero→codigo-organico-monetario-y-financiero·imp»,
    resumenGrupo false «r:codigo-organico-monetario-y-financiero→codigo-tributario».length «e:codigo-organico-monetario-y-financiero→codigo-tributario»,
    resumenGrupo false «r:codigo-organico-monetario-y-financiero→constitucion-de-la-republica-del-ecuador».length «e:codigo-organico-monetario-y-financiero→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo false «r:codigo-organico-monetario-y-financiero→ley-de-arbitraje-y-mediacion».length «e:codigo-organico-monetario-y-financiero→ley-de-arbitraje-y-mediacion»,
    resumenGrupo false «r:codigo-organico-monetario-y-financiero→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos».length «e:codigo-organico-monetario-y-financiero→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos»,
    resumenGrupo false «r:codigo-organico-monetario-y-financiero→ley-de-companias».length «e:codigo-organico-monetario-y-financiero→ley-de-companias»,
    resumenGrupo false «r:codigo-organico-monetario-y-financiero→ley-de-maternidad-gratuita-y-atencion-a-la-infancia».length «e:codigo-organico-monetario-y-financiero→ley-de-maternidad-gratuita-y-atencion-a-la-infancia»,
    resumenGrupo false «r:codigo-organico-monetario-y-financiero→ley-de-regimen-tributario-interno».length «e:codigo-organico-monetario-y-financiero→ley-de-regimen-tributario-interno»,
    resumenGrupo false «r:codigo-organico-monetario-y-financiero→ley-de-seguridad-social».length «e:codigo-organico-monetario-y-financiero→ley-de-seguridad-social»,
    resumenGrupo false «r:codigo-organico-monetario-y-financiero→ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social».length «e:codigo-organico-monetario-y-financiero→ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social»,
    resumenGrupo false «r:codigo-organico-monetario-y-financiero→ley-organica-de-defensa-del-consumidor».length «e:codigo-organico-monetario-y-financiero→ley-organica-de-defensa-del-consumidor»,
    resumenGrupo false «r:codigo-organico-monetario-y-financiero→ley-organica-de-economia-popular-y-solidaria».length «e:codigo-organico-monetario-y-financiero→ley-organica-de-economia-popular-y-solidaria»,
    resumenGrupo false «r:codigo-organico-monetario-y-financiero→ley-organica-de-empresas-publicas».length «e:codigo-organico-monetario-y-financiero→ley-organica-de-empresas-publicas»,
    resumenGrupo false «r:codigo-organico-monetario-y-financiero→ley-organica-de-la-funcion-legislativa».length «e:codigo-organico-monetario-y-financiero→ley-organica-de-la-funcion-legislativa»,
    resumenGrupo false «r:codigo-organico-monetario-y-financiero→ley-organica-de-proteccion-de-datos-personales».length «e:codigo-organico-monetario-y-financiero→ley-organica-de-proteccion-de-datos-personales»,
    resumenGrupo false «r:codigo-organico-monetario-y-financiero→ley-organica-del-servicio-publico».length «e:codigo-organico-monetario-y-financiero→ley-organica-del-servicio-publico»,
    resumenGrupo false «r:codigo-organico-monetario-y-financiero→ley-organica-del-sistema-nacional-de-contratacion-publica».length «e:codigo-organico-monetario-y-financiero→ley-organica-del-sistema-nacional-de-contratacion-publica»,
    resumenGrupo false «r:codigo-tributario→codigo-civil».length «e:codigo-tributario→codigo-civil»,
    resumenGrupo false «r:codigo-tributario→codigo-organico-administrativo».length «e:codigo-tributario→codigo-organico-administrativo»,
    resumenGrupo false «r:codigo-tributario→codigo-organico-general-de-procesos».length «e:codigo-tributario→codigo-organico-general-de-procesos»,
    resumenGrupo false «r:codigo-tributario→codigo-organico-monetario-y-financiero».length «e:codigo-tributario→codigo-organico-monetario-y-financiero»,
    resumenGrupo true «r:codigo-tributario→codigo-tributario».length «e:codigo-tributario→codigo-tributario»,
    resumenGrupo true «r:codigo-tributario→codigo-tributario·imp».length «e:codigo-tributario→codigo-tributario·imp»,
    resumenGrupo false «r:codigo-tributario→constitucion-de-la-republica-del-ecuador».length «e:codigo-tributario→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo false «r:codigo-tributario→ley-de-arbitraje-y-mediacion».length «e:codigo-tributario→ley-de-arbitraje-y-mediacion»,
    resumenGrupo false «r:codigo-tributario→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos».length «e:codigo-tributario→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos»,
    resumenGrupo false «r:codigo-tributario→ley-de-regimen-tributario-interno».length «e:codigo-tributario→ley-de-regimen-tributario-interno»,
    resumenGrupo false «r:codigo-tributario→ley-notarial».length «e:codigo-tributario→ley-notarial»,
    resumenGrupo false «r:codigo-tributario→ley-organica-de-empresas-publicas».length «e:codigo-tributario→ley-organica-de-empresas-publicas»,
    resumenGrupo false «r:codigo-tributario→ley-organica-del-servicio-publico».length «e:codigo-tributario→ley-organica-del-servicio-publico»,
    resumenGrupo false «r:constitucion-de-la-republica-del-ecuador→codigo-del-trabajo».length «e:constitucion-de-la-republica-del-ecuador→codigo-del-trabajo»,
    resumenGrupo false «r:constitucion-de-la-republica-del-ecuador→codigo-organico-de-la-funcion-judicial».length «e:constitucion-de-la-republica-del-ecuador→codigo-organico-de-la-funcion-judicial»,
    resumenGrupo true «r:constitucion-de-la-republica-del-ecuador→constitucion-de-la-republica-del-ecuador».length «e:constitucion-de-la-republica-del-ecuador→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo true «r:constitucion-de-la-republica-del-ecuador→constitucion-de-la-republica-del-ecuador·imp».length «e:constitucion-de-la-republica-del-ecuador→constitucion-de-la-republica-del-ecuador·imp»,
    resumenGrupo false «r:decreto-ley-de-urgencia-economica-de-creacion-del-impuesto-redimi→codigo-tributario».length «e:decreto-ley-de-urgencia-economica-de-creacion-del-impuesto-redimi→codigo-tributario»,
    resumenGrupo false «r:ley-constitutiva-de-la-direccion-de-industria-aeronautica-de-la-f→ley-de-companias».length «e:ley-constitutiva-de-la-direccion-de-industria-aeronautica-de-la-f→ley-de-companias»,
    resumenGrupo true «r:ley-de-amparo-laboral-de-la-mujer→ley-de-amparo-laboral-de-la-mujer».length «e:ley-de-amparo-laboral-de-la-mujer→ley-de-amparo-laboral-de-la-mujer»,
    resumenGrupo false «r:ley-de-aprovisionamiento-y-utilizacion-de-sangre-y-sus-derivados→ley-organica-de-salud».length «e:ley-de-aprovisionamiento-y-utilizacion-de-sangre-y-sus-derivados→ley-organica-de-salud»,
    resumenGrupo false «r:ley-de-arbitraje-y-mediacion→codigo-civil».length «e:ley-de-arbitraje-y-mediacion→codigo-civil»,
    resumenGrupo false «r:ley-de-arbitraje-y-mediacion→codigo-de-la-ninez-y-adolescencia».length «e:ley-de-arbitraje-y-mediacion→codigo-de-la-ninez-y-adolescencia»,
    resumenGrupo false «r:ley-de-arbitraje-y-mediacion→constitucion-de-la-republica-del-ecuador».length «e:ley-de-arbitraje-y-mediacion→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo true «r:ley-de-arbitraje-y-mediacion→ley-de-arbitraje-y-mediacion».length «e:ley-de-arbitraje-y-mediacion→ley-de-arbitraje-y-mediacion»,
    resumenGrupo true «r:ley-de-arbitraje-y-mediacion→ley-de-arbitraje-y-mediacion·imp».length «e:ley-de-arbitraje-y-mediacion→ley-de-arbitraje-y-mediacion·imp»,
    resumenGrupo false «r:ley-de-armas-municiones-explosivos-y-materiales-relacionados→codigo-organico-de-la-produccion-comercio-e-inversiones».length «e:ley-de-armas-municiones-explosivos-y-materiales-relacionados→codigo-organico-de-la-produccion-comercio-e-inversiones»,
    resumenGrupo false «r:ley-de-armas-municiones-explosivos-y-materiales-relacionados→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion».length «e:ley-de-armas-municiones-explosivos-y-materiales-relacionados→codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion»,
    resumenGrupo false «r:ley-de-armas-municiones-explosivos-y-materiales-relacionados→codigo-organico-integral-penal».length «e:ley-de-armas-municiones-explosivos-y-materiales-relacionados→codigo-organico-integral-penal»,
    resumenGrupo false «r:ley-de-armas-municiones-explosivos-y-materiales-relacionados→constitucion-de-la-republica-del-ecuador».length «e:ley-de-armas-municiones-explosivos-y-materiales-relacionados→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo false «r:ley-de-armas-municiones-explosivos-y-materiales-relacionados→ley-organica-de-la-defensa-nacional».length «e:ley-de-armas-municiones-explosivos-y-materiales-relacionados→ley-organica-de-la-defensa-nacional»,
    resumenGrupo false «r:ley-de-camaras-de-comercio→codigo-de-comercio».length «e:ley-de-camaras-de-comercio→codigo-de-comercio»,
    resumenGrupo true «r:ley-de-camaras-de-comercio→ley-de-camaras-de-comercio».length «e:ley-de-camaras-de-comercio→ley-de-camaras-de-comercio»,
    resumenGrupo true «r:ley-de-camaras-de-mineria-del-ecuador→ley-de-camaras-de-mineria-del-ecuador·imp».length «e:ley-de-camaras-de-mineria-del-ecuador→ley-de-camaras-de-mineria-del-ecuador·imp»,
    resumenGrupo false «r:ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional→constitucion-de-la-republica-del-ecuador».length «e:ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo true «r:ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional→ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional».length «e:ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional→ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional»,
    resumenGrupo false «r:ley-de-centros-agricolas-camaras-de-agricultura-y-asociaciones-de-productores→codigo-civil».length «e:ley-de-centros-agricolas-camaras-de-agricultura-y-asociaciones-de-productores→codigo-civil»,
    resumenGrupo false «r:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→constitucion-de-la-republica-del-ecuador».length «e:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo true «r:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos».length «e:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos»,
    resumenGrupo true «r:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos·imp».length «e:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos·imp»,
    resumenGrupo false «r:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→ley-organica-de-defensa-del-consumidor».length «e:ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos→ley-organica-de-defensa-del-consumidor»,
    resumenGrupo false «r:ley-de-companias→codigo-civil».length «e:ley-de-companias→codigo-civil»,
    resumenGrupo false «r:ley-de-companias→codigo-de-comercio».length «e:ley-de-companias→codigo-de-comercio»,
    resumenGrupo false «r:ley-de-companias→codigo-del-trabajo».length «e:ley-de-companias→codigo-del-trabajo»,
    resumenGrupo false «r:ley-de-companias→codigo-organico-administrativo».length «e:ley-de-companias→codigo-organico-administrativo»,
    resumenGrupo false «r:ley-de-companias→codigo-organico-general-de-procesos».length «e:ley-de-companias→codigo-organico-general-de-procesos»,
    resumenGrupo false «r:ley-de-companias→codigo-organico-integral-penal».length «e:ley-de-companias→codigo-organico-integral-penal»,
    resumenGrupo false «r:ley-de-companias→codigo-organico-monetario-y-financiero».length «e:ley-de-companias→codigo-organico-monetario-y-financiero»,
    resumenGrupo false «r:ley-de-companias→codigo-tributario».length «e:ley-de-companias→codigo-tributario»,
    resumenGrupo false «r:ley-de-companias→constitucion-de-la-republica-del-ecuador».length «e:ley-de-companias→constitucion-de-la-republica-del-ecuador»,
    resumenGrupo false «r:ley-de-companias→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos».length «e:ley-de-companias→ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos»,
    resumenGrupo true «r:ley-de-companias→ley-de-companias».length «e:ley-de-companias→ley-de-companias»,
    resumenGrupo true «r:ley-de-companias→ley-de-companias·imp».length «e:ley-de-companias→ley-de-companias·imp»,
    resumenGrupo false «r:ley-de-companias→ley-de-concurso-preventivo».length «e:ley-de-companias→ley-de-concurso-preventivo»,
    resumenGrupo false «r:ley-de-companias→ley-de-regimen-tributario-interno».length «e:ley-de-companias→ley-de-regimen-tributario-interno»,
    resumenGrupo false «r:ley-de-companias→ley-organica-de-empresas-publicas».length «e:ley-de-companias→ley-organica-de-empresas-publicas»,
    resumenGrupo false «r:ley-de-companias→ley-organica-de-regulacion-y-control-del-poder-de-mercado».length «e:ley-de-companias→ley-organica-de-regulacion-y-control-del-poder-de-mercado»,
    resumenGrupo false «r:ley-de-companias→ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion».length «e:ley-de-companias→ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion»,
    resumenGrupo false «r:ley-de-companias→ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini».length «e:ley-de-companias→ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini»,
    resumenGrupo false «r:ley-de-concurso-preventivo→codigo-tributario».length «e:ley-de-concurso-preventivo→codigo-tributario»,
    resumenGrupo false «r:ley-de-concurso-preventivo→ley-de-companias».length «e:ley-de-concurso-preventivo→ley-de-companias»,
    resumenGrupo true «r:ley-de-concurso-preventivo→ley-de-concurso-preventivo».length «e:ley-de-concurso-preventivo→ley-de-concurso-preventivo»,
    resumenGrupo true «r:ley-de-concurso-preventivo→ley-de-concurso-preventivo·imp».length «e:ley-de-concurso-preventivo→ley-de-concurso-preventivo·imp»,
    resumenGrupo false «r:ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob→codigo-tributario».length «e:ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob→codigo-tributario»]
theorem resumen_S003_exacto : resumenS003 = { totalRefs := 648, internas := 400, externas := 248, validas := 629, inexistentes := 2, derogadas := 15, inconstitucionales := 2, erroresPosicion := 0, normasFuera := 0 } := by
  decide +kernel

end LeyesEc.Citas
