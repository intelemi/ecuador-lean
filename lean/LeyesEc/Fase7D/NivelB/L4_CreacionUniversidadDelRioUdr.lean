import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadDelRioUdr

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de Creación de la Universidad del Río-UDR**
(R.O. S. 383, 6 de diciembre de 2018; 8/8 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadDelRioUdr

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (8/8 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-de-la-universidad-del-rio-udr"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 8
  , fechaVigenciaDesde := 20181206
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "disposicion-general-unica"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive PromotorUDRArt1 where
  | pontificiaUniversidadCatolicaValparaiso
  | fundacionNicasioSafadi
  | otroTercero
  deriving DecidableEq, Repr, BEq

inductive FuentePatrimonioUDRArt3 where
  | determinadasEnLOES
  | proyectosOProgramasInversionImplementacion
  | fuenteNoAutorizada
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def regimenJuridicoUDRValidoArt1 (derechoPrivado sinFinesLucro autonomiaIntegral : Bool) : Bool :=
  derechoPrivado && sinFinesLucro && autonomiaIntegral

def esPromotorReconocidoArt1 (p : PromotorUDRArt1) : Bool :=
  match p with
  | .pontificiaUniversidadCatolicaValparaiso => true
  | .fundacionNicasioSafadi => true
  | .otroTercero => false

def sedeMatrizCantonArt2 : String := "Guayaquil"

def sedeUDRAutorizadaArt2 (enCantonGuayaquil aprobacionCES : Bool) : Bool :=
  enCantonGuayaquil || aprobacionCES

def esFuentePatrimonioValidaArt3 (f : FuentePatrimonioUDRArt3) : Bool :=
  match f with
  | .determinadasEnLOES => true
  | .proyectosOProgramasInversionImplementacion => true
  | .fuenteNoAutorizada => false

def aplicaRegimenSupletorioLOESDGU (previstoEnLeyEspecial conformeLOESYCES : Bool) : Bool :=
  previstoEnLeyEspecial || conformeLOESYCES

def designacionAutoridadesValidaDT1 (conformeCRELOESYReglamentos : Bool) : Bool :=
  conformeCRELOESYReglamentos

def plazoAprobacionEstatutosOCASDT2 : Dias := ⟨90⟩

def estatutosAprobadosEnPlazoDT2 (diasDesdeDesignacionAutoridades : Dias)
    (aprobadoPorOCAS tramitadoAnteCES : Bool) : Bool :=
  aprobadoPorOCAS && tramitadoAnteCES &&
  decide (diasDesdeDesignacionAutoridades.valor ≤ plazoAprobacionEstatutosOCASDT2.valor)

def transferenciaBienesValidaDT3 (conformePlazosYProcedimientosLOES : Bool) : Bool :=
  conformePlazosYProcedimientosLOES

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 8/8
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación de la UDR como IES de derecho privado sin fines de lucro, autónoma, promovida por PUCV y Fundación Nicasio Safadi."
    , funcionesAsociadas := ["regimenJuridicoUDRValidoArt1", "esPromotorReconocidoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Sede matriz en Guayaquil (Guayas) y exigencia de aprobación del CES para sedes en otras provincias."
    , funcionesAsociadas := ["sedeMatrizCantonArt2", "sedeUDRAutorizadaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Patrimonio y fuentes de financiamiento conforme a la LOES y proyectos de inversión de implementación."
    , funcionesAsociadas := ["esFuentePatrimonioValidaArt3"] }
  , { unidadId := "disposicion-general-unica"
    , categoria := .regla_determinista
    , resumen := "Supletoriedad de la LOES, su reglamento general y normativa expedida por el CES."
    , funcionesAsociadas := ["aplicaRegimenSupletorioLOESDGU"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Designación de órganos colegiados y máximas autoridades conforme a CRE, LOES y reglamentos."
    , funcionesAsociadas := ["designacionAutoridadesValidaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días desde la designación de autoridades para que el OCAS apruebe estatutos y tramite ante el CES."
    , funcionesAsociadas := ["plazoAprobacionEstatutosOCASDT2", "estatutosAprobadosEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Transferencia de bienes y recursos de la propuesta técnico-académica conforme a plazos y procedimientos de la LOES."
    , funcionesAsociadas := ["transferenciaBienesValidaDT3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_sede_fuera_guayaquil_requiere_ces_art2 :
    sedeUDRAutorizadaArt2 false false = false := by
  rfl

theorem thm_estatutos_fuera_90_dias_rechazados_dt2 :
    ∀ (d : Dias) (oc ces : Bool),
      d.valor > 90 →
      estatutosAprobadosEnPlazoDT2 d oc ces = false := by
  intro d oc ces hd
  unfold estatutosAprobadosEnPlazoDT2 plazoAprobacionEstatutosOCASDT2
  cases oc <;> cases ces <;> simp
  omega

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    regimenJuridicoUDRValidoArt1 true true true = true ∧
    esPromotorReconocidoArt1 .pontificiaUniversidadCatolicaValparaiso = true ∧
    esPromotorReconocidoArt1 .fundacionNicasioSafadi = true ∧
    esPromotorReconocidoArt1 .otroTercero = false ∧
    sedeMatrizCantonArt2 = "Guayaquil" ∧
    sedeUDRAutorizadaArt2 true false = true ∧
    sedeUDRAutorizadaArt2 false true = true ∧
    sedeUDRAutorizadaArt2 false false = false ∧
    esFuentePatrimonioValidaArt3 .determinadasEnLOES = true ∧
    esFuentePatrimonioValidaArt3 .fuenteNoAutorizada = false ∧
    aplicaRegimenSupletorioLOESDGU false true = true ∧
    designacionAutoridadesValidaDT1 true = true ∧
    -- Frontera exacta 90 días DT2: 89 / 90 / 91
    estatutosAprobadosEnPlazoDT2 ⟨89⟩ true true = true ∧
    estatutosAprobadosEnPlazoDT2 ⟨90⟩ true true = true ∧
    estatutosAprobadosEnPlazoDT2 ⟨91⟩ true true = false ∧
    transferenciaBienesValidaDT3 true = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadDelRioUdr
