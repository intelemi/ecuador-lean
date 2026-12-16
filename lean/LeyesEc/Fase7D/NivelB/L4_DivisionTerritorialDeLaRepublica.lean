import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_DivisionTerritorialDeLaRepublica

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de División Territorial de la República**
(Ley No. 156 del Congreso de la República de Colombia, 25-06-1824, Gaceta de Colombia núm. 142; 13/13 unidades en el corpus).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 1: división general en `12` departamentos, incluyendo los departamentos del Distrito del Sur: Ecuador (`10`, Quito), Asuay (`11`, Cuenca) y Guayaquil (`12`, Guayaquil).
  - Art. 11: Departamento del Ecuador comprende `3` provincias (Pichincha con `5` cantones, Imbabura con `4` cantones y Chimboraso con `6` cantones).
  - Art. 12: Departamento del Asuay comprende `3` provincias (Cuenca con `4` cantones, Loja con `4` cantones y Jaén de Bracamoros y Mainas con `3` cantones).
  - Art. 13: Departamento de Guayaquil comprende `2` provincias (Guayaquil con `6` cantones y Manabí con `3` cantones).
  - Art. 14–15: reunión de `≥ 2` cantones en circuito bajo un juez político, agregación provisional de municipalidades por corta población y establecimiento de `≥ 2` jueces políticos en cantones vastos.
  - Art. 16–17: municipalidad en cabeceras subsistentes, erección en villas con título en papel de `1`.ª clase del sello `1`.º, y fijación provisional de límites por el Ejecutivo.
  - Arts. 20–22: delimitación territorial del Departamento de Quito (boca del Ancón), provincia de Manabí (desde río Colonche) y frontera con el Departamento del Cauca (río Carchi).
  - Art. 23: regla electoral transitoria para nuevos departamentos y provincias.
  - `formula-de-expedicion`: fórmula protocolaria de expedición y sanción ejecutiva (`.no_operativa`).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_DivisionTerritorialDeLaRepublica

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (13/13 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-division-territorial-de-la-republica"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 13
  , fechaVigenciaDesde := 18240625
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-11"
  , "art-12"
  , "art-13"
  , "art-14"
  , "art-15"
  , "art-16"
  , "art-17"
  , "art-20"
  , "art-21"
  , "art-22"
  , "art-23"
  , "formula-de-expedicion"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive DepartamentoSurArt1 where
  | ecuador
  | asuay
  | guayaquil
  deriving DecidableEq, Repr, BEq

inductive ProvinciaEcuadorArt11 where
  | pichincha
  | imbabura
  | chimboraso
  deriving DecidableEq, Repr, BEq

inductive ProvinciaAsuayArt12 where
  | cuenca
  | loja
  | jaenYMainas
  deriving DecidableEq, Repr, BEq

inductive ProvinciaGuayaquilArt13 where
  | guayaquil
  | manabi
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt15CortaPoblacionOVastoTerritorio : FormalisationBoundary :=
  { unidadId := "art-15"
  , conceptoIndeterminado := "Corta población para agregación municipal o cantón muy vasto para múltiples jueces políticos"
  , motivoAbstencion :=
      "La evaluación demográfica o geográfica para agregar cantones provisionalmente o crear varios jueces políticos queda entregada al juicio del Poder Ejecutivo."
  , autoridadInterprete := "Poder Ejecutivo con cuenta al Congreso"
  }

-- ============================================================================
-- 4. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1
def totalDepartamentosColombiaArt1 : Nat := 12

def numeroDepartamentoSurArt1 (d : DepartamentoSurArt1) : Nat :=
  match d with
  | .ecuador => 10
  | .asuay => 11
  | .guayaquil => 12

def esDepartamentoValidoArt1 (numDep : Nat) : Bool :=
  numDep > 0 && decide (numDep ≤ totalDepartamentosColombiaArt1)

-- Art. 11, 12, 13
def cantonesProvinciaEcuadorArt11 (p : ProvinciaEcuadorArt11) : Nat :=
  match p with
  | .pichincha => 5
  | .imbabura => 4
  | .chimboraso => 6

def cantonesProvinciaAsuayArt12 (p : ProvinciaAsuayArt12) : Nat :=
  match p with
  | .cuenca => 4
  | .loja => 4
  | .jaenYMainas => 3

def cantonesProvinciaGuayaquilArt13 (p : ProvinciaGuayaquilArt13) : Nat :=
  match p with
  | .guayaquil => 6
  | .manabi => 3

-- Art. 14, 15, 16, 17
def minimoCantonesCircuitoArt14 : Nat := 2

def puedeFormarCircuitoJuezPoliticoArt14 (cantonesReunidos : Nat) : Bool :=
  decide (cantonesReunidos ≥ minimoCantonesCircuitoArt14)

def minimoJuecesCantonVastoArt15 : Nat := 2

def regimenAdministrativoExcepcionalArt15
    (sinMunicipalidadPropia : Bool) (juecesPoliticos : Nat) : Bool :=
  if sinMunicipalidadPropia then true
  else decide (juecesPoliticos ≥ minimoJuecesCantonVastoArt15)

def clasePapelTituloVillaArt16 : Nat := 1
def selloPapelTituloVillaArt16 : Nat := 1

def tituloVillaValidoArt16
    (cabeceraSubsiste esParroquiaAntes : Bool) (clasePapel selloPapel : Nat) : Bool :=
  cabeceraSubsiste && esParroquiaAntes &&
  decide (clasePapel == clasePapelTituloVillaArt16) &&
  decide (selloPapel == selloPapelTituloVillaArt16)

def competenciaLimitesArt17 (esLimiteDefinitivo : Bool) (autoridadCongreso : Bool) : Bool :=
  if esLimiteDefinitivo then autoridadCongreso else true

-- Art. 20, 21, 22, 23
def limiteLitoralQuitoArt20 (llegaHastaBocaAncon : Bool) : Bool :=
  llegaHastaBocaAncon

def territorioManabiDesdeColoncheArt21 (desdeRioColonche : Bool) : Bool :=
  desdeRioColonche

def limiteCaucaEcuadorRioCarchiArt22 (enRioCarchi : Bool) : Bool :=
  enRioCarchi

def habilitadoEleccionParlamentariaYProvincialArt23
    (esNuevoEnteTerritorial enProximaAsambleaConstitucional : Bool) : Bool :=
  if esNuevoEnteTerritorial then enProximaAsambleaConstitucional else true

-- ============================================================================
-- 5. Clasificación exhaustiva 13/13
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "División general en 12 departamentos, comprendiendo Ecuador (10), Asuay (11) y Guayaquil (12)."
    , funcionesAsociadas := ["numeroDepartamentoSurArt1", "esDepartamentoValidoArt1"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Departamento del Ecuador integrado por Pichincha (5 cantones), Imbabura (4 cantones) y Chimboraso (6 cantones)."
    , funcionesAsociadas := ["cantonesProvinciaEcuadorArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Departamento del Asuay integrado por Cuenca (4 cantones), Loja (4 cantones) y Jaén y Mainas (3 cantones)."
    , funcionesAsociadas := ["cantonesProvinciaAsuayArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Departamento de Guayaquil integrado por Guayaquil (6 cantones) y Manabí (3 cantones)."
    , funcionesAsociadas := ["cantonesProvinciaGuayaquilArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Efectos constitucionales de los cantones y facultad de reunir ≥2 cantones en circuito bajo un juez político."
    , funcionesAsociadas := ["puedeFormarCircuitoJuezPoliticoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_mixta
    , resumen := "Agregación municipal provisional por corta población y establecimiento de ≥2 jueces políticos en cantones vastos."
    , funcionesAsociadas := ["regimenAdministrativoExcepcionalArt15", "fronteraArt15CortaPoblacionOVastoTerritorio"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Municipalidad en cabeceras subsistentes y erección en villas con título en papel de primera clase del sello primero."
    , funcionesAsociadas := ["tituloVillaValidoArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Fijación provisional de límites cantonales y levantamiento de mapas por el Ejecutivo; fijación definitiva por la Legislatura."
    , funcionesAsociadas := ["competenciaLimitesArt17"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Límites interiores y litorales del Departamento de Quito hasta la boca del Ancón."
    , funcionesAsociadas := ["limiteLitoralQuitoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción territorial de la nueva provincia de Manabí desde el río Colonche."
    , funcionesAsociadas := ["territorioManabiDesdeColoncheArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Delimitación entre el Departamento del Cauca y el del Ecuador en el río Carchi."
    , funcionesAsociadas := ["limiteCaucaEcuadorRioCarchiArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_derrotable
    , resumen := "Diferimiento electoral de nuevos departamentos y provincias hasta las próximas asambleas constitucionales."
    , funcionesAsociadas := ["habilitadoEleccionParlamentariaYProvincialArt23"] }
  , { unidadId := "formula-de-expedicion"
    , categoria := .no_operativa
    , resumen := "Fórmula protocolaria de expedición legislativa (23-06-1824) y sanción ejecutiva (25-06-1824)."
    , funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_departamentos_sur_son_validos_art1 :
    ∀ (d : DepartamentoSurArt1),
      esDepartamentoValidoArt1 (numeroDepartamentoSurArt1 d) = true := by
  intro d
  cases d <;> rfl

theorem thm_total_cantones_sur_exacto_art11_13 :
    (cantonesProvinciaEcuadorArt11 .pichincha +
     cantonesProvinciaEcuadorArt11 .imbabura +
     cantonesProvinciaEcuadorArt11 .chimboraso) +
    (cantonesProvinciaAsuayArt12 .cuenca +
     cantonesProvinciaAsuayArt12 .loja +
     cantonesProvinciaAsuayArt12 .jaenYMainas) +
    (cantonesProvinciaGuayaquilArt13 .guayaquil +
     cantonesProvinciaGuayaquilArt13 .manabi) = 35 := by
  rfl

theorem thm_un_canton_no_forma_circuito_art14 :
    ∀ (c : Nat),
      c < 2 →
      puedeFormarCircuitoJuezPoliticoArt14 c = false := by
  intro c hc
  unfold puedeFormarCircuitoJuezPoliticoArt14 minimoCantonesCircuitoArt14
  have h : ¬ (c ≥ 2) := by omega
  simp [h]

theorem thm_limite_definitivo_requiere_congreso_art17 :
    competenciaLimitesArt17 true false = false := by
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 fronteras: 0/1/2 y 11/12/13 departamentos
    esDepartamentoValidoArt1 0 = false ∧
    esDepartamentoValidoArt1 1 = true ∧
    esDepartamentoValidoArt1 11 = true ∧
    esDepartamentoValidoArt1 12 = true ∧
    esDepartamentoValidoArt1 13 = false ∧
    numeroDepartamentoSurArt1 .ecuador = 10 ∧
    numeroDepartamentoSurArt1 .asuay = 11 ∧
    numeroDepartamentoSurArt1 .guayaquil = 12 ∧
    -- Art. 11, 12, 13 cantones
    cantonesProvinciaEcuadorArt11 .pichincha = 5 ∧
    cantonesProvinciaEcuadorArt11 .imbabura = 4 ∧
    cantonesProvinciaEcuadorArt11 .chimboraso = 6 ∧
    cantonesProvinciaAsuayArt12 .cuenca = 4 ∧
    cantonesProvinciaAsuayArt12 .loja = 4 ∧
    cantonesProvinciaAsuayArt12 .jaenYMainas = 3 ∧
    cantonesProvinciaGuayaquilArt13 .guayaquil = 6 ∧
    cantonesProvinciaGuayaquilArt13 .manabi = 3 ∧
    -- Art. 14 frontera: 1/2/3 cantones
    puedeFormarCircuitoJuezPoliticoArt14 1 = false ∧
    puedeFormarCircuitoJuezPoliticoArt14 2 = true ∧
    puedeFormarCircuitoJuezPoliticoArt14 3 = true ∧
    -- Art. 15 frontera: 1/2/3 jueces
    regimenAdministrativoExcepcionalArt15 false 1 = false ∧
    regimenAdministrativoExcepcionalArt15 false 2 = true ∧
    regimenAdministrativoExcepcionalArt15 false 3 = true ∧
    -- Art. 16 frontera: clase 1/2, sello 1/2
    tituloVillaValidoArt16 true true 1 1 = true ∧
    tituloVillaValidoArt16 true true 2 1 = false ∧
    tituloVillaValidoArt16 true true 1 2 = false ∧
    -- Art. 17, 20, 21, 22, 23
    competenciaLimitesArt17 true true = true ∧
    limiteLitoralQuitoArt20 true = true ∧
    territorioManabiDesdeColoncheArt21 true = true ∧
    limiteCaucaEcuadorRioCarchiArt22 true = true ∧
    habilitadoEleccionParlamentariaYProvincialArt23 true true = true ∧
    habilitadoEleccionParlamentariaYProvincialArt23 true false = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_DivisionTerritorialDeLaRepublica
