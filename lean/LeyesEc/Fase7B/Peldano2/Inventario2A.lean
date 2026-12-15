import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.Peldano2.Inventario2A — Sub-catálogo 2A (Inventario Reconciliado Fechado)

`tier`: `artesanal-neon`.
Sub-catálogo fechado y reconciliado de tratados y convenios internacionales ratificados y vigentes
para la República del Ecuador (Peldaño 2 Art. 425 CRE), con modelo bitemporal explícito
(`tiempo_validez`, `tiempo_conocimiento`) y regla constitucional de ratificación (Art. 419 CRE).

NOTA DE HONESTIDAD: Este inventario representa el sub-catálogo reconciliado de `26` instrumentos
prioritarios (14 DDHH/OIT + 6 CAN + 6 sectoriales) con fechas oficiales verificadas, y NO afirma
enumerar exhaustivamente la totalidad histórica de tratados bilaterales del Estado ecuatoriano.
-/

namespace LeyesEc.Fase7B.Peldano2.Inventario2A

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

inductive SubcatalogoPeldano2 where
  | ddhhBloque2B
  | comunidadAndina2C
  | sectorialPrioritario2D
  deriving DecidableEq, Repr, BEq

/-- Causal constitucional que exige aprobación previa de la Asamblea Nacional (Art. 419 CRE). -/
inductive CausalAprobacionAsambleaArt419 where
  | materiaTerritorialOLimites
  | alianzasPoliticasOMilitares
  | compromisoModificarLeyes
  | derechosYGarantiasConstitucionales
  | politicaEconomicaOIntegracion
  | atribucionOrganismoInternacional
  | patrimonioNaturalOAgua
  | acuerdoComercial
  | otraSinReservaArt419
  deriving DecidableEq, Repr, BEq

structure TratadoReconciliado where
  id : String
  subcatalogo : SubcatalogoPeldano2
  organismo : String
  bloqueConstitucionalidad : Bool
  supranacionalCAN : Bool
  vigenteDesdeYMD : Nat
  vigenteHastaYMD : Option Nat
  conocimientoYMD : Nat
  requiereAprobacionAsamblea : Bool
  deriving DecidableEq, Repr, BEq

/-- Regla constitucional Art. 419 CRE: solo las materias enumeradas en los 8 numerales
    requieren aprobación previa de la Asamblea Nacional antes de ratificación ejecutiva. -/
def requiereAprobacionAsambleaArt419 (c : CausalAprobacionAsambleaArt419) : Bool :=
  match c with
  | .otraSinReservaArt419 => false
  | _ => true

/-- Verifica vigencia bitemporal de un tratado reconciliado en la fecha de validez `fVal`
    y fecha de conocimiento `fCon`. -/
def tratadoActivoEn (t : TratadoReconciliado) (fVal fCon : Nat) : Bool :=
  let enValidez := t.vigenteDesdeYMD ≤ fVal &&
    match t.vigenteHastaYMD with
    | none => true
    | some h => fVal ≤ h
  let enConocimiento := t.conocimientoYMD ≤ fCon
  enValidez && enConocimiento

def catalogoTratados2A : List TratadoReconciliado :=
  [ -- 2B: DDHH y OIT Fundamentales (14 instrumentos)
    ⟨"cadh-pacto-san-jose-1969", .ddhhBloque2B, "OEA", true, false, 19780718, none, 20261215, true⟩
  , ⟨"pidcp-1966", .ddhhBloque2B, "ONU", true, false, 19760323, none, 20261215, true⟩
  , ⟨"pidesc-1966", .ddhhBloque2B, "ONU", true, false, 19760103, none, 20261215, true⟩
  , ⟨"cedaw-1979", .ddhhBloque2B, "ONU", true, false, 19811209, none, 20261215, true⟩
  , ⟨"cdn-1989", .ddhhBloque2B, "ONU", true, false, 19900902, none, 20261215, true⟩
  , ⟨"oit-c029-trabajo-forzoso", .ddhhBloque2B, "OIT", true, false, 19550706, none, 20261215, true⟩
  , ⟨"oit-c087-libertad-sindical", .ddhhBloque2B, "OIT", true, false, 19680529, none, 20261215, true⟩
  , ⟨"oit-c098-negociacion-colectiva", .ddhhBloque2B, "OIT", true, false, 19600528, none, 20261215, true⟩
  , ⟨"oit-c100-igualdad-remuneracion", .ddhhBloque2B, "OIT", true, false, 19580311, none, 20261215, true⟩
  , ⟨"oit-c105-abolicion-trabajo-forzoso", .ddhhBloque2B, "OIT", true, false, 19630205, none, 20261215, true⟩
  , ⟨"oit-c111-no-discriminacion-empleo", .ddhhBloque2B, "OIT", true, false, 19630710, none, 20261215, true⟩
  , ⟨"oit-c138-edad-minima", .ddhhBloque2B, "OIT", true, false, 20010919, none, 20261215, true⟩
  , ⟨"oit-c169-pueblos-indigenas", .ddhhBloque2B, "OIT", true, false, 19990515, none, 20261215, true⟩
  , ⟨"oit-c182-peores-formas-trabajo-infantil", .ddhhBloque2B, "OIT", true, false, 20010919, none, 20261215, true⟩
    -- 2C: Derecho Comunitario Andino (6 instrumentos)
  , ⟨"can-acuerdo-cartagena-1969", .comunidadAndina2C, "CAN", false, true, 19691016, none, 20261215, true⟩
  , ⟨"can-decision-486-propiedad-industrial", .comunidadAndina2C, "CAN", false, true, 20001201, none, 20261215, false⟩
  , ⟨"can-decision-578-doble-tributacion", .comunidadAndina2C, "CAN", false, true, 20050101, none, 20261215, false⟩
  , ⟨"can-decision-584-seguridad-salud-trabajo", .comunidadAndina2C, "CAN", false, true, 20040512, none, 20261215, false⟩
  , ⟨"can-decision-571-valor-aduana", .comunidadAndina2C, "CAN", false, true, 20040101, none, 20261215, false⟩
  , ⟨"can-decision-848-armonizacion-aduanera", .comunidadAndina2C, "CAN", false, true, 20190726, none, 20261215, false⟩
    -- 2D: Sectoriales multilaterales prioritarios (6 instrumentos)
  , ⟨"convencion-viena-1969-tratados", .sectorialPrioritario2D, "ONU", false, false, 20050313, none, 20261215, true⟩
  , ⟨"convencion-nueva-york-1958-arbitraje", .sectorialPrioritario2D, "ONU/CNUDMI", false, false, 19620403, none, 20261215, true⟩
  , ⟨"acuerdo-escazu-2018", .sectorialPrioritario2D, "CEPAL/ONU", true, false, 20210422, none, 20261215, true⟩
  , ⟨"acuerdo-omc-adpic-1994", .sectorialPrioritario2D, "OMC", false, false, 19960121, none, 20261215, true⟩
  , ⟨"convencion-merida-anticorrupcion-2003", .sectorialPrioritario2D, "ONU/UNODC", false, false, 20051214, none, 20261215, true⟩
  , ⟨"acuerdo-paris-cambio-climatico-2015", .sectorialPrioritario2D, "CMNUCC/ONU", false, false, 20171020, none, 20261215, true⟩
  ]

def tierInventario2A : TierFormalizacion := .artesanalNeon

theorem thm_catalogo_2A_conteos_exactos :
    catalogoTratados2A.length = 26 ∧
    (catalogoTratados2A.filter (fun t => t.subcatalogo == .ddhhBloque2B)).length = 14 ∧
    (catalogoTratados2A.filter (fun t => t.subcatalogo == .comunidadAndina2C)).length = 6 ∧
    (catalogoTratados2A.filter (fun t => t.subcatalogo == .sectorialPrioritario2D)).length = 6 := by
  decide

theorem thm_catalogo_2A_ids_unicos :
    let ids := catalogoTratados2A.map (·.id)
    ids.all (fun i => ids.count i == 1) = true := by
  decide

theorem thm_catalogo_2A_todos_activos_al_corte_2026 :
    catalogoTratados2A.all (fun t => tratadoActivoEn t 20261215 20261215) = true := by
  decide

theorem thm_art419_ddhh_y_comercial_exigen_asamblea :
    requiereAprobacionAsambleaArt419 .derechosYGarantiasConstitucionales = true ∧
    requiereAprobacionAsambleaArt419 .acuerdoComercial = true ∧
    requiereAprobacionAsambleaArt419 .otraSinReservaArt419 = false := by
  decide

end LeyesEc.Fase7B.Peldano2.Inventario2A
