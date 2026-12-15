import LeyesEc.Fase7B.Peldano2.Inventario2A

/-!
# LeyesEc.Fase7B.Peldano2.CapaInterpretativa2E — Sub-catálogo 2E (Corte IDH / TJCAN)

`tier`: `artesanal-neon`.
Separa **tipológicamente** la capa interpretativa internacional vinculante (opiniones consultivas
y sentencias de la Corte IDH; interpretaciones prejudiciales del Tribunal de Justicia de la
Comunidad Andina) de los tratados de Peldaño 2 (`Inventario2A`).
Un pronunciamiento de `CapaInterpretativa2E` interpreta y fija el alcance obligatorio de un tratado
de Peldaño 2 (`tratadoIdVinculado`), pero NO constituye un tratado independiente.
-/

namespace LeyesEc.Fase7B.Peldano2.CapaInterpretativa2E

open LeyesEc.Fase7B
open LeyesEc.Fase7B.Peldano2.Inventario2A

inductive OrganoInterpretativoInternacional where
  | corteIDH
  | tribunalJusticiaCAN
  deriving DecidableEq, Repr, BEq

inductive TipoPronunciamientoInternacional where
  | opinionConsultiva
  | sentenciaContenciosa
  | interpretacionPrejudicial
  deriving DecidableEq, Repr, BEq

/-- Tipo estricto separado de `TratadoReconciliado`: impide en el sistema de tipos confundir
    jurisprudencia u opinión consultiva internacional con un tratado ratificado de Peldaño 2. -/
structure PronunciamientoInterpretativo2E where
  id : String
  organo : OrganoInterpretativoInternacional
  tipoActo : TipoPronunciamientoInternacional
  tratadoIdVinculado : String
  fechaEmisionYMD : Nat
  esTratadoPeldano2 : Bool := false
  vinculanteControlConvencionalidad : Bool := true
  deriving DecidableEq, Repr, BEq

def catalogoCapaInterpretativa2E : List PronunciamientoInterpretativo2E :=
  [ ⟨"corte-idh-oc-24-17", .corteIDH, .opinionConsultiva, "cadh-pacto-san-jose-1969", 20171124, false, true⟩
  , ⟨"corte-idh-suarez-rosero-1997", .corteIDH, .sentenciaContenciosa, "cadh-pacto-san-jose-1969", 19971112, false, true⟩
  , ⟨"corte-idh-salvador-chiriboga-2008", .corteIDH, .sentenciaContenciosa, "cadh-pacto-san-jose-1969", 20080506, false, true⟩
  , ⟨"corte-idh-sarayaku-2012", .corteIDH, .sentenciaContenciosa, "oit-c169-pueblos-indigenas", 20120627, false, true⟩
  , ⟨"tjcan-ip-primacia-supranacional", .tribunalJusticiaCAN, .interpretacionPrejudicial, "can-decision-486-propiedad-industrial", 20010921, false, true⟩
  , ⟨"tjcan-ip-decision-578-fuente", .tribunalJusticiaCAN, .interpretacionPrejudicial, "can-decision-578-doble-tributacion", 20110519, false, true⟩
  ]

/-- Verifica que todo pronunciamiento interpretativo de `2E`:
    (1) tenga `esTratadoPeldano2 = false`, y
    (2) enlace únicamente a un tratado realmente existente en `catalogoTratados2A`. -/
def capa2EIntegridadReferencial : Bool :=
  let idsTratados := catalogoTratados2A.map (·.id)
  catalogoCapaInterpretativa2E.all (fun p =>
    !p.esTratadoPeldano2 && idsTratados.contains p.tratadoIdVinculado)

theorem thm_capa_2E_separada_de_tratados_y_enlazada_a_2A :
    catalogoCapaInterpretativa2E.length = 6 ∧
    capa2EIntegridadReferencial = true := by
  decide

theorem thm_ningun_acto_2E_es_tratado_peldano2 :
    catalogoCapaInterpretativa2E.all (fun p => p.esTratadoPeldano2 == false) = true := by
  decide

end LeyesEc.Fase7B.Peldano2.CapaInterpretativa2E
