-- Archivo generado automáticamente por scripts/generar_lean_contradicciones.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc | Z3: 5.5.0
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Contradicciones.Base
import LeyesEc.Contradicciones.Cuantitativas
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C11
import LeyesEc.Corpus.C17
import LeyesEc.Corpus.C18

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Contradicciones
open LeyesEc LeyesEc.Corpus

-- ============================================================================
-- Registros canónicos deónticos y de competencia extraídos de corpus/articulos/
-- ============================================================================

def h_CD01 : HechoDeontico := {
  id       := "CD01",
  slugA    := "constitucion-de-la-republica-del-ecuador",
  artA     := "art-230",
  shaA     := "b7c7aa253f25",
  slugA2   := none,
  artA2    := none,
  shaA2    := none,
  slugB    := "ley-organica-del-servicio-publico",
  artB     := "art-12",
  shaB     := "af8a6f278b66",
  slugB2   := none,
  artB2    := none,
  shaB2    := none,
  conducta := "vocal_junta_parroquial_y_servidor_publico_simultaneo",
  modA     := .prohibido,
  modB     := .permitido
}

def h_CD02 : HechoDeontico := {
  id       := "CD02",
  slugA    := "constitucion-de-la-republica-del-ecuador",
  artA     := "art-66",
  shaA     := "d4cd58b76b10",
  slugA2   := some "constitucion-de-la-republica-del-ecuador",
  artA2    := some "art-326",
  shaA2    := some "0c10212787d7",
  slugB    := "ley-de-ejercicio-profesional-de-los-choferes-profesionales",
  artB     := "art-2",
  shaB     := "2b12279f36f7",
  slugB2   := some "ley-de-ejercicio-profesional-de-los-choferes-profesionales",
  artB2    := some "art-4",
  shaB2    := some "e68bc00c2fc6",
  conducta := "trabajar_y_ser_contratado_como_chofer_sin_afiliacion_gremial",
  modA     := .permitido,
  modB     := .prohibido
}

def hechosDeonticos : List HechoDeontico := [
  h_CD01, h_CD02
]

/-- Predicado cerrado sobre la tabla canónica `hechosDeonticos` (par de 2 artículos). -/
def esDeonticoCertificado
    (id : String)
    (nA : Norma) (idxA : Nat) (artA shaA : String)
    (nB : Norma) (idxB : Nat) (artB shaB : String)
    (conducta : String) (mA mB : ModalidadDeontica) : Bool :=
  hechosDeonticos.contains {
    id := id, slugA := nA.slug, artA := artA, shaA := shaA,
    slugA2 := none, artA2 := none, shaA2 := none,
    slugB := nB.slug, artB := artB, shaB := shaB,
    slugB2 := none, artB2 := none, shaB2 := none,
    conducta := conducta, modA := mA, modB := mB
  } &&
  unidadActivaEn nA idxA artA &&
  unidadActivaEn nB idxB artB &&
  deonticamenteIncompatibles mA mB

/-- Predicado cerrado sobre la tabla canónica `hechosDeonticos` (respaldo cuádruple de 4 artículos). -/
def esDeonticoCuadrupleCertificado
    (id : String)
    (nA : Norma) (idxA : Nat) (artA shaA : String)
    (nA2 : Norma) (idxA2 : Nat) (artA2 shaA2 : String)
    (nB : Norma) (idxB : Nat) (artB shaB : String)
    (nB2 : Norma) (idxB2 : Nat) (artB2 shaB2 : String)
    (conducta : String) (mA mB : ModalidadDeontica) : Bool :=
  hechosDeonticos.contains {
    id := id, slugA := nA.slug, artA := artA, shaA := shaA,
    slugA2 := some nA2.slug, artA2 := some artA2, shaA2 := some shaA2,
    slugB := nB.slug, artB := artB, shaB := shaB,
    slugB2 := some nB2.slug, artB2 := some artB2, shaB2 := some shaB2,
    conducta := conducta, modA := mA, modB := mB
  } &&
  unidadActivaEn nA idxA artA &&
  unidadActivaEn nA2 idxA2 artA2 &&
  unidadActivaEn nB idxB artB &&
  unidadActivaEn nB2 idxB2 artB2 &&
  deonticamenteIncompatibles mA mB

def h_CC01 : HechoCompetencia := {
  id              := "CC01",
  slugA           := "ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos",
  artA            := "art-65",
  shaA            := "4a6057d3a39d",
  slugB           := "ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos",
  artB            := "art-65",
  shaB            := "4a6057d3a39d",
  slugCoord       := "ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos",
  artCoord        := "art-71",
  shaCoord        := "8b00cf3eb78c",
  objeto          := "supervision_antilavado_empresas_cambio_divisas",
  entidadA        := "Superintendencia de Bancos",
  entidadB        := "Superintendencia de Economía Popular y Solidaria",
  sectoresA       := ["publico", "privado", "popular_solidario"],
  sectoresB       := ["publico", "privado", "popular_solidario"],
  coordinadaEnArt := false
}

def hechosCompetencia : List HechoCompetencia := [
  h_CC01
]

/-- Predicado cerrado sobre la tabla canónica `hechosCompetencia`: verifica pertenencia,
    vigencia de los artículos en `LeyesEc.Corpus` y duplicación real de cobertura sectorial. -/
def esDuplicacionCompetenciaCertificada
    (id : String)
    (nA : Norma) (idxA : Nat) (artA shaA : String)
    (nB : Norma) (idxB : Nat) (artB shaB : String)
    (nC : Norma) (idxC : Nat) (artC shaC : String)
    (objeto entA entB : String) (sA sB : List String) : Bool :=
  hechosCompetencia.contains {
    id := id, slugA := nA.slug, artA := artA, shaA := shaA,
    slugB := nB.slug, artB := artB, shaB := shaB,
    slugCoord := nC.slug, artCoord := artC, shaCoord := shaC,
    objeto := objeto, entidadA := entA, entidadB := entB,
    sectoresA := sA, sectoresB := sB, coordinadaEnArt := false
  } &&
  unidadActivaEn nA idxA artA &&
  unidadActivaEn nB idxB artB &&
  unidadActivaEn nC idxC artC &&
  tieneSupervisionDuplicada entA entB sA sB false

-- ============================================================================
-- Familia B: Contradicciones deónticas certificadas (CD01–CD02)
-- ============================================================================

/-- CD01: respaldo activo en `LeyesEc.Corpus` + tabla canónica `hechosDeonticos`
    + insatisfacibilidad SDL directa sobre `h_CD01.modA` y `h_CD01.modB`. -/
theorem cert_CD01 :
    esDeonticoCertificado "CD01"
      «constitucion-de-la-republica-del-ecuador» 229 "art-230" "b7c7aa253f25"
      «ley-organica-del-servicio-publico» 14 "art-12" "af8a6f278b66"
      "vocal_junta_parroquial_y_servidor_publico_simultaneo" h_CD01.modA h_CD01.modB = true
    ∧ (∀ perm oblig : Bool, modeloSDL perm oblig = true →
       ¬ (interpretaDeontica h_CD01.modA perm oblig = true ∧ interpretaDeontica h_CD01.modB perm oblig = true)) :=
  ⟨by decide +kernel, deonticamenteIncompatibles_sound h_CD01.modA h_CD01.modB (by decide +kernel)⟩

/-- CD02: respaldo activo de los 4 artículos en `LeyesEc.Corpus` + tabla canónica `hechosDeonticos`
    + insatisfacibilidad SDL directa sobre `h_CD02.modA` y `h_CD02.modB`. -/
theorem cert_CD02 :
    esDeonticoCuadrupleCertificado "CD02"
      «constitucion-de-la-republica-del-ecuador» 65 "art-66" "d4cd58b76b10"
      «constitucion-de-la-republica-del-ecuador» 325 "art-326" "0c10212787d7"
      «ley-de-ejercicio-profesional-de-los-choferes-profesionales» 1 "art-2" "2b12279f36f7"
      «ley-de-ejercicio-profesional-de-los-choferes-profesionales» 3 "art-4" "e68bc00c2fc6"
      "trabajar_y_ser_contratado_como_chofer_sin_afiliacion_gremial" h_CD02.modA h_CD02.modB = true
    ∧ (∀ perm oblig : Bool, modeloSDL perm oblig = true →
       ¬ (interpretaDeontica h_CD02.modA perm oblig = true ∧ interpretaDeontica h_CD02.modB perm oblig = true)) :=
  ⟨by decide +kernel, deonticamenteIncompatibles_sound h_CD02.modA h_CD02.modB (by decide +kernel)⟩

-- ============================================================================
-- Familia D: Duplicación de competencia institucional certificada (CC01)
-- ============================================================================

/-- CC01: respaldo activo en `LeyesEc.Corpus` (art. 65 y contexto art. 71) + tabla canónica `hechosCompetencia`
    + duplicación real de cobertura sectorial entre entidades distintas sin deslinde interno en el art. 65. -/
theorem cert_CC01 :
    esDuplicacionCompetenciaCertificada "CC01"
      «ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos» 71 "art-65" "4a6057d3a39d"
      «ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos» 71 "art-65" "4a6057d3a39d"
      «ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos» 77 "art-71" "8b00cf3eb78c"
      h_CC01.objeto h_CC01.entidadA h_CC01.entidadB h_CC01.sectoresA h_CC01.sectoresB = true
    ∧ (h_CC01.entidadA ≠ h_CC01.entidadB ∧ h_CC01.coordinadaEnArt = false
       ∧ ∃ sec : String, sec ∈ h_CC01.sectoresA ∧ sec ∈ h_CC01.sectoresB) :=
  ⟨by decide +kernel, tieneSupervisionDuplicada_sound h_CC01.entidadA h_CC01.entidadB h_CC01.sectoresA h_CC01.sectoresB h_CC01.coordinadaEnArt (by decide +kernel)⟩

def todosIdsContradicciones : List String :=
  hechosCuantitativos.map HechoCuantitativo.id ++
  hechosDeonticos.map HechoDeontico.id ++
  hechosCompetencia.map HechoCompetencia.id

/-- Balance global certificado del Bloque 2 tras auditoría estricta: 4 + 2 + 0 + 1 = 7 hallazgos nuevos únicos. -/
theorem contradicciones_balance_global :
    hechosCuantitativos.length = 4 ∧
    hechosDeonticos.length = 2 ∧
    hechosCompetencia.length = 1 ∧
    todosIdsContradicciones.length = 7 ∧
    todosUnicos todosIdsContradicciones = true := by
  decide +kernel

end LeyesEc.Contradicciones
