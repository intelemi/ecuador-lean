import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonNobol

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Nobol**
(R.O. S. 995, 7 de agosto de 1992; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonNobol

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-nobol"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19920807
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ProvinciaArt1 where
  | guayas
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive AmbitoTerritorialArt2 where
  | parroquiaNobolYRecintos
  | otroTerritorio
  deriving DecidableEq, Repr, BEq

inductive SectorCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive TipoAsignacionArt4 where
  | legalGeneralCantones
  | especialCorrespondiente
  | ajenaCanton
  deriving DecidableEq, Repr, BEq

inductive EnteAdministradorDT1 where
  | municipioDaule
  | municipioNobol
  deriving DecidableEq, Repr, BEq

inductive OrganoConvocanteDT2 where
  | tribunalSupremoElectoral
  | otroOrgano
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

def cabeceraCantonalArt1 : String := "Narcisa de Jesús"

def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabecera : String) : Bool :=
  prov == .guayas && cabecera == cabeceraCantonalArt1

def perteneceJurisdiccionArt2 (ambito : AmbitoTerritorialArt2) : Bool :=
  match ambito with
  | .parroquiaNobolYRecintos => true
  | .otroTerritorio => false

def totalPuntosLinderacionArt3 : Nat := 15

def puntoLinderoValidoArt3 (sector : SectorCardinalArt3) (punto : Nat) : Bool :=
  match sector with
  | .norte | .este | .sur | .oeste =>
    decide (1 ≤ punto && punto ≤ totalPuntosLinderacionArt3)

def percibeAsignacionArt4 (tipo : TipoAsignacionArt4) (cantonVigente : Bool) : Bool :=
  cantonVigente &&
  match tipo with
  | .legalGeneralCantones | .especialCorrespondiente => true
  | .ajenaCanton => false

def administradorProvisionalDT1 (autoridadesElegidas : Bool) : EnteAdministradorDT1 :=
  if autoridadesElegidas then .municipioNobol else .municipioDaule

def convocatoriaEleccionesValidaDT2 (organo : OrganoConvocanteDT2) (enTiempoLegal : Bool) : Bool :=
  organo == .tribunalSupremoElectoral && enTiempoLegal

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el cantón Nobol (Vicente Piedrahíta) en la provincia del Guayas con cabecera en la ciudad de Narcisa de Jesús."
    , funcionesAsociadas := ["cabeceraCantonalArt1", "creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Fija la jurisdicción político-administrativa sobre la actual parroquia Nobol (Vicente Piedrahíta) con sus recintos."
    , funcionesAsociadas := ["perteneceJurisdiccionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Establece los límites cardinales Norte, Este, Sur y Oeste del cantón Nobol mediante 15 puntos de linderación."
    , funcionesAsociadas := ["totalPuntosLinderacionArt3", "puntoLinderoValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Reconoce al cantón Nobol las asignaciones legales generales para cantones y las especiales correspondientes."
    , funcionesAsociadas := ["percibeAsignacionArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Asigna temporalmente la administración parroquial al Municipio de Daule hasta la elección de las autoridades de Nobol."
    , funcionesAsociadas := ["administradorProvisionalDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Encomienda al Tribunal Supremo Electoral la convocatoria a elecciones de Presidente del Concejo y concejales en el tiempo legal."
    , funcionesAsociadas := ["convocatoriaEleccionesValidaDT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_administracion_daule_hasta_eleccion_dt1 :
    administradorProvisionalDT1 false = .municipioDaule ∧
    administradorProvisionalDT1 true = .municipioNobol := by
  exact ⟨rfl, rfl⟩

theorem thm_puntos_fuera_rango_invalidos_art3 :
    ∀ (s : SectorCardinalArt3) (p : Nat),
      (p = 0 ∨ p > totalPuntosLinderacionArt3) →
      puntoLinderoValidoArt3 s p = false := by
  intro s p hp
  unfold puntoLinderoValidoArt3
  cases s <;> rcases hp with rfl | hgt <;> simp [Nat.not_le_of_gt, *]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    creacionCantonValidaArt1 .guayas "Narcisa de Jesús" = true ∧
    creacionCantonValidaArt1 .otraProvincia "Narcisa de Jesús" = false ∧
    perteneceJurisdiccionArt2 .parroquiaNobolYRecintos = true ∧
    perteneceJurisdiccionArt2 .otroTerritorio = false ∧
    -- Art. 3 fronteras exactas: 0/1/2 y 14/15/16
    puntoLinderoValidoArt3 .norte 0 = false ∧
    puntoLinderoValidoArt3 .norte 1 = true ∧
    puntoLinderoValidoArt3 .este 2 = true ∧
    puntoLinderoValidoArt3 .sur 14 = true ∧
    puntoLinderoValidoArt3 .oeste 15 = true ∧
    puntoLinderoValidoArt3 .oeste 16 = false ∧
    percibeAsignacionArt4 .legalGeneralCantones true = true ∧
    percibeAsignacionArt4 .ajenaCanton true = false ∧
    administradorProvisionalDT1 false = .municipioDaule ∧
    convocatoriaEleccionesValidaDT2 .tribunalSupremoElectoral true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonNobol
