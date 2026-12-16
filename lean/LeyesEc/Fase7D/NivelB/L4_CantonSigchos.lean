import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonSigchos

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Sigchos**
(R.O. Suplemento 995, 7 de agosto de 1992; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonSigchos

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-sigchos"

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
  | cotopaxi
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaArt2 where
  | sigchos
  | lasPampas
  | paloQuemado
  | isinlivi
  | chugchilan
  | futuraCreada
  | ajenaJurisdiccion
  deriving DecidableEq, Repr, BEq

inductive SectorCardinalArt3 where
  | norteYEste
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive TipoAsignacionArt4 where
  | legalGeneral
  | normaEspecial
  | ajenaCanton
  deriving DecidableEq, Repr, BEq

inductive EnteAdministradorDT1 where
  | municipalidadesLatacungaYPujili
  | municipioSigchos
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

def cabeceraCantonalArt1 : String := "Sigchos"

def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabecera : String) : Bool :=
  prov == .cotopaxi && cabecera == cabeceraCantonalArt1

def parroquiaEnJurisdiccionArt2 (parr : ParroquiaArt2) : Bool :=
  match parr with
  | .sigchos | .lasPampas | .paloQuemado | .isinlivi | .chugchilan | .futuraCreada => true
  | .ajenaJurisdiccion => false

def totalPuntosLinderacionArt3 : Nat := 57

def puntoLinderoValidoArt3 (sector : SectorCardinalArt3) (punto : Nat) : Bool :=
  match sector with
  | .norteYEste | .sur | .oeste =>
    decide (1 ≤ punto && punto ≤ totalPuntosLinderacionArt3)

def percibeAsignacionArt4 (tipo : TipoAsignacionArt4) (cantonVigente : Bool) : Bool :=
  cantonVigente &&
  match tipo with
  | .legalGeneral | .normaEspecial => true
  | .ajenaCanton => false

def administradorProvisionalDT1 (dignidadesElegidas : Bool) : EnteAdministradorDT1 :=
  if dignidadesElegidas then .municipioSigchos else .municipalidadesLatacungaYPujili

def convocatoriaEleccionesValidaDT2 (esTSE : Bool) (enTiempoLeyElecciones : Bool) : Bool :=
  esTSE && enTiempoLeyElecciones

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el cantón Sigchos en la provincia de Cotopaxi con cabecera cantonal en Sigchos."
    , funcionesAsociadas := ["cabeceraCantonalArt1", "creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Integra la jurisdicción con Sigchos, Las Pampas, Palo Quemado, Isinlivi, Chugchilán y las que posteriormente se crearen."
    , funcionesAsociadas := ["parroquiaEnJurisdiccionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Fija los límites del cantón Sigchos en Norte y Este, Sur y Oeste mediante 57 puntos de linderación."
    , funcionesAsociadas := ["totalPuntosLinderacionArt3", "puntoLinderoValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Reconoce al nuevo cantón las asignaciones que por Ley y normas especiales le correspondan."
    , funcionesAsociadas := ["percibeAsignacionArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Mantiene las cinco parroquias bajo administración de las Municipalidades de Latacunga y Pujilí hasta la elección de dignidades de Sigchos."
    , funcionesAsociadas := ["administradorProvisionalDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Dispone que el Tribunal Supremo Electoral convoque a elecciones en el tiempo que determine la Ley de Elecciones."
    , funcionesAsociadas := ["convocatoriaEleccionesValidaDT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_administracion_latacunga_pujili_dt1 :
    administradorProvisionalDT1 false = .municipalidadesLatacungaYPujili ∧
    administradorProvisionalDT1 true = .municipioSigchos := by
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
    creacionCantonValidaArt1 .cotopaxi "Sigchos" = true ∧
    parroquiaEnJurisdiccionArt2 .chugchilan = true ∧
    parroquiaEnJurisdiccionArt2 .ajenaJurisdiccion = false ∧
    -- Art. 3 fronteras exactas: 0/1/2 y 56/57/58
    puntoLinderoValidoArt3 .norteYEste 0 = false ∧
    puntoLinderoValidoArt3 .norteYEste 1 = true ∧
    puntoLinderoValidoArt3 .sur 2 = true ∧
    puntoLinderoValidoArt3 .sur 56 = true ∧
    puntoLinderoValidoArt3 .oeste 57 = true ∧
    puntoLinderoValidoArt3 .oeste 58 = false ∧
    percibeAsignacionArt4 .normaEspecial true = true ∧
    administradorProvisionalDT1 false = .municipalidadesLatacungaYPujili ∧
    convocatoriaEleccionesValidaDT2 true true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonSigchos
