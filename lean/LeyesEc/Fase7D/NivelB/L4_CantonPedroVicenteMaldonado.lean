import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonPedroVicenteMaldonado

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Pedro Vicente Maldonado**
(R.O. S. 862, 28 de enero de 1992; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonPedroVicenteMaldonado

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-pedro-vicente-maldonado"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19920128
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive FuenteLimitesArt2 where
  | limitesParroquiaPedroVicenteMaldonado
  | otraDelimitacionAjena
  deriving DecidableEq, Repr, BEq

inductive TipoAsignacionArt3 where
  | legalGeneralCantones
  | especialCorrespondiente
  | ajenaCanton
  deriving DecidableEq, Repr, BEq

inductive ProvinciaDT1 where
  | pichincha
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive EnteAdministradorDT1 where
  | municipioSanMiguelDeLosBancos
  | municipioPedroVicenteMaldonado
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

def cabeceraCantonalArt1 : String := "Pedro Vicente Maldonado"

def creacionCantonValidaArt1 (cabecera : String) : Bool :=
  cabecera == cabeceraCantonalArt1

def limiteCantonalValidoArt2 (fuente : FuenteLimitesArt2) : Bool :=
  match fuente with
  | .limitesParroquiaPedroVicenteMaldonado => true
  | .otraDelimitacionAjena => false

def percibeAsignacionArt3 (tipo : TipoAsignacionArt3) (cantonReconocido : Bool) : Bool :=
  cantonReconocido &&
  match tipo with
  | .legalGeneralCantones | .especialCorrespondiente => true
  | .ajenaCanton => false

def administradorProvisionalDT1 (prov : ProvinciaDT1) (dignidadesElegidas : Bool) : Option EnteAdministradorDT1 :=
  match prov with
  | .pichincha =>
    if dignidadesElegidas then some .municipioPedroVicenteMaldonado
    else some .municipioSanMiguelDeLosBancos
  | .otraProvincia => none

def resolucionFechasElectoralesValidaDT2 (esTribunalElectoral : Bool) (conformeLey : Bool) : Bool :=
  esTribunalElectoral && conformeLey

def fechaPublicacionRODFU : Nat := 19920128

def leyVigenteEnFechaDFU (fechaConsulta : Nat) : Bool :=
  decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el cantón Pedro Vicente Maldonado cuya cabecera cantonal es la ciudad del mismo nombre."
    , funcionesAsociadas := ["cabeceraCantonalArt1", "creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Remite los límites del cantón Pedro Vicente Maldonado a los límites vigentes de la parroquia Pedro Vicente Maldonado."
    , funcionesAsociadas := ["limiteCantonalValidoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Reconoce al nuevo cantón las asignaciones que por Ley benefician a los cantones y las especiales correspondientes."
    , funcionesAsociadas := ["percibeAsignacionArt3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Mantiene la administración en la provincia de Pichincha a cargo del Municipio de San Miguel de los Bancos hasta la elección de dignidades."
    , funcionesAsociadas := ["administradorProvisionalDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Asigna al Tribunal Electoral resolver las fechas de convocatoria y realización de elecciones conforme a la Ley."
    , funcionesAsociadas := ["resolucionFechasElectoralesValidaDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Dispone la vigencia de la Ley desde su publicación en el Registro Oficial (28-01-1992)."
    , funcionesAsociadas := ["fechaPublicacionRODFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_administracion_san_miguel_bancos_dt1 :
    administradorProvisionalDT1 .pichincha false = some .municipioSanMiguelDeLosBancos ∧
    administradorProvisionalDT1 .pichincha true = some .municipioPedroVicenteMaldonado := by
  exact ⟨rfl, rfl⟩

theorem thm_vigencia_desde_publicacion_dfu :
    ∀ (f : Nat), f < fechaPublicacionRODFU → leyVigenteEnFechaDFU f = false := by
  intro f hf
  unfold leyVigenteEnFechaDFU
  simp [Nat.not_le_of_gt hf]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    creacionCantonValidaArt1 "Pedro Vicente Maldonado" = true ∧
    limiteCantonalValidoArt2 .limitesParroquiaPedroVicenteMaldonado = true ∧
    limiteCantonalValidoArt2 .otraDelimitacionAjena = false ∧
    percibeAsignacionArt3 .legalGeneralCantones true = true ∧
    administradorProvisionalDT1 .pichincha false = some .municipioSanMiguelDeLosBancos ∧
    administradorProvisionalDT1 .otraProvincia false = none ∧
    resolucionFechasElectoralesValidaDT2 true true = true ∧
    -- DFU fronteras exactas: 19920127 / 19920128 / 19920129
    leyVigenteEnFechaDFU 19920127 = false ∧
    leyVigenteEnFechaDFU 19920128 = true ∧
    leyVigenteEnFechaDFU 19920129 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonPedroVicenteMaldonado
