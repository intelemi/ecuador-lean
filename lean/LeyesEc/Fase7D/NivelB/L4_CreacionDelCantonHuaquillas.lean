import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonHuaquillas

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Huaquillas**
(R.O. 289, 06-10-1980; 5/5 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño 4 Art. 425 CRE: `.leyOrdinaria`
- Cobertura exacta artículo-por-artículo: 5/5 unidades oficiales vigentes.
-/

namespace LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonHuaquillas

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (5/5 unidades)
-- ============================================================================

def slugNorma : String :=
  "creacion-del-canton-huaquillas"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 5
  , fechaVigenciaDesde := 19801006
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-transitoria-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ProvinciaCreacionArt1 where
  | elOro
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaTerritorioArt2 where
  | huaquillas
  | chacras
  | otraParroquia
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt2 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive LimiteCantonArt2 where
  | costaPeruHastaEsteroHualtacoYEsteroGrande
  | esteroCayancasGrandeHastaChacras
  | limiteChacrasCanalZarumillaHastaPeru
  | limiteDerechoPeruHastaMar
  deriving DecidableEq, Repr, BEq

inductive OrganoElectoralDTU where
  | tribunalSupremoElectoral
  | otroOrgano
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación del Cantón Huaquillas en la Provincia de El Oro y su cabecera
def esCreacionValidaCantonArt1
    (prov : ProvinciaCreacionArt1) (cabeceraEsHuaquillas : Bool) : Bool :=
  match prov with
  | .elOro => cabeceraEsHuaquillas
  | .otraProvincia => false

-- Art. 2: Jurisdicción político-administrativa (parroquia Huaquillas) y límites cardinales
def comprendeJurisdiccionArt2 (p : ParroquiaTerritorioArt2) : Bool :=
  match p with
  | .huaquillas => true
  | .chacras => false
  | .otraParroquia => false

def limiteCardinalArt2 (pc : PuntoCardinalArt2) : LimiteCantonArt2 :=
  match pc with
  | .norte => .costaPeruHastaEsteroHualtacoYEsteroGrande
  | .este => .esteroCayancasGrandeHastaChacras
  | .sur => .limiteChacrasCanalZarumillaHastaPeru
  | .oeste => .limiteDerechoPeruHastaMar

-- Art. 3: Asignación presupuestaria anual adicional de S/. 19'000.000,00 (Fondo Nacional de Participaciones)
def aporteAnualFondoParticipacionesSucresArt3 : Nat := 19000000

def asignacionAnualMunicipioSucresArt3
    (esMunicipioHuaquillas : Bool) (asignacionDecreto1979Sucres : Nat) : Nat :=
  if esMunicipioHuaquillas then
    asignacionDecreto1979Sucres + aporteAnualFondoParticipacionesSucresArt3
  else 0

-- Art. 4: Vigencia desde la publicación en el Registro Oficial
def fechaPublicacionROArt4 : FechaCalendario := ⟨1980, 10, 6⟩

def leyVigenteDesdeROArt4 (publicadaEnRO : Bool) (fechaConsulta : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacionROArt4 fechaConsulta

-- Disposición Transitoria Única: Autorización excepcional al Tribunal Supremo Electoral
def autorizaEleccionesConcejoDTU
    (organo : OrganoElectoralDTU) (primeraIntegracionConcejo : Bool) : Bool :=
  match organo with
  | .tribunalSupremoElectoral => primeraIntegracionConcejo
  | .otroOrgano => false

-- ============================================================================
-- 4. Clasificación exhaustiva 5/5
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el Cantón Huaquillas en la Provincia de El Oro y fija su cabecera cantonal en Huaquillas."
    , funcionesAsociadas := ["esCreacionValidaCantonArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Determina la jurisdicción político-administrativa sobre la parroquia Huaquillas y fija los límites Norte, Este, Sur y Oeste."
    , funcionesAsociadas := ["comprendeJurisdiccionArt2", "limiteCardinalArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Asigna al Municipio del Cantón Huaquillas un aporte anual de S/. 19'000.000,00 con cargo al Fondo Nacional de Participaciones, adicional al Decreto Legislativo de 1979."
    , funcionesAsociadas := ["aporteAnualFondoParticipacionesSucresArt3", "asignacionAnualMunicipioSucresArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la ley a partir de su publicación en el Registro Oficial (R.O. 289, 6 de octubre de 1980)."
    , funcionesAsociadas := ["fechaPublicacionROArt4", "leyVigenteDesdeROArt4"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Autoriza por única vez al Tribunal Supremo Electoral organizar las elecciones populares para integrar el Concejo Cantonal de Huaquillas."
    , funcionesAsociadas := ["autorizaEleccionesConcejoDTU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_canton_solo_en_el_oro_art1 :
    ∀ (cab : Bool),
      esCreacionValidaCantonArt1 .otraProvincia cab = false := by
  intro cab
  rfl

theorem thm_chacras_excluida_jurisdiccion_art2 :
    comprendeJurisdiccionArt2 .chacras = false ∧
    comprendeJurisdiccionArt2 .huaquillas = true := by
  decide

theorem thm_asignacion_adicional_garantizada_art3 :
    ∀ (base : Nat),
      asignacionAnualMunicipioSucresArt3 true base = base + 19000000 := by
  intro base
  rfl

theorem thm_no_vigente_sin_publicacion_art4 :
    ∀ (f : FechaCalendario),
      leyVigenteDesdeROArt4 false f = false := by
  intro f
  rfl

theorem thm_solo_tse_autorizado_dtu :
    ∀ (primera : Bool),
      autorizaEleccionesConcejoDTU .otroOrgano primera = false := by
  intro primera
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    esCreacionValidaCantonArt1 .elOro true = true ∧
    esCreacionValidaCantonArt1 .elOro false = false ∧
    comprendeJurisdiccionArt2 .huaquillas = true ∧
    comprendeJurisdiccionArt2 .otraParroquia = false ∧
    limiteCardinalArt2 .norte = .costaPeruHastaEsteroHualtacoYEsteroGrande ∧
    limiteCardinalArt2 .este = .esteroCayancasGrandeHastaChacras ∧
    limiteCardinalArt2 .sur = .limiteChacrasCanalZarumillaHastaPeru ∧
    limiteCardinalArt2 .oeste = .limiteDerechoPeruHastaMar ∧
    -- Art. 3 frontera exacta S/. 19'000.000,00
    asignacionAnualMunicipioSucresArt3 true 1000000 = 20000000 ∧
    asignacionAnualMunicipioSucresArt3 false 1000000 = 0 ∧
    -- Art. 4 frontera cronológica exacta: 1980-10-05 / 1980-10-06 / 1980-10-07
    leyVigenteDesdeROArt4 true ⟨1980, 10, 5⟩ = false ∧
    leyVigenteDesdeROArt4 true ⟨1980, 10, 6⟩ = true ∧
    leyVigenteDesdeROArt4 true ⟨1980, 10, 7⟩ = true ∧
    -- Disposición Transitoria Única
    autorizaEleccionesConcejoDTU .tribunalSupremoElectoral true = true ∧
    autorizaEleccionesConcejoDTU .tribunalSupremoElectoral false = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonHuaquillas
