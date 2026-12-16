import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonLaJoyaDeLosSachas

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón la Joya de los Sachas**
(R.O. 996, 9 de agosto de 1988; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-la-joya-de-los-sachas`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonLaJoyaDeLosSachas

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-la-joya-de-los-sachas"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19880809
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ProvinciaArt1 where
  | napo
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaJurisdiccionArt2 where
  | sanSebastianDeCoca
  | sanCarlos
  | enokanqui
  | pompeya
  | otraParroquiaAjena
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive CriterioLinderoArt4 where
  | accidenteGeograficoReferenciado
  | coordenadaGeograficaUnica
  deriving DecidableEq, Repr, BEq

inductive MunicipioEncargadoDTU where
  | municipioOrellana
  | municipioLaJoyaDeLosSachas
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def fechaPublicacionRODFU : Nat := 19880809

/-- Art. 1: creación del cantón La Joya de los Sachas en Napo con cabecera en la ciudad homónima. -/
def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabeceraLaJoyaDeLosSachas : Bool) : Bool :=
  match prov with
  | .napo => cabeceraLaJoyaDeLosSachas
  | .otraProvincia => false

/-- Art. 2: jurisdicción político-administrativa sobre San Sebastián de Coca, San Carlos, Enokanqui y Pompeya. -/
def enJurisdiccionCantonArt2 (p : ParroquiaJurisdiccionArt2) : Bool :=
  match p with
  | .sanSebastianDeCoca | .sanCarlos | .enokanqui | .pompeya => true
  | .otraParroquiaAjena => false

/-- Art. 3: límites cardinales incluyendo la Isla Pompeya en el curso principal del Río Napo. -/
def linderoCardinalValidoArt3 (p : PuntoCardinalArt3) (enPoligonoOficial : Bool) : Bool :=
  match p with
  | .norte | .este | .sur | .oeste => enPoligonoOficial

/-- Art. 4: permanencia del Recinto El Eno en Lago Agrio y prevalencia de accidentes geográficos salvo referencia única en coordenadas. -/
def recintoElEnoEnLagoAgrioArt4 (esRecintoElEno : Bool) : Bool :=
  esRecintoElEno

def criterioPrevalenteLinderoArt4 (unicaReferenciaEsCoordenada : Bool) : CriterioLinderoArt4 :=
  if unicaReferenciaEsCoordenada then .coordenadaGeograficaUnica else .accidenteGeograficoReferenciado

/-- Art. 5: asignaciones de Retención Automática e Inversiones al PGE del Fondo Nacional de Participaciones. -/
def percibeAsignacionesFNPArt5 (retencionAuto : Bool) (inversionFNP : Bool) : Bool :=
  retencionAuto || inversionFNP

/-- Disposición Transitoria Única: administración transitoria por Municipio de Orellana y convocatoria TSE. -/
def municipioAdministradorDTU (autoridadesElectas : Bool) : MunicipioEncargadoDTU :=
  if autoridadesElectas then .municipioLaJoyaDeLosSachas else .municipioOrellana

/-- Disposición Final Única: vigencia desde publicación en Registro Oficial (1988-08-09). -/
def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón La Joya de los Sachas en la provincia de Napo con cabecera en la ciudad homónima."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprensiva de las parroquias San Sebastián de Coca, San Carlos, Enokanqui y Pompeya."
    , funcionesAsociadas := ["enJurisdiccionCantonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales cardinales por ríos Eno, Napo (incluida Isla Pompeya), Yanayacu, Coca y Aguarico."
    , funcionesAsociadas := ["linderoCardinalValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Adscripción del Recinto El Eno a Lago Agrio (rectificación de límite Sur) y prevalencia de accidentes geográficos sobre coordenadas."
    , funcionesAsociadas := ["recintoElEnoEnLagoAgrioArt4", "criterioPrevalenteLinderoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Asignaciones de Retención Automática e Inversiones al PGE del Fondo Nacional de Participaciones."
    , funcionesAsociadas := ["percibeAsignacionesFNPArt5"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria por el Municipio de Orellana y convocatoria electoral del TSE conforme a la ley."
    , funcionesAsociadas := ["municipioAdministradorDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (9 de agosto de 1988)."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_solo_napo_art1 :
    ∀ (cab : Bool), creacionCantonValidaArt1 .otraProvincia cab = false := by
  intro cab
  rfl

theorem thm_cuatro_parroquias_art2 :
    enJurisdiccionCantonArt2 .sanSebastianDeCoca = true ∧
    enJurisdiccionCantonArt2 .sanCarlos = true ∧
    enJurisdiccionCantonArt2 .enokanqui = true ∧
    enJurisdiccionCantonArt2 .pompeya = true := by
  decide

theorem thm_antes_ro_no_vigente_dfu :
    ∀ (f : Nat), f < fechaPublicacionRODFU → leyVigenteDesdeRODFU true f = false := by
  intro f hf
  unfold leyVigenteDesdeRODFU
  have hnot : ¬ (fechaPublicacionRODFU ≤ f) := by omega
  simp [hnot]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) y casos por unidad
-- ============================================================================

example :
    creacionCantonValidaArt1 .napo true = true ∧
    creacionCantonValidaArt1 .napo false = false ∧
    enJurisdiccionCantonArt2 .pompeya = true ∧
    enJurisdiccionCantonArt2 .otraParroquiaAjena = false ∧
    linderoCardinalValidoArt3 .sur true = true ∧
    linderoCardinalValidoArt3 .norte false = false ∧
    recintoElEnoEnLagoAgrioArt4 true = true ∧
    criterioPrevalenteLinderoArt4 false = .accidenteGeograficoReferenciado ∧
    criterioPrevalenteLinderoArt4 true = .coordenadaGeograficaUnica ∧
    percibeAsignacionesFNPArt5 true false = true ∧
    percibeAsignacionesFNPArt5 false false = false ∧
    municipioAdministradorDTU false = .municipioOrellana ∧
    municipioAdministradorDTU true = .municipioLaJoyaDeLosSachas ∧
    leyVigenteDesdeRODFU true 19880808 = false ∧
    leyVigenteDesdeRODFU true 19880809 = true ∧
    leyVigenteDesdeRODFU true 19880810 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonLaJoyaDeLosSachas
